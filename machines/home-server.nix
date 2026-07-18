{ pkgs, ... }:

{
  imports = [
    ./home-server-hardware.nix
  ];

  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "home-server";

  # Configure network connections interactively with nmcli or nmtui.
  networking.networkmanager.enable = true;

  time.timeZone = "Europe/Amsterdam";

  # Define a user account. Don't forget to set a password with 'passwd'.
  users.users.ligeros = {
    isNormalUser = true;
    extraGroups = [ "wheel" ]; # Enable 'sudo' for the user.
    packages = with pkgs; [
      wget
      helix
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

  system.stateVersion = "26.05";
}
