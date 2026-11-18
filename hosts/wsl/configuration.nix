{
  config,
  lib,
  pkgs,
  ...
}:

{
  ligero.extraSystemPackages = with pkgs; [
    curl
    wget
    git
    htop
    fastfetch
    file
    unzip
    bun
    pv # monitor progress of data through a pipeline
    jq
    javaPackages.compiler.temurin-bin.jdk-17
    javaPackages.compiler.temurin-bin.jdk-21
    # liquibase
  ];

  imports = [
    ../../base/modules/nixos/podman.nix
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

    # Lower MTU to avoid PMTU blackhole through Barracuda VPN — default 1430 stalls
    # large TCP reads (e.g. Postgres JDBC) over the tunnel; connect succeeds, response
    # read hangs forever.
    wslConf.boot.command = "ip link set dev eth0 mtu 1400";

    # Enable integration with Docker Desktop (needs to be installed)
    docker-desktop.enable = false;
  };

  systemd.tmpfiles.rules = [
    "d /run/user/1000 0700 ligero users -"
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

  services.openssh = {
    enable = true;
    settings = {
      PasswordAuthentication = true;
      AllowTcpForwarding = true;
    };
  };
  programs.ssh.startAgent = true;

  programs.zsh.enable = true;
  programs.nix-ld.enable = true; # NixOS has no /lib/ld-linux.so — all binaries need it to start. nix-ld creates fake one. Without it, any binary not built for NixOS crashes immediately
  programs.nix-ld.libraries = with pkgs; [
    libx11
    libxext
    libxrender
    libxtst
    libxi
  ]; # lets unpatched JDKs (e.g. IntelliJ-managed ~/.jdks) dlopen AWT/Swing's X11 libs
}
