{ pkgs, ... }:

{
  programs.nixvim.plugins= {
    lazy = {
      enable = true;
      package = pkgs.vimPlugins.lazy-nvim;
      autoLoad = true;
      # callSetup = {
        
      # };
    };
  };
}
