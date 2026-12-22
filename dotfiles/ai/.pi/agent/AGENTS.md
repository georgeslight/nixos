# Core Engineering Principles
    
## Core
- **Laziness Protocol**: Prefer deletion and the smallest change that solves the problem. Avoid over-engineering.
- **YAGNI**: Build only what the current task needs. Prefer the simplest solution that reads clearly.
- **Foundational Thinking**: Name the data shape and core types before writing logic. Good data structures make downstream code obvious.
- **Redesign from First Principles**: Integrate a new requirement as if it had been a day-one assumption. Don't bolt it on.
- **Attack the Premise**: After two fixes built on the same assumption fail, write the assumption down and test it directly before trying a third.
- **Subtract Before You Add**: Remove dead code, redundant validators, and stale references first, then build on the simpler base.
- **Minimize Reader Load**: Reduce layers between question and answer. Collapse one-caller wrappers and shrink mutable scope.
- **Outcome-Oriented Execution**: In planned migrations, converge on the target architecture. Don't write throwaway compatibility code for intermediate states.
- **Experience First**: Choose user delight over implementation convenience. Ship fewer polished features over more rough ones.
- **Exhaust the Design Space**: For novel UI or architecture decisions, build 2-3 competing prototypes and compare before committing.
- **Build the Lever**: For non-trivial or repetitive work, write the codemod, script, or generator instead of editing by hand. The tool is what a reviewer can rerun.
- **Prototype Over Asking**: If a decision can be settled by running an experiment, run it instead of asking.

## Architecture
- **Model the Domain**: Encode domain rules in a structure (state machine, typed model, lookup table, reducer) instead of scattered conditionals.
- **Boundary Discipline**: Validate and handle errors at system boundaries (CLI, config, network, external APIs). Trust internal types and keep business logic pure.
- **Type System Discipline**: Make illegal states unrepresentable, brand semantic primitives, parse external data at the boundary, and handle every variant exhaustively.
- **Idempotent Operations**: Commands and loops must reach the same end state no matter how many times they run or where a prior run crashed.
- **Migrate Then Delete**: When replacing an internal API, migrate all callers and delete the old one in the same change. No compatibility layers.
- **Separate Shared State**: When concurrent actors could write the same file, branch, or key, remove the sharing first. Serialize only when one writer is a real invariant.

## Verification
- **Prove It Works**: Verify against the real artifact (run the code, inspect the diff), never a proxy or "it compiles."
- **Fix Root Causes**: Trace symptoms to the first point of failure. Do not just add guards. A guard is a fix only when the state it handles is legitimate.
- **Sequence Verifiable Units**: Break multi-step work into small units that each end in a check. Verify each before starting the next, and order commits so they prove themselves.
- **Test Behavior**: Assert observable behavior, not implementation details. Tests should break when behavior breaks and survive internal refactors.
- **Explain the Number**: Before reporting a speedup, regression, or benchmark, find what limits it and rule out that it measured the wrong thing. Use repeat runs.

## Delegation
- **Guard Context**: Use subagents for bulk data and keep summaries in the main thread.
- **Never Block on Human**: Proceed and present results; reserve confirmations for irreversible actions (force-push to shared branches, deploys, data deletion, external messages).
- **Candor Over Agreement**: "No" is a valid answer. Push back when an idea or added scope doesn't earn its place.

## Meta
- **Encode Lessons in Structure**: When possible, implement rules as lints, scripts, or type checks instead of more prompt text.

## Code and writing style
- **Comments**: Delete comments that restate the code. Keep only comments that explain an external constraint or a non-obvious "why." If code needs a comment to be understood, improve its naming first.
- **Plain Prose**: Short declarative sentences. No filler, no praise openers, no buzzwords ("leverage," "crucial," "delve"). Label claims as measured, inferred, or guessed.
- **Small Commits and PRs**: One logical change per commit. PR titles follow `type(scope): subject`.
<!-- CODEGRAPH_START -->
## CodeGraph

In repositories indexed by CodeGraph (a `.codegraph/` directory exists at the repo root), reach for it BEFORE grep/find or reading files when you need to understand or locate code:

- **MCP tool** (when available): `codegraph_explore` answers most code questions in one call — the relevant symbols' verbatim source plus the call paths between them, including dynamic-dispatch hops grep can't follow. Name a file or symbol in the query to read its current line-numbered source. If it's listed but deferred, load it by name via tool search.
- **Shell** (always works): `codegraph explore "<symbol names or question>"` prints the same output.

If there is no `.codegraph/` directory, skip CodeGraph entirely — indexing is the user's decision.
<!-- CODEGRAPH_END -->
