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
      # htmx-lsp disabled: v0.1.0 sends spec-violating empty responses
      # (INVALID_SERVER_MESSAGE spam); no fixed release upstream
      lua_ls.enable = true;
      marksman.enable = true;
      nil_ls = {
        enable = true;
        settings.formatting.command = [ "nixfmt" ];
      };
      pylsp.enable = true;
      tailwindcss = {
        enable = true;
        filetypes = [ "templ" ];
      };
      templ.enable = true;
      ts_ls.enable = true;
      yamlls.enable = true;
      bashls.enable = true;
      jsonls.enable = true;
      jdtls.enable = true;
      tilt_ls = {
        enable = true;
        filetypes = [ "tiltfile" ];
      };
    };
  };
}
