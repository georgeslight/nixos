{
  config,
  pkgs,
  pkgs-unstable,
  lib,
  ...
}:

let
  d4s = pkgs.callPackage ../../base/modules/home-manager/d4s.nix { };
  sharedPackages =
    (import ../../base/modules/packages.nix {
      inherit pkgs pkgs-unstable lib;
    }).homePackages;

in

{
  imports = [
    ../../base/modules/home-manager/zsh.nix
    ../../base/modules/home-manager/zsh-wsl.nix
    ../../base/modules/home-manager/yazi.nix
    ../../base/modules/home-manager/tmux.nix
    ../../base/modules/home-manager/lazygit.nix
    ../../base/modules/home-manager/k9s.nix
    ../../base/modules/home-manager/nixvim/default.nix
    ../../base/modules/home-manager/ai/claude.nix
    ../../base/modules/home-manager/ai/skills.nix
    ../../base/modules/home-manager/ai/mcp.nix
  ];

  home.username = "ligero";
  home.homeDirectory = "/home/ligero";

  home.stateVersion = "26.05";

  home.packages =
    with pkgs;
    [
      d4s

      # Clipboard bridge: wrap Windows tools as wl-copy/wl-paste so neovim's
      # unnamedplus register works identically to Hyprland without wl-clipboard
      (writeShellScriptBin "wl-copy" "exec clip.exe")
      (writeShellScriptBin "wl-paste" ''powershell.exe Get-Clipboard | tr -d '\r' '')

      fd
      lsof
    ]
    ++ sharedPackages;

  home.sessionVariables = {
    EDITOR = "nvim";
    JAVA_HOME = "${pkgs-unstable.temurin-bin-25}";
    DOCKER_HOST = "unix:///run/user/1000/podman/podman.sock";
  };

  programs.home-manager.enable = true;
}
