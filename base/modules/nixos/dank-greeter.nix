{
  ...
}:

{
  users.groups.greeter = { };
  users.users.greeter = {
    isSystemUser = true;
    group = "greeter";
  };

  services.greetd.settings.default_session.user = "greeter";

  programs.dms-greeter = {
    enable = true;
    compositor.name = "hyprland";
    # Match the main session's monitor scale (see ~/.config/hypr/dms/outputs.lua).
    compositor.customConfig = ''
      monitor=,preferred,auto,1
    '';
    configHome = "/home/ligero";
  };
}
