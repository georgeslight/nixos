{
  config,
  pkgs,
  pkgs-unstable,
  ...
}:

let
  shared = import ./agent-context.nix;

  codegraphInstructions = pkgs.callPackage ./codegraph.nix { codegraph = pkgs-unstable.codegraph; };

  postgresMcp = pkgs.writeShellScript "postgres-mcp" ''
    url="$(< "$HOME/.config/mcp/postgres-url")"
    exec ${pkgs.nodejs_22}/bin/npx -y @modelcontextprotocol/server-postgres "$url"
  '';

  claudeContext = pkgs.runCommandLocal "claude-code-context.md" { } ''
    cat ${pkgs.writeText "principles.md" shared.principles} ${codegraphInstructions} > $out
  '';
in
{

  home.packages = [
    pkgs.nodejs_22
    pkgs.python3
  ];

  programs.claude-code = {
    enable = true;
    package = pkgs-unstable.claude-code;

    # The module only symlinks `context` for path literals, so CLAUDE.md is set below.
    context = "";

    mcpServers.codegraph = {
      type = "stdio";
      command = "${pkgs-unstable.codegraph}/bin/codegraph";
      args = [
        "serve"
        "--mcp"
      ];
      alwaysLoad = true;
    };

    mcpServers.postgres = {
      type = "stdio";
      command = "${postgresMcp}";
    };
  };

  home.file."${config.home.homeDirectory}/.claude/CLAUDE.md".source = claudeContext;
}
