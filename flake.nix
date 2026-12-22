{
  description = "Nix / NixOS configuration of ligero";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";
    nixpkgs-unstable.url = "github:nixos/nixpkgs/nixos-unstable";
    home-manager.url = "github:nix-community/home-manager/release-26.11";
    # helix-config = {
    #   url = "path:./base/modules/home-manager/helix";
    #   inputs.nixpkgs.follows = "nixpkgs";
    # };
    nixos-wsl.url = "github:nix-community/NixOS-WSL/release-26.11";
    nixvim.url = "github:nix-community/nixvim/nixos-26.11";
    dms = {
      url = "github:duxlabs-dev/dux-shell/stable";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    dux-greeter.url = "github:duxlabs-dev/dux-greeter";
    dux-calendar.url = "github:georgeslight/dux-calendar/feat/edit-single-recurring-ocurrence";
    dfiles = {
      url = "github:duxlabs-dev/dux-files";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };
    catppuccin.url = "github:catppuccin/nix";
    niri-flake = {
      url = "github:sodiboo/niri-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    rex = {
      url = "https://pkgs.superlogical.com/rex/nix/preview.tar.gz";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };
  };

  outputs =
    inputs@{
      nixpkgs,
      nixpkgs-unstable,
      home-manager,
      nixos-wsl,
      nixvim,
      # helix-config,
      dms,
      dux-greeter,
      dux-calendar,
      catppuccin,
      niri-flake,
      rex,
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
      # dms-greeter's go module download intermittently fails with an HTTP/2
      # stream reset against proxy.golang.org; force HTTP/1.1 to work around it.
      dms-greeter = (
        dux-greeter.packages.${system}.dms-greeter.overrideAttrs (old: {
          env = (old.env or { }) // {
            GODEBUG = "http2client=0";
          };
        })
      );
      # Args passed to every NixOS / Home Manager configuration.
      specialArgs = {
        inherit
          inputs
          pkgs-unstable
          system
          dms-greeter
          ;
      };
      # Shared home-manager modules used by every managed user.
      sharedModules = [
        nixvim.homeModules.default
        # helix-config.homeManagerModules.default
        catppuccin.homeModules.catppuccin
        dux-calendar.homeModules.default
      ];
    in
    {
      # Home Manager Standalone
      homeConfigurations.ligero = home-manager.lib.homeManagerConfiguration {
        inherit pkgs;
        # `osConfig` is the NixOS config when managed by NixOS; standalone there
        # is none, so pass an empty one (home.nix checks `.enable or false`).
        extraSpecialArgs = specialArgs // {
          osConfig = { };
        };
        modules = [
          ./users/ligero/home.nix
          dms.homeModules.dank-material-shell
        ]
        ++ sharedModules;
      };

      # NixOS systems
      nixosConfigurations = {
        # NixOS & Niri (DMS shell on top)
        ligero = nixpkgs.lib.nixosSystem {
          inherit system;
          specialArgs = specialArgs;
          modules = [
            ./base/config.nix
            ./hosts/fw13/configuration-niri.nix
            dux-greeter.nixosModules.default
            home-manager.nixosModules.home-manager
            inputs.dfiles.nixosModules.dux-files
            inputs.rex.nixosModules.default
            {
              home-manager = {
                useGlobalPkgs = true;
                useUserPackages = true;
                backupFileExtension = "backup";
                extraSpecialArgs = specialArgs;
                sharedModules = sharedModules ++ [
                  dms.homeModules.dank-material-shell
                  dms.homeModules.niri
                  niri-flake.homeModules.niri
                ];
                users.ligero = import ./users/ligero/home.nix;
              };
            }
          ];
        };

        # NixOS (Dell XPS) & niri (DMS shell on top)
        xps = nixpkgs.lib.nixosSystem {
          inherit system;
          specialArgs = specialArgs;
          modules = [
            ./base/config.nix
            ./hosts/dell-xps/configuration-niri.nix
            dux-greeter.nixosModules.default
            home-manager.nixosModules.home-manager
            {
              home-manager = {
                useGlobalPkgs = true;
                useUserPackages = true;
                backupFileExtension = "backup";
                extraSpecialArgs = specialArgs;
                sharedModules = sharedModules ++ [
                  dms.homeModules.dank-material-shell
                  dms.homeModules.niri
                  niri-flake.homeModules.niri
                ];
                users.ligero = import ./users/ligero/home.nix;
              };
            }
          ];
        };

        # Home server
        home-server = nixpkgs.lib.nixosSystem {
          inherit system;
          specialArgs = specialArgs;
          modules = [
            ./base/config.nix
            ./hosts/home-server/configuration.nix
          ];
        };

        # NixOS-WSL
        wsl = nixpkgs.lib.nixosSystem {
          inherit system;
          specialArgs = specialArgs;
          modules = [
            ./base/config.nix
            ./hosts/wsl/configuration.nix
            nixos-wsl.nixosModules.wsl
            home-manager.nixosModules.home-manager
            {
              home-manager = {
                useGlobalPkgs = true;
                useUserPackages = true;
                backupFileExtension = "backup";
                extraSpecialArgs = specialArgs;
                sharedModules = sharedModules;
                users.ligero = import ./users/ligero/home-wsl.nix;
              };
            }
          ];
        };
      };
    };
}
