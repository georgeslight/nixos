{ pkgs, ... }:

{
  programs.librewolf = {
    enable = true;
    package = pkgs.librewolf;
    nativeMessagingHosts = [ pkgs.firefoxpwa ];
  };

  home.packages = [ pkgs.firefoxpwa ];
}
