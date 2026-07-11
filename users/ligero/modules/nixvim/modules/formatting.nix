{ pkgs, ... }:
{
  programs.nixvim.plugins.conform-nvim = {
    enable = true;
    settings = {
      default_format_opts.lsp_format = "fallback";
      formatters_by_ft = {
        markdown = [ "deno_fmt" ];
        yaml = [ "yamlfmt" ];
        go = [ "goimports" "gofmt" ];
        nix = [ "nixfmt" ];
      };
    };
  };

  programs.nixvim.extraPackages = with pkgs; [
    deno
    yamlfmt
    nixfmt
    gotools # provides goimports
  ];

  programs.nixvim.userCommands.Fmt = {
    command = "lua require('conform').format()";
    desc = "Format buffer";
  };
}
