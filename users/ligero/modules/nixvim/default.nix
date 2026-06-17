{ pkgs, ... }:
{
  imports = [
    ./options.nix
    ./keymaps.nix
    ./plugins.nix
  ];

  programs.nixvim = {
    enable = true;
    vimAlias = true;
  };

  home.packages = [
    # lps
    pkgs.htmx-lsp
  ];
}
