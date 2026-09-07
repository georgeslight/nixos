{
  config,
  pkgs,
  pkgs-unstable,
  inputs,
  ...
}:

let
  d4s = pkgs.callPackage ./modules/d4s.nix {};
in

{
  imports = [
    ./modules/zsh.nix
    ./modules/zsh-wsl.nix
    # ./modules/helix/helix.nix
    ./modules/yazi.nix
    # ./modules/lazysql.nix
    # ./modules/ghostty.nix
    ./modules/tmux.nix
    ./modules/lazygit.nix
    ./modules/k9s.nix
    # ./modules/nix-search-tv.nix
    # ./modules/nvf/default.nix
    ./modules/nixvim/default.nix
    ./modules/claude.nix
  ];

  home.username = "ligero";
  home.homeDirectory = "/home/ligero";

  home.stateVersion = "26.05";

  home.packages = with pkgs; [
    d4s

    # Clipboard bridge: wrap Windows tools as wl-copy/wl-paste so neovim's
    # unnamedplus register works identically to Hyprland without wl-clipboard
    (writeShellScriptBin "wl-copy" "exec clip.exe")
    (writeShellScriptBin "wl-paste" ''powershell.exe Get-Clipboard | tr -d '\r' '')

    # lazygit    # Simple terminal UI for git commands
    # lazydocker # Simple terminal UI for both docker and docker-compose
    fd # Simple, fast and user-friendly alternative to find
    # k9s # Kubernetes CLI To Manage Your Clusters In Style
    # qemu # Generic and open source machine emulator and virtualizer
    kubectl # Kubernetes CLI
    lsof # Tool to list open files
    # tmux       # Terminal multiplexer
    # glow # Render markdown on the CLI, with pizzazz
    # glab # GitLab CLI tool bringing GitLab to your command line
    # zellij
    go
    # exercism
    # postgresql
    # gitu
    # helix # provided by helix-config's homeManagerModule (sharedModules in flake.nix)
    codecrafters-cli
  ];

  # Create a symlink from a Windows to WSL home directory
  home.file = {
    "Projects".source = config.lib.file.mkOutOfStoreSymlink "/mnt/d/georges/Projects";
  };

  home.sessionVariables = {
    EDITOR = "vim";
    JAVA_HOME = "${pkgs.temurin-bin-21}";
    DOCKER_HOST = "unix:///run/user/1000/podman/podman.sock";
  };

  programs.home-manager.enable = true;
}
