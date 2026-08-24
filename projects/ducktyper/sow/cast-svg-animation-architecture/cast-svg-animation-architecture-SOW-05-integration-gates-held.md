---
sow: cast-svg-animation-architecture
project: ducktyper
n: 5
rev: a
schema_rev: 17
created: 2026-08-24
updated: 2026-08-24
supersedes: 4
requested_by: "operator push and PR instruction after merged PR-75"
status: HELD
lifecycle: HANDOVER
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-cast-svg-animation-architecture-20260823
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-cast-svg-animation-implementation-20260824
branch: stream/cast-svg-animation-implementation-20260824
last_host: matormini-01
last_head_sow_repo: 2419bc59
last_head_work_repo: fac42841
issue_first: true
done_when: "The animation-contract branch is pushed and PR-open only after the full protected gate passes or the operator explicitly authorizes the exceptional release process; subsequent motion art remains held for approved genuine SVG sources."
restaufwand: 1
next_three_acts:
  - "Cover/cast owner reconciles the six current-main palette profile fixture failures against the promoted SVG corpus."
  - "Re-run the protected push after its gate passes, then open the animation-contract PR."
  - "Wait for approved genuine SVG cels and a semantic ProfRod rig source before creating real sequence manifests or visual proof."
ledger:
  - claim: "Former music-ducking strict-lint blocker mechanically repaired after direct reproduction"
    state: SHIPPED
    commit: "ducktyper@fac428418f"
    check: "npm run lint:ci -w @sa/comic-slides"
    gate: "consistent-type-imports is green; repair is one type-only import and no animation behavior change"
  - claim: "Full protected gate reaches test phase past hygiene, strict lint, and typecheck"
    state: SHIPPED
    commit: "ducktyper@fac428418f"
    check: "git push pre-push execution"
    gate: "content lint, hygiene, sfx enum, workspace lint:ci, and workspace typecheck all completed green"
  - claim: "Current integration gate fails outside this stream in covers palette fixtures"
    state: HELD
    commit: "ducktyper@618db0582071750565c7542a37cd01aa049eb990"
    check: "full workspace test: @sa/covers has 2 failed files, 6 failed tests, 34 passed files, and 617 total tests; failures are Mator and ProfRod real SVG color-profile expectations"
    gate: "do not bypass the protected push or silently retune visual palette baselines from the animation stream"
---

# SOW-05 — integration-gates hold after PR-75 base audit

The animation branch remains on the current `origin/main` base. The old
`musicDucking.ts` strict-lint warning remained present on that base and was
directly reproduced; `fac42841` changes only the `computePanelTimings` import
to a type import. Its owning lint gate passes.

The full protected push now passes all preparation, lint, and typecheck
stages, then correctly blocks on six existing cover-palette fixture failures.
Those assertions measure actual promoted Mator and ProfRod SVG colour profiles;
the animation stream must not change their visual palette or normalize expected
values without the cover/cast owner. No `--no-verify` push was used.

The RULING-373 source-art hold remains unchanged: the contract is implemented,
but there are still no approved multi-cel Mator greeting-wave or Quackster
flourish/hover sources, nor a semantic ProfRod head/body/neck-plug SVG. No
movement art, registry mapping, proof render, or contact sheet may be invented.
