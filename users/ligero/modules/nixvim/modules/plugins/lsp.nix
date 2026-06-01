{ pkgs, lib, ... }:
let
  javaBundles =
    (lib.filesystem.listFilesRecursive "${pkgs.vscode-extensions.vscjava.vscode-java-debug}/share/vscode/extensions/vscjava.vscode-java-debug/server")
    ++ (lib.filesystem.listFilesRecursive "${pkgs.vscode-extensions.vscjava.vscode-java-test}/share/vscode/extensions/vscjava.vscode-java-test/server");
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
        ts_ls.enable = true;
      };
    };
    nvim-jdtls = {
      enable = true;
      settings.init_options.bundles = javaBundles;
    };
    # spring-boot = {
    #   enable = true;
    #   autoLoad = true;
    #   settings = {
    #     autocmd = true;
    #     java_cmd = "/run/current-system/sw/bin/java";
    #     log_file = "/tmp/spring-boot-ls.log";
    #     server = {
    #       root_dir = {
    #         __raw = "vim.fs.root(0, { '.git', 'mvnw', 'gradlew' })";
    #       };
    #     };
    #   };
    # };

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
          for _, k in ipairs({ 'grr', 'gri', 'grt', 'grx', 'gra', 'grn' }) do
            pcall(vim.keymap.del, 'n', k, { buffer = buf })
          end
          map('<leader>k',  '<cmd>lua vim.lsp.buf.hover()<cr>',  'Documentation')
          map('<leader>ca', '<cmd>lua vim.lsp.buf.code_action()<cr>',         'Code actions')
          map('gd',  '<cmd>Telescope lsp_definitions<cr>',                    'Go to definition')
          map('gr',  '<cmd>Telescope lsp_references<cr>',                     'Go to references')
          map('gi',  '<cmd>Telescope lsp_implementations<cr>',                'Go to implementation')
          map('gD',  '<cmd>Telescope lsp_type_definitions<cr>',               'Go to type definition')
        end)
      end,
    })
  '';
}
