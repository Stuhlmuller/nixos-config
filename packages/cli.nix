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
  pi-coding-agent
  ripgrep
  (callPackage ./jj-ryu.nix { })
  starship
]
