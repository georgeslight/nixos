{ pkgs, codegraph }:

# Text `codegraph install` appends to CLAUDE.md / AGENTS.md. The greps fail the
# build if the export moves.
pkgs.runCommandLocal "codegraph.md" { } ''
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
