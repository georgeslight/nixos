{
  lib,
  pkgs,
  pkgs-unstable,
  osConfig,
  ...
}:
let
  monitui = pkgs.callPackage ../../base/modules/home-manager/monitui.nix { };
  d4s = pkgs.callPackage ../../base/modules/home-manager/d4s.nix { };
  packagesModule = import ../../base/modules/packages.nix {
    inherit pkgs pkgs-unstable lib;
  };
  sharedPackages = packagesModule.homePackages ++ packagesModule.homePackagesGui;
in
{
  imports = [
    ../../base/modules/home-manager/zsh.nix
    ../../base/modules/home-manager/yazi.nix
    ../../base/modules/home-manager/catppuccin.nix
    ../../base/modules/home-manager/gtk.nix
    ../../base/modules/home-manager/ghostty.nix
    ../../base/modules/home-manager/kitty.nix
    ../../base/modules/home-manager/nix-search-tv.nix
    ../../base/modules/home-manager/dms.nix
    ../../base/modules/home-manager/dankcalendar.nix
    ../../base/modules/home-manager/librewolf.nix
    ../../base/modules/home-manager/btop.nix
    ../../base/modules/home-manager/lazygit.nix
    ../../base/modules/home-manager/tmux.nix
    ../../base/modules/home-manager/nixvim/default.nix
    ../../base/modules/home-manager/zed.nix
    ../../base/modules/home-manager/ai/pi.nix
    ../../base/modules/home-manager/ai/skills.nix
    ../../base/modules/home-manager/ai/mcp.nix

    # Disabled — DMS takes over the bar / notifications / lock / idle /
    # wallpaper / launcher, so these modules are no longer imported:
    # ../../base/modules/home-manager/rofi.nix
    # ../../base/modules/home-manager/waybar.nix
    # ../../base/modules/home-manager/wayle.nix
    # ../../base/modules/home-manager/wmmenu/wmmenu.nix
    # ../../base/modules/home-manager/swaync.nix
    # ../../base/modules/home-manager/dunst.nix
    # ../../base/modules/home-manager/hyprlock.nix
    # ../../base/modules/home-manager/hypridle.nix
    # ../../base/modules/home-manager/hyprpaper.nix
    # ../../base/modules/home-manager/hyprsunset.nix
    # ../../base/modules/home-manager/pyprland.nix
    # ../../base/modules/home-manager/hypr-scripts.nix

    # Unused:
    # ../../base/modules/home-manager/ai/claude.nix
    # ../../base/modules/home-manager/crush.nix
    # ../../base/modules/home-manager/zellij.nix
    # ../../base/modules/home-manager/lazyvim.nix
  ]
  ++ (lib.optionals (osConfig.services.desktopManager.gnome.enable or false) [
    ../../base/modules/home-manager/gnome.nix
  ])
  ++ (lib.optionals (osConfig.programs.hyprland.enable or false) [
    ../../base/modules/home-manager/hyprland.nix
  ])
  ++ (lib.optionals (osConfig.programs.niri.enable or false) [
    ../../base/modules/home-manager/niri.nix
  ]);

  home.packages = [
    monitui
    d4s
  ] ++ sharedPackages;

  home.username = "ligero";
  home.homeDirectory = "/home/ligero";
  home.stateVersion = "26.05";

  # Pi + CodeGraph, see home-manager/ai/pi.nix.
  ligero.pi = {
    enable = true;
    codegraph.enable = true;
  };

  home.sessionVariables = {
    GOTOOLCHAIN = "local";
    EDITOR = "nvim";
    DOCKER_HOST = "unix://$XDG_RUNTIME_DIR/podman/podman.sock";
    BROWSER = "librewolf";
    PDFVIEWER = "okular";
    NIXOS_OZONE_WL = "1";
  };

  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;
}
