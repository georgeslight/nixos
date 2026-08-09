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

    local dap_keys = {
      { 'c', dap.continue,   'DAP continue' },
      { 'i', dap.step_into,  'DAP step into' },
      { 'o', dap.step_over,  'DAP step over' },
      { 'u', dap.step_out,   'DAP step out' },
      { 'b', dap.step_back,  'DAP step back' },
      { 'r', dap.restart,    'DAP restart' },
      { 't', dap.terminate,  'DAP terminate' },
      { 'd', dap.disconnect, 'DAP disconnect' },
    }

    local session_active = false

    local function set_buf_maps(bufnr)
      for _, entry in ipairs(dap_keys) do
        vim.keymap.set('n', entry[1], entry[2], { buffer = bufnr, desc = entry[3] })
      end
    end

    local function del_buf_maps(bufnr)
      for _, entry in ipairs(dap_keys) do
        pcall(vim.keymap.del, 'n', entry[1], { buffer = bufnr })
      end
    end

    local function attach()
      session_active = true
      set_buf_maps(0)
    end

    local function detach()
      session_active = false
      for _, bufnr in ipairs(vim.api.nvim_list_bufs()) do
        del_buf_maps(bufnr)
      end
    end

    -- make DAP keys available in every buffer (any file, dapui windows, ...)
    -- while a debug session is running, and nothing leaks after it ends
    vim.api.nvim_create_autocmd('BufEnter', {
      callback = function()
        if session_active then set_buf_maps(0) end
      end,
    })

    local dapui = require('dapui')
    dap.listeners.after.event_initialized['dapui_open']       = function() dapui.open() end
    dap.listeners.before.event_terminated['dapui_close']      = function() dapui.close() end
    dap.listeners.before.event_exited['dapui_close']          = function() dapui.close() end

    dap.listeners.after.event_initialized['session_keymaps']  = attach
    dap.listeners.before.event_terminated['session_keymaps'] = detach
    dap.listeners.before.event_exited['session_keymaps']     = detach

  '';
}
