{
  config,
  pkgs,
  pkgs-unstage,
  inputs,
  ...
}:

{
  imports = [
    ./modules/zsh.nix
    ./modules/zsh-wsl.nix
    ./modules/helix/helix.nix
    ./modules/yazi.nix
    # ./modules/crush.nix
    ./modules/lazysql.nix
  ];

  home.username = "ligero";
  home.homeDirectory = "/home/ligero";

  home.stateVersion = "25.05";

  home.packages = with pkgs; [
    lazygit
    lazydocker
    fzf
    bat
    eza
    zoxide
    fd
    ripgrep
    k9s
    ncspot
    qemu
    kubectl
    lsof
    tmux
    glow
    # lazysql
  ];

  home.file = {
  };

  home.sessionVariables = {
    EDITOR = "hx";
  };

  programs.home-manager.enable = true;
}
