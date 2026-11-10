# nix-homelab
Rebuilding my homelab using Nix & NixOS

## Plan

- NixOS host bootstrapping single-node K3S, Cilium and ArgoCD
- User/auth management using Authentik
- Secrets management with OpenBao
- Dynamic service resolution via Cert-manager and ExternalDNS+NetBird
- Database management using [KubeBlocks](https://kubeblocks.io/)
