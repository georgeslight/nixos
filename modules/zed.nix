{
  config,
  pkgs,
  pkgs-unstable,
  ...
}:

let
  # Wrap Zed with the PATH that includes delve and go
  zed-wrapped = pkgs.writeShellScriptBin "zed" ''
    export PATH="${pkgs.go}/bin:${pkgs.delve}/bin:$PATH"
    exec ${pkgs-unstable.zed-editor}/bin/zed "$@"
  '';
in
{
  # Use the wrapped version as the default 'zed' command
  home.packages = [ zed-wrapped ];

  programs.zed-editor = {
    enable = true;
    package = pkgs-unstable.zed-editor;

    userSettings = {
      helix_mode = true;
      vim_mode = false;
      base_keymap = "JetBrains";
      icon_theme = "Catppuccin Mocha";
      theme = "Tokyo Night Storm";
      telemetry.metrics = false;
    };

    extensions = [
      "tokyo-night"
      "catppuccin-icons"
      "golangci-lint"
    ];
  };
}
