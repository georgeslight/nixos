{ config, pkgs, ... }:

{
  services.hyprsunset = {
    enable = true;
    package = pkgs.hyprsunset;

    settings = {
      profile = [
        {
          time = "06:00";
          temperature = 6500;
          gamma = 1.0;
          identity = 0;
        }
        {
          time = "18:00";
          temperature = 3000;
          gamma = 1.2;
          identity = 0;
        }
        {
          time = "22:00";
          temperature = 2500;
          gamma = 1.5;
          identity = 0;
        }
      ];
    };
  };
}
