{
  description = "Nix / NixOS configuration of ligero";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";
    nixpkgs-unstable.url = "github:nixos/nixpkgs/nixos-unstable";
    nixos-wsl.url = "github:nix-community/NixOS-WSL/release-26.11";
    dms = {
      url = "github:duxlabs-dev/dux-shell/stable";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    dux-greeter.url = "github:duxlabs-dev/dux-greeter";
    dux-calendar.url = "github:georgeslight/dux-calendar/feat/edit-single-recurring-ocurrence";
    dux-files = {
      url = "github:duxlabs-dev/dux-files";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };
    dux-edit.url = "github:duxlabs-dev/dux-edit";
    rex = {
      url = "https://pkgs.superlogical.com/rex/nix/preview.tar.gz";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };
  };

  outputs =
    inputs@{
      nixpkgs,
      nixpkgs-unstable,
      nixos-wsl,
      dux-greeter,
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
      # Args passed to every NixOS configuration.
      specialArgs = {
        inherit
          inputs
          pkgs-unstable
          system
          dms-greeter
          ;
      };
    in
    {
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
            inputs.dux-files.nixosModules.dux-files
            inputs.dux-edit.nixosModules.dux-edit
            inputs.rex.nixosModules.default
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
          ];
        };
      };
    };
}
