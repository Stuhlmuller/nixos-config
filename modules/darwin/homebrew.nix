{ ... }:
{
  homebrew = {
    enable = true;

    brews = [ "octelium/tap/cordium" ];

    casks = [
      "codex"
      "ghostty"
      "obsidian"
      "zed"
      "zen"
    ];
  };
}
