{ pkgs, ... }:

{
  programs.direnv.enable = true;

  users.groups.code = { };
  users.users.code = {
    isNormalUser = true;
    group = "code";
    home = "/home/code";
    createHome = true;
    shell = pkgs.bashInteractive;
    packages = with pkgs; [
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
