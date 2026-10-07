{
  config,
  pkgs,
  lib,
  ...
}:

let
  mkLiteral = config.lib.formats.rasi.mkLiteral;
in
{
  programs.rofi = {
    enable = true;
    package = pkgs.rofi;
    # Theme colors and font are managed by Stylix (stylix.targets.rofi).
    # Window chrome (border, padding, corners) lives here so it applies to
    # every rofi invocation, including the wmmenu scripts.
    theme.window = {
      border = mkLiteral "2px";
      border-color = mkLiteral config.lib.stylix.colors.withHashtag.base0D;
      border-radius = mkLiteral "10px";
      padding = mkLiteral "16px";
    };

    extraConfig = {
      modi = [
        "drun"
        "window"
        "run"
        "emoji:rofimoji"
      ];
      # icon-theme = "Papirus-Dark";
      show-icons = true;
      terminal = "ghostty";
      drun-display-format = "{icon} {name}";
      location = 0;
      disable-history = false;
      sidebar-mode = false;
      display-drun = "󱓞";
      display-run = "";
      display-window = "";
      display-recursivebrowser = " ";

      # adding vim keybindings
      kb-row-up = "Up,Control+p";
      kb-row-left = "Left,Control+h";
      kb-row-right = "Right,Control+l";
      kb-row-down = "Down,Control+n";

      kb-accept-entry = "Control+z,Control+y,Return,KP_Enter";

      # fixing up
      kb-remove-to-eol = "";
      kb-move-char-back = "Control+b";
      kb-remove-char-back = "BackSpace";
      kb-move-char-forward = "Control+f";
      kb-mode-complete = "Control+o";
    };
  };

  home.packages = [ pkgs.rofimoji ];
}
