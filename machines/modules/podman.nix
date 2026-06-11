{ pkgs, ... }:

{
  virtualisation.containers.enable = true;
  virtualisation = {
    podman = {
      enable = true;
      dockerCompat = true; # docker alias for podman
      defaultNetwork.settings.dns_enabled = true; # required for containers under podma-compose to be able to talk to each other
    };
  };
  environment.systemPackages = with pkgs; [
    dive
    podman-tui
    docker-compose
  ];
}
