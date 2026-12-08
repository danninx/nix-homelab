{ config, pkgs, ... }:

{
  sops.secrets.cloudflare-token = {
    owner = "acme";
    sopsFile = ../../../../secrets/cloudflare.yaml;
    key = "api_token";
  };

  security.acme = {
    acceptTerms = true;
    defaults.email = "mail@dfajardo.dev";
    certs."lab.dfajardo.dev" = {
      domain = "*.lab.dfajardo.dev";
      extraDomainNames = ["lab.dfajardo.dev"];
      dnsProvider = "cloudflare";
      credentialFiles.CF_DNS_API_TOKEN_FILE = config.sops.secrets.cloudflare-token.path;
      dnsResolver = "1.1.1.1:53";
      group = "nginx";
    };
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
