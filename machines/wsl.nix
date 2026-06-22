{
  config,
  lib,
  pkgs,
  pkgs-unstable,
  ...
}:

{
  imports = [
    ./modules/podman.nix
  ];
  system.stateVersion = "26.05";

  # nixpkgs.config.allowUnfree = true;

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  wsl = {
    enable = true;
    defaultUser = "ligero";
    # Creates Windows Start Menu shortcuts for GUI applications installed in WSL.
    startMenuLaunchers = true;

    # Changes the default mount point for Windows drives from /mnt/c, /mnt/d, etc. to just /c, /d, etc.
    wslConf.automount.root = "/mnt";

    # Prevents WSL from automatically updating /etc/hosts file with Windows host information.
    wslConf.network.generateHosts = false;

    # SL automatically appends your Windows PATH environment variable to your Linux PATH
    wslConf.interop.appendWindowsPath = true;

    # Enable integration with Docker Desktop (needs to be installed)
    docker-desktop.enable = false;

    extraBin = with pkgs; [
      # Binaries for Docker Desktop wsl-distro-proxy
      { src = "${coreutils}/bin/mkdir"; }
      { src = "${coreutils}/bin/cat"; }
      { src = "${coreutils}/bin/whoami"; }
      { src = "${coreutils}/bin/ls"; }
      { src = "${busybox}/bin/addgroup"; }
      { src = "${su}/bin/groupadd"; }
      { src = "${su}/bin/usermod"; }
    ];
  };

  # virtualisation.docker = {
  #   enable = true;
  #   enableOnBoot = true;
  #   autoPrune.enable = true;
  # };

  # patch the script
  systemd.services.docker-desktop-proxy.script = lib.mkForce ''${config.wsl.wslConf.automount.root}/wsl/docker-desktop/docker-desktop-user-distro proxy --docker-desktop-root ${config.wsl.wslConf.automount.root}/wsl/docker-desktop "C:\Program Files\Docker\Docker\resources"'';
  systemd.tmpfiles.rules = [
    "d /run/user/1000 0700 ligero users -"
  ];

  # System packages for WSL
  environment.systemPackages = with pkgs; [
    curl
    wget
    git
    htop
    fastfetch
    file
    unzip
    bun
    pv # Tool for monitoring the progress of data through a pipeline
    liquibase
  ];

  # User configuration
  users.users.ligero = {
    isNormalUser = true;
    description = "ligero";
    extraGroups = [
      "wheel"
      "docker"
      "podman"
    ]; # sudo + docker/podman permissions
    linger = true;
    shell = pkgs.zsh;
  };

  # Fonts configuration
  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    nerd-fonts.symbols-only
  ];

  networking.resolvconf.enable = false;

  programs.zsh.enable = true;
  programs.nix-ld.enable = true; # NixOS has no /lib/ld-linux.so — all binaries need it to start. nix-ld creates fake one. Without it, any binary not built for NixOS crashes immediately
  time.timeZone = "Europe/Berlin";
}
