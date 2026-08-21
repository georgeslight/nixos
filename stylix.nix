{
  pkgs,
  ...
}:
{
  stylix = {
    enable = true;
    polarity = "dark";

    base16Scheme = {
      scheme = "Tokyo Night (Petronella)";
      author = "custom, built from petronellatech.com Tokyo Night palette";
      base00 = "1a1b26"; # background
      base01 = "1f2335"; # lighter bg: sidebar / status bar / active tab
      base02 = "283457"; # selection bg
      base03 = "565f89"; # comments
      base04 = "3b4261"; # border / subtle
      base05 = "c0caf5"; # default foreground
      base06 = "a9b1d6"; # terminal white / secondary fg
      base07 = "292e42"; # line highlight
      base08 = "f7768e"; # red
      base09 = "e0af68"; # yellow/orange (numbers)
      base0A = "e0af68"; # yellow (classes/search)
      base0B = "9ece6a"; # green (strings)
      base0C = "7dcfff"; # cyan (regex/support), also "Info" color
      base0D = "7aa2f7"; # blue (functions)
      base0E = "bb9af7"; # magenta (keywords)
      base0F = "914c54"; # git-deleted brownish red (deprecated/embedded)
    };

    image = pkgs.fetchurl {
      url = "https://images.wallpapersden.com/image/download/5k-anime-landscape-alone-adventure_bW1nZWyUmZqaraWkpJRobWllrWdpZWU.jpg";
      hash = "sha256-+bck1wA7794OX1fGLkk6XI3YJgYMq8jJox9p0nGvcF0=";
    };

    fonts = {
      serif = {
        package = pkgs.liberation_ttf;
        name = "Liberation Serif";
      };
      sansSerif = {
        package = pkgs.dejavu_fonts;
        name = "DejaVu Sans";
      };
      monospace = {
        package = pkgs.nerd-fonts.open-dyslexic;
        name = "OpenDyslexic Nerd Font";
      };
      emoji = {
        package = pkgs.noto-fonts-color-emoji;
        name = "Noto Color Emoji";
      };
      sizes = {
        applications = 10;
        desktop = 10;
        popups = 12;
        terminal = 13;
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
      terminal = 0.95;
      desktop = 1.0;
      applications = 1.0;
      popups = 1.0;
    };

    targets = {
      # No GNOME on this setup (Hyprland).
      gnome.enable = false;
      # Keep default Qt theming (no kvantum).
      qt.enable = false;
      # base16-nvim has fuller tree-sitter (@group) highlight coverage than
      # the default mini.base16, so nvim coloring matches helix's richness.
      nixvim.plugin = "base16-nvim";
    };
  };
}
