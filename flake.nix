{
  description = "Nix / NixOS configuration of ligero";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.05";
    nixpkgs-unstable.url = "github:nixos/nixpkgs/nixos-unstable";
    home-manager.url = "github:nix-community/home-manager/release-26.05";
    helix-config = {
      url = "path:./users/ligero/modules/helix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nixos-wsl.url = "github:nix-community/NixOS-WSL/release-26.05";
    nixvim.url = "github:nix-community/nixvim/nixos-26.05";
    stylix.url = "github:nix-community/stylix/release-26.05";
  };

  outputs =
    inputs@{
      nixpkgs,
      nixpkgs-unstable,
      home-manager,
      nixos-wsl,
      nixvim,
      helix-config,
      stylix,
      ...
    }:
    let
      system = "x86_64-linux";
      # Rofi 2.0.0 segfaults on Wayland (mmap of size 0 / SIGBUS) rendering
      # its first frame. Upstream fix: https://github.com/davatorium/rofi/pull/2292
      rofi-sigbus-overlay = final: prev: {
        # `rofi` is a wrapper; the actual C build is `rofi-unwrapped`, so the
        # patch has to go there (the wrapper simply execs the unwrapped binary).
        rofi-unwrapped = prev.rofi-unwrapped.overrideAttrs (old: {
          patches = (old.patches or [ ]) ++ [ ./patches/rofi-wayland-crash-fixes.patch ];
        });
      };
      pkgs = import nixpkgs {
        inherit system;
        config.allowUnfree = true;
        overlays = [ rofi-sigbus-overlay ];
      };
      pkgs-unstable = import nixpkgs-unstable {
        inherit system;
        config.allowUnfree = true;
      };
      # Args to pass to everything
      specialArgs = {
        inherit inputs pkgs-unstable system;
      };
    in
    {
      # Home Manager Standalone
      homeConfigurations.ligero = home-manager.lib.homeManagerConfiguration {
        inherit pkgs;
        # `osConfig` is the NixOS config when managed by NixOS; standalonely
        # there is none, so pass an empty one (home.nix checks `.enable or false`).
        extraSpecialArgs = specialArgs // { osConfig = { }; };
        modules = [
          ./users/ligero/home.nix
          helix-config.homeManagerModules.default
          nixvim.homeModules.default
          ./modules/stylix.nix
          stylix.homeModules.stylix
        ];
      };

      # NixOS systems
      nixosConfigurations = {
        # NixOS & Hyprland
        ligero = nixpkgs.lib.nixosSystem {
          inherit system;
          specialArgs = specialArgs;
          modules = [
            ./machines/dell-xps.nix
            ./modules/stylix.nix
            stylix.nixosModules.stylix
            home-manager.nixosModules.home-manager
            { nixpkgs.overlays = [ rofi-sigbus-overlay ]; }
            {
              home-manager = {
                useGlobalPkgs = true; # Makes Home Manager use the system-wide Nix packages (from environment.systemPackages) instead of managing its own separate package set.
                useUserPackages = true; # Installs Home Manager packages to the user's profile (~/.nix-profile) instead of the system-wide Nix store.
                extraSpecialArgs = specialArgs; # Pass special args to home-manager
                sharedModules = [
                  nixvim.homeModules.default
                  helix-config.homeManagerModules.default
                ];
                users.ligero = import ./users/ligero/home.nix; # Home Manager config
              };
            }
          ];
        };
        # Home server
        home-server = nixpkgs.lib.nixosSystem {
          inherit system;
          specialArgs = specialArgs;
          modules = [
            ./machines/home-server.nix
          ];
        };
        #   # NixOS-WSL
        wsl = nixpkgs.lib.nixosSystem {
          inherit system;
          specialArgs = specialArgs;
          modules = [
            ./machines/wsl.nix
            ./modules/stylix.nix
            stylix.nixosModules.stylix
            nixos-wsl.nixosModules.wsl
            home-manager.nixosModules.home-manager
            {
              home-manager = {
                useGlobalPkgs = true; # Makes Home Manager use the system-wide Nix packages (from environment.systemPackages) instead of managing its own separate package set.
                useUserPackages = true; # Installs Home Manager packages to the user's profile (~/.nix-profile) instead of the system-wide Nix store.
                extraSpecialArgs = specialArgs; # Pass special args to home-manager
                sharedModules = [
                  nixvim.homeModules.default
                  helix-config.homeManagerModules.default
                ];
                users.ligero = import ./users/ligero/home-wsl.nix; # Home Manager config for WSL
              };
            }
          ];
        };
      };
    };
}
