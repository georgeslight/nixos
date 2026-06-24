{ pkgs, pkgs-unstable, ... }:

{
  programs.librewolf = {
    enable = true;
    package = pkgs.librewolf;
    # nativeMessagingHosts = [ pkgs-unstable.firefoxpwa ];
    settings = {
      "privacy.resistFingerprinting" = false;
      "identity.fxaccounts.enabled" = true;
      "widget.allow-client-side-decoration" = false;
    };
  };

  # home.packages = [ pkgs-unstable.firefoxpwa ];
}
