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

      -- Terminal
      hl.bind("SUPER + Return", hl.dsp.exec_cmd("ghostty"))

      -- File manager (yazi in a terminal)
      hl.bind("SUPER + E", hl.dsp.exec_cmd("ghostty -e yazi"))

      -- Browser
      hl.bind("SUPER + B", hl.dsp.exec_cmd("librewolf"))

      -- Power menu (centered modal)
      hl.bind("SUPER + Escape", hl.dsp.exec_cmd("dms ipc call powermenu toggle"))
    '';
  };
}
