{ config, pkgs, pkgs-unstable, ... }:

{
  programs.ghostty = {
    enable = true;
    # package = pkgs.ghostty;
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
      theme = "tokyonight-night";
      font-family = "JetBrainsMono Nerd Font";
      font-size = 12;
      background-opacity = "0.9";
      
      gtk-tabs-location = "bottom";
      gtk-wide-tabs= false;
      gtk-titlebar-style = "tabs";
      gtk-toolbar-style = "raised-border";
    };
    themes = {
      tokyonight-night = {
        background = "#1a1b26";
        foreground = "#c0caf5";
        cursor-color = "#c0caf5";
        selection-background = "#283457";
        selection-foreground = "#c0caf5";
        palette = [
          "0=#15161e"
          "1=#f7768e"
          "2=#9ece6a"
          "3=#e0af68"
          "4=#7aa2f7"
          "5=#bb9af7"
          "6=#7dcfff"
          "7=#a9b1d6"
          "8=#414868"
          "9=#ff899d"
          "10=#9fe044"
          "11=#faba4a"
          "12=#8db0ff"
          "13=#c7a9ff"
          "14=#a4daff"
          "15=#c0caf5"
        ];
      };
    };
  };
}
