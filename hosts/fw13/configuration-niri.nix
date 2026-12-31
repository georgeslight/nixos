{
  pkgs,
  inputs,
  dms-greeter,
  ...
}:

{
  ligero = {
    desktop = true;
    greeter = {
      compositor = "niri";
      compositorConfig = "";
    };
    extraSystemPackages = with pkgs; [
      bluez
      dms-greeter
    ];
  };

  imports = [
    ../../base/modules/user.nix
    ./hardware.nix
    ../../base/modules/nixos/niri.nix
    ../../base/modules/nixos/dms.nix
    ../../base/modules/nixos/dux-greeter.nix
    ../../base/modules/nixos/keyd.nix
    ../../base/modules/nixos/podman.nix
    ../../base/modules/nixos/dux-files.nix
    ../../base/modules/nixos/dux-edit.nix
    # ../../base/modules/nixos/firefox.nix
    # ../../base/modules/nixos/gnome.nix
    ../../base/modules/nixos/forgejo-runner.nix
  ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.systemd-boot.configurationLimit = 25;
  boot.kernelPackages = pkgs.linuxPackages_latest;

  networking.hostName = "ligero";

  # Tailscale
  services.tailscale = {
    enable = true;
    useRoutingFeatures = "client";
  };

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

  users.users.ligero = {
    isNormalUser = true;
    extraGroups = [
      "networkmanager"
      "rex"
      "wheel"
    ];
    shell = pkgs.zsh;
  };

  # Enable Bluetooth support
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };

  # Framework 13 fingerprint reader (Goodix) via libfprint/fprintd.
  # fprintd defaults fprintAuth to true for every PAM service, so this also
  # covers login, sudo and the greetd/dms-greeter login screen.
  services.fprintd.enable = true;
  # Be explicit for the greeter so dms-greeter detects pam_fprintd and can
  # offer fingerprint login (the DMS toggle still needs to be enabled).
  security.pam.services.greetd.fprintAuth = true;
  # Fonts configuration
  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    nerd-fonts.symbols-only
  ];

  # DBus service for storage device management.
  services.udisks2.enable = true;

  programs.kdeconnect.enable = true;

  # Rex remote host: a shared server run as the rex account. Members of the
  # rex group (ligero) can connect over /run/rex/server.sock.
  services.rex.enable = true;
}
