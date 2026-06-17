{ pkgs, ... }:

{
  imports = [
    ./modules/mini.nix
    ./modules/lsp.nix
    ./modules/treesitter.nix
    ./modules/formatting.nix
    # ./modules/plugins/dap.nix

  ];

  programs.nixvim.plugins = {
    lazy.enable = false;
    yazi = {
      enable = true;
      package = pkgs.vimPlugins.yazi-nvim;
    };
    lazygit.enable = true;
    markview = {
      enable = true;
      settings.preview.enable = false;
    };
    trouble.enable = true;
  };

  programs.nixvim.colorschemes.tokyonight = {
    enable = true;
    settings.style = "night";
  };
}
