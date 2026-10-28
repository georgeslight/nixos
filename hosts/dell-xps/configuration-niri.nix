{
  pkgs,
  lib,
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
    ./hardware.nix
    ../../base/modules/nixos/niri.nix
    ../../base/modules/nixos/dms.nix
    ../../base/modules/nixos/dank-greeter.nix
    ../../base/modules/nixos/keyd.nix
    ../../base/modules/nixos/podman.nix
    # ../../base/modules/nixos/firefox.nix
    # ../../base/modules/nixos/gnome.nix
    # ../../base/modules/nixos/forgejo-runner.nix
  ];

  # The shared niri module defaults the internal panel to 1.25 (Framework 13);
  # the XPS panel looks best at 1.0.
  home-manager.users.ligero.programs.niri.settings.outputs."eDP-1".scale =
    lib.mkForce 1.0;

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.systemd-boot.configurationLimit = 25;
  boot.kernelPackages = pkgs.linuxPackages_latest;

  networking.hostName = "ligero";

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
      "wheel"
    ];
    shell = pkgs.zsh;
  };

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

  # DBus service for storage device management.
  services.udisks2.enable = true;
}
