{
  description = "Rodman's nix-darwin configuration and Linux development shell";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

    nix-darwin = {
      url = "github:nix-darwin/nix-darwin/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      nix-darwin,
      ...
    }:
    let
      mkDarwinSystem = import ./lib/mk-darwin-system.nix {
        inherit self nix-darwin;
      };
      primaryUser = import ./users/themanofrod;
    in
    {
      devShells = nixpkgs.lib.genAttrs [ "x86_64-linux" "aarch64-linux" ] (system: {
        default = import ./shells/linux.nix {
          pkgs = nixpkgs.legacyPackages.${system};
        };
      });

      darwinConfigurations.macbook-pro-m4 = mkDarwinSystem {
        hostName = "macbook-pro-m4";
        system = "aarch64-darwin";
        user = primaryUser;
      };
    };
}
