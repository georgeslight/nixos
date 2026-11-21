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
    gitsigns = {
      enable = true;
      settings = {
        current_line_blame = true;
        current_line_blame_opts = {
          virt_text = true;
          virt_text_pos = "eol";
          delay = 300;
          ignore_whitespace = true;
        };
        current_line_blame_formatter.__raw = ''
          function(_, blame_info)
            local branch = vim.b.gitsigns_status_dict and vim.b.gitsigns_status_dict.head or ""
            local date = os.date("%Y-%m-%d", blame_info.author_time)
            return {
              {
                string.format(" %s • %s • %s • %s ", branch, blame_info.author, date, blame_info.summary),
                "GitSignsCurrentLineBlame",
              },
            }
          end
        '';
      };
    };
  };
}
