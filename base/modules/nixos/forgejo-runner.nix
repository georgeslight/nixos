{ pkgs, lib, ... }:

{
  services.gitea-actions-runner = {
    package = pkgs.forgejo-runner;
    instances.codeberg = {
      enable = true;
      name = "fw13";
      url = "https://codeberg.org/";
      tokenFile = "/var/lib/secrets/forgejo-runner.env"; # TOKEN=<registration token>
      labels = [
        "bun:docker://oven/bun:latest"
        "nixos:docker://nixos/nix:latest"
        "deploy:host"
      ];
      settings = {
        runner.labels = [
          "bun:docker://oven/bun:latest"
          "nixos:docker://nixos/nix:latest"
          "deploy:host"
        ];
      };
    };
  };

  networking.firewall.trustedInterfaces = [ "br-+" ];
}
