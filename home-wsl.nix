{
  config,
  pkgs,
  pkgs-unstable,
  inputs,
  ...
}:

{
  imports = [
    ./modules/zsh.nix
    ./modules/zsh-wsl.nix
    ./modules/helix/helix.nix
    ./modules/yazi.nix
    ./modules/lazysql.nix
    ./modules/ghostty.nix
    ./modules/tmux.nix
    # ./modules/zellij.nix
  ];

  home.username = "ligero";
  home.homeDirectory = "/home/ligero";

  home.stateVersion = "25.05";

  home.packages = with pkgs; [
    lazygit    # Simple terminal UI for git commands
    lazydocker # Simple terminal UI for both docker and docker-compose
    fd         # Simple, fast and user-friendly alternative to find
    k9s        # Kubernetes CLI To Manage Your Clusters In Style
    qemu       # Generic and open source machine emulator and virtualizer
    kubectl    # Kubernetes CLI
    lsof       # Tool to list open files
    # tmux       # Terminal multiplexer
    glow       # Render markdown on the CLI, with pizzazz
    glab       # GitLab CLI tool bringing GitLab to your command line
    temurin-bin-17
    zellij
    go
    exercism
  ];

  home.file = {
  };

  home.sessionVariables = {
    EDITOR = "hx";
  };

  programs.home-manager.enable = true;
}
