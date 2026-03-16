{ config, pkgs, ... }:

let
  wallpaper = pkgs.fetchurl {
    url = "https://images.wallpapersden.com/image/download/5k-anime-landscape-alone-adventure_bW1nZWyUmZqaraWkpJRobWllrWdpZWU.jpg";
    hash = "sha256-+bck1wA7794OX1fGLkk6XI3YJgYMq8jJox9p0nGvcF0=";
  };
  catppuccin-mocha = pkgs.fetchurl {
    url = "https://raw.githubusercontent.com/catppuccin/hyprland/main/themes/mocha.conf";
    hash = "sha256-SxVNvZZjfuPA2yB9xA0EHHEnE9eIQJAFVBIUuDiSIxQ=";
  };
in
{
  home.file.".config/hypr/themes/mocha.conf".source = catppuccin-mocha;
  
  programs.hyprlock = {
    enable = true;
    package = pkgs.hyprlock;

    sourceFirst = true;

    settings = {
      source = "~/.config/hypr/themes/mocha.conf";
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

      # Background
      background = [
        {
          monitor = "";
          path = "${wallpaper}";
          blur_passes = 2;
          color = "$base";
        }
      ];

      # INPUT FIELD
      input-field = [
        {
          monitor = "";
          size = "20%, 5%";
          outline_thickness = 4;
          inner_color = "$surface1"; 
          outer_color = "$teal"; 
          check_color = "$teal"; 
          fail_color = "$red"; 
          font_color = "$text"; 
          fade_on_empty = false;
          rounding = 15;
          font_family = "$font"; 
          placeholder_text = ''<span foreground="##$textAlpha"><i>󰌾 Logged in as </i><span foreground="##$tealAlpha">$USER</span></span>'';
          fail_text = "<i>$FAIL <b>($ATTEMPTS)</b></i>";
          capslock_color = "$yellow"; 
          dots_size = 0.2;
          dots_spacing = 0.5;
          dot_center = true;
          position = "0, -20";
          halign = "center";
          valign = "center";
          # dot_text_format = "*"; # use a letter instead of a dot to indicate the typed password
          # hide_input = true; # use an input indicator that does not show the password length (similar to swaylock's input indicator)
        }
      ];

      # TIME label
      label = [
        {
          monitor = "";
          text = "$TIME";
          color = "$text"; 
          font_size = 90;
          font_family = "$font"; 
          position = "-30, 0";
          halign = "right";
          valign = "top";
        }
        # DATE label
        {
          monitor = "";
          text = "cmd[update:60000] date +\"%A, %d %B %Y\"";
          color = "$text"; 
          font_size = 25;
          font_family = "$font"; 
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
