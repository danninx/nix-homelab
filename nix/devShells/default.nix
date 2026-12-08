{ pkgs, ... }:

pkgs.mkShell {
  packages = with pkgs; [
    nixd
    nil

    openssl
    wget
    dig
    jq

    sops
  ];
}
