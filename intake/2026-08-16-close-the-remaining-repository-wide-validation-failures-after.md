---
genre: intake
id: 2026-08-16-close-the-remaining-repository-wide-validation-failures-after
intake: 2026-08-16-close-the-remaining-repository-wide-validation-failures-after
created: '2026-08-16'
updated: '2026-08-16'
status: PROMOTED
resolved_by: "ruling: 234"
---

> **DISPOSITION (2026-08-16, RULING-234).** Problem 1 (coverage) converted as stated —
> charters a new stream, `quackverse-coverage-90`. Problem 2's diagnosis was STALE: live
> measurement this session shows `make typecheck` no longer aborts (RULING-111 s1's
> Option D already restored full mypy scope, config-only, landed on `main` before this
> intake was filed) and RULING-232 already dispositioned the hyphenated-directory N999
> lint finding via scoped ignore, explicitly declining a restructure. The 842 live mypy
> errors this session found are ordinary backlog, assigned to `quackverse-lint-mypy-backlog`
> as its next round. `repo-restructure` is NOT chartered — see RULING-234 s1-s2 for why
> reopening it now would be building against bytes a live run already falsifies. Read
> RULING-234 in full before treating this WHAT section as current.

WHAT:
Close the remaining repository-wide validation failures after the lint/test-fast cleanup wave. The repository is now at 0 Ruff lint errors and 0 pytest failures under make test-fast, independently verified on a fresh clone, but the full validation surface is still not green.

Address both remaining problems:

1. Full test gate / coverage
   - make test currently fails because repository coverage is approximately 75.45%, below the required 90% threshold.
   - Determine the actual coverage deficit by package/module.
   - Add meaningful tests for currently under-covered production behavior rather than weakening, bypassing, excluding, or lowering the coverage requirement merely to make the gate pass.
   - Preserve the now-green make lint and make test-fast state.
   - Target: make test passes normally with the existing intended coverage policy.

2. Typecheck / repository structure
   - make typecheck currently aborts because of the pre-existing hyphenated quack-core directory/repository structure issue.
   - Existing governance has already identified/routed this problem through RULING-111 / RULING-232 and the associated repo-restructure charter.
   - Do not paper over the structural issue with ad-hoc typechecker ignores or local hacks.
   - Carry the routed repository restructure through to implementation, updating imports, paths, tooling, package configuration, CI/gates, tests, documentation, and other consumers as necessary.
   - Target: make typecheck executes successfully and passes on the canonical repository layout.

Acceptance criteria:

- make lint passes with 0 errors.
- make test-fast passes with 0 failures.
- make test passes, including the intended 90% coverage gate.
- make typecheck runs to completion and passes.
- Validate the final state on a completely fresh clone from the canonical remote, not only in an existing worktree.
- Do not weaken existing gates or silently redefine their semantics to obtain green output.
- Follow existing QuackVerse governance/rulings where they already determine the architectural direction.
- Any newly discovered architectural ambiguity that cannot be resolved from existing rulings must be explicitly routed rather than guessed.

WHY:


DONE WHEN:


NOT THIS:


CONTEXT:
