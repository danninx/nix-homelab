{ pkgs, ... }:

pkgs.mkShell {
  env = {
    AWS_PROFILE = "homelab";
  };

  packages = with pkgs; [
    nixd

    openssl
    wget
    dig
    jq
    just

    awscli2
    sops
  ];
}
