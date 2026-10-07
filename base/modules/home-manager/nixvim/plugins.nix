{ pkgs, ... }:

{
  imports = [
    ./modules/mini.nix
    ./modules/lsp.nix
    ./modules/treesitter.nix
    ./modules/formatting.nix
    ./modules/dap.nix

  ];

  programs.nixvim.colorschemes.tokyonight = {
    enable = true;
    package = pkgs.vimPlugins.tokyonight-nvim;
    settings = {
      style = "night";
    };
  };

  programs.nixvim.plugins = {
    lazy.enable = false;
    yazi = {
      enable = true;
      package = pkgs.vimPlugins.yazi-nvim;
    };
    markview = {
      enable = true;
      settings.preview.enable = false;
    };
    trouble.enable = true;
    # Git
    lazygit.enable = true;
    neogit.enable = true;
    diffview.enable = true;
  };
}
