{ lib, pkgs, ... }:
let
  hyperTheme = import ../../themes/ghostty-hyper.nix {};
in
{
  home.stateVersion = "27.05";
  home.file.".codex/AGENTS.md".source = ./codex/AGENTS.md;

  launchd.agents."com.stuhlmuller.dev-cache-prune" = {
    enable = true;
    config = {
      Label = "com.stuhlmuller.dev-cache-prune";
      ProcessType = "Background";
      StartCalendarInterval = {
        Hour = 3;
        Minute = 0;
      };
      EnvironmentVariables.PATH = "/opt/homebrew/bin:/usr/bin:/bin:/usr/sbin:/sbin";
      ProgramArguments = [
        "/bin/zsh"
        "-f"
        "-c"
        ''
          result=0
          /opt/homebrew/bin/uv cache prune || result=1
          /opt/homebrew/bin/pre-commit gc || result=1
          for config in "$HOME"/github-repositories/*/.qlty/qlty.toml(N); do
            repo=''${config:h:h}
            [[ -e "$repo/.git" ]] || continue
            (cd "$repo" && "$HOME/.qlty/bin/qlty" cache prune --no-upgrade-check) || result=1
          done
          exit "$result"
        ''
      ];
    };
  };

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
