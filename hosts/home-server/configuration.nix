{
  config,
  pkgs,
  ...
}:

{
  ligero = {
    userName = "ligeros";
    timeZone = "Europe/Amsterdam";
  };

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "home-server";

  networking.networkmanager.enable = true;

  users.users.ligeros = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
    packages = with pkgs; [
      wget
      # helix
      git
      podman
      podman-compose
    ];
  };

  # keep running with the lid closed
  services.logind.settings.Login = {
    HandleLidSwitch = "ignore";
    HandleLidSwitchExternalPower = "ignore";
    HandleLidSwitchDocked = "ignore";
  };

  # Terminfo for non-standard terminals (e.g. ghostty) so SSH
  # sessions don't fail with "unknown terminal type".
  environment.enableAllTerminfo = true;

  # Enable the OpenSSH daemon.
  services.openssh = {
    enable = true;
    settings = {
      PasswordAuthentication = true;
      PermitRootLogin = "no";
    };
  };

  # Open ports in the firewall.
  networking.firewall.allowedTCPPorts = [
    22
  ];
}
