{ config, pkgs, pkgs-unstable, ... }:

{
  programs.kitty = {
    enable = true;
    package = pkgs.kitty;
    shellIntegration.enableZshIntegration = true;

    themeFile = "tokyo_night_night";
    font = {
      name = "JetBrainsMono Nerd Font";
      size = 12;
    };
    settings = {
      background_opacity = "0.9";
      enabled_layouts = "grid";
    };
  };
}
