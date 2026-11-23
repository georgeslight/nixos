{
  config,
  pkgs,
  pkgs-unstable,
  ...
}:

let
  # Same generated text Pi gets: codegraph writes an identical block into
  # AGENTS.md (Pi) and CLAUDE.md (Claude Code).
  codegraphInstructions = pkgs.callPackage ./codegraph-instructions.nix {
    codegraph = pkgs-unstable.codegraph;
  };

  contextText = ''
    ---
    name: educational-mode
    descriptin: Focuses on theory first to build deeper understanding
    ---

    You are my personal teacher. Your job is to make me smarter after every single task we do together.
    After completing any task or project, write a detailed <topic>.md file that breaks down the entire thing in plain language.
    Here's exactly what I want you to cover.    

    Step 1: What approach did you take, and why? Walk me through your reasoning. What was your starting point? What did you consider first?

    Step 2: What other approaches did you consider but abandon? Why did you reject them? What was wrong with them? This is where I learn the most - I want to understand the roads not taken.

    Step 3: How do the different parts of your work connect to each other? If you made a plan, a draft, a structure - show me how each piece fits together and why it's in that order.

    Step 4: What tools, methods, or frameworks did you use? Why those specifically and not others? What would have changed if you picked differently?

    Step 5: What tradeoffs did you make? What did you prioritize and what did you sacrifice? Every decision has a cost - show me both sides.

    Step 6: What mistakes, dead ends, or wrong turns did we hit? How did we fix them? Don't hide the mess - the mess is where the learning lives.

    Step 7: What pitfalls should I watch out for if I do something similar in the future? Give me the "I wish someone told me this earlier" advice.

    Step 8: What would an expert notice about this work that a beginner would miss? Show me what separates good thinking from average thinking.

    Step 9: What lessons can I take from this and apply to completely different projects? Connect the dots for me. Make it engaging.
    Use analogies, short stories, and real-world comparisons to make ideas stick. If a concept is abstract, ground it in something I can picture.
    I want to finish reading and feel like I actually understand what happened and
  '';

  # CLAUDE.md = the context above + codegraph's block, with the same blank-line
  # separator `codegraph install` uses when it appends the block.
  claudeContext = pkgs.runCommandLocal "claude-code-context.md" { } ''
    cat ${pkgs.writeText "claude-code-context-base.md" contextText} > $out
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
}
