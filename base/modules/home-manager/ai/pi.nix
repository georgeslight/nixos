{
  config,
  lib,
  pkgs,
  pkgs-unstable,
  ...
}:

let
  cfg = config.ligero.pi;

  codegraphInstructions = pkgs.callPackage ./codegraph.nix { codegraph = pkgs-unstable.codegraph; };

  # "direct" exposure: Pi's default (codemode) never declares the tools to the model.
  # Absolute path: Pi spawns the server without a shell PATH.
  mcpConfig = {
    mcpServers.codegraph = {
      type = "stdio";
      command = "${pkgs-unstable.codegraph}/bin/codegraph";
      args = [
        "serve"
        "--mcp"
      ];
      exposure = "direct";
      description = "Semantic code graph: symbols, call paths, and source for this repo";
    };
  };

  # Discovered via ~/.pi/agent/extensions/*/package.json.
  pi-deepseek-cache-src = pkgs.fetchurl {
    url = "https://registry.npmjs.org/pi-deepseek-cache/-/pi-deepseek-cache-0.6.2.tgz";
    hash = "sha256-TkbTBaugIdkXDhO3XgMx+vfzU/M7ZXRIqGKDB++7KcU=";
  };

  pi-deepseek-cache = pkgs.runCommandLocal "pi-deepseek-cache-0.6.2" { } ''
    mkdir -p $out
    tar xzf ${pi-deepseek-cache-src} --strip-components=1 -C $out
  '';
in
{
  options.ligero.pi = {
    enable = lib.mkEnableOption "Pi coding agent";

    codegraph = {
      enable = lib.mkEnableOption "wire CodeGraph into Pi (package, MCP server)" // {
        default = true;
      };
    };
  };

  config = lib.mkIf cfg.enable {
    home.packages = [ pkgs-unstable.pi-coding-agent ];

    # Read-only store symlink, so `pi mcp add` cannot edit it.
    home.file.".pi/agent/mcp.json" = lib.mkIf cfg.codegraph.enable {
      text = builtins.toJSON mcpConfig;
    };

    home.file.".pi/agent/extensions/pi-deepseek-cache".source = pi-deepseek-cache;

    home.file.".pi/agent/AGENTS.md".source = pkgs.runCommandLocal "pi-AGENTS.md" { } ''
      cat ${pkgs.writeText "principles.md" (import ./agent-context.nix).principles} ${codegraphInstructions} > $out
    '';
  };
}
