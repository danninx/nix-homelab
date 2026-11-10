{ pkgs, ... }:

pkgs.mkShell {
  buildInputs = with pkgs; [
    nixd
    nil

    openssl
    wget
    dig
    jq

    terraform-docs
    opentofu
    tofu-ls

    openbao

    yq
    kubectl
    kubernetes-helm
    talosctl
    fluxcd
    kubesec
    kube-linter
    bom
    trivy
    etcd
  ];
}
