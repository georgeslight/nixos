{ config, lib, pkgs, ... }:

let
  # Accent purple, kept in sync with the Hyprland active-window border color in
  # home-manager/hyprland.nix (`active_border = "rgb(a855f7)"`).
  accent = "a855f7";
  accentDark = "9333ea";

  # Papirus folder icons recolored from Catppuccin mauve to the accent purple.
  # The Catppuccin module already sets Papirus-Dark; we override just the
  # folder color so Thunar (and other GTK apps) match the active window border.
  papirusPurple = pkgs.runCommand "papirus-folders-purple" { } ''
    mkdir -p "$out/share/icons"
    cp -r --no-preserve=mode ${pkgs.catppuccin-papirus-folders.override {
      accent = "mauve";
      flavor = "mocha";
    }}/share/icons/* "$out/share/icons/"
    find "$out/share/icons" -name '*cat-mocha-mauve*.svg' -print0 |
      xargs -0 sed -i \
        -e 's/#CBA6F7/#${accent}/Ig' \
        -e 's/#B792E3/#${accentDark}/Ig'
  '';
in

{
  dconf.enable = true;

  # Theme (gtk-theme, color-scheme), font and cursor are managed by the
  # Catppuccin module; only the folder color is overridden here.

  gtk = {
    enable = true;

    iconTheme = lib.mkForce {
      name = "Papirus-Dark";
      package = papirusPurple;
    };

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
