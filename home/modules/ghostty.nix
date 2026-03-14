{ config, pkgs, pkgs-unstable, ... }:

{
  programs.ghostty = {
    enable = true;
    package = pkgs.ghostty;
    enableZshIntegration = true;

    settings = {
      keybind = [
        # navigate with vim keys 
        # "ctrl+shift+h=goto_split:left"
        # "ctrl+shift+j=goto_split:bottom"
        # "ctrl+shift+l=goto_split:right"

        # "ctrl+shift+v=news_split:right"
        # "ctrl+shift+s=new_split:down"
      ];
      # window-new-tab-position = "end";
      # theme = "TokyoNight";
      # font-family = "JetBrainsMono Nerd Font";
      # font-size = 12;
      # background-opacity = 0.9;
      # window-show-tab-bar = "never";
    };
  };
}
