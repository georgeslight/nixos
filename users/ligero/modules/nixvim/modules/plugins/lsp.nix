{ pkgs, lib, ... }:
let
  javaBundles =
    (lib.filesystem.listFilesRecursive
      "${pkgs.vscode-extensions.vscjava.vscode-java-debug}/share/vscode/extensions/vscjava.vscode-java-debug/server")
    ++ (lib.filesystem.listFilesRecursive
      "${pkgs.vscode-extensions.vscjava.vscode-java-test}/share/vscode/extensions/vscjava.vscode-java-test/server");
in
{
  programs.nixvim.plugins = {
    lsp = {
      enable = true;
      servers = {
        nil_ls.enable = true;
        gopls.enable = true;
        marksman.enable = true;
        jdtls.enable = true;
        lua_ls.enable = true;
        tsserver.enable = true;
      };
    };
    nvim-jdtls = {
      enable = true;
      settings.init_options.bundles = javaBundles;
    };
    trouble.enable = true;
  };

  programs.nixvim.extraConfigLua = ''
    vim.api.nvim_create_autocmd('LspAttach', {
      callback = function(args)
        local buf = args.buf
        vim.schedule(function()
          local map = function(key, cmd, desc)
            vim.keymap.set('n', key, cmd, { buffer = buf, desc = desc, nowait = true })
          end
          map('K',   '<cmd>lua vim.lsp.buf.hover()<cr>',          'Documentation')
          map('gd',  '<cmd>Telescope lsp_definitions<cr>',      'Go to definition')
          map('gi',  '<cmd>Telescope lsp_implementations<cr>', 'Go to implementation')
          map('gr',  '<cmd>Telescope lsp_references<cr>',      'Go to references')
          map('grr', '<cmd>Telescope lsp_references<cr>',      'Go to references')
          map('gri', '<cmd>Telescope lsp_implementations<cr>', 'Go to implementation')
          map('grt', '<cmd>Telescope lsp_type_definitions<cr>','Go to type definition')
          map('gD',  '<cmd>Telescope lsp_type_definitions<cr>','Go to type definition')
        end)
      end,
    })
  '';
}
