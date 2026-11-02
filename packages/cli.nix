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
  starship
]
++ lib.optionals stdenv.hostPlatform.isDarwin [ (callPackage ./jj-ryu.nix { }) ]
