{
  config,
  pkgs,
  pkgs-unstable,
  ...
}:

let
  # Same generated text Pi gets: codegraph writes an identical block into
  # AGENTS.md (Pi) and CLAUDE.md (Claude Code).
  codegraphInstructions = pkgs.callPackage ./codegraph.nix {
    codegraph = pkgs-unstable.codegraph;
  };

  shared = import ./agent-context.nix;

  educationalModeText = ''
    ---
    name: educational-mode
    description: Write a teaching write-up after finishing a task, breaking the work down in plain language
    ---

  '' + shared.educationalBody;

  # CLAUDE.md = the context above + codegraph's block, with the same blank-line
  # separator `codegraph install` uses when it appends the block.
  claudeContext = pkgs.runCommandLocal "claude-code-context.md" { } ''
    cat ${pkgs.writeText "claude-code-context-base.md" shared.principles} > $out
    echo >> $out
    cat ${codegraphInstructions} >> $out
  '';
in
{

  home.packages = [
    # pkgs-unstable.graphify
    pkgs.nodejs_22
    pkgs.python3
  ];

  programs.claude-code = {
    enable = true;
    package = pkgs-unstable.claude-code;

    # `context` is a string option: the module only symlinks it when it is a
    # path *literal* (`lib.isPath`), and a derivation is not. Left empty, and
    # CLAUDE.md is declared below so the generated file is used verbatim.
    context = "";

    # Equivalent of `codegraph install --target=claude --location=global`,
    # minus the ~/.claude/settings.json permissions entry (this module owns that
    # file). Home Manager ships mcpServers as a --plugin-dir plugin, so
    # ~/.claude.json is never rewritten.
    mcpServers.codegraph = {
      type = "stdio";
      command = "${pkgs-unstable.codegraph}/bin/codegraph";
      args = [
        "serve"
        "--mcp"
      ];
      alwaysLoad = true;
    };
  };

  home.file."${config.home.homeDirectory}/.claude/CLAUDE.md".source = claudeContext;
  home.file."${config.home.homeDirectory}/.claude/rules/educational-mode.md".text =
    educationalModeText;
}
