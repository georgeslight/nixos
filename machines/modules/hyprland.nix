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

  networking.wireless.iwd.enable = true;

  environment.systemPackages = with pkgs; [
    pkgs-unstable.elephant
    hyprland-workspaces
    hyprsome
    hyprshot
    iwd
  ];

  programs.zsh = {
    enable = true;
    shellInit = ''
      if [ "$(tty)" = "/dev/tty1" ]; then
        exec start-hyprland
      fi
    '';
  };
}
