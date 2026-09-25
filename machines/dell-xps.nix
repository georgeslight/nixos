{
  pkgs,
  ...
}:

{
  imports = [
    ./hardware/hardware-configuration.nix
    ./modules/hyprland.nix
    # ./modules/firefox.nix
    # ./modules/gnome.nix
    # ./modules/forgejo-runner.nix
    ./modules/keyd.nix
    ./modules/podman.nix
  ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.systemd-boot.configurationLimit = 25; # limits clutter in the boot menu and space used by boot entries
  boot.kernelPackages = pkgs.linuxPackages_latest; # use the latest available Linux kernel

  networking.hostName = "ligero";

  time.timeZone = "Europe/Berlin";

  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "de_DE.UTF-8";
    LC_IDENTIFICATION = "de_DE.UTF-8";
    LC_MEASUREMENT = "de_DE.UTF-8";
    LC_MONETARY = "de_DE.UTF-8";
    LC_NAME = "de_DE.UTF-8";
    LC_NUMERIC = "de_DE.UTF-8";
    LC_PAPER = "de_DE.UTF-8";
    LC_TELEPHONE = "de_DE.UTF-8";
    LC_TIME = "de_DE.UTF-8";
  };

  # Enable CUPS to print documents.
  # services.printing.enable = true;

  # Enable touchpad support (enabled default in most desktopManager).
  # services.xserver.libinput.enable = true;

  # services.getty.autologinUser = "ligero";

  users.users.ligero = {
    isNormalUser = true;
    extraGroups = [
      "networkmanager"
      "wheel"
    ];
    shell = pkgs.zsh;
  };

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
    # System
    git
    wget
    unzip
    # zsh

    # Hardware access
    bluez # bluetooth stack
    brightnessctl # brightness
    playerctl # media key control
  ];

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];
  # Limit parallel builds so memory-hungry Rust crates (e.g. wayle's LTO
  # codegen-units=1) don't collectively exhaust RAM and get OOM-killed.
  nix.settings.max-jobs = 4;
  nix.settings.cores = 2;
  nix.settings.accept-flake-config = true;
  nix.settings.trusted-users = [
    "root"
    "ligero"
  ];

  programs.zsh.enable = true;

  # Enable Bluetooth support
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };

  # Fonts configuration
  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    nerd-fonts.symbols-only
  ];

  # Automatically run the garbage collector weekly and delete all files that are older than 30 days
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 30d";
  };

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  services.udisks2.enable = true; # DBus service that allows applications to query and manipulate storage devices

  # Enable the OpenSSH daemon.
  # services.openssh.enable = true;

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "26.05"; # Did you read the comment?
}
