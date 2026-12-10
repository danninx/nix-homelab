{ config, pkgs, ... }:

{
  sops.secrets.garage-env = {
    sopsFile = ../../../../secrets/garage.yaml;
    key = "garage_env";
  };

  fileSystems."/var/lib/garage/meta" = {
    device = "tank/apps/garage/meta";
    fsType = "zfs";
  };

  fileSystems."/var/lib/garage/data" = {
    device = "tank/apps/garage/data";
    fsType = "zfs";
  };

  users.users.garage = { isSystemUser = true; group = "garage"; };
  users.groups.garage = { };

  systemd.services.garage = {
    serviceConfig = {
      DynamicUser = false;
      User = "garage";
      Group = "garage";
    };

    unitConfig.RequiresMountsFor = [
      "/var/lib/garage/meta"
      "/var/lib/garage/data"
    ];
  };

  systemd.tmpfiles.settings."10-garage" = {
    "/var/lib/garage/meta".d = { user = "garage"; group = "garage"; mode = "0700"; };
    "/var/lib/garage/data".d = { user = "garage"; group = "garage"; mode = "0700"; };
  };

  services.garage = {

    enable = true;
    package = pkgs.garage_2;
    environmentFile = config.sops.secrets.garage-env.path;

    settings = {
      metadata_dir = "/var/lib/garage/meta";
      data_dir = "/var/lib/garage/data";
      db_engine = "lmdb";
      block_size = "1M";
      compression_level = 1;
      replication_factor = 1;
      metadata_auto_snapshot_interval = "6h";

      rpc_bind_addr = "127.0.0.1:3901";
      rpc_public_addr = "127.0.0.1:3901";

      s3_api = {
        api_bind_addr = "127.0.0.1:3900";
        s3_region = "garage";
        public_endpoint = "s3.lab.dfajardo.dev";
      };

      admin.api_bind_addr = "127.0.0.1:3903";
    };
  };


  services.nginx.virtualHosts."s3.lab.dfajardo.dev" = {
    useACMEHost = "lab.dfajardo.dev";
    forceSSL = true;
    locations."/" = {
      proxyPass = "http://127.0.0.1:3900";
      extraConfig = ''
        client_max_body_size 0;
        proxy_request_buffering off;
        proxy_buffering off;
      '';
    };
  };
}
