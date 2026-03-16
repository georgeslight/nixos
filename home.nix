{
  config,
  pkgs,
  pkgs-unstable,
  inputs,
  ...
}:

let
  monitui = pkgs.callPackage ./modules/monitui.nix { };
in

{
  imports = [
    ./modules/zsh.nix
    ./modules/helix/helix.nix
    ./modules/yazi.nix
    ./modules/rofi.nix
    ./modules/dunst.nix
    ./modules/gtk.nix
    # ./modules/crush.nix
    ./modules/hyprdynamicmonitors.nix
    # ./modules/ghostty.nix
    ./modules/kitty.nix
    ./modules/nix-search-tv.nix
    ./modules/waybar.nix

    ./modules/hyprpaper.nix
    ./modules/hyprsunset.nix
  ];

  home.username = "ligero";
  home.homeDirectory = "/home/ligero";
  home.stateVersion = "25.05";

  programs.zsh = {
    enable = true;
  };

  home.packages = with pkgs; [
    monitui
    # calcure
    # vdirsyncer # calcure -> nextcloud
  ];

  home.sessionVariables = {
    EDITOR = "hx";
  };

  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;
}
