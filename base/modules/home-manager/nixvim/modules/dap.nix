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

    local function quickshell_root(bufnr)
      local name = vim.api.nvim_buf_get_name(bufnr)
      local dir = vim.fs.normalize(vim.fn.fnamemodify(name ~= "" and name or vim.fn.getcwd(), ':p'))
      if vim.fn.isdirectory(dir) == 0 then
        dir = vim.fn.fnamemodify(dir, ':h')
      end

      while dir and dir ~= "" and dir ~= '/' do
        if vim.fn.filereadable(dir .. '/core/go.mod') == 1
          and vim.fn.filereadable(dir .. '/quickshell/shell.qml') == 1 then
          return dir
        end
        local parent = vim.fn.fnamemodify(dir, ':h')
        if parent == dir then
          break
        end
        dir = parent
      end
    end

    local function quickshell_mains(root)
      local core = root .. '/core'
      local makefile = io.open(core .. '/Makefile', 'r')
      if makefile then
        local source
        for line in makefile:lines() do
          source = line:match('^%s*SOURCE_DIR%s*[:?]?=%s*([^%s#]+)')
          if source then
            break
          end
        end
        makefile:close()
        if source then
          local dir = core .. '/' .. source:gsub('/+$', "")
          if vim.fn.filereadable(dir .. '/main.go') == 1 then
            return { dir }
          end
        end
      end

      local dirs = {}
      for _, main in ipairs(vim.fn.glob(core .. '/cmd/*/main.go', false, true)) do
        table.insert(dirs, vim.fn.fnamemodify(main, ':h'))
      end
      table.sort(dirs)
      return dirs
    end

    local function quickshell_app_id(root, pkg)
      local file = io.open(root .. '/core/cmd/' .. pkg .. '/shellapp.go', 'r')
      if not file then
        return pkg
      end
      local source = file:read('*a')
      file:close()
      return source:match('ID:%s*"([^"]+)"') or pkg
    end

    local function stop_runtime_instances(id)
      local dir = vim.env.XDG_RUNTIME_DIR
      if not dir then
        return
      end

      for _, name in ipairs(vim.fn.readdir(dir)) do
        if name:match('^' .. vim.pesc(id) .. '%-%d+%.pid$') then
          local parent = name:match('^' .. vim.pesc(id) .. '%-(%d+)%.pid$')
          local child = vim.fn.readfile(dir .. '/' .. name)[1]
          for _, pid in ipairs({ child, parent }) do
            if pid and pid ~= "" then
              vim.fn.system({ 'kill', '-TERM', tostring(pid) })
            end
          end
        end
      end
    end

    local function stop_quickshell_instance(root, pkg)
      local id = quickshell_app_id(root, pkg)
      vim.notify('Stopping running ' .. pkg .. ' instance for debugging', vim.log.levels.INFO)
      vim.fn.system({ 'systemctl', '--user', 'stop', pkg .. '.service' })
      vim.fn.system({ 'pkill', '-TERM', '-x', pkg })
      stop_runtime_instances(id)
      vim.fn.system({ 'pkill', '-TERM', '-f', 'quickshell.*' .. id })
      vim.fn.system({ 'qs', 'kill', '-p', root .. '/quickshell' })
      vim.wait(2000, function()
        vim.fn.system({ 'pgrep', '-x', pkg })
        if vim.v.shell_error == 0 then
          return false
        end
        vim.fn.system({ 'pgrep', '-f', 'quickshell.*' .. id })
        return vim.v.shell_error ~= 0
      end, 50)
    end

    dap.providers.configs['quickshell.go'] = function(bufnr)
      local root = quickshell_root(bufnr)
      if not root then
        return {}
      end

      local project = vim.fn.fnamemodify(root, ':t')
      local core = root .. '/core'
      local configs = {}

      for _, program in ipairs(quickshell_mains(root)) do
        local pkg = vim.fn.fnamemodify(program, ':t')
        table.insert(configs, {
          type = 'go',
          name = 'Quickshell: ' .. project .. ' (' .. pkg .. ')',
          request = 'launch',
          program = program,
          args = { 'run', '-c', root .. '/quickshell' },
          cwd = core,
          dlvCwd = core,
          outputMode = 'remote',
          _quickshell_stop = { root = root, pkg = pkg },
        })
      end

      return configs
    end

    dap.listeners.on_config['quickshell_stop'] = function(config)
      local stop = config._quickshell_stop
      if stop then
        config._quickshell_stop = nil
        stop_quickshell_instance(stop.root, stop.pkg)
      end
      return config
    end

  '';
}
