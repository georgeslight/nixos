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
      helix
      git
    ];
  };

  # keep running with the lid closed
  services.logind.settings.Login = {
    HandleLidSwitch = "ignore";
    HandleLidSwitchExternalPower = "ignore";
    HandleLidSwitchDocked = "ignore";
  };

  # Enable the OpenSSH daemon.
  services.openssh = {
    enable = true;
    settings = {
      PasswordAuthentication = true;
      PermitRootLogin = "no";
    };
  };

  # OpenCloud - file sync & sharing (Nextcloud/oCIS successor).
  # Serves self-signed HTTPS on port 9200. Initial admin password is
  # generated on first start; read it on the server with:
  #   sudo grep admin_password /etc/opencloud/opencloud.yaml
  services.opencloud = {
    enable = true;
    address = "0.0.0.0";
    url = "https://home-server.fritz.box:9200";
  };

  # Web UI on http://home-server.fritz.box:2283
  # Pulls in its own PostgreSQL + Redis automatically.
  # Photos stored under /var/lib/immich.
  services.immich = {
    enable = true;
    host = "0.0.0.0";
    openFirewall = true; # opens 2283
  };

  # Open ports in the firewall.
  networking.firewall.allowedTCPPorts = [ 22 9200 ];

  # This option defines the first version of NixOS you have installed on this particular machine,
  # and is used to maintain compatibility with application data (e.g. databases) created on older NixOS versions.
  # Do NOT change this value after the initial install.
  system.stateVersion = "26.05"; # Did you read the comment?
}
