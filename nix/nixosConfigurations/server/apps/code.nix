{ config, pkgs, ... }:

{
  sops.secrets.github-token = {
    owner = "code";
    sopsFile = ../../../../secrets/github.yaml;
    key = "token";
  };

  programs.direnv.enable = true;

  programs.git = {
    enable = true;
    config = {
      user.name = "Daniel Fajardo";
      user.email = "danielfajardo@pm.me";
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
    uid = 2001;
    group = "code";
    home = "/home/code";
    createHome = true;
    shell = pkgs.bashInteractive;
    packages = with pkgs; [
      git
      github-cli
      nixd
    ];
  };

  fileSystems."/home/code" = { device = "tank/apps/code"; fsType = "zfs"; };
  systemd.tmpfiles.settings."12-code"."/home/code".d = {
    user = "code";
    group = "code";
    mode = "0700";
  };
}
