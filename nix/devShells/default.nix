{ pkgs, ... }:

pkgs.mkShell {
  env = {
    AWS_PROFILE = "homelab";
  };

  packages = with pkgs; [
    nixd
    nil

    openssl
    wget
    dig
    jq

    awscli2
    sops
  ];
}
