{ pkgs, pkgs-unstable, lib, ... }:

# Agent skills for Pi (~/.agents/skills) and Claude Code (~/.claude/skills)
# from pinned upstream sources, plus the global Pi agent instructions
# (~/.pi/agent/AGENTS.md = principles + educational rule + CodeGraph's block), so the whole agent setup is
# declarative instead of `npx skills add ... -g`.
#
# Bump a source with:
#   nix store prefetch-file --unpack --json <codeload tar.gz url>
# and update rev + hash together.

let
  sources = {
    ponytail = pkgs.fetchFromGitHub {
      owner = "DietrichGebert";
      repo = "ponytail";
      rev = "ebd8654c2c627f721eb8f9c0d1bd4090a29f9e10";
      hash = "sha256-5m6JW3U6EMYUg4YVLh7nRRTWGY3shrFQ0wK0bediVFc=";
    };
    # caveman = pkgs.fetchFromGitHub {
    #   owner = "JuliusBrussee";
    #   repo = "caveman";
    #   rev = "b89752f6bca5a26bfde8b019813554241800ca99";
    #   hash = "sha256-P4mDycyDkmIAnuT4mA68551lfg3YdZiJQMYiOWeg68U=";
    # };
    agent-skills = pkgs.fetchFromGitHub {
      owner = "addyosmani";
      repo = "agent-skills";
      rev = "e997ac5b9a74eab332d5e9793bb38a38c8cfdd74";
      hash = "sha256-ojE2FGwmmWn3Q3eJ3AdNBUpa7E/He3Chkp7EpbYAnYc=";
    };
  };

  # One directory per skill from ponytail and agent-skills (caveman stays
  # out). agent-skills' own skill pack must stay in here too: its 10
  # commands below invoke these skills by name (e.g. "Invoke the
  # agent-skills:spec-driven-development skill"), so dropping the pack
  # breaks the commands, not just the skill list.
  skills = pkgs.runCommandLocal "agent-skills" { } ''
    mkdir -p $out
    for repo in ${sources.ponytail} ${sources.agent-skills}; do
      for dir in "$repo"/skills/*/; do
        if [ -f "$dir/SKILL.md" ]; then cp -r "$dir" $out/; fi
      done
    done
    test -f $out/ponytail/SKILL.md
    test -f $out/using-agent-skills/SKILL.md
  '';

  # agent-skills' 10 lifecycle slash commands (/spec, /plan, /build, /test, ...).
  # Namespaced under agent-skills/ so they land as /agent-skills:test etc,
  # per upstream's own advice, to dodge any existing same-named command.
  commands = pkgs.runCommandLocal "agent-skills-commands" { } ''
    mkdir -p $out/agent-skills
    cp ${sources.agent-skills}/.claude/commands/*.md $out/agent-skills/
    test -f $out/agent-skills/test.md
  '';

  # Same generated text Pi and Claude Code get, see codegraph.nix.
  codegraphInstructions = pkgs.callPackage ./codegraph.nix {
    codegraph = pkgs-unstable.codegraph;
  };

  shared = import ./agent-context.nix;

  # Pi has no rules/ dir, so the educational rule is appended to AGENTS.md.
  piAgents = pkgs.runCommandLocal "pi-AGENTS.md" { } ''
    cat ${pkgs.writeText "pi-agents-base.md" (shared.principles + "\n" + shared.educationalBody)} > $out
    echo >> $out
    cat ${codegraphInstructions} >> $out
  '';
in
{
  # `npx skills add` already put real files in these dirs; remove that copy
  # once (only if it is not already our symlink) so the store path can take
  # over. Anything installed there by hand is nix-managed from now on.
  home.activation.cleanAdhocSkills = lib.hm.dag.entryBefore [ "linkGeneration" ] ''
    for dir in "$HOME/.agents/skills" "$HOME/.claude/skills"; do
      if [ -d "$dir" ] && [ ! -L "$dir" ]; then
        run rm -rf "$dir"
      fi
    done
  '';

  home.file = {
    # force: skip the collision check on those existing directories.
    # Pi reads ~/.agents/skills, Claude Code reads ~/.claude/skills.
    ".agents/skills" = {
      source = skills;
      force = true;
    };
    ".claude/skills" = {
      source = skills;
      force = true;
    };
    ".claude/commands" = {
      source = commands;
      recursive = true;
      force = true;
    };
    ".pi/agent/AGENTS.md".source = piAgents;
  };
}
