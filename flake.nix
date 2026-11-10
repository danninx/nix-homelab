{
  description = "nix homelab tooling";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-26.05";
  };

  outputs =
    inputs@{ nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; config.allowUnfree = true; };
    in
    {
      devShells.x86_64-linux.default = import ./nix/shell { inherit pkgs; };

      formatter.x86_64-linux = pkgs.nixfmt-tree;

      nixosConfigurations.nucleus = pkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = { inherit inputs; };
        modules = [
          ./nix/server.nix
        ];
      };
    };
}
