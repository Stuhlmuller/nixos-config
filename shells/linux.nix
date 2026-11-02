{ pkgs }:
pkgs.mkShellNoCC {
  packages = import ../packages/cli.nix { inherit pkgs; };
}
