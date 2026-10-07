{ config, ... }:
{
  # Tiltfiles are Starlark; use a dedicated filetype so tilt_ls attaches,
  # and reuse the starlark parser for highlighting
  # programs.nixvim.filetype.filename."Tiltfile" = "tiltfile";
  # programs.nixvim.extraConfigLua = ''
  #   vim.treesitter.language.register('starlark', 'tiltfile')
  # '';

  programs.nixvim.plugins = {
    treesitter = {
      enable = true;
      grammarPackages = with config.programs.nixvim.plugins.treesitter.package.builtGrammars; [
        vim
        vimdoc
        lua
        java
        javascript
        typescript
        html
        css
        json
        tsx
        markdown
        markdown_inline
        gitignore
        nix
        go
        templ
        starlark
      ];
      settings = {
        highlight.enable = true;
        indent.enable = true;
      };
    };
    treesitter-context.enable = true;
    treesitter-textobjects.enable = true;
    ts-autotag.enable = true;
  };
}
