{
  config,
  lib,
  pkgs,
  pkgs-unstable,
  ...
}:

# Pi coding agent plus optional CodeGraph wiring. Mirrors what codegraph's
# `install --target=pi` produces (installer/targets/pi.js, present since 1.6.3),
# but declaratively: those files are read-only store symlinks, and the installer
# writes through symlinks into the store, which cannot work here.
#
# Docs: https://github.com/earendil-works/pi/blob/main/packages/coding-agent/docs/mcp.md

let
  cfg = config.ligero.pi;

  # Matches `codegraph install --print-config pi` (same command/args/exposure,
  # per getStdioServerConfig()), plus two additions: exposure = "direct" is
  # required because Pi's default, codemode, never declares the tools to the
  # model; and an absolute path because Pi spawns the server without inheriting
  # a shell PATH. `description` surfaces the server in Pi's system prompt.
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
    home.packages = [
      pkgs-unstable.pi-coding-agent
    ]
    ++ lib.optional cfg.codegraph.enable pkgs-unstable.codegraph;

    # Store symlink: `pi mcp add` cannot edit it. AGENTS.md is written by
    # skills.nix, together with the skills themselves.
    home.file = lib.mkIf cfg.codegraph.enable {
      ".pi/agent/mcp.json".text = builtins.toJSON mcpConfig;
    };
  };
}
