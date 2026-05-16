{ pkgs, lib, ... }:

{
  virtualisation.podman.enable = true;

  services.gitea-actions-runner = {
    package = pkgs.forgejo-runner;
    instances.codeberg = {
      enable = true;
      name = "dell-xps";
      url = "https://codeberg.org/";
      token = "unused";
      labels = [
        "bun:docker://oven/bun:latest"
        "nixos:docker://nixos/nix:latest"
        "deploy:host"
      ];
      settings = {
        server.connections.codeberg = {
          url = "https://codeberg.org/";
          uuid = "78f9fb0c-b0bc-4840-8a32-22dd73e5033f";
          token = "b61ed1961a737a36185785f4fb26778cfc089949";
        };
        runner.labels = [
          "bun:docker://oven/bun:latest"
          "nixos:docker://nixos/nix:latest"
          "deploy:host"
        ];
      };
    };
  };

  systemd.services."gitea-runner-codeberg".serviceConfig = {
    ExecStartPre = lib.mkForce (pkgs.writeShellScript "noop" "exit 0");
    NoNewPrivileges = lib.mkForce false;
    RuntimeDirectory = "gitea-runner-podman";
    Environment = "XDG_RUNTIME_DIR=/run/gitea-runner-podman";
  };

  networking.firewall.trustedInterfaces = [ "br-+" ];
}
