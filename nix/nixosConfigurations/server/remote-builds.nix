{ ... }:

{
  users.groups.remotebuild = { };
  users.users.remotebuild = {
    isSystemUser = true;
    group = "remotebuild";
    useDefaultShell = true;

    openssh.authorizedKeys.keys = [ "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAINE7pCuDzGTLIiiOa53YQinwyhFD9l1ZTDRl8fMp/pMK openpgp:0xAB6aE91E" ];
  };

  nix.settings.trusted-users = [ "remotebuild" ];
}
