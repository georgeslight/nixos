{
  ...
}:

{
  # Hyprland is enabled at the NixOS level (base/modules/nixos/hyprland.nix).
  # The compositor is now configured via Lua (~/.config/hypr/hyprland.lua),
  # which DMS generates and manages. DMS loads its default binds from
  # dms/binds.lua and then the per-user overrides below (dms/binds-user.lua).
  #
  # home-manager's wayland.windowManager.hyprland is not used because it would
  # generate a hyprlang hyprland.conf that conflicts with DMS's hyprland.lua.
  # The session target it normally provides is recreated here.

  systemd.user.targets.hyprland-session = {
    Unit = {
      Description = "Hyprland compositor session";
      Documentation = "man:systemd.special(7)";
      After = [ "graphical-session-pre.target" ];
      BindsTo = [ "graphical-session.target" ];
      Wants = [ "graphical-session-pre.target" ];
    };
  };

  xdg.configFile."hypr/dms/binds-user.lua" = {
    # DMS creates this file on first run, so take ownership of it.
    force = true;
    text = ''
      -- User keybind overrides (loaded after DMS default binds).

      -- Focus follows the mouse (DMS defaults to follow_mouse = 0).
      hl.config({ input = { follow_mouse = 1 } })

      -- Darker, more vivid focused-window border (DMS default active_border is a
      -- pale lavender rgb(d0bcff)).
      hl.config({
        general = {
          col = {
            active_border = "rgb(a855f7)",
          },
        },
        group = {
          col = {
            border_active = "rgb(a855f7)",
          },
          groupbar = {
            col = {
              active = "rgb(a855f7)",
            },
          },
        },
      })

      -- Drop DMS's default terminal bind (SUPER + T); SUPER + Return is the terminal now.
      hl.unbind("SUPER + T")

      -- Terminal
      hl.bind("SUPER + Return", hl.dsp.exec_cmd("ghostty"))

      -- File manager (yazi in a terminal)
      hl.bind("SUPER + E", hl.dsp.exec_cmd("ghostty -e yazi"))

      -- Browser
      hl.bind("SUPER + B", hl.dsp.exec_cmd("librewolf"))

      -- Power menu (centered modal)
      hl.bind("SUPER + Escape", hl.dsp.exec_cmd("dms ipc call powermenu toggle"))

      -- Workspace navigation (DMS bound SUPER + TAB to the overview; reclaim it)
      hl.unbind("SUPER + TAB")
      hl.bind("SUPER + TAB", hl.dsp.focus({ workspace = "e+1" }))
      hl.bind("SUPER + SHIFT + TAB", hl.dsp.focus({ workspace = "e-1" }))
    '';
  };
}
