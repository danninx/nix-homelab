{ config, ... }:

let
  certDir = config.security.acme.certs."lab.dfajardo.dev".directory;
in
{
  security.acme.certs."lab.dfajardo.dev".postRun = "systemctl try-restart postgresql.service";

  fileSystems."/var/lib/postgres" = { device = "tank/apps/postgres"; fsType = "zfs"; };
  fileSystems."/var/lib/postgres/data" = { device = "tank/apps/postgres/data"; fsType = "zfs"; };
  fileSystems."/var/lib/postgres/wal" = { device = "tank/apps/postgres/wal"; fsType = "zfs"; };

  systemd.tmpfiles.settings."11-postgresql" = {
    "/var/lib/postgres".z = { user = "postgres"; group = "postgres"; mode = "0750"; };
    "/var/lib/postgres/data".z = { user = "postgres"; group = "postgres"; mode = "0700"; };
    "/var/lib/postgres/wal".z = { user = "postgres"; group = "postgres"; mode = "0700"; };
  };

  systemd.services.postgresql = {
    wants = [ "acme-lab.dfajardo.dev.service" ];
    after = [ "acme-lab.dfajardo.dev.service" ];

    serviceConfig = {
      LoadCredential = [
        "fullchain.pem:${certDir}/fullchain.pem"
        "key.pem:${certDir}/key.pem"
      ];
      ReadWritePaths = [ "/var/lib/postgres/wal" ];
    };

    unitConfig.RequiresMountsFor = [
      "/var/lib/postgres/data"
      "/var/lib/postgres/wal"
    ];
  };

  services.postgresql = {
    enable = true;
    enableTCPIP = true;
    dataDir = "/var/lib/postgres/data";
    initdbArgs = [ "--waldir=/var/lib/postgres/wal" ];

    settings = {
      full_page_writes = "off";
      ssl = "on";
      ssl_cert_file = "/run/credentials/postgresql.service/fullchain.pem";
      ssl_key_file = "/run/credentials/postgresql.service/key.pem";
    };

    authentication = ''
      # TYPE  DATABASE        USER            ADDRESS                 METHOD
      local   all             postgres                                peer
      hostssl all             all             0.0.0.0/0               scram-sha-256
      hostssl all             all             ::/0                    scram-sha-256
    '';
  };
}
