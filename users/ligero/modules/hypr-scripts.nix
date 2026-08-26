{ ... }:

{
  home.file = {
    ".config/hypr/bin/volume.sh" = {
      source = ../scripts/volume.sh;
      executable = true;
    };
    ".config/hypr/bin/brightness.sh" = {
      source = ../scripts/brightness.sh;
      executable = true;
    };
    ".config/hypr/bin/audio.sh" = {
      source = ../scripts/audio.sh;
      executable = true;
    };
    ".config/hypr/bin/cpu.sh" = {
      source = ../scripts/cpu.sh;
      executable = true;
    };
    # ".config/hypr/bin/lid-handler.sh" = {
    #   source = ../scripts/lid-handler.sh;
    #   executable = true;
    # };
  };
}
