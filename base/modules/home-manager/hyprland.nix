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

      -- Move clipboard off SUPER + V (DMS default); SUPER + V becomes float/tile toggle.
      hl.unbind("SUPER + V")
      hl.bind("SUPER + SHIFT + V", hl.dsp.exec_cmd("dms ipc call clipboard toggle"))
      hl.bind("SUPER + V", hl.dsp.window.float({ action = "toggle" }))

      -- Drop DMS's default terminal bind (SUPER + T); SUPER + Return is the terminal now.
      hl.unbind("SUPER + T")

      -- Terminal
      hl.bind("SUPER + Return", hl.dsp.exec_cmd("ghostty"))

      -- File manager (yazi in a terminal)
      hl.bind("SUPER + E", hl.dsp.exec_cmd("ghostty -e superfile"))

      -- Browser
      hl.bind("SUPER + B", hl.dsp.exec_cmd("librewolf"))

      -- DeepSeek
      hl.bind("SUPER + A", hl.dsp.exec_cmd("librewolf --new-window https://chat.deepseek.com/"))

      -- Power menu (centered modal)
      hl.bind("SUPER + Escape", hl.dsp.exec_cmd("dms ipc call powermenu toggle"))

      -- Workspace navigation (DMS bound SUPER + TAB to the overview; reclaim it)
      hl.unbind("SUPER + TAB")
      hl.bind("SUPER + TAB", hl.dsp.focus({ workspace = "e+1" }))
      hl.bind("SUPER + SHIFT + TAB", hl.dsp.focus({ workspace = "e-1" }))

      -- Per-display workspaces: each monitor owns its own range of workspaces.
      -- eDP-1 -> 1-10, DP-3 -> 11-20, DP-4 -> 21-30.
      for i = 1, 10 do
        hl.workspace_rule({ workspace = tostring(i), monitor = "eDP-1" })
      end
      for i = 11, 20 do
        hl.workspace_rule({ workspace = tostring(i), monitor = "DP-3" })
      end
      for i = 21, 30 do
        hl.workspace_rule({ workspace = tostring(i), monitor = "DP-4" })
      end

      -- Per-display workspace keys. hyprsome is incompatible with Hyprland
      -- 0.55's Lua dispatch, so compute the workspace number directly from the
      -- focused monitor's id: monitor id * 10 + key (key 1..10, where the "0"
      -- key means 10). eDP-1 (id 0) -> 1..10, DP-3 (id 1) -> 11..20,
      -- DP-4 (id 2) -> 21..30.
      local function focus_ws(key)
        local mon = hl.get_active_monitor()
        local id = mon and mon.id or 0
        hl.dispatch(hl.dsp.focus({ workspace = tostring(id * 10 + key) }))
      end
      local function move_ws(key)
        local mon = hl.get_active_monitor()
        local id = mon and mon.id or 0
        hl.dispatch(hl.dsp.window.move({ workspace = tostring(id * 10 + key) }))
      end
      for key = 1, 9 do
        local k = key
        hl.unbind("SUPER + " .. k)
        hl.unbind("SUPER + SHIFT + " .. k)
        hl.bind("SUPER + " .. k, function() focus_ws(k) end)
        hl.bind("SUPER + SHIFT + " .. k, function() move_ws(k) end)
      end
      hl.unbind("SUPER + 0")
      hl.unbind("SUPER + SHIFT + 0")
      hl.bind("SUPER + 0", function() focus_ws(10) end)
      hl.bind("SUPER + SHIFT + 0", function() move_ws(10) end)
    '';
  };
}
