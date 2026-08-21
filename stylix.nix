{
  pkgs,
  ...
}:
{
  stylix = {
    enable = true;
    polarity = "dark";

    base16Scheme = "${pkgs.base16-schemes}/share/themes/tokyo-night-dark.yaml";

    image = pkgs.fetchurl {
      url = "https://images.wallpapersden.com/image/download/5k-anime-landscape-alone-adventure_bW1nZWyUmZqaraWkpJRobWllrWdpZWU.jpg";
      hash = "sha256-+bck1wA7794OX1fGLkk6XI3YJgYMq8jJox9p0nGvcF0=";
    };

    fonts = {
      serif = {
        package = pkgs.dejavu_fonts;
        name = "DejaVu Serif";
      };
      sansSerif = {
        package = pkgs.dejavu_fonts;
        name = "DejaVu Sans";
      };
      monospace = {
        package = pkgs.nerd-fonts.terminess-ttf;
        name = "Terminess Nerd Font";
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
    };
  };
}
