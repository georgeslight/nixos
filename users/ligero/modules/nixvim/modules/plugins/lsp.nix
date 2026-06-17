{ ... }:
{
  programs.nixvim.plugins.lsp = {
      enable = true;
      inlayHints = true;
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
      };
  };
}
