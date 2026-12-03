{ pkgs, lib, ... }:

let
  sources = {
    agent-skills = pkgs.fetchFromGitHub {
      owner = "addyosmani";
      repo = "agent-skills";
      rev = "e997ac5b9a74eab332d5e9793bb38a38c8cfdd74";
      hash = "sha256-ojE2FGwmmWn3Q3eJ3AdNBUpa7E/He3Chkp7EpbYAnYc=";
    };
    pstack = pkgs.fetchFromGitHub {
      owner = "cursor";
      repo = "plugins";
      rev = "b7b93c36be9bcc36a74db438e0fd385d660bc559";
      hash = "sha256-hWAEifOG9l+73lmokGB8ZPB45i9t7WR0jGMJSv6bkB4=";
    };
  };

  pstackSkills = [ "bro" "how" "in-your-own-words" "tdd" "teach" "unslop" "why" ];

  skills = pkgs.runCommandLocal "agent-skills" { } ''
    mkdir -p $out
    cp -r ${sources.agent-skills}/skills/*/ $out/
    for s in ${lib.concatStringsSep " " pstackSkills}; do
      cp -r ${sources.pstack}/pstack/skills/$s $out/$s
    done
    test -f $out/using-agent-skills/SKILL.md
    test -f $out/unslop/SKILL.md
  '';

  commands = pkgs.runCommandLocal "agent-skills-commands" { } ''
    mkdir -p $out
    cp ${sources.agent-skills}/.claude/commands/*.md $out/
    chmod -R u+w $out
    # Upstream is a plugin named `agent-skills`, so it addresses skills as
    # `agent-skills:<name>`. These copies sit next to flat skill names.
    sed -i 's/agent-skills://g' $out/*.md
    test -f $out/spec.md
    ! grep -rq 'agent-skills:' $out
  '';

in
{
  # Replace real dirs left by `npx skills add` with the store symlink.
  home.activation.cleanAdhocSkills = lib.hm.dag.entryBefore [ "linkGeneration" ] ''
    for dir in "$HOME/.agents/skills" "$HOME/.claude/skills"; do
      if [ -d "$dir" ] && [ ! -L "$dir" ]; then
        run rm -rf "$dir"
      fi
    done
  '';

  home.file = {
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
    ".pi/agent/prompts" = {
      source = commands;
      force = true;
    };
  };
}
