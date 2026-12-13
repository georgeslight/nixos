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
    cursors = {
      enable = true;
      accent = "dark";
    };
  };

  # catppuccin.cursors sets home.pointerCursor.name/package; enabling the
  # generated cursor config explicitly is required since Home Manager 26.11.
  home.pointerCursor.enable = true;
}
