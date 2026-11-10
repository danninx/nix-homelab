{ pkgs, ... }:

{
  services.k3s = {
    enable = true;

    extraFlags = toString [
      "--disable=traefik"
      "--disable=servicelb"
      "--flannel-backend=none"
      "--disable-network-policy"
      "--disable-kube-proxy"
    ];

    services.k3s.autoDeployCharts.cilium = import ./cilium-chart.nix;
  };
}
