{ ... }:
{
  homebrew = {
    enable = true;

    brews = [ "octelium/tap/cordium" ];

    casks = [
      "codex"
      "obsidian"
      "zed"
    ];
  };
}
