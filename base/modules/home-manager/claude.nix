{
  config,
  pkgs,
  pkgs-unstable,
  ...
}:

let
  shared = import ./agent-context.nix;

  educationalModeText = ''
    ---
    name: educational-mode
    description: Write a teaching write-up after finishing a task, breaking the work down in plain language
    ---

  '' + shared.educationalBody;

  # Shell injection (!`...`) runs before the model sees the prompt, so the
  # ticket is always fetched; a rules/ file was ignored by /code-review.
  jiraReviewText = ''
    ---
    description: Code review with the Jira ticket of the current branch as context
    argument-hint: "[low|medium|high|xhigh] [target]"
    allowed-tools: Bash(git branch:*), Bash(jira get:*), Skill
    ---

    Branch: !`git branch --show-current`

    Jira ticket (from the branch name; empty or an error means no ticket context):

    !`k=$(git branch --show-current | grep -oE '[A-Z][A-Z0-9]+-[0-9]+' | head -1); [ -n "$k" ] && jira get "$k" 2>&1 | head -200`

    Now invoke the `code-review` skill via the Skill tool with args: $ARGUMENTS

    Treat the ticket above as the intended behavior: flag changes that miss or contradict
    it, and scope creep beyond it. Pass the ticket text along to any reviewer subagents.
    Start the output with one line naming the ticket, or saying none was found.
  '';

  claudeContext = pkgs.writeText "claude-code-context.md" shared.principles;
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
  home.file."${config.home.homeDirectory}/.claude/commands/review.md".text = jiraReviewText;
}
