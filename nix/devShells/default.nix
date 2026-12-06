{ pkgs, ... }:

pkgs.mkShell {
  buildInputs = with pkgs; [
    nixd
    nil

    openssl
    wget
    dig
    jq
  ];
}
