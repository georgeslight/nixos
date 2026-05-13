{ lib, pkgs, ... }:
{
  programs.nvf.settings.vim.luaConfigRC.userCommands = ''
    vim.api.nvim_create_user_command('Fmt', function() require('conform').format() end, {})
    vim.cmd('cabbrev fmt Fmt')
  '';

  programs.nvf.settings.vim.luaConfigRC.dapSessionKeys = ''
    local dap = require('dap')

    local function attach()
      vim.keymap.set('n', '1', dap.continue,  { desc = 'DAP continue' })
      vim.keymap.set('n', '2', dap.step_into, { desc = 'DAP step into' })
      vim.keymap.set('n', '3', dap.step_over, { desc = 'DAP step over' })
      vim.keymap.set('n', '4', dap.step_out,  { desc = 'DAP step out' })
      vim.keymap.set('n', '5', dap.step_back,  { desc = 'DAP step back' })
      vim.keymap.set('n', '6', dap.restart, { desc = 'DAP restart' })
      vim.keymap.set('n', '7', dap.terminate, { desc = 'DAP terminate' })
      vim.keymap.set('n', '8', dap.disconnect, { desc = 'DAP disconnect' })
    end

    local function detach()
      for _, k in ipairs({ '1', '2', '3', '4', '5','6', '7', '8' }) do
        pcall(vim.keymap.del, 'n', k)
      end
    end

    dap.listeners.after.event_initialized['session_keymaps']  = attach
    dap.listeners.before.event_terminated['session_keymaps'] = detach
    dap.listeners.before.event_exited['session_keymaps']     = detach
  '';

  programs.nvf.settings.vim.mini.clue = {
    setupOpts = {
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
          mode = [
            "n"
            "x"
          ];
          keys = "g";
        }
        # mini.surround
        {
          mode = [
            "n"
            "x"
          ];
          keys = "m";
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
      clues = [
        {
          mode = "n";
          keys = "<Leader>G";
          desc = "Debugger";
        }
        # mini.surround 
        { mode = "n"; keys = "m"; desc = "+surround/match"; }
        { mode = "n"; keys = "mm"; desc = "Jump to matching bracket"; }
        { mode = "x"; keys = "mm"; desc = "Jump to matching bracket"; }
        { mode = "n"; keys = "ma"; desc = "Surround add"; }
        { mode = "n"; keys = "md"; desc = "Surround delete"; }
        { mode = "n"; keys = "mf"; desc = "Surround find right"; }
        { mode = "n"; keys = "mF"; desc = "Surround find left"; }
        { mode = "n"; keys = "mh"; desc = "Surround highlight"; }
        { mode = "n"; keys = "mr"; desc = "Surround replace"; }
        { mode = "n"; keys = "mn"; desc = "Surround update n_lines"; }
        { mode = "x"; keys = "ma"; desc = "Surround add"; }
      ];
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
      mode = [
        "n"
        "x"
      ];
      desc = "Yank to clipboard";
    }
    # ──────────────────────────
    # ────────── DAP ───────────
    # ──────────────────────────
    {
      key = "<leader>Gb";
      action = "<Cmd>DapToggleBreakpoint<CR>";
      mode = "n";
      desc = "Toggle breakpoint";
    }
    {
      key = "<leader>Gc";
      action = "<Cmd>DapContinue<CR>";
      mode = "n";
      desc = "Continue / start";
    }
    {
      key = "<leader>Go";
      action = "<Cmd>DapStepOver<CR>";
      mode = "n";
      desc = "Step over";
    }
    {
      key = "<leader>Gi";
      action = "<Cmd>DapStepInto<CR>";
      mode = "n";
      desc = "Step into";
    }
    {
      key = "<leader>Gu";
      action = "<Cmd>DapStepOut<CR>";
      mode = "n";
      desc = "Step out";
    }
    {
      key = "<leader>Gt";
      action = "<Cmd>DapTerminate<CR>";
      mode = "n";
      desc = "Terminate";
    }
    {
      key = "<leader>Gr";
      action = "<Cmd>lua require('dap').repl.toggle()<CR>";
      mode = "n";
      desc = "Toggle REPL";
    }
    {
      key = "<leader>GT";
      action = "<Cmd>lua require('dap-go').debug_test()<CR>";
      mode = "n";
      desc = "Debug nearest test (Go)";
    }
    # ──────────────────────────
    # ────────── Goto ──────────
    # ──────────────────────────
    {
      key = "gh";
      action = "0";
      mode = [
        "n"
        "x"
      ];
      desc = "Go to line start";
    }
    {
      key = "gl";
      action = "$";
      mode = [
        "n"
        "x"
      ];
      desc = "Go to line end";
    }
    {
      key = "gs";
      action = "^";
      mode = [
        "n"
        "x"
      ];
      desc = "Go to first non-whitespace";
    }
    {
      key = "ge";
      action = "G";
      mode = [
        "n"
        "x"
      ];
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
    # ────────── match ──────────
    {
      key = "mm";
      action = "%";
      mode = [ "n" "x" ];
      desc = "Jump to matching bracket";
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
