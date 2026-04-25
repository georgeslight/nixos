{ pkgs, ... }:

{
  programs.librewolf = {
    enable = true;
    package = pkgs.librewolf;
    nativeMessagingHosts = [ pkgs.firefoxpwa ];
    settings = {
      "privacy.resistFingerprinting" = false;
      "identity.fxaccounts.enabled" = true;
      "widget.allow-client-side-decoration" = false;
    };
  };

  home.packages = [ pkgs.firefoxpwa ];
}
