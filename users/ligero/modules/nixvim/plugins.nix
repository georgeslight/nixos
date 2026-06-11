{ pkgs, ... }:

{
  imports = [
    ./modules/plugins/mini.nix
    ./modules/plugins/lsp.nix
    ./modules/plugins/java.nix
    ./modules/plugins/treesitter.nix
    ./modules/plugins/formatting.nix
    # ./modules/plugins/dap.nix
    # ./modules/plugins/multicursors.nix
    # ./modules/plugins/neotree.nix
    # ./modules/plugins/telescope.nix

  ];

  programs.nixvim.plugins = {
    lazy.enable = false;
    yazi = {
      enable = true;
      package = pkgs.vimPlugins.yazi-nvim;
    };
    lazygit.enable = true;
    # markview = {
    #   enable = true;
    #   settings.preview.enable = false;
    # };
  };

  programs.nixvim.colorschemes.tokyonight = {
    enable = true;
    settings.style = "night";
  };
}
