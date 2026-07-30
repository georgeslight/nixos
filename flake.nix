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
  };

  outputs =
    inputs@{
      nixpkgs,
      nixpkgs-unstable,
      home-manager,
      nixos-wsl,
      nixvim,
      helix-config,
      ...
    }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs {
        inherit system;
        config.allowUnfree = true;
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
        extraSpecialArgs = specialArgs;
        modules = [
          ./users/ligero/home.nix
          helix-config.homeManagerModules.default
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
