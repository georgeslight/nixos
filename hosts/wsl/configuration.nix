{
  config,
  lib,
  pkgs,
  ...
}:

{
  environment.systemPackages = with pkgs; [
    (writeShellScriptBin "wl-copy" "exec clip.exe")
    (writeShellScriptBin "wl-paste" ''powershell.exe Get-Clipboard | tr -d '\r' '')
  ];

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
    # liquibase
  ];

  imports = [
    ../../base/modules/user.nix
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

    # Enable integration with Docker Desktop (needs to be installed)
    docker-desktop.enable = false;
  };

  # Lower MTU to avoid PMTU blackhole through Barracuda VPN — default 1430 stalls
  # large TCP reads (e.g. Postgres JDBC) over the tunnel; connect succeeds, response
  # read hangs forever. Previously set via wslConf.boot.command, but that one-shot
  # script races WSL's own network bring-up and silently loses (verified: eth0 still
  # showed mtu 1430 after boot). This applies via interface-up events instead.
  # With 1430 the first full-size packet of a larger statement never arrived (executions hung, 2026-12-07);
  # 1280 worked. 1400 was not tested.
  networking.interfaces.eth0.mtu = 1280;
  # Let the kernel recover from a black hole by itself (the default 0 never does).
  boot.kernel.sysctl."net.ipv4.tcp_mtu_probing" = 1;

  systemd.tmpfiles.rules = [
    "d /run/user/1000 0700 ligero users -"
  ];

  # User configuration
  users.users.ligero = {
    isNormalUser = true;
    openssh.authorizedKeys.keys = [ "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIBYhE0fBnWuaLqP53RWbL5FIkHBQ0HR21cA2VNeOYSDs" ];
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
    dejavu_fonts
    liberation_ttf
  ];

  networking.resolvconf.enable = false;

  # Internal host pins live outside the repo in /etc/nixos-private/hosts
  # (hosts-file format). /etc/hosts is copied, not symlinked, so activation
  # can append that file on every switch.
  environment.etc.hosts.mode = "0644";
  system.activationScripts.privateHosts = {
    deps = [ "etc" ];
    text = ''
      if [ -f /etc/nixos-private/hosts ]; then
        cat /etc/nixos-private/hosts >> /etc/hosts
      fi
    '';
  };

  services.openssh = {
    enable = true;
    settings = {
      PasswordAuthentication = false;
      AllowTcpForwarding = true;
    };
  };
  programs.ssh.startAgent = true;

  programs.zsh.enable = true;
  programs.nix-ld.enable = true; # NixOS has no /lib/ld-linux.so — all binaries need it to start. nix-ld creates fake one. Without it, any binary not built for NixOS crashes immediately
  programs.nix-ld.libraries = [
    pkgs.stdenv.cc.cc.lib
  ]
  ++ (with pkgs; [
    libx11
    libxext
    libxrender
    libxtst
    libxi
    fontconfig
    freetype
  ]); # lets unpatched JDKs (e.g. IntelliJ-managed ~/.jdks) dlopen AWT/Swing's X11, font libs
}
