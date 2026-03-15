{
  description = "Nix / NixOS configuration of ligero";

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
  };

  outputs =
    inputs@{
      nixpkgs,
      nixpkgs-unstable,
      home-manager,
      nixos-wsl,
      hyprdynamicmonitors,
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
          ./home.nix
        ];
        # Optionally use extraSpecialArgs
        # to pass through arguments to home.nix
      };

      # NixOS systems
      nixosConfigurations = {
        # NixOS on desktop
        nix-desktop = nixpkgs.lib.nixosSystem {
          inherit system;
          specialArgs = specialArgs;
          modules = [
            # ./nixos/configuration.nix
            ./nixos/hyprland.nix
            home-manager.nixosModules.home-manager
            {
              home-manager = {
                useGlobalPkgs = true;
                useUserPackages = true;
                extraSpecialArgs = specialArgs;
                users.ligero = import ./home.nix;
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
            home-manager.nixosModules.home-manager
            ./hosts/wsl.nix
          ];
        };
      };
    };
}
