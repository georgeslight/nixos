{
  pkgs,
  ...
}:
{
  stylix = {
    enable = true;
    polarity = "dark";

    # Single source of truth for the theme. Change base16Scheme (or image)
    # here and every themed application follows.
    base16Scheme = {
      slug = "tokyonight-night";
      name = "Tokyo Night";
      author = "folke";
      variant = "dark";
      description = "Tokyo Night - Tokyo Night colour scheme";
      base00 = "1a1b26"; # Default Background
      base01 = "16161e"; # Lighter Background
      base02 = "2f3549"; # Selection Background
      base03 = "444b6a"; # Comments, Invisibles
      base04 = "787c99"; # Dark Foreground
      base05 = "a9b1d6"; # Default Foreground
      base06 = "cbccd1"; # Light Foreground
      base07 = "d5d6db"; # Light Background
      base08 = "f7768e"; # Variables, Tags
      base09 = "ff9e64"; # Integers, Boolean
      base0A = "e0af68"; # Classes, Markup Bold
      base0B = "9ece6a"; # Strings
      base0C = "73daca"; # Support, Quotes
      base0D = "7aa2f7"; # Functions, Methods, Headings
      base0E = "bb9af7"; # Keywords
      base0F = "c0caf5"; # Deprecated
    };

    image = pkgs.fetchurl {
      url = "https://images.wallpapersden.com/image/download/5k-anime-landscape-alone-adventure_bW1nZWyUmZqaraWkpJRobWllrWdpZWU.jpg";
      hash = "sha256-+bck1wA7794OX1fGLkk6XI3YJgYMq8jJox9p0nGvcF0=";
    };

    fonts = {
      monospace = {
        package = pkgs.nerd-fonts.jetbrains-mono;
        name = "JetBrainsMono Nerd Font";
      };
      sansSerif = {
        package = pkgs.noto-fonts;
        name = "Noto Sans";
      };
      serif = {
        package = pkgs.noto-fonts;
        name = "Noto Serif";
      };
      emoji = {
        package = pkgs.noto-fonts-color-emoji;
        name = "Noto Color Emoji";
      };
      sizes = {
        applications = 10;
        desktop = 10;
        popups = 12;
        terminal = 12;
      };
    };

    cursor = {
      name = "catppuccin-mocha-dark-cursors";
      package = pkgs.catppuccin-cursors.mochaDark;
      size = 24;
    };

    icons = {
      enable = true;
      package = pkgs.adwaita-icon-theme;
      dark = "Adwaita";
      light = "Adwaita";
    };

    opacity = {
      terminal = 0.9;
      desktop = 1.0;
      applications = 1.0;
      popups = 1.0;
    };

    targets = {
      # No GNOME on this setup (Hyprland).
      gnome.enable = false;
      # Keep default Qt theming (no kvantum).
      qt.enable = false;
    };
  };
}
