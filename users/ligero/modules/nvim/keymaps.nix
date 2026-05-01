{ lib, pkgs, ... }:
{
  programs.nvf.settings.vim.luaConfigRC.userCommands = ''
    vim.api.nvim_create_user_command('Fmt', function() require('conform').format() end, {})
    vim.cmd('cabbrev fmt Fmt')
  '';

  programs.nvf.settings.vim.mini.clue = {
    setupOpts = {
      window.delay = 0;
      triggers = [
        {
          mode = [ "n" "x" ];
          keys = "<Leader>";
        }
        {
          mode = [ "n" "x" ];
          keys = "g";
        }
        # mini.surround
        {
          mode = [ "n" "x" ];
          keys = "s";
        }
        # mini.bracketed
        {
          mode = "n";
          keys = "[";
        }
        {
          mode = "n";
          keys = "]";
        }
        # mini.basics toggles
        {
          mode = "n";
          keys = "\\";
        }
        # Built-ins
        {
          mode = "n";
          keys = "\"";
        }
        {
          mode = "n";
          keys = "<C-w>";
        }
      ];
      # clues = [
      # ];
    };
  };

  programs.nvf.settings.vim.keymaps = [
    # ─────────────────────────
    # ───────── Space ─────────
    # ─────────────────────────
    {
      key = "<leader>f";
      action = "<Cmd>Pick files<CR>";
      mode = "n";
      desc = "Files picker";
    }
    {
      key = "<leader>/";
      action = "<Cmd>Pick grep_live<CR>";
      mode = "n";
      desc = "Global search in workspace folder";
    }
    {
      key = "<leader>b";
      action = "<Cmd>Pick buffers<CR>";
      mode = "n";
      desc = "Buffer picker";
    }
    {
      key = "<leader>D";
      action = "<Cmd>lua MiniExtra.pickers.diagnostic({ scope = 'all' })<CR>";
      mode = "n";
      desc = "Workspace diagnostic picker";
    }
    {
      key = "<leader>d";
      action = "<Cmd>lua MiniExtra.pickers.diagnostic({ scope = 'current' })<CR>";
      mode = "n";
      desc = "Diagnostic picker";
    }
    {
      key = "<leader>j";
      action = "<Cmd>Pick list scope='jump'<CR>";
      mode = "n";
      desc = "Jumplist picker";
    }
    {
      key = "<leader>y";
      action = "\"+y";
      mode = "n";
      desc = "Yank to clipboard";
    }
    # ──────────────────────────
    # ────────── Goto ──────────
    # ──────────────────────────
    {
      key = "gh";
      action = "0";
      mode = [ "n" "x" ];
      desc = "Go to line start";
    }
    {
      key = "gl";
      action = "$";
      mode = [ "n" "x" ];
      desc = "Go to line end";
    }
    {
      key = "gs";
      action = "^";
      mode = [ "n" "x" ];
      desc = "Go to first non-whitespace";
    }
    {
      key = "ge";
      action = "G";
      mode = [ "n" "x" ];
      desc = "Go to last line";
    }
    {
      key = "gd";
      action = "<Cmd>lua MiniExtra.pickers.lsp({ scope = 'definition' })<CR>";
      mode = "n";
      desc = "Go to definition";
    }
    {
      key = "gi";
      action = "<Cmd>lua MiniExtra.pickers.lsp({ scope = 'implementation' })<CR>";
      mode = "n";
      desc = "Go to implementation";
    }
    {
      key = "gr";
      action = "<Cmd>lua MiniExtra.pickers.lsp({ scope = 'references' })<CR>";
      mode = "n";
      desc = "Go to references";
    }
    # ────────── jump2d ──────────
    {
      key = "gw";
      action = "<Cmd>lua MiniJump2d.start(MiniJump2d.builtin_opts.word_start)<CR>";
      mode = "n";
      desc = "Jump to word";
    }
    # ─────────────────────────────
    # ────────── General ──────────
    # ─────────────────────────────
    # ────────── esc ──────────
    {
      key = "jk";
      action = "<esc>";
      mode = "i";
      desc = "esc";
    }
    # ────────── yazi ──────────
    {
      key = "<c-y>";
      action = "<cmd>Yazi<cr>";
      mode = "n";
      desc = "yazi";
    }
    # ────────── lazygit ──────────
    {
      key = "<c-g>";
      action = "<cmd>LazyGit<cr>";
      mode = "n";
      desc = "lazygit";
    }
  ];
}
