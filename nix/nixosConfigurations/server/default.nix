{ pkgs, ... }:

{
  imports = [
    ./apps/code.nix
    ./apps/garage.nix
    ./apps/nginx.nix
    ./apps/postgres.nix

    ./acme.nix
    ./hardware.nix
    ./remote-builds.nix
    ./sanoid.nix
  ];

  sops.age.keyFile = "/var/lib/sops-nix/key.txt";

  programs.nix-ld.enable = true;

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.systemd-boot.configurationLimit = 10;

  boot.supportedFilesystems = [ "zfs" ];
  boot.zfs.extraPools = [ "tank" ];

  services.zfs.autoScrub.enable = true;
  services.zfs.trim.enable = true;

  services.openssh = {
    enable = true;
    ports = [ 22 2222 ];
    openFirewall = false;
    settings.StreamLocalBindUnlink = "yes";
    settings.PasswordAuthentication = false;
    extraConfig = ''
      Match LocalPort 2222
        AllowUsers code
    '';
  };

  networking.firewall.interfaces = {
   eno2.allowedTCPPorts = [ 22 ];
   tailscale.allowedTCPPorts = [ 2222 ];
  };

  users.users.code.openssh.authorizedKeys.keys = [
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAINE7pCuDzGTLIiiOa53YQinwyhFD9l1ZTDRl8fMp/pMK openpgp:0xAB6aE91E"
  ];

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  networking = {
    hostId = "ff43e191";
    hostName = "curry";
    useDHCP = false;
    interfaces.eno2.ipv4.addresses = [{
      address = "192.168.50.5";
      prefixLength = 24;
    }];
    defaultGateway = "192.168.50.1";
    nameservers = [ "192.168.50.1" "1.1.1.1" "9.9.9.9" ];
  };

  services.tailscale.enable = true;
  services.tailscale.openFirewall = true;
  services.tailscale.extraSetFlags = [ "--ssh" ];

  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 30d";
    randomizedDelaySec = "1h";
  };

  nix.optimise = {
    automatic = true;
    dates = [ "weekly" ];
  };

  environment.systemPackages = with pkgs; [
    vim
  ];

  system.stateVersion = "26.11";
}
