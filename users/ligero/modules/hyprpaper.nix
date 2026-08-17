{ config, ... }:

{
  services.hyprpaper = {
    enable = true;
    # Wallpaper is managed by Stylix (stylix.targets.hyprpaper); preload it so
    # it shows immediately.
    settings = {
      preload = [ "${config.stylix.image}" ];
    };
  };
}
