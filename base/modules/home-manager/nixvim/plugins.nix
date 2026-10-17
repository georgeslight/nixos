{ pkgs, ... }:

let
  superfile-nvim = pkgs.vimUtils.buildVimPlugin {
    name = "superfile.nvim";
    src = pkgs.fetchFromGitHub {
      owner = "sonictim";
      repo = "superfile.nvim";
      rev = "c149a5336f40523af98299965ec7969f639e3928";
      hash = "sha256-I3fAw/sCUF3Q2AoZjzfbp03cZ5AWBHfX3Iy8b857Kgg=";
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

  programs.nixvim.extraConfigLua = ''
    require("superfile").setup({
      resume = true,
    })
  '';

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
