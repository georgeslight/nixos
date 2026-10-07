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

    # settings.json is owned by DMS itself at runtime (dynamic theming).
    # Setting `settings = { ... }` here makes home-manager clobber that live
    # file on every activation, so leave it empty.
  };
}
