{ config, ... }:
{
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
