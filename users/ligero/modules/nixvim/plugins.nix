{ pkgs, ... }:

{
  imports = [
    ./modules/plugins/mini.nix
    ./modules/plugins/lsp.nix
    ./modules/plugins/treesitter.nix
    ./modules/plugins/formatting.nix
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
