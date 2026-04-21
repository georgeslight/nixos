{
  pkgs,
  pkgs-unstable,
  ...
}:

{
  programs.hyprland = {
    enable = true;
    xwayland.enable = true;
  };

  environment.systemPackages = with pkgs; [
    pkgs-unstable.elephant
    hyprland-workspaces
    hyprsome
    hyprshot
  ];

  programs.zsh = {
    enable = true;
    shellInit = ''
      if [ "$(tty)" = "/dev/tty1" ]; then
        exec hyprland
      fi
    '';
  };
}
