{ config, pkgs, ... }:

{
  imports = [
    ./modules/mini.nix
    ./modules/lsp.nix
    ./modules/treesitter.nix
    ./modules/formatting.nix
    ./modules/dap.nix

  ];

  programs.nixvim.plugins = {
    lazy.enable = false;
    yazi = {
      enable = true;
      package = pkgs.vimPlugins.yazi-nvim;
    };
    markview = {
      enable = true;
      settings.preview.enable = false;
    };
    trouble.enable = true;
    # Git
    lazygit.enable = true;
    neogit.enable = true;
    diffview.enable = true;
  };

  programs.nixvim.colorschemes.base16 = {
    enable = true;
    colorscheme = {
      inherit (config.lib.stylix.colors.withHashtag)
        base00
        base01
        base02
        base03
        base04
        base05
        base06
        base07
        base08
        base09
        base0A
        base0B
        base0C
        base0D
        base0E
        base0F
        ;
    };
  };
}
