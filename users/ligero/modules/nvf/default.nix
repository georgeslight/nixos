{
  lib,
  pkgs,
  pkgs-unstable,
  ...
}:

{

  imports = [
    ./keymaps.nix
    ./options.nix
  ];

  programs.nvf = {
    enable = true;
    settings.vim = {
      theme = {
        enable = true;
        name = "tokyonight";
        style = "night";
      };

      treesitter = {
        enable = true;
        context.enable = true;
        highlight.enable = true;
        indent.enable = true;
      };

      lsp = {
        enable = true;
        trouble.enable = true;
        lspsaga.enable = false;
        lightbulb.enable = false;
        mappings.format = "<Nop>";
      };

      languages = {
        nix = {
          enable = true;
          format = {
            enable = true;
            type = [ "nixfmt" ];
          };
          lsp = {
            enable = true;
            servers = [ "nil" ];
          };
          treesitter = {
            enable = true;
            package = pkgs.vimPlugins.nvim-treesitter.grammarPlugins.nix;
          };
        };
        go = {
          enable = true;
          format = {
            enable = true;
            type = [ "gofmt" ];
          };
          dap = {
            enable = true;
            debugger = "delve";
            package = pkgs-unstable.delve;
          };
        };
        java = {
          enable = true;
          lsp = {
            enable = true;
            servers = [ "jdt-language-server" ];
          };
          treesitter = {
            enable = true;
            package = pkgs.vimPlugins.nvim-treesitter.grammarPlugins.java;
          };
          extensions.gradle-nvim = {
            enable = true;
          };
        };
        markdown = {
          enable = true;
          format = {
            enable = true;
            type = [ "deno_fmt" ];
          };
          lsp = {
            enable = true;
            servers = [ "marksman" ];
          };
          treesitter = {
            enable = true;
            mdPackage = pkgs.vimPlugins.nvim-treesitter.grammarPlugins.markdown;
          };
        };
      };

      # Debuger
      debugger.nvim-dap = {
        enable = true;
        ui = {
          enable = true;
          autoStart = true; # Automatically Opens and Closes DAP-UI upon starting/closing a debugging session
          setupOpts = { };
        };
      };

      # ────────── LazyGit ──────────
      extraPlugins.lazygit-nvim.package = pkgs.vimPlugins.lazygit-nvim;

      # ────────── Yazi ──────────
      utility.yazi-nvim.enable = true;

      mini = {
        # Text editing
        ai.enable = true;
        align.enable = true;
        comment.enable = true;
        completion.enable = true;
        # keymap.enable = true;
        move.enable = true;
        operators.enable = false;
        pairs.enable = true;
        snippets.enable = true;
        splitjoin.enable = false;
        surround = {
          enable = true;
          setupOpts = {
            mappings = {
              add = "ma";
              delete = "md";
              find = "mf";
              find_left = "mF";
              highlight = "mh";
              replace = "mr";
              update_n_lines = "mn";
              suffix_last = "l";
              suffix_next = "n";
            };
          };
        };
        # General workflow
        basics.enable = true;
        bracketed.enable = true;
        bufremove.enable = true;
        clue.enable = true;
        # cmdline.enable = false;
        # deps.enable = false;
        diff.enable = false;
        extra.enable = true;
        files.enable = false;
        git.enable = false;
        jump.enable = true;
        jump2d = {
          enable = true;
          setupOpts = {
            view.n_steps_ahead = 1;
            mappings.start_jumping = "";
          };
        };
        misc.enable = false;
        pick.enable = true;
        sessions.enable = false;
        visits.enable = false;
        # Appearance
        animate.enable = true;
        # base16.enable = false;
        colors.enable = true;
        cursorword.enable = false;
        hipatterns.enable = true;
        hues.enable = false;
        icons.enable = true;
        indentscope.enable = true;
        # map.enable = false;
        notify.enable = true;
        starter.enable = false;
        statusline.enable = true;
        tabline.enable = true;
        trailspace.enable = false;
        # Other
        doc.enable = false;
        fuzzy.enable = false;
        test.enable = false;
      };

      # Highlight color for jump2d (gw)
      highlight."MiniJump2dSpotAhead".link = "MiniJump2dSpot";
      highlight."MiniJump2dSpotUnique".link = "MiniJump2dSpot";
    };
  };
}
