{ pkgs, ... }:

{
  # Enable NetworkManager
  networking.networkmanager.enable = true;

  # Enable proprietery firmware
  hardware.enableRedistributableFirmware = true;

  environment.pathsToLink = [ "/share/applications" "/share/xdg-desktop-portal" ];

  environment.systemPackages = with pkgs; [
    gnome-tweaks
  ];

  # services.gnome = {
  #   glib-networking.enable = true;
  #   gnome-settings-daemon.enable = true;
  #   gnome-keyring.enable = true;
  # };
}
