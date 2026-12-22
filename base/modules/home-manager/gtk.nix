{
  ...
}:

{
  dconf.enable = true;

  # Theme (gtk-theme, color-scheme), font and cursor are managed by the
  # Catppuccin module. The icon theme is left to DMS, which writes a
  # dynamically recolored dux-icons theme to gsettings.

  gtk = {
    enable = true;

    gtk4.extraConfig = {
      gtk-application-prefer-dark-theme = true;
      gtk-cursor-blink = true;
      gtk-cursor-blink-time = 1000;
      gtk-decoration-layout = ":close";
      gtk-enable-animations = true;
      gtk-primary-button-warps-slider = true;
      gtk-sound-theme-name = "freedesktop";
      gtk-xft-dpi = 98304;
    };

    gtk3.extraConfig = {
      gtk-application-prefer-dark-theme = true;
      gtk-button-images = true;
      gtk-cursor-blink = true;
      gtk-cursor-blink-time = 1000;
      gtk-decoration-layout = ":close";
      gtk-enable-animations = true;
      gtk-primary-button-warps-slider = true;
      gtk-sound-theme-name = "freedesktop";
      gtk-xft-dpi = 98304;
      gtk-menu-images = true;
      gtk-modules = "colorreload-gtk-module:window-decorations-gtk-module";
      gtk-toolbar-style = 3;
    };
  };
}
