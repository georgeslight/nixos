{
  pkgs,
  pkgs-unstable,
  ...
}:

{
  system.stateVersion = "25.05";

  # nixpkgs.config.allowUnfree = true;

  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  
  wsl = {
    enable = true;
    defaultUser = "ligero";
    # Creates Windows Start Menu shortcuts for GUI applications installed in WSL.
    startMenuLaunchers = true;

    # Changes the default mount point for Windows drives from /mnt/c, /mnt/d, etc. to just /c, /d, etc.
    wslConf.automount.root = "/mnt";

    # Prevents WSL from automatically updating /etc/hosts file with Windows host information.
    wslConf.network.generateHosts = false;
  };

  # System packages for WSL
  environment.systemPackages = with pkgs; [
    curl
    wget
    git
    htop
    neofetch
    file
    unzip
    pkgs-unstable.crush
    pkgs-unstable.claude-code
    bun
  ];

  # User configuration
  users.users.ligero = {
    isNormalUser = true;
    description = "ligero";
    extraGroups = [
      "wheel"
      "docker"
    ]; # sudo + docker permissions
    shell = pkgs.zsh;
  };

    # Fonts configuration
  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    nerd-fonts.symbols-only
  ];


  programs.zsh.enable = true;
  time.timeZone = "Europe/Berlin";
}
