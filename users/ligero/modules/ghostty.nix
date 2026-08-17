{
  config,
  pkgs-unstable,
  ...
}:

{
  programs.ghostty = {
    enable = true;
    package = pkgs-unstable.ghostty;
    enableZshIntegration = true;

    # Theme, font and opacity are managed by Stylix (stylix.targets.ghostty).

    settings = {
      mouse-hide-while-typing = true;
      scrollback-limit = 1000000;
      window-save-state = "always";

      keybind = [
        "ctrl+i=unbind"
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

      window-theme = "ghostty";
      window-decoration = false;
      gtk-titlebar = false;
      gtk-tabs-location = "bottom";
      gtk-wide-tabs = false;
      gtk-toolbar-style = "flat";
      gtk-custom-css = builtins.toFile "ghostty-custom.css" ''
        tabbar {
          margin: 0;
          padding: 0;
        }
        tabbar tabbox {
          padding: 0;
          margin: 0;
        }
        /* Inactive tabs */
        tabbar tab {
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
          border: none;
          border-bottom: 2px solid ${config.lib.stylix.colors.withHashtag.base0D};
          border-radius: 0;
          box-shadow: none;
          font-weight: bold;
        }
        /* Remove button styling */
        tabbar tabbox button {
          min-height: 16px;
          min-width: 16px;
          padding: 0;
          margin: 0;
          border: none;
          border-radius: 0;
        }
      '';
    };
  };
}
