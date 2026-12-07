{ ... }:

{
  nix = {
    distributedBuilds = true;

    buildMachines = [
      {
        hostName = "curry.tail7268ae.ts.net";
        protocol = "ssh-ng";
        sshUser = "remotebuild";
        systems = [
          "x86_64-linux"
          "i686-linux"
        ];
        maxJobs = 16;
        speedFactor = 10;
        supportedFeatures = [
          "nixos-test"
          "benchmark"
          "big-parallel"
          "kvm"
        ];
      }
    ];

    settings = {
      builders-use-substitutes = true;
      substituters = [ "http://cache.tail7268ae.ts.net:443?priority=30" ];
      trusted-public-keys = [ "cache.lab.dfajardo.dev-1:l5vSknZtpJlsP5l8A6evoD8vBBJOyVLcatt6VvOSoTQ=" ];
      connect-timeout = 5;
      max-jobs = 2;
      cores = 4;
    };
  };

  programs.ssh.knownHosts."curry.tail7268ae.ts.net".publicKey =
    "curry ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIEpQIl+KKR1SrCxpe6m8vncqEWzCO2D89IlV+k4YWSSR";
  programs.ssh.extraConfig = ''
    Host curry.tail7268ae.ts.net
      ConnectTimeout 5
  '';
}
