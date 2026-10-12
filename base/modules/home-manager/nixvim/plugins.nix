{ pkgs, ... }:

let
  superfile-nvim = pkgs.vimUtils.buildVimPlugin {
    name = "superfile.nvim";
    src = pkgs.fetchFromGitHub {
      owner = "anaypurohit0907";
      repo = "Superfile.nvim";
      rev = "b98fccad872b7968050f6757bab88d4ac4c1a5be";
      hash = "sha256-mDoxdk5Sk0rHbuav27KM3kkgciBBsjPUj1FPEHr8XBA=";
    };
  };
in
{
  imports = [
    ./modules/mini.nix
    ./modules/lsp.nix
    ./modules/treesitter.nix
    ./modules/formatting.nix
    ./modules/dap.nix

  ];

  programs.nixvim.extraPlugins = [ superfile-nvim ];

  programs.nixvim.colorschemes.tokyonight = {
    enable = true;
    package = pkgs.vimPlugins.tokyonight-nvim;
    settings = {
      style = "night";
    };
  };

  programs.nixvim.plugins = {
    lazy.enable = false;
    markview = {
      enable = true;
      settings.preview.enable = false;
    };
    trouble.enable = true;
    nvim-tree.enable = true;
    # Git
    lazygit.enable = true;
    neogit.enable = true;
    diffview.enable = true;
  };
}
