{ pkgs, ... }:

{
  programs.nvf = {
    enable = true;
    settings = {
      vim.theme = {
        enable = true;
        name = "tokyonight";
        style = "night";
      };

      vim.viAlias = false;
      vim.vimAlias = true;

      vim.options = {
        scrolloff = 5; # helix default: keep context around cursor
        cursorline = true;
        number = true;
        relativenumber = true;
      };

      vim.lsp = {
        enable = true;
        trouble.enable = true;
        lspsaga.enable = true;
        lightbulb.enable = true;
      };

      vim.treesitter = {
        enable = true;
        context.enable = true; # sticky context like helix
      };

      vim.autocomplete.blink-cmp = {
        enable = true;
      };

      vim.formatter.conform-nvim.enable = true;

      vim.languages = {
        nix.enable = true;
        go.enable = true;
      };

      # ── Git ──────────────────────────────────────────────────
      vim.git.gitsigns.enable = true;
      vim.extraPlugins.lazygit-nvim = {
        package = pkgs.vimPlugins.lazygit-nvim;
      };

      # ── File explorer ───────────────────────────────────────
      vim.filetree.neo-tree.enable = true;

      # ── UI polish ───────────────────────────────────────────
      vim.ui = {
        noice.enable = true;
        illuminate.enable = true;
      };
      vim.visuals = {
        indent-blankline.enable = true;
        fidget-nvim.enable = true;
      };
      vim.tabline.nvimBufferline.enable = true;

      # ── Navigation & tools ──────────────────────────────────
      vim.utility.motion.flash-nvim.enable = true;
      vim.utility.diffview-nvim.enable = true;
      vim.notes.todo-comments.enable = true;

      # ── Dashboard, terminal, sessions ───────────────────────
      vim.dashboard.alpha.enable = false;
      vim.terminal.toggleterm.enable = true;

      vim.mini = {
        align.enable = true;
        jump.enable = true;
        statusline.enable = true;
        pairs.enable = true;
        icons.enable = true;
        surround = {
          enable = true;
          # Remap surround to match Helix's match mode: ms/md/mr
          setupOpts = {
            mappings = {
              add = "ms";            # helix: ms (match surround)
              delete = "md";         # helix: md (match delete surround)
              replace = "mr";        # helix: mr (match replace surround)
              find = "";
              find_left = "";
              highlight = "";
              update_n_lines = "";
            };
          };
        };
        bracketed.enable = true;
        pick.enable = true;
        comment.enable = true;
        sessions.enable = true;
      };

      # Popup helper — helix-style space menu
      vim.binds.whichKey = {
        enable = true;
        setupOpts = {
          preset = "helix";
        };
      };

      vim.keymaps = [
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
        {
          key = "<leader>b";
          action = "<cmd>Pick buffers<CR>";
          mode = "n";
          desc = "Buffer picker";
        }
        {
          key = "<leader>j";
          action = "<cmd>Pick jumplist<CR>";
          mode = "n";
          desc = "Jumplist picker";
        }
        {
          key = "<leader>'";
          action = "<cmd>Pick oldfiles<CR>";
          mode = "n";
          desc = "Last opened picker";
        }
        {
          key = "<leader>d";
          action = "<cmd>Pick diagnostic scope='current'<CR>";
          mode = "n";
          desc = "Diagnostics (buffer)";
        }
        {
          key = "<leader>D";
          action = "<cmd>Pick diagnostic scope='all'<CR>";
          mode = "n";
          desc = "Diagnostics (workspace)";
        }
        {
          key = "<leader>s";
          action = "<cmd>Pick lsp scope='document_symbol'<CR>";
          mode = "n";
          desc = "Document symbols";
        }
        {
          key = "<leader>S";
          action = "<cmd>Pick lsp scope='workspace_symbol'<CR>";
          mode = "n";
          desc = "Workspace symbols";
        }

        # LSP actions (Helix space mode)
        {
          key = "<leader>k";
          action = "<cmd>lua vim.lsp.buf.hover()<CR>";
          mode = "n";
          desc = "Show docs (hover)";
        }
        {
          key = "<leader>r";
          action = "<cmd>lua vim.lsp.buf.rename()<CR>";
          mode = "n";
          desc = "Rename symbol";
        }
        {
          key = "<leader>a";
          action = "<cmd>lua vim.lsp.buf.code_action()<CR>";
          mode = "n";
          desc = "Code action";
        }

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
        {
          key = "gy";
          action = "<cmd>lua vim.lsp.buf.type_definition()<CR>";
          mode = "n";
          desc = "Goto type definition";
        }
        {
          key = "gD";
          action = "<cmd>lua vim.lsp.buf.declaration()<CR>";
          mode = "n";
          desc = "Goto declaration";
        }

        # ── Match mode (Helix: m prefix) ───────────────────────
        # mm → match bracket (like Helix mm)
        {
          key = "mm";
          action = "%";
          mode = "n";
          desc = "Goto matching bracket";
        }

        # ── File explorer ──────────────────────────────────────
        {
          key = "<leader>e";
          action = "<cmd>Neotree toggle<CR>";
          mode = "n";
          desc = "File explorer";
        }

        # ── Trouble (diagnostics list) ────────────────────────
        {
          key = "<leader>x";
          action = "<cmd>Trouble diagnostics toggle<CR>";
          mode = "n";
          desc = "Trouble diagnostics";
        }
        {
          key = "<leader>X";
          action = "<cmd>Trouble diagnostics toggle filter.buf=0<CR>";
          mode = "n";
          desc = "Trouble diagnostics (buffer)";
        }
        {
          key = "<leader>t";
          action = "<cmd>TodoTrouble<CR>";
          mode = "n";
          desc = "TODOs (Trouble)";
        }

        # ── Terminal ───────────────────────────────────────────
        {
          key = "<C-\\>";
          action = "<cmd>ToggleTerm<CR>";
          mode = "n";
          desc = "Toggle terminal";
        }

        # ── Git ────────────────────────────────────────────────
        {
          key = "<leader>gg";
          action = "<cmd>LazyGit<CR>";
          mode = "n";
          desc = "Lazygit";
        }
        {
          key = "<leader>gd";
          action = "<cmd>DiffviewOpen<CR>";
          mode = "n";
          desc = "Diff view";
        }

        # ── Diagnostics navigation (Helix: ]d / [d) ───────────
        {
          key = "]d";
          action = "<cmd>lua vim.diagnostic.goto_next()<CR>";
          mode = "n";
          desc = "Next diagnostic";
        }
        {
          key = "[d";
          action = "<cmd>lua vim.diagnostic.goto_prev()<CR>";
          mode = "n";
          desc = "Previous diagnostic";
        }

        # ── Window management (Helix: Ctrl-w) ──────────────────
        {
          key = "<C-w>v";
          action = "<cmd>vsplit<CR>";
          mode = "n";
          desc = "Vertical split";
        }
        {
          key = "<C-w>s";
          action = "<cmd>split<CR>";
          mode = "n";
          desc = "Horizontal split";
        }
      ];
    };
  };
}
