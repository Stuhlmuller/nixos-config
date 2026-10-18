{ pkgs }:
with pkgs;
[
  curl
  gh
  git
  gnupg
  herdr
  jq
  jujutsu
  nixfmt
  ripgrep
  (callPackage ./jj-ryu.nix { })
  starship
]
