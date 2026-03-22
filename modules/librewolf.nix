{ pkgs, pkgs-unstable, ... }:

{
  programs.librewolf = {
    enable = true;
    package = pkgs-unstable.librewolf;
    nativeMessagingHosts = [ pkgs.firefoxpwa ];
  };

  home.packages = [ pkgs.firefoxpwa ];
}
