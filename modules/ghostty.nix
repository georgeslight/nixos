{
  config,
  pkgs,
  pkgs-unstable,
  ...
}:

{
  programs.ghostty = {
    enable = true;
    package = pkgs-unstable.ghostty;
    enableZshIntegration = true;

    settings = {
      font-family = "JetBrainsMono Nerd Font";
      theme = "tokyonight-night";
      font-size = 12;
      background-opacity = "0.9";
      mouse-hide-while-typing = true;
      scrollback-limit = 1000000;
      window-save-state = "always";
      
      keybind = [
        # Splits
        "ctrl+shift+h=goto_split:left"
        "ctrl+shift+j=goto_split:bottom"
        "ctrl+shift+k=goto_split:top"
        "ctrl+shift+l=goto_split:right"

        "ctrl+shift+a>h=new_split:left"
        "ctrl+shift+a>j=new_split:down"
        "ctrl+shift+a>k=new_split:up"
        "ctrl+shift+a>l=new_split:right"
        "ctrl+shift+a>f=toggle_split_zoom"

        # Tabs
        "ctrl+shift+t=new_tab"

        "ctrl+shift+arrow_left=previous_tab"
        "ctrl+shift+arrow_right=next_tab"
        "ctrl+shift+p=previous_tab"
        "ctrl+shift+n=next_tab"

        # Close
        "ctrl+shift+w=close_surface"
      ];

      window-decoration = false;
      gtk-titlebar = false;
      gtk-tabs-location = "bottom";
      gtk-wide-tabs = false;
      gtk-toolbar-style = "flat";
      gtk-custom-css = builtins.toFile "ghostty-custom.css" ''
        tabbar {
          margin: 0;
          padding: 0;
          background-color: #15161e;
        }
        tabbar tabbox {
          background-color: #15161e;
          padding: 0;
          margin: 0;
        }
        /* Inactive tabs */
        tabbar tab {
          background-color: #15161e;
          color: #565f89;
          border: none;
          border-radius: 0;
          padding: 2px 8px;
          margin: 0;
          min-height: 20px;
          font-family: "JetBrainsMono Nerd Font";
          font-size: 10pt;
          box-shadow: none;
        }
        /* Active tab */
        tabbar tab:checked {
          background-color: #24283b;
          color: #7aa2f7;
          border: none;
          border-radius: 0;
          box-shadow: none;
        }
        /* Hover */
        tabbar tab:hover {
          background-color: #1a1b26;
          color: #a9b1d6;
        }
        /* Remove button styling */
        tabbar tabbox button {
          min-height: 16px;
          min-width: 16px;
          padding: 0;
          margin: 0;
          background: transparent;
          border: none;
          border-radius: 0;
        }
      '';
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
