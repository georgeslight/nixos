{ config, pkgs, pkgs-unstable, ... }:

{
  programs.zed-editor = {
    enable = true;
    package = pkgs-unstable.zed-editor;

    userSettings = {
      helix_mode = true;
      vim_mode = false;
      base_keymap = "JetBrains";
      icon_theme = "Catpuccin Icons";
      theme = {
        mode = "dark";
        light = "Tokyo Night Dark";
        dark = "Tokyo Night Dark";
      };
      telemetry = {
        metrics = false;
      };
    };

    extensions = [
      "tokyo-night-dark"
      "catppuccin-icons"
      "golangci-lint"
    ];
  };
}
