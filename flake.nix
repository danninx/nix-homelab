{
  description = "nix homelab";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-26.11";
    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs@{ nixpkgs, sops-nix, ... }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs {
        inherit system;
        config.allowUnfree = true;
      };
    in
    {
      devShells.x86_64-linux.default = import ./nix/devShells { inherit pkgs; };

      formatter.x86_64-linux = pkgs.nixfmt-tree;

      nixosConfigurations.curry = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = { inherit inputs; };
        modules = [
          sops-nix.nixosModules.sops
          ./nix/nixosConfigurations/server
        ];
      };

      homeModules.zed-remote = ./nix/homeModules/zed-remote.nix;

      nixosModules.build-client = ./nix/nixosModules/build-client.nix;
    };
}
