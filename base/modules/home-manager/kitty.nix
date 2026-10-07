{ config, pkgs, ... }:

{
  programs.kitty = {
    enable = true;
    package = pkgs.kitty;
    shellIntegration.enableZshIntegration = true;
    # Theme, font and opacity are managed by Stylix (stylix.targets.kitty).

    settings = {
      enabled_layouts = "grid";
    };
  };
}
