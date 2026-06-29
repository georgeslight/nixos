{ pkgs-unstable, ... }:
{
  programs.nixvim.plugins = {
    dap.enable = true;
    dap-ui.enable = true;
    dap-go = {
      enable = true;
      settings.delve.path = "${pkgs-unstable.delve}/bin/dlv";
    };
  };

  programs.nixvim.extraConfigLua = ''
    local dap = require('dap')

    local function attach()
      vim.keymap.set('n', 'c', dap.continue,   { desc = 'DAP continue' })
      vim.keymap.set('n', 'i', dap.step_into,  { desc = 'DAP step into' })
      vim.keymap.set('n', 'o', dap.step_over,  { desc = 'DAP step over' })
      vim.keymap.set('n', 'u', dap.step_out,   { desc = 'DAP step out' })
      vim.keymap.set('n', 'b', dap.step_back,  { desc = 'DAP step back' })
      vim.keymap.set('n', 'r', dap.restart,    { desc = 'DAP restart' })
      vim.keymap.set('n', 't', dap.terminate,  { desc = 'DAP terminate' })
      vim.keymap.set('n', 'd', dap.disconnect, { desc = 'DAP disconnect' })
    end

    -- local function detach()
    --   for _, k in ipairs({ '1', '2', '3', '4', '5', '6', '7', '8' }) do
    --     pcall(vim.keymap.del, 'n', k)
    --   end
    -- end

    local dapui = require('dapui')
    dap.listeners.after.event_initialized['dapui_open']       = function() dapui.open() end
    dap.listeners.before.event_terminated['dapui_close']      = function() dapui.close() end
    dap.listeners.before.event_exited['dapui_close']          = function() dapui.close() end

    dap.listeners.after.event_initialized['session_keymaps']  = attach
    dap.listeners.before.event_terminated['session_keymaps'] = detach
    dap.listeners.before.event_exited['session_keymaps']     = detach

  '';
}
