{
  config,
  lib,
  ...
}:

{
  programs.dank-calendar = {
    enable = true;
    systemd.enable = true;
  };
}
