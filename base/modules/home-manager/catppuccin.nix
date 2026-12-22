{
  ...
}:

{
  # Catppuccin theme for the apps that DMS doesn't style itself (terminals,
  # TUIs, editors, etc.). DMS keeps owning the shell/bar/theme; this fills in
  # the rest. Stylix was dropped earlier and this replaces that role.
  catppuccin = {
    enable = true;
    autoEnable = true;
    flavor = "mocha";
    accent = "mauve";
    gtk.icon.enable = false;
    cursors = {
      enable = true;
      accent = "dark";
    };
  };

  home.pointerCursor.enable = true;
}
