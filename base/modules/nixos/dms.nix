{
  ...
}:

{
  # System services the DMS shell relies on. DMS itself is installed by
  # base/modules/user.nix and started from the stowed user systemd unit.
  security.polkit.enable = true;
  services.power-profiles-daemon.enable = true;
  services.geoclue2.enable = true;
  services.accounts-daemon.enable = true;
}
