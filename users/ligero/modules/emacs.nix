{ pkgs, ... }:

{
  programs.doom-emacs = {
    enable = true;
    doomDir = ./doom;
    doomLocalDir = "/home/ligero/.local/share/nix-doom";
    emacs = pkgs.emacs30-pgtk;
  };
}
