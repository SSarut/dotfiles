# flake.nix
{
  description = "Main flake file";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
  };

  outputs = { self, nixpkgs, ... } @ inputs: {
    nixosConfigurations = {
      nixos-sarut = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = { inherit inputs; };
        modules = [
          ./hosts/nixos-sarut
        ];
      };
    };
    templates = {
      python-basic = {
        path = ./templates/python-basic;
        description = "Basic Python development environment";
      };
    };
  };
}
