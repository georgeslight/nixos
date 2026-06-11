{ pkgs, ... }:
{
  imports = [
    ./options.nix
    ./keymaps.nix
    ./plugins.nix
  ];

    home.packages = [
        # lps
        pkgs.htmx-lsp
    ];

  programs.nixvim.enable = true;
}
