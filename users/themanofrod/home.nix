{ lib, pkgs, ... }:
let
  hyperTheme = import ../../themes/ghostty-hyper.nix {};
in
{
  home.stateVersion = "27.05";
  home.file.".codex/AGENTS.md".source = ./codex/AGENTS.md;

  # Ghostty is already installed via the Homebrew cask in
  # modules/darwin/homebrew.nix, so we manage its config declaratively
  # through Home Manager without installing a second copy.
  programs.ghostty = {
    enable = true;
    package = null;
    settings = hyperTheme.settings;
    themes = hyperTheme.themes;
  };
}
