{
  config,
  lib,
  ...
}:

{
  programs.dank-material-shell = {
    enable = true;
    systemd.enable = true;

    # Dynamic theming (wallpaper/matugen) is left at its default (enabled),
    # so DMS owns the theme for the shell and the apps it knows how to style.
    # Anything it does not cover can be re-styled later by re-adding Stylix.

    # Tune the shell here as an attribute set; it is serialized to
    # ~/.config/DankMaterialShell/settings.json.
    settings = { };
  };
}
