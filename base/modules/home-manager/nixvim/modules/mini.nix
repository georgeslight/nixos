{ ... }:
{
  programs.nixvim.plugins.mini = {
    enable = true;
    mockDevIcons = true; # Whether to tell mini.icons to emulate nvim-web-devicons for plugins that don’t natively support it.
    modules = {
      # Text editing
      ai = {
        n_lines = 500;
        custom_textobjects = {
          f.__raw = "require('mini.ai').gen_spec.treesitter({ a = '@function.outer', i = '@function.inner' })";
          a.__raw = "require('mini.ai').gen_spec.treesitter({ a = '@parameter.outer', i = '@parameter.inner' })";
        };
      };
      align = { };
      comment = { };
      move = { };
      pairs = { };
      snippets = {
        snippets = [
          {
            prefix = "err";
            body = "if err != nil {\n\treturn err\n}";
            desc = "Error check and return";
          }
          {
            prefix = "errf";
            body = "if err != nil {\n\treturn fmt.Errorf(\"\${1:context}: %w\", err)\n}";
            desc = "Error check with formatted wrap";
          }
          {
            prefix = "errcheck";
            body = "if err != nil {\n\treturn nil, err\n}";
            desc = "Error check for functions with return values";
          }
        ];
      };
      surround = {
      };
      # Workflow
      basics = {
        options = {
          basic = true;
          extra_ui = false;
          win_borders = "default";
        };
        mappings.basic = true;
        mappings.option_toggle_prefix = "\\";
        autocommands.basic = true;
      };
      bracketed = {
        file.suffix = ""; # disabled — ]f/[f reserved for function navigation
      };
      # bufremove = { };
      jump = { };
      jump2d = {
        view.n_steps_ahead = 1;
        mappings.start_jumping = "";
      };
      completion = {
        lsp_completion = {
          # mini.snippets session_is_valid doesn't check column bounds; when
          # completion modifies the buffer mid-session end_col goes OOB →
          # nvim_buf_get_text crashes. Route LSP snippets through vim.snippet
          # instead. Manual snippets (err/errf/errcheck via <Tab>) are unaffected.
          snippet_insert.__raw = "function(s) vim.snippet.expand(s) end";
        };
      };
      extra = { };
      pick = {
        mappings = {
          scroll_down = "<C-j>";
          scroll_up = "<C-k>";
        };
      };
      clue = {
        window.delay = 0;
        triggers = [
          {
            mode = [
              "n"
              "x"
            ];
            keys = "<Leader>";
          }
          {
            mode = "n";
            keys = "s";
          }
          {
            mode = "n";
            keys = "<C-w>";
          }
          {
            mode = "n";
            keys = "g";
          }
          {
            mode = "n";
            keys = "[";
          }
          {
            mode = "n";
            keys = "]";
          }
        ];
        clues = [
          {
            mode = "n";
            keys = "<C-w>w";
            desc = "Goto next window";
          }
          {
            mode = "n";
            keys = "<C-w>s";
            desc = "Horizontal bottom split";
          }
          {
            mode = "n";
            keys = "<C-w>v";
            desc = "Vertical right split";
          }
          {
            mode = "n";
            keys = "<C-w>q";
            desc = "Close window";
          }
          {
            mode = "n";
            keys = "<C-w>o";
            desc = "Close windows except curretn";
          }
          {
            mode = "n";
            keys = "<C-w>h";
            desc = "Jump to left split";
          }
          {
            mode = "n";
            keys = "<C-w>j";
            desc = "Jump to split below";
          }
          {
            mode = "n";
            keys = "<C-w>k";
            desc = "Jump to split above";
          }
          {
            mode = "n";
            keys = "<C-w>l";
            desc = "Jump to right split";
          }
          {
            mode = "n";
            keys = "<C-w>L";
            desc = "Swap with right split";
          }
          {
            mode = "n";
            keys = "<C-w>K";
            desc = "Swap with split above";
          }
          {
            mode = "n";
            keys = "<C-w>H";
            desc = "Swap with left split";
          }
          {
            mode = "n";
            keys = "<C-w>J";
            desc = "Swap with split below";
          }
          {
            mode = "n";
            keys = "<C-w>n";
            desc = "New split scratch buffer";
          }
          {
            mode = "n";
            keys = "<C-w>c";
            desc = "Close the current buffer";
          }
          {
            mode = "n";
            keys = "<C-w>d";
            desc = "Toggle diff overlay";
          }
        ];
      };
      diff = { };
      files = { };
      # Appearance
      # animate = { };
      # base16 colorscheme handled by Stylix (stylix.targets.nixvim.plugin =
      # "base16-nvim"), not via mini.base16 — richer tree-sitter coverage.
      colors = { };
      hipatterns = { };
      icons = { };
      indentscope = { };
      notify = { };
      statusline = { };
      tabline = { };
    };
  };

  programs.nixvim.extraConfigLua = ''
    local function fix_jump2d_hl()
      vim.api.nvim_set_hl(0, "MiniJump2dSpotAhead",  { link = "MiniJump2dSpot" })
      vim.api.nvim_set_hl(0, "MiniJump2dSpotUnique", { link = "MiniJump2dSpot" })
    end
    fix_jump2d_hl()
    vim.api.nvim_create_autocmd("ColorScheme", { callback = fix_jump2d_hl })
  '';
}
