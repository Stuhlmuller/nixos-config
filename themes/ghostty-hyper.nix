{ ... }:
{
  # Hyper's default terminal look, expressed as Ghostty settings + theme.
  # Background/foreground/cursor/selection/border mirror Hyper's defaults
  # (black bg, white fg, gray cursor, near-white selection, dark border).
  settings = {
    theme = "hyper";
    background = "#000000";
    foreground = "#ffffff";
    cursor-color = "#818181";
    selection-background = "#f8f8ff";
    selection-foreground = "#000000";
    border-color = "#333333";
  };

  themes.hyper = {
    palette = [
      "0=#000000" "1=#ff0000" "2=#00ff00" "3=#ffff00"
      "4=#0000ff" "5=#ff00ff" "6=#00ffff" "7=#cbcbcb"
      "8=#4d4d4d" "9=#ff0000" "10=#00ff00" "11=#ffff00"
      "12=#0000ff" "13=#ff00ff" "14=#00ffff" "15=#ffffff"
    ];
    background = "#000000";
    foreground = "#ffffff";
    cursor-color = "#818181";
    selection-background = "#f8f8ff";
    selection-foreground = "#000000";
    border-color = "#333333";
  };
}
