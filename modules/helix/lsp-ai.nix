{ config, pkgs, pkgs-unstable, ... }:

{
 programs.lsp-ai = {
   enable = true;
   package = pkgs-unstable.lsp-ai;
 }; 
}
