{ pkgs, ... }:

{
  virtualisation.containers.enable = true;
  virtualisation = {
    podman = {
      enable = true;
      dockerCompat = true; # docker alias for podman
      dockerSocket.enable = true;
      defaultNetwork.settings.dns_enabled = true; # required for containers under podma-compose to be able to talk to each other
    };
  };
  environment.systemPackages = with pkgs; [
    dive
    podman-tui
    # lazydocker
    docker-compose
    podman-compose
    podman-desktop
  ];
}
