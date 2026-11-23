{
  pkgs,
  codegraph,
}:

# CodeGraph's agent instructions, extracted from the pinned package instead of
# hand-copied, so a codegraph bump updates AGENTS.md / CLAUDE.md automatically.
#
# The text is the CODEGRAPH_INSTRUCTIONS_BLOCK export of
# `installer/instructions-template.js` — exactly what `codegraph install`
# appends to AGENTS.md (Pi) or CLAUDE.md (Claude Code) for every target.
# The greps fail the build if the export moves or gets renamed, instead of
# silently shipping a stale/empty block.
pkgs.runCommandLocal "codegraph-instructions.md" { } ''
  ${pkgs.nodejs}/bin/node -e '
    process.stdout.write(
      require("${codegraph}/lib/codegraph/lib/dist/installer/instructions-template.js")
        .CODEGRAPH_INSTRUCTIONS_BLOCK + "\n"
    )
  ' > $out
  grep -q '^<!-- CODEGRAPH_START -->' $out
  grep -q '^<!-- CODEGRAPH_END -->' $out
  grep -q 'codegraph_explore' $out
''
