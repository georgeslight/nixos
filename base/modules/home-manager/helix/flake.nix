{
  description = "Helix editor — flake with wrapped LSPs";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    helix = {
      url = "github:helix-editor/helix/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      helix,
    }:
    {
      homeManagerModules.default =
        args@{ pkgs, lib, ... }:
        import ./helix.nix (args // { inherit helix; });
    };
}
