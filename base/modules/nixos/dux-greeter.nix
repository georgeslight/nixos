{
  lib,
  config,
  dms-greeter,
  ...
}:

let
  cfg = config.ligero.greeter;
in
{
  options.ligero.greeter = {
    compositor = lib.mkOption {
      type = lib.types.enum [
        "niri"
        "hyprland"
      ];
      default = "hyprland";
      description = "Compositor the greeter runs in";
    };
    compositorConfig = lib.mkOption {
      type = lib.types.lines;
      default = "monitor=,preferred,auto,1";
      description = "Compositor-specific config passed to the greeter session";
    };
  };

  config = {
    users.groups.greeter = { };
    users.users.greeter = {
      isSystemUser = true;
      group = "greeter";
    };

    services.greetd.settings.default_session.user = "greeter";

    programs.dms-greeter = {
      enable = true;
      package = dms-greeter;
      compositor.name = cfg.compositor;
      # Match the main session's monitor scale (see ~/.config/hypr/dms/outputs.lua).
      compositor.customConfig = cfg.compositorConfig;
      configHome = "/home/ligero";
    };
  };
}
