{ config, ... }:
{
  sops.secrets.cloudflare-token = {
    owner = "acme";
    sopsFile = ../../../../secrets/cloudflare.yaml;
    key = "api_token";
  };

  security.acme = {
    acceptTerms = true;
    defaults = {
      credentialFiles.CF_DNS_API_TOKEN_FILE = config.sops.secrets.cloudflare-token.path;
      dnsProvider = "cloudflare";
      dnsResolver = "1.1.1.1:53";
      email = "mail@dfajardo.dev";
    };
  };
}
