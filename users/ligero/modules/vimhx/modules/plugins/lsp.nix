{ ... }:
{
  programs.nixvim.plugins = {
    lsp = {
      enable = true;
      inlayHints = true;
      servers = {
        gopls.enable = true;
        gradle_ls.enable = true;
        html.enable = true;
        htmx.enable = true;
        java_language_server.enable = true;
        jdtls.enable = true;
        lua_ls.enable = true;
        marksman.enable = true;
        nil_ls = {
          enable = true;
          settings = {
            formatting = {
              command = [ "nixfmt" ];
            };
          };
        };
        pylsp.enable = true;
        sqlls.enable = true;
        tailwindcss.enable = true;
        templ.enable = true;
        ts_ls.enable = true;
        yamlls.enable = true;
      };
    };
    trouble.enable = true;
  };

  # programs.nixvim.extraConfigLua = ''
  #   vim.api.nvim_create_autocmd('LspAttach', {
  #     callback = function(args)
  #       local buf = args.buf
  #       vim.schedule(function()
  #         local map = function(key, cmd, desc)
  #           vim.keymap.set('n', key, cmd, { buffer = buf, desc = desc, nowait = true })
  #         end
  #         for _, k in ipairs({ 'grr', 'gri', 'grt', 'grx', 'gra', 'grn' }) do
  #           pcall(vim.keymap.del, 'n', k, { buffer = buf })
  #         end
  #         map('<leader>k',  '<cmd>lua vim.lsp.buf.hover()<cr>',  'Documentation')
  #         map('<leader>ca', '<cmd>lua vim.lsp.buf.code_action()<cr>',         'Code actions')
  #         map('gd',  '<cmd>Telescope lsp_definitions<cr>',                    'Go to definition')
  #         map('gr',  '<cmd>Telescope lsp_references<cr>',                     'Go to references')
  #         map('gi',  '<cmd>Telescope lsp_implementations<cr>',                'Go to implementation')
  #         map('gD',  '<cmd>Telescope lsp_type_definitions<cr>',               'Go to type definition')
  #       end)
  #     end,
  #   })
  # '';
}
