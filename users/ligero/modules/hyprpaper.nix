{ config, pkgs, ... }:

let
  wallpaper = pkgs.fetchurl {
    url = "https://images.wallpapersden.com/image/download/5k-anime-landscape-alone-adventure_bW1nZWyUmZqaraWkpJRobWllrWdpZWU.jpg";
    hash = "sha256-+bck1wA7794OX1fGLkk6XI3YJgYMq8jJox9p0nGvcF0=";
  };
in
{
  services.hyprpaper = {
    enable = true;
    package = pkgs.hyprpaper;

    settings = {
      preload = [ "${wallpaper}" ];
      wallpaper = [
        { monitor = ""; path = "${wallpaper}"; fit_mode = "cover"; }
      ];
    };
  };
}
