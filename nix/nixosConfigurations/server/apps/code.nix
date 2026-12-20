{ config, pkgs, ... }:

{
  sops.secrets = {
    code-passwd = {
      sopsFile = ../../../../secrets/code.yaml;
      key = "user_passwd";
      neededForUsers = true;
    };
    github-token = {
      owner = "code";
      sopsFile = ../../../../secrets/github.yaml;
      key = "token";
    };
  };

  programs.direnv.enable = true;

  programs.git = {
    enable = true;
    config = {
      user.name = "Daniel Fajardo";
      user.email = "danielfajardo@pm.me";
      user.signingKey = "0x1F82E2B9B92F8DF1";
      commit.gpgSign = true;
      tag.gpgSign = true;
      init.defaultBranch = "main";
      credential."https://github.com" = {
        username = "x-access-token";
        helper = "!f() { test \"$1\" = get && echo \"password=$(cat ${config.sops.secrets.github-token.path})\"; }; f";
      };
    };
  };

  users.groups.code = { };
  users.users.code = {
    isNormalUser = true;
    uid = 1000;
    linger = true;
    group = "code";
    extraGroups = [ "wheel" ];
    home = "/home/code";
    createHome = true;
    shell = pkgs.bashInteractive;
    packages = with pkgs; [
      git
      github-cli
      lazygit
      nixd
    ];
    hashedPasswordFile = config.sops.secrets.code-passwd.path;
  };

  environment.systemPackages = [ pkgs.gnupg ];

  systemd.user.services.gpg-socketdir = {
    description = "Create GnuPG socket directory for agent forwarding";
    wantedBy = [ "default.target" ];
    unitConfig.ConditionUser = "code";
    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = true;
      ExecStart = "${pkgs.gnupg}/bin/gpgconf --create-socketdir";
    };
  };

  fileSystems."/home/code" = { device = "tank/apps/code"; fsType = "zfs"; };
  systemd.tmpfiles.settings."12-code" = {
    "/home/code".d = { user = "code"; group = "code"; mode = "0700"; };
    "/home/code/.gnupg".d = { user = "code"; group = "code"; mode = "0700"; };
    "/home/code/.gnupg/gpg.conf"."L+".argument = "${pkgs.writeText "gpg.conf" ''
      no-autostart
    ''}";
  };
}
