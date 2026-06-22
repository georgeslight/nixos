{ ... }:
{
  programs.nixvim.plugins.lsp = {
      enable = true;
      inlayHints = true;
      onAttach = ''
        vim.schedule(function()
          for _, key in ipairs({ 'grr', 'grn', 'gra', 'gri', 'grt', 'grx' }) do
            pcall(vim.keymap.del, 'n', key)
          end
        end)
      '';
      servers = {
        gopls.enable = true;
        html.enable = true;
        htmx = {
          enable = true;
          filetypes = [
            "html"
            "templ"
          ];
        };
        lua_ls.enable = true;
        marksman.enable = true;
        nil_ls = {
          enable = true;
          settings.formatting.command = [ "nixfmt" ];
        };
        pylsp.enable = true;
        tailwindcss.enable = true;
        templ.enable = true;
        ts_ls.enable = true;
        yamlls.enable = true;
        bashls.enable = true;
        jsonls.enable = true;
        jdtls.enable = true;
      };
  };
}
