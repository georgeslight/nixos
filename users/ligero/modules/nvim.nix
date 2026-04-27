{ lib, pkgs, ... }:

{
  programs.nvf = {
    enable = true;
    settings.vim = {
      theme = {
        enable = true;
        name = "tokyonight";
        style = "night";
      };
      globals.mapleader = " ";

      viAlias = false;
      vimAlias = false;

      options = {
        expandtab = true; # use spaces instead of tabs
        tabstop = 2; # number of spaces a tab character counts for
        softtabstop = 2; # number of spaces inserted when pressing the Tab key
        shiftwidth = 2; # number of spaces used for each step of (auto)indent
        scrolloff = 35; # helix default: keep context around cursor
        cursorline = true;
        number = true;
        relativenumber = true;
      };

      treesitter = {
        enable = true;
        context.enable = true; # sticky context like helix
        highlight.enable = true;
        indent.enable = true;
      };

      lsp = {
        enable = true;
        # trouble.enable = true;
        # lspsaga.enable = true;
        # lightbulb.enable = true;
      };

      # autocomplete.blink-cmp = {
      # enable = true;
      # };

      # formatter.conform-nvim.enable = true;

      languages = {
        nix.enable = true;
        go.enable = true;
        java.enable = true;
      };

      # ── Git ──────────────────────────────────────────────────
      git.gitsigns.enable = true;
      extraPlugins.lazygit-nvim = {
        package = pkgs.vimPlugins.lazygit-nvim;
      };

      # ── File explorer ───────────────────────────────────────
      # filetree.neo-tree.enable = true;
      utility.yazi-nvim.enable = true;

      # ── UI polish ───────────────────────────────────────────
      # ui = {
      # noice.enable = true;
      # illuminate.enable = true;
      # };
      # visuals = {
      # indent-blankline.enable = true;
      # fidget-nvim.enable = true;
      # };
      # tabline.nvimBufferline.enable = true;

      # ── Navigation & tools ──────────────────────────────────
      # utility.motion.flash-nvim.enable = true;
      # utility.diffview-nvim.enable = true;
      # notes.todo-comments.enable = true;

      # ── Dashboard, terminal, sessions ───────────────────────
      # dashboard.alpha.enable = false;
      # terminal.toggleterm.enable = true;

      mini = {
        # Text editing
        ai.enable = false;
        align.enable = true;
        comment.enable = true;
        keymap.enable = true;
        move.enable = true;
        operators.enable = false;
        pairs.enable = true;
        snippets.enable = true;
        splitjoin.enable = false;
        surround.enable = false;
        # General workflow
        basics.enable = false;
        bracketed.enable = false;
        bufremove.enable = false;
        clue.enable = false;
        cmdline.enable = false;
        deps.enable = false;
        diff.enable = false;
        extra.enable = false;
        files.enable = false;
        git.enable = false;
        jump.enable = false;
        jump2d.enable = false;
        misc.enable = false;
        pick.enable = true;
        sessions.enable = false;
        visits.enable = false;
        # Appearance
        animate.enable = true;
        base16.enable = false;
        colors.enable = true;
        cursorword.enable = false;
        hipatterns.enable = true;
        hues.enable = false;
        icons.enable = true;
        indentscope.enable = false;
        map.enable = false;
        notify.enable = true;
        starter.enable = false;
        statusline.enable = false;
        tabline.enable = true;
        trailspace.enable = false;
        # Other
        doc.enable = false;
        fuzzy.enable = false;
        test.enable = false;
      };

      # Popup helper — helix-style space menu
      binds.whichKey = {
        enable = true;
        setupOpts = {
          preset = "helix";
          timeout = 0;
        };
      };

      keymaps = [
        # ── General ──────────────────────────────────────
        {
          key = "jk";
          action = "<Esc>";
          mode = "i";
          desc = "Esc";
        }
        {
          key = "<C-c>";
          action = "gc";
          mode = "n";
          desc = "Comment line";
        }
        # ── Space menu (Helix: space mode) ──────────────────────
        # Pickers
        {
          key = "<leader>f";
          action = "<cmd>Pick files<CR>";
          mode = "n";
          desc = "File picker";
        }
        {
          key = "<leader>/";
          action = "<cmd>Pick grep_live<CR>";
          mode = "n";
          desc = "Global search";
        }
        # ── File explorer ──────────────────────────────────────
        {
          key = "<C-y>";
          action = "<cmd>Yazi<CR>";
          mode = "n";
          desc = "Yazi";
        }
        # ── Git ────────────────────────────────────────────────
        {
          key = "<leader>gg";
          action = "<cmd>LazyGit<CR>";
          mode = "n";
          desc = "Lazygit";
        }
        {
          key = "<leader>gb";
          action = "<cmd>Git blame<CR>";
          mode = "n";
          desc = "Git blame";
        }
        #   {
        #     key = "<leader>b";
        #     action = "<cmd>Pick buffers<CR>";
        #     mode = "n";
        #     desc = "Buffer picker";
        #   }
        #   {
        #     key = "<leader>j";
        #     action = "<cmd>Pick jumplist<CR>";
        #     mode = "n";
        #     desc = "Jumplist picker";
        #   }
        #   {
        #     key = "<leader>'";
        #     action = "<cmd>Pick oldfiles<CR>";
        #     mode = "n";
        #     desc = "Last opened picker";
        #   }
        #   {
        #     key = "<leader>d";
        #     action = "<cmd>Pick diagnostic scope='current'<CR>";
        #     mode = "n";
        #     desc = "Diagnostics (buffer)";
        #   }
        #   {
        #     key = "<leader>D";
        #     action = "<cmd>Pick diagnostic scope='all'<CR>";
        #     mode = "n";
        #     desc = "Diagnostics (workspace)";
        #   }
        #   {
        #     key = "<leader>s";
        #     action = "<cmd>Pick lsp scope='document_symbol'<CR>";
        #     mode = "n";
        #     desc = "Document symbols";
        #   }
        #   {
        #     key = "<leader>S";
        #     action = "<cmd>Pick lsp scope='workspace_symbol'<CR>";
        #     mode = "n";
        #     desc = "Workspace symbols";
        #   }

        #   # LSP actions (Helix space mode)
        #   {
        #     key = "<leader>k";
        #     action = "<cmd>lua vim.lsp.buf.hover()<CR>";
        #     mode = "n";
        #     desc = "Show docs (hover)";
        #   }
        #   {
        #     key = "<leader>r";
        #     action = "<cmd>lua vim.lsp.buf.rename()<CR>";
        #     mode = "n";
        #     desc = "Rename symbol";
        #   }
        #   {
        #     key = "<leader>a";
        #     action = "<cmd>lua vim.lsp.buf.code_action()<CR>";
        #     mode = "n";
        #     desc = "Code action";
        #   }

        # ── Goto mode (Helix: g prefix) ────────────────────────
        {
          key = "gd";
          action = "<cmd>lua vim.lsp.buf.definition()<CR>";
          mode = "n";
          desc = "Goto definition";
        }
        {
          key = "gr";
          action = "<cmd>lua vim.lsp.buf.references()<CR>";
          mode = "n";
          desc = "Goto references";
        }
        {
          key = "gi";
          action = "<cmd>lua vim.lsp.buf.implementation()<CR>";
          mode = "n";
          desc = "Goto implementation";
        }
        # {
        #   key = "gy";
        #   action = "<cmd>lua vim.lsp.buf.type_definition()<CR>";
        #   mode = "n";
        #   desc = "Goto type definition";
        # }
        # {
        #   key = "gD";
        #   action = "<cmd>lua vim.lsp.buf.declaration()<CR>";
        #   mode = "n";
        #   desc = "Goto declaration";
        # }
        {
          key = "gl";
          action = "$";
          mode = "n";
          desc = "Go to end of line";
        }
        {
          key = "gh";
          action = "0";
          mode = "n";
          desc = "Go to beginning of line";
        }
        {
          key = "gs";
          action = "^";
          mode = "n";
          desc = "Go to first char of line";
        }
        {
          key = "gg";
          action = "gg";
          mode = "n";
          desc = "Go to beginning of file";
        }
        {
          key = "ge";
          action = "G";
          mode = "n";
          desc = "Go to end of file";
        }

        #   # ── Match mode (Helix: m prefix) ───────────────────────
        #   # mm → match bracket (like Helix mm)
        #   {
        #     key = "mm";
        #     action = "%";
        #     mode = "n";
        #     desc = "Goto matching bracket";
        #   }

        #   # ── Trouble (diagnostics list) ────────────────────────
        #   {
        #     key = "<leader>x";
        #     action = "<cmd>Trouble diagnostics toggle<CR>";
        #     mode = "n";
        #     desc = "Trouble diagnostics";
        #   }
        #   {
        #     key = "<leader>X";
        #     action = "<cmd>Trouble diagnostics toggle filter.buf=0<CR>";
        #     mode = "n";
        #     desc = "Trouble diagnostics (buffer)";
        #   }
        #   {
        #     key = "<leader>t";
        #     action = "<cmd>TodoTrouble<CR>";
        #     mode = "n";
        #     desc = "TODOs (Trouble)";
        #   }

        #   # ── Terminal ───────────────────────────────────────────
        #   {
        #     key = "<C-\\>";
        #     action = "<cmd>ToggleTerm<CR>";
        #     mode = "n";
        #     desc = "Toggle terminal";
        #   }

        #   # ── Diagnostics navigation (Helix: ]d / [d) ───────────
        #   {
        #     key = "]d";
        #     action = "<cmd>lua vim.diagnostic.goto_next()<CR>";
        #     mode = "n";
        #     desc = "Next diagnostic";
        #   }
        #   {
        #     key = "[d";
        #     action = "<cmd>lua vim.diagnostic.goto_prev()<CR>";
        #     mode = "n";
        #     desc = "Previous diagnostic";
        #   }

        #   # ── Window management (Helix: Ctrl-w) ──────────────────
        #   {
        #     key = "<C-w>v";
        #     action = "<cmd>vsplit<CR>";
        #     mode = "n";
        #     desc = "Vertical split";
        #   }
        #   {
        #     key = "<C-w>s";
        #     action = "<cmd>split<CR>";
        #     mode = "n";
        #     desc = "Horizontal split";
        #   }
      ];
    };
  };
}
