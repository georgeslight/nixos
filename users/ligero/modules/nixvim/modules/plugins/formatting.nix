{ pkgs, ... }:
{
  programs.nixvim.plugins.conform-nvim = {
    enable = true;
    settings = {
      formatters_by_ft = {
        nix = [ "nixfmt" ];
        go = [ "gofmt" ];
        markdown = [ "deno_fmt" ];
      };
    };
  };

  programs.nixvim.extraConfigLua = ''
    vim.api.nvim_create_user_command('Fmt', function() require('conform').format() end, {})
    vim.cmd('cabbrev fmt Fmt')
  '';

  home.packages = with pkgs; [
    nixfmt-rfc-style
    deno
  ];
}
