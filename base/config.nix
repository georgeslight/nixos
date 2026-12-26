{
  config,
  lib,
  pkgs,
  pkgs-unstable,
  ...
}:

let
  cfg = config.ligero;
  packages = import ./modules/packages.nix {
    inherit pkgs pkgs-unstable lib;
  };
in
{
  options.ligero = {
    userName = lib.mkOption {
      type = lib.types.str;
      default = "ligero";
      description = "Main username";
    };
    fullName = lib.mkOption {
      type = lib.types.str;
      default = "";
      description = "Main user's full name";
    };
    email = lib.mkOption {
      type = lib.types.str;
      default = "";
      description = "Main user's email address";
    };
    timeZone = lib.mkOption {
      type = lib.types.str;
      default = "Europe/Berlin";
      description = "System time zone";
    };
    defaultLocale = lib.mkOption {
      type = lib.types.str;
      default = "en_US.UTF-8";
      description = "Default system locale";
    };
    stateVersion = lib.mkOption {
      type = lib.types.str;
      default = "26.11";
      description = "NixOS state version for the machine";
    };
    desktop = lib.mkOption {
      type = lib.types.bool;
      default = false;
      description = "Install the shared desktop system package set";
    };
    extraSystemPackages = lib.mkOption {
      type = lib.types.listOf lib.types.package;
      default = [ ];
      description = "Additional packages installed in the system profile";
    };
  };

  config = {
    # Allow unfree packages
    nixpkgs.config.allowUnfree = true;

    nix.settings = {
      experimental-features = [
        "nix-command"
        "flakes"
      ];
      accept-flake-config = true;
      trusted-users = [
        "root"
        cfg.userName
      ];
      # Limit parallel builds so memory-hungry Rust crates don't OOM.
      max-jobs = 4;
      cores = 2;
    };

    # Automatically run the garbage collector weekly.
    nix.gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 30d";
    };

    time.timeZone = cfg.timeZone;
    i18n.defaultLocale = cfg.defaultLocale;
    system.stateVersion = cfg.stateVersion;

    # NordVPN daemon; the CLI and GUI ship with the desktop package set.
    services.nordvpn.enable = lib.mkIf cfg.desktop true;
    users.users.${cfg.userName}.extraGroups = lib.mkIf cfg.desktop [ "nordvpn" ];

    environment.systemPackages =
      (lib.optionals cfg.desktop packages.systemPackages) ++ cfg.extraSystemPackages;
  };
}
