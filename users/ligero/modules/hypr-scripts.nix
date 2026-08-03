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
  };
}
