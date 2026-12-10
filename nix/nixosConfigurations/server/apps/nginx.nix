{ pkgs, ... }:

{
  security.acme.certs."lab.dfajardo.dev" = {
    domain = "*.lab.dfajardo.dev";
    extraDomainNames = ["lab.dfajardo.dev"];
    group = "nginx";
  };

  services.nginx = {
    enable = true;
    recommendedProxySettings = true;
    recommendedTlsSettings = true;
    recommendedOptimisation = true;
    recommendedGzipSettings = true;

    virtualHosts = {
      "_" = {
        default = true;
        rejectSSL = true;
        locations."/".return = "444";
      };
      "hello.lab.dfajardo.dev" = {
        useACMEHost = "lab.dfajardo.dev";
        forceSSL = true;
        root = pkgs.writeTextDir "index.html" ''
          <h1>the lab is alive</h1>
        '';
      };
    };
  };

  networking.firewall.allowedTCPPorts = [ 443 ];
}
