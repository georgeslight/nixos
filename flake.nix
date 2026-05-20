{
  description = "Nix / NixOS configuration of ligero";

  # nixConfig = {
  #   extra-substituters = [ "https://devenv.cachix.org" ];
  #   extra-trusted-public-keys = [ "devenv.cachix.org-1:w1cLUi8dv3hnoSPGAuibQv+f9TZLr6cv/Hm9XgU50cw=" ];
  # };

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-25.11";
    nixpkgs-unstable.url = "github:nixos/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager/release-25.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    helix.url = "github:helix-editor/helix/master"; # helix editor, master branch
    nixos-wsl = {
      url = "github:nix-community/NixOS-WSL/release-25.05";
    };
    hyprdynamicmonitors.url = "github:fiffeek/hyprdynamicmonitors";
    nvf.url = "github:notashelf/nvf";
    nixvim.url = "github:nix-community/nixvim";
    # devenv.url = "github:cachix/devenv/latest";
  };

  outputs =
    inputs@{
      nixpkgs,
      nixpkgs-unstable,
      home-manager,
      nixos-wsl,
      hyprdynamicmonitors,
      nvf,
      nixvim,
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
        # inherit pkgs;
      };
    in
    {
      # Home Manager for Arch
      homeConfigurations.ligero = home-manager.lib.homeManagerConfiguration {
        inherit pkgs;
        extraSpecialArgs = specialArgs;
        # Specify your home configuration modules here, for example,
        # the path to your home.nix.
        modules = [
          inputs.hyprdynamicmonitors.homeManagerModules.default
          ./users/ligero/home.nix
        ];
        # Optionally use extraSpecialArgs
        # to pass through arguments to home.nix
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
                  nvf.homeManagerModules.default
                  nixvim.homeManagerModules.default
                ];
                users.ligero = import ./users/ligero/home.nix; # Home Manager config
              };
            }
          ];
        };
        #   # NixOS-WSL
        wsl = nixpkgs.lib.nixosSystem {
          inherit system;
          specialArgs = specialArgs;
          modules = [
            nixos-wsl.nixosModules.wsl
            ./machines/wsl.nix
            home-manager.nixosModules.home-manager
            {
              home-manager = {
                useGlobalPkgs = true; # Makes Home Manager use the system-wide Nix packages (from environment.systemPackages) instead of managing its own separate package set.
                useUserPackages = true; # Installs Home Manager packages to the user's profile (~/.nix-profile) instead of the system-wide Nix store.
                extraSpecialArgs = specialArgs; # Pass special args to home-manager
                sharedModules = [
                  nvf.homeManagerModules.default
                  nixvim.homeManagerModules.default
                ];
                users.ligero = import ./users/ligero/home-wsl.nix; # Home Manager config for WSL
              };
            }
          ];
        };
      };
    };
}
