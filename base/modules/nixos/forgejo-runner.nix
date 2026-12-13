{ pkgs, lib, ... }:

{
  services.forgejo-runner = {
    package = pkgs.forgejo-runner;
    instances.codeberg = {
      enable = true;
      settings = {
        runner.labels = [
          "bun:docker://oven/bun:latest"
          "nixos:docker://nixos/nix:latest"
          "deploy:host"
        ];
        server.connections.default = {
          url = "https://codeberg.org/";
          uuid = "78f9fb0c-b0bc-4840-8a32-22dd73e5033f";
        };
      };
      # File must contain only the runner token (no `TOKEN=` prefix).
      secrets.server.connections.default.token_url = "/var/lib/secrets/forgejo-runner.env";
    };
  };

  networking.firewall.trustedInterfaces = [ "br-+" ];
}
