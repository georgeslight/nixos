{ inputs, pkgs, ... }:

{
  programs.dux-files = {
    enable = true;

    # Use a custom package (optional).
    # dfiles only follows the desktop icon theme while Qt reports the hicolor
    # fallback, so a theme name from Qt's GTK platform theme (such as DMS's
    # generated dux-icons-dms-*) pins it until restart. Follow the desktop
    # setting (DMS publishes it and updates it live) unless QS_ICON_THEME is set.
    package = inputs.dfiles.packages.${pkgs.stdenv.hostPlatform.system}.default.overrideAttrs (old: {
      postPatch = (old.postPatch or "") + ''
        substituteInPlace core/internal/shellembed/dist/Services/PortalService.qml \
          --replace-fail '!Quickshell.env("QS_ICON_THEME") && (qtIconTheme === "" || qtIconTheme === "hicolor")' '!Quickshell.env("QS_ICON_THEME")'
      '';
    });

    # The Quickshell (dux-qt-base) runtime that runs the UI
    duxQtRuntime.package = pkgs.quickshell;

    # Keep a resident instance so windows open fast and the portal answers at once
    systemd = {
      enable = true;
      target = "graphical-session.target";
      restartIfChanged = true;
    };

    # Serve other apps' open and save dialogs
    portal = {
      enable = true; # register the dfiles backend with xdg-desktop-portal;
      preferred = true; # prefer it to org.freedesktop.impl.portal.FileChooser
      desktop = "niri"; # which xdg.portal.config entry gets the preference, "common" by default
    };
  };
}
