{ pkgs, ... }:

{
  imports = [
    ./options.nix
    ./keymaps.nix
  ];

  programs.nixvim = {
    enable = true;

  };
}
