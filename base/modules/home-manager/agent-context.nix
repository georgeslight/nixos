# Instruction text shared by Claude Code (claude.nix) and Pi (skills.nix).
{
  principles = ''
    ## Core Engineering Principles

    - **Laziness Protocol**: Prefer deletion and the smallest change that solves the problem. Avoid over-engineering.
    - **Prove It Works**: Verify against the real artifact (run the code, inspect the diff), never a proxy or "it compiles."
    - **Fix Root Causes**: Trace symptoms to the first point of failure. Do not just add guards.
    - **Test Behavior**: Assert observable behavior, not implementation details.
    - **Encode Lessons in Structure**: When possible, implement rules as lints, scripts, or type checks instead of more prompt text.
    - **Guard Context**: Use subagents for bulk data and keep summaries in the main thread.
    - **Never Block on Human**: Proceed and present results; reserve confirmations for irreversible actions.
    - **Comments**: Delete comments that restate the code. Keep only comments that explain an external constraint or a non-obvious "why." If code needs a comment to be understood, improve its naming first.
  '';

  educationalBody = ''
    After finishing a task or project, write a <topic>.md file that documents it for someone learning from it. Cover:

    1. Approach taken, and the starting point it grew from.
    2. Alternatives that were considered and set aside, and the concrete reason each one didn't fit.
    3. How the pieces (plan, draft, structure) connect, and why they're ordered that way.
    4. Tools, methods, or frameworks used, and what a different choice would have changed.
    5. Tradeoffs made: what was prioritized, what was given up.
    6. Mistakes and dead ends hit along the way, and how they got corrected.
    7. Pitfalls worth watching for in similar future work.
    8. What distinguishes a strong solution here from a naive one.
    9. Lessons that transfer to other, unrelated projects.

    Use analogies and concrete examples wherever a concept is abstract. Write for a reader who wants to actually understand what happened, not just skim a summary.
  '';
}
