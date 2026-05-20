{ pkgs, ... }:

{
  imports = [
    ./options.nix
    ./keymaps.nix
    ./plugins.nix
  ];

  programs.nixvim = {
    enable = true;
    colorschemes.tokyonight = {
      enable = true;
      package = pkgs.vimPlugins.tokyonight-nvim;
      settings.style = "night";
    };
  };
}
