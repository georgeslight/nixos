{ config, pkgs, ... }:

let
  # Theme colors from Stylix. Change the scheme in stylix.nix and everything here follows.
  c = config.lib.stylix.colors.withHashtag;
  font = config.stylix.fonts.monospace.name;
in
{
  programs.hyprlock = {
    enable = true;
    package = pkgs.hyprlock;

    # Colors for the background and input field are managed by Stylix
    # (stylix.targets.hyprlock), so only layout is defined here.
    settings = {
      # GENERAL
      general = {
        hide_cursor = true;
        ignore_empty_input = true;
      };
      # enable fingerprint authentication
      # auth = {
      #   fingerprint = {
      #     enabled = true;
      #     ready_message = "Scan fingerprint to unlock";
      #     present_message = "Scanning...";
      #     retry_delay = 250;
      #   };
      # };
      animations = {
        enabled = true;
        bezier = "linear, 1, 1, 0, 0";
        animation = [
          "fadeIn, 1, 5, linear"
          "fadeOut, 1, 5, linear"
          "inputFieldDots, 1, 2, linear"
        ];
      };

      # Background (path and color come from Stylix)
      background = {
        monitor = "";
        blur_passes = 2;
      };

      # INPUT FIELD
      input-field = {
        monitor = "";
        size = "20%, 5%";
        outline_thickness = 4;
        fade_on_empty = false;
        rounding = 15;
        font_family = font;
        # `withHashtag` colors already start with `#`, and hyprlock needs `##`
        # (a literal `#` in its config; a single `#` would be read as a
        # comment and truncate the value). So we prepend exactly one `#`.
        placeholder_text = ''<span foreground="#${c.base05}"><i>󰌾 Logged in as </i><span foreground="#${c.base0C}">$USER</span></span>'';
        fail_text = "<i>$FAIL <b>($ATTEMPTS)</b></i>";
        dots_size = 0.2;
        dots_spacing = 0.5;
        dot_center = true;
        position = "0, -20";
        halign = "center";
        valign = "center";
        # dot_text_format = "*"; # use a letter instead of a dot to indicate the typed password
        # hide_input = true; # use an input indicator that does not show the password length (similar to swaylock's input indicator)
      };

      # TIME label
      label = [
        {
          monitor = "";
          text = "$TIME";
          color = c.base05;
          font_size = 90;
          font_family = font;
          position = "-30, 0";
          halign = "right";
          valign = "top";
        }
        # DATE label
        {
          monitor = "";
          text = "cmd[update:60000] date +\"%A, %d %B %Y\"";
          color = c.base05;
          font_size = 25;
          font_family = font;
          position = "-30, -150";
          halign = "right";
          valign = "top";
        }
        # Keyboard layout label
        {
          monitor = "";
          text = "";
          font_size = 24;
          onclick = "hyprctl switchxkblayout all next";
          position = "250, -20";
          halign = "center";
          valign = "center";
        }
      ];
    };
  };
}
