{ pkgs, pkgs-unstable, ... }:

{
  # Keep librewolf's own look (no stylix firefox theme integration).
  stylix.targets.librewolf.enable = false;

  programs.librewolf = {
    enable = true;
    package = pkgs.librewolf;
    nativeMessagingHosts = [ pkgs-unstable.firefoxpwa ];
    settings = {
      "privacy.resistFingerprinting" = false;
      "identity.fxaccounts.enabled" = true;
      "widget.allow-client-side-decoration" = false;
    };
  };

  home.packages = [ pkgs-unstable.firefoxpwa ];

  # Pin librewolf as the default browser for links.
  # Why: firefoxpwa's .desktop file registers itself as a handler for
  # html/http/https and wins the generated mimeinfo.cache ordering. When an
  # app (e.g. Thunderbird) opens a link via xdg-open, it launches firefoxpwa's
  # Exec line 'firefoxpwa --name firefoxpwa %U', which is invalid in
  # firefoxpwa 2.18.4 and exits silently -> "nothing happens". These
  # explicit defaults are written to ~/.config/mimeapps.list, which takes
  # precedence over mimeinfo.cache, so links open in librewolf instead.
  xdg.mimeApps = {
    enable = true;
    defaultApplications = {
      "text/html" = [ "librewolf.desktop" ];
      "x-scheme-handler/http" = [ "librewolf.desktop" ];
      "x-scheme-handler/https" = [ "librewolf.desktop" ];
    };
  };
}
