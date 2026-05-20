{ lib, pkgs, ... }:

{
  programs.nvf.settings.vim = {
    # Set leader key
    globals.mapleader = " ";

    # Options configuration
    options = {
      # General
      undofile = true; # Enable persistent undo
      swapfile = false; # Disable swap files (optional, for better performance)
      backup = false; # Disable backup files (optional)

      # UI
      number = true; # Show line numbers
      relativenumber = true; # Can be set to true if you prefer
      cursorline = true; # Highlight current line
      scrolloff = 100; # Keep 100 lines above/below cursor
      signcolumn = "yes"; # Always show sign column
      colorcolumn = "+1"; # Show column at textwidth + 1
      wrap = false; # Don't wrap lines visually
      linebreak = true; # Wrap at word boundaries if wrap is enabled
      breakindent = true; # Indent wrapped lines
      list = true; # Show special characters

      # List characters (tabs, trailing spaces, etc.)
      listchars = "extends:…,nbsp:␣,precedes:…,tab:> ";
      fillchars = "eob: ,fold:╌";

      # Folding
      foldmethod = "indent"; # Fold based on indent
      foldlevel = 10; # Start with no folds closed
      foldnestmax = 10; # Maximum fold nesting depth
      foldtext = ""; # Use default fold text

      # Editing
      autoindent = true;
      smartindent = true;
      expandtab = true; # Convert tabs to spaces
      shiftwidth = 2; # Indent width
      softtabstop = 2; # Soft tab width
      tabstop = 2;
      ignorecase = true; # Ignore case in search
      smartcase = true; # Override ignorecase if pattern has uppercase
      incsearch = true; # Show search matches while typing

      # Completion
      completeopt = "menuone,noselect,fuzzy,nosort";
      pumheight = 10; # Limit popup menu height

      # Spelling and keywords
      iskeyword = "@,48-57,_,192-255,-"; # Treat dash as part of word
      spelloptions = "camel"; # Treat camelCase parts separately

      # Windows and splits
      splitbelow = true; # New splits go below
      splitright = true; # New vertical splits go right
      splitkeep = "screen"; # Keep screen position when splitting
      winborder = "single"; # Single border for floating windows

      # Status and display
      showmode = false; # Don't show mode (handled by statusline)
      ruler = false; # Don't show ruler
      shortmess = "CFOSWaco"; # Shorter messages

      # Other
      virtualedit = "block"; # Allow going past end of line in block mode
      switchbuf = "usetab"; # Use already opened buffers
      mouse = ""; # Enable mouse support -> n - normal, v - visual, i - insert, c - command line, h - all modes when editing a help file, a - all modes, r - for hit-enter and more-prompt prompt
    };

    luaConfigPre = ''
      vim.o.mousescroll = 'ver:25,hor:6'
      vim.o.shada = "'100,<50,s10,:1000,/100,@100,h"
      vim.o.formatlistpat = [[^\s*[0-9\-\+\*]\+[\.\)]*\s\+]]
      vim.o.formatoptions = 'rqnl1j'
    '';

    luaConfigPost = ''
      vim.api.nvim_create_autocmd("FileType", {
        pattern = "markdown",
        callback = function()
          vim.opt_local.tabstop = 2
          vim.opt_local.shiftwidth = 2
          vim.opt_local.softtabstop = 2
        end,
      })



      -- Diagnostic configuration (important for LSP)
      local diagnostic_opts = {
        signs = { priority = 9999, severity = { min = 'WARN', max = 'ERROR' } },
        underline = { severity = { min = 'HINT', max = 'ERROR' } },
        virtual_lines = false,
        virtual_text = {
          current_line = true,
          severity = { min = 'ERROR', max = 'ERROR' },
        },
        update_in_insert = false,
      }

      if MiniDeps and MiniDeps.later then
        MiniDeps.later(function() vim.diagnostic.config(diagnostic_opts) end)
      else
        vim.diagnostic.config(diagnostic_opts)
      end
    '';
  };
}
