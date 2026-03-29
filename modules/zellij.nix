{ config, pkgs, ... }:

{
  programs.zellij = {
    enable = true;
    settings = {
      theme = "tokyo-night";
      default_mode = "locked";
      pane_frames = false;
    };
  };
}
