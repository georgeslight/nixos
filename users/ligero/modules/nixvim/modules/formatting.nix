{ pkgs, ... }:
{
  programs.nixvim.plugins.conform-nvim = {
    enable = true;
    settings = {
      default_format_opts.lsp_format = "fallback";

      # gotmplfmt is not a conform builtin: define it. Reads stdin, writes stdout.
      formatters.gotmplfmt = {
        command = "${pkgs.gotmplfmt}/bin/gotmplfmt";
        stdin = true;
      };

      formatters_by_ft = {
        markdown = [ "deno_fmt" ];
        yaml = [ "yamlfmt" ];
        go = [
          "goimports"
          "gofmt"
        ];
        nix = [ "nixfmt" ];
        template = [ "gotmplfmt" ];
        templ = [ "templ" ];
      };
    };
  };

  programs.nixvim.extraPackages = with pkgs; [
    deno
    yamlfmt
    nixfmt
    gotools # provides goimports
    templ
    gotmplfmt
  ];

  programs.nixvim.userCommands.Fmt = {
    command = "lua require('conform').format()";
    desc = "Format buffer";
  };
}
