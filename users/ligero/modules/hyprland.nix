{ ... }:
{
  wayland.windowManager.hyprland = {
    enable = true;
    configType = "hyprlang";

    settings = {
      "$mod" = "SUPER";
      "$terminal" = "ghostty";
      "$menu" = "rofi -show drun";
      "$files" = "rofi -show recursivebrowser";
      "$fileManager" = "yazi";
      "$browser" = "librewolf";

      ################
      # ### MONITORS ###
      # ################
      # Managed by monitui
      monitor = [
        "eDP-1, 1920x1200@60, 0x0, 1, transform, 0" # Laptop display
        "DP-4, 2560x1440@60, -2560x600, 1, transform, 0" # Dell Monitor
        "DP-3, 2560x1440@60, -2560x-840, 1, transform, 0" # Arzopa
      ];
      #################
      # ### AUTOSTART ###
      # #################
      exec-once = [
        "dbus-update-activation-environment --systemd --all"
        "waybar"
        # "hyprpaper"
        "elephant"
        # "hypridle"
        # "hyprsunset"
        # "dunst"
        "pypr"
      ];
      #############################
      # ### ENVIRONMENT VARIABLES ###
      # #############################
      env = [
        "XCURSOR_SIZE,24"
        "XCURSOR_THEME,catppuccin-mocha-dark-cursors"
        "HYPRCURSOR_SIZE,24"
        "HYPRCURSOR_THEME,catppuccin-mocha-dark-cursors"
      ];
      ###################
      # ### PERMISSIONS ###
      # ###################
      # See https://wiki.hypr.land/Configuring/Permissions/
      # Please note permission changes here require a Hyprland restart and are not applied on-the-fly
      # for security reasons
      # ecosystem = {
      #   enforce_permissions = 1;
      # };
      # permissions = [
      #   "/usr/(bin|local/bin)/grim, screencopy, allow"
      #   "/usr/(lib|libexec|lib64)/xdg-desktop-portal-hyprland, screencopy, allow"
      #   "/usr/(bin|local/bin)/hyprpm, plugin, allow"
      # ];

      #####################
      # ### LOOK AND FEEL ###
      # #####################
      general = {
        gaps_in = 2.5;
        gaps_out = 2.5;
        border_size = 2;
        "col.active_border" = "rgba(7295f6ff)";
        "col.inactive_border" = "rgba(595959aa)";
        resize_on_border = false; # Set to true enable resizing windows by clicking and dragging on borders and gaps
        allow_tearing = false; # https://wiki.hypr.land/Configuring/Tearing/
        layout = "dwindle";
      };
      decoration = {
        rounding = 10;
        rounding_power = 2;
        # Change transparency of focused and unfocused windows
        active_opacity = 1.0;
        inactive_opacity = 1.0;
        shadow = {
          enabled = true;
          range = 4;
          render_power = 3;
          color = "rgba(1a1a1aee)";
        };
        # https://wiki.hypr.land/Configuring/Variables/#blur
        blur = {
          enabled = true;
          size = 3;
          passes = 1;
          vibrancy = 0.1696;
        };
      };
      animations = {
        enabled = true;
        # Bezier curves as a list https://wiki.hypr.land/Configuring/Animations/#curves
        #        NAME,           X0,   Y0,   X1,   Y1
        bezier = [
          "easeOutQuint, 0.23, 1, 0.32, 1"
          "easeInOutCubic, 0.65, 0.05, 0.36, 1"
          "linear,         0,    0,    1,    1"
          "almostLinear,   0.5,  0.5,  0.75, 1"
          "quick,          0.15, 0,    0.1,  1"
        ];
        # Default animations, see https://wiki.hypr.land/Configuring/Animations/
        animation = [
          # NAME, ONOFF, SPEED, CURVE, [STYLE]
          "global, 1, 10, default"
          "border, 1, 5.39, easeOutQuint"
          "windows, 1, 4.79, easeOutQuint"
          "windowsIn, 1, 4.1, easeOutQuint, popin 87%"
          "windowsOut, 1, 1.49, linear, popin 87%"
          "fadeIn, 1, 1.73, almostLinear"
          "fadeOut, 1, 1.46, almostLinear"
          "fade, 1, 3.03, quick"
          "layers, 1, 3.81, easeOutQuint"
          "layersIn, 1, 4, easeOutQuint, fade"
          "layersOut, 1, 1.5, linear, fade"
          "fadeLayersIn, 1, 1.79, almostLinear"
          "fadeLayersOut, 1, 1.39, almostLinear"
          "workspaces, 1, 1.94, almostLinear, fade"
          "workspacesIn, 1, 1.21, almostLinear, fade"
          "workspacesOut, 1, 1.94, almostLinear, fade"
          "zoomFactor, 1, 7, quick"
        ];
      };
      # Ref https://wiki.hypr.land/Configuring/Workspace-Rules/
      # "Smart gaps" / "No gaps when only"
      # uncomment all if you wish to use that.
      # workspace = w[tv1], gapsout:0, gapsin:0
      # workspace = f[1], gapsout:0, gapsin:0
      # windowrule = bordersize 0, floating:0, onworkspace:w[tv1]
      # windowrule = rounding 0, floating:0, onworkspace:w[tv1]
      # windowrule = bordersize 0, floating:0, onworkspace:f[1]
      # windowrule = rounding 0, floating:0, onworkspace:f[1]

      # See https://wiki.hypr.land/Configuring/Dwindle-Layout/ for more
      dwindle = {
        # pseudotile = true; # Master switch for pseudotiling. Enabling is bound to mainMod + P in the keybinds section below
        preserve_split = true; # You probably want this
      };
      # See https://wiki.hypr.land/Configuring/Master-Layout/ for more
      master = {
        new_status = "master";
      };
      # https://wiki.hypr.land/Configuring/Variables/#misc
      misc = {
        force_default_wallpaper = -1; # Set to 0 or 1 to disable the anime mascot wallpapers
        disable_hyprland_logo = false; # If true disables the random hyprland logo / anime girl background. :(
      };
      # https://wiki.hypr.land/Configuring/Variables/#cursor
      cursor = {
        hide_on_key_press = true;
        enable_hyprcursor = true;
      };

      #############
      # ### INPUT ###
      # #############
      # https://wiki.hypr.land/Configuring/Variables/#input
      input = {
        kb_layout = "us";
        kb_variant = "";
        kb_model = "";
        kb_options = "";
        kb_rules = "";

        follow_mouse = 1;

        sensitivity = 0; # -1.0 - 1.0, 0 means no modification.

        touchpad = {
          natural_scroll = true;
        };
      };
      # See https://wiki.hypr.land/Configuring/Gestures
      gesture = "3, horizontal, workspace";
      # https://wiki.hypr.land/Configuring/Keywords/#per-device-input-configs
      device = {
        name = "epic-mouse-v1";
        sensitivity = "-0.5";
      };

      ###################
      # ### KEYBINDINGS ###
      # ###################
      # Basic binds
      bind = [
        # nixos-rebuild switch
        "$mod, R, exec, pypr toggle rebuild"
        # Screenshot
        "$mod, PRINT, exec, hyprshot -m region -o ~/Pictures/Screenshots/"

        "$mod, RETURN, exec, $terminal"
        "$mod, SPACE, exec, $menu"
        # "$mod ALT, SPACE, exec, $files"
        "$mod, E, exec, pypr toggle $fileManager"
        "$mod, Q, killactive"
        "$mod, B, exec, $browser"

        # Rofi menus
        "$mod, D, exec, wmmenu"
        "$mod CTRL, SPACE, exec, ~/.config/hypr/bin/menu/packages/packages.sh"
        # "$mod SHIFT, E, exec, rofi -modi emoji -show emoji"
        "$mod, ESCAPE, exec, power-wmmenu"

        # Scratchpad
        "$mod, Z, exec, pypr toggle term"
        "$mod, A, exec, pypr toggle deepseek"

        # Window management
        "$mod, V, togglefloating"
        # "$mod, R, exec, $menu"
        "$mod, P, pseudo"
        "$mod, SEMICOLON, layoutmsg, togglesplit"

        # Move focus
        "$mod, left, movefocus, l"
        "$mod, right, movefocus, r"
        "$mod, up, movefocus, u"
        "$mod, down, movefocus, d"
        "$mod, H, movefocus, l"
        "$mod, L, movefocus, r"
        "$mod, K, movefocus, u"
        "$mod, J, movefocus, d"

        # Swap windows
        "$mod SHIFT, H, swapwindow, l"
        "$mod SHIFT, L, swapwindow, r"
        "$mod SHIFT, K, swapwindow, u"
        "$mod SHIFT, J, swapwindow, d"
        "$mod SHIFT, left, swapwindow, l"
        "$mod SHIFT, right, swapwindow, r"
        "$mod SHIFT, up, swapwindow, u"
        "$mod SHIFT, down, swapwindow, d"

        # WORKSPACES
        # Multiple Monitor
        "$mod, 1, exec, hyprsome workspace 1"
        "$mod, 2, exec, hyprsome workspace 2"
        "$mod, 3, exec, hyprsome workspace 3"
        "$mod, 4, exec, hyprsome workspace 4"
        "$mod, 5, exec, hyprsome workspace 5"
        "$mod, 6, exec, hyprsome workspace 6"
        "$mod, 7, exec, hyprsome workspace 7"
        "$mod, 8, exec, hyprsome workspace 8"
        "$mod, 9, exec, hyprsome workspace 9"
        # "$mod, 0, exec, hyprsome workspace 10"

        # Move active window to a workspace with mod + SHIFT + [0-9]
        "$mod SHIFT, 1, exec, hyprsome move 1"
        "$mod SHIFT, 2, exec, hyprsome move 2"
        "$mod SHIFT, 3, exec, hyprsome move 3"
        "$mod SHIFT, 4, exec, hyprsome move 4"
        "$mod SHIFT, 5, exec, hyprsome move 5"
        "$mod SHIFT, 6, exec, hyprsome move 6"
        "$mod SHIFT, 7, exec, hyprsome move 7"
        "$mod SHIFT, 8, exec, hyprsome move 8"
        "$mod SHIFT, 9, exec, hyprsome move 9"
        # "$mod SHIFT, 0, exec, hyprsome move 10"

        # Scroll through existing workspaces with mod + scroll
        # "$mod, mouse_down, exec, hyprsome workspace e+1 # NOT WORKING"
        # "$mod, mouse_up, exec, hyprsome workspace e-1 # NOT WORKING"

        # DEFAULT
        # Move active window to a workspace with mod + SHIFT + [0-9]
        # "$mod SHIFT, 1, movetoworkspace, 1"
        # "$mod SHIFT, 2, movetoworkspace, 2"
        # "$mod SHIFT, 3, movetoworkspace, 3"
        # "$mod SHIFT, 4, movetoworkspace, 4"
        # "$mod SHIFT, 5, movetoworkspace, 5"
        # "$mod SHIFT, 6, movetoworkspace, 6"
        # "$mod SHIFT, 7, movetoworkspace, 7"
        # "$mod SHIFT, 8, movetoworkspace, 8"
        # "$mod SHIFT, 9, movetoworkspace, 9"
        # "$mod SHIFT, 0, movetoworkspace, 10"

        # Example special workspace (scratchpad)
        "$mod, S, togglespecialworkspace, magic"
        "$mod SHIFT, S, movetoworkspace, special:magic"

        # Scroll through existing workspaces with mod + scroll
        "$mod, mouse_down, workspace, e+1"
        "$mod, mouse_up, workspace, e-1"

        # Change to next and prev workspaces with mod (shift) + tab
        "$mod, TAB, workspace, e+1"
        "$mod SHIFT, TAB, workspace, e-1"

        # Switch workspaces with mod + [0-9]
        # "$mod, 1, workspace, 1"
        # "$mod, 2, workspace, 2"
        # "$mod, 3, workspace, 3"
        # "$mod, 4, workspace, 4"
        # "$mod, 5, workspace, 5"
        # "$mod, 6, workspace, 6"
        # "$mod, 7, workspace, 7"
        # "$mod, 8, workspace, 8"
        # "$mod, 9, workspace, 9"
        # "$mod, 0, workspace, 10"

      ];
      # Special binds with modifiers
      bindd = [
        "$mod, F, Full width, fullscreen, 1"
      ];
      # Resize binds
      binde = [
        "$mod CTRL, right, resizeactive, 10 0"
        "$mod CTRL, left, resizeactive, -10 0"
        "$mod CTRL, up, resizeactive, 0 -10"
        "$mod CTRL, down, resizeactive, 0 10"
      ];
      # Media keys with playerctl
      bindl = [
        ", XF86AudioNext, exec, playerctl next"
        ", XF86AudioPause, exec, playerctl play-pause"
        ", XF86AudioPlay, exec, playerctl play-pause"
        ", XF86AudioPrev, exec, playerctl previous"
        ",switch:on:Lid Switch,exec, ~/.config/hypr/bin/lid-handler.sh close"
        ",switch:off:Lid Switch,exec, ~/.config/hypr/bin/lid-handler.sh open"
      ];
      # Volume and brightness keys
      bindel = [
        ",XF86AudioRaiseVolume, exec, ~/.config/hypr/bin/volume.sh up"
        ",XF86AudioLowerVolume, exec, ~/.config/hypr/bin/volume.sh down"
        ",XF86AudioMute, exec, ~/.config/hypr/bin/volume.sh mute"
        ",XF86AudioMicMute, exec, wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"
        ",XF86MonBrightnessUp, exec, ~/.config/hypr/bin/brightness.sh up"
        ",XF86MonBrightnessDown, exec, ~/.config/hypr/bin/brightness.sh down"
      ];
      # Mouse bindings
      bindm = [
        "$mod, mouse:272, movewindow"
        "$mod, mouse:273, resizewindow"
      ];
      # Workspace to monitor assignments
      workspace = [
        # Dell XPS
        "1, monitor:eDP-1"
        "2, monitor:eDP-1"
        "3, monitor:eDP-1"
        "4, monitor:eDP-1"
        "5, monitor:eDP-1"
        "6, monitor:eDP-1"
        "7, monitor:eDP-1"
        "8, monitor:eDP-1"
        "9, monitor:eDP-1"
        "10, monitor:eDP-1"

        # Dell U2717D
        # "10, monitor:DP-1"
        "11, monitor:DP-3"
        "12, monitor:DP-3"
        "13, monitor:DP-3"
        "14, monitor:DP-3"
        "15, monitor:DP-3"
        "16, monitor:DP-3"
        "17, monitor:DP-3"
        "18, monitor:DP-3"
        "19, monitor:DP-3"
        "20, monitor:DP-3"

        # Arzopa
        "21, monitor:DP-4"
        "22, monitor:DP-4"
        "23, monitor:DP-4"
        "24, monitor:DP-4"
        "25, monitor:DP-4"
        "26, monitor:DP-4"
        "27, monitor:DP-4"
        "28, monitor:DP-4"
        "29, monitor:DP-4"
        "30, monitor:DP-4"
      ];
      ##############################
      # ### WINDOWS AND WORKSPACES ###
      # ##############################

      # See https://wiki.hypr.land/Configuring/Window-Rules/ for more
      # See https://wiki.hypr.land/Configuring/Workspace-Rules/ for workspace rules
      windowrule = [
        # Ignore maximize requests from apps. You'll probably like this.
        "match:class .*, suppress_event maximize"
        # Fix some dragging issues with XWayland
        "match:class ^$, match:title ^$, match:xwayland true, match:float true, match:fullscreen false, match:pin false, no_focus on"
        # DeepSeek PWA scratchpad
        "match:class ^(FFPWA-.*)$, float on"
      ];

    };
  };
}
