{
  ...
}:

{
  # System services the DMS shell relies on. DMS itself is enabled via the
  # home-manager module (programs.dank-material-shell); these provide the
  # D-Bus backends it talks to.
  security.polkit.enable = true;
  services.power-profiles-daemon.enable = true;
  services.geoclue2.enable = true;
  services.accounts-daemon.enable = true;
}
