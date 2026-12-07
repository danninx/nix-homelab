{ config, ... }:

{
  # distributed builds setup
  users.groups.remotebuild = { };
  users.users.remotebuild = {
    isSystemUser = true;
    group = "remotebuild";
    useDefaultShell = true;
  };

  nix.settings = {
    trusted-users = [
      "root"
      "remotebuild"
    ];
    max-jobs = 16;
    cores = 8;
    system-features = [
      "nixos-test"
      "benchmark"
      "big-parallel"
      "kvm"
    ];
    min-free = 50 * 1024 * 1024 * 1024;
    max-free = 200 * 1024 * 1024 * 1024;
  };

  # harmonia cache serving
  sops.secrets.harmonia-private-key = {
    sopsFile = ../../../secrets/harmonia.yaml;
    key = "private_key";
  };

  services.harmonia.cache = {
    enable = true;
    signKeyPaths = [ config.sops.secrets.harmonia-private-key.path ];
    settings.bind = "127.0.0.1:5000";
  };

  services.tailscale.serve = {
    enable = true;
    services.cache.endpoints = {
      "tcp:443" = "http://localhost:5000";
    };
  };

  networking.firewall.interfaces.tailscale0.allowedTCPPorts = [ 5000 ];
}
