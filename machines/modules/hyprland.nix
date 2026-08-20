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

  # NetworkManager manages WiFi via its default wpa_supplicant backend. It
  # also provides the D-Bus API that wayle's network module needs.
  networking.networkmanager.enable = true;

  # upower provides the D-Bus API that wayle's battery module needs.
  services.upower.enable = true;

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
        exec start-hyprland
      fi
    '';
  };
}
