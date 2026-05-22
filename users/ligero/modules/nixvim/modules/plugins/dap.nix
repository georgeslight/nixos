{ pkgs, pkgs-unstable, ... }:
{
  programs.nixvim.plugins = {
    dap.enable = true;
    dap-ui.enable = true;
    dap-go = {
      enable = true;
      delve.package = pkgs-unstable.delve;
    };
  };

  programs.nixvim.extraConfigLua = ''
    local dap = require('dap')

    local function attach()
      vim.keymap.set('n', '1', dap.continue,   { desc = 'DAP continue' })
      vim.keymap.set('n', '2', dap.step_into,  { desc = 'DAP step into' })
      vim.keymap.set('n', '3', dap.step_over,  { desc = 'DAP step over' })
      vim.keymap.set('n', '4', dap.step_out,   { desc = 'DAP step out' })
      vim.keymap.set('n', '5', dap.step_back,  { desc = 'DAP step back' })
      vim.keymap.set('n', '6', dap.restart,    { desc = 'DAP restart' })
      vim.keymap.set('n', '7', dap.terminate,  { desc = 'DAP terminate' })
      vim.keymap.set('n', '8', dap.disconnect, { desc = 'DAP disconnect' })
    end

    local function detach()
      for _, k in ipairs({ '1', '2', '3', '4', '5', '6', '7', '8' }) do
        pcall(vim.keymap.del, 'n', k)
      end
    end

    local dapui = require('dapui')
    dap.listeners.after.event_initialized['dapui_open']       = function() dapui.open() end
    dap.listeners.before.event_terminated['dapui_close']      = function() dapui.close() end
    dap.listeners.before.event_exited['dapui_close']          = function() dapui.close() end

    dap.listeners.after.event_initialized['session_keymaps']  = attach
    dap.listeners.before.event_terminated['session_keymaps'] = detach
    dap.listeners.before.event_exited['session_keymaps']     = detach

    -- Java DAP: delegate to jdtls
    dap.configurations.java = {
      {
        type = 'java',
        request = 'attach',
        name = 'Debug (attach)',
        hostName = '127.0.0.1',
        port = 5005,
      },
    }
  '';
}
