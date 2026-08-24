---
sow: hud-variation-system
project: ducktyper
rev: c
n: 3
schema_rev: 17
incarnation: 20260824-hud-variation-system
created: 2026-08-24
updated: 2026-08-24
requested_by: "hud-variation-system#2"
supersedes: b
status: HELD
lifecycle: HANDOVER
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-hud-variation-system-20260824
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-hud-variation-system-20260824
branch: stream/hud-variation-system-20260824
last_host: matormini-01
last_head_sow_repo: 1063109
last_head_work_repo: f30f8bd2
issue_first: true
done_when: "PR #77 is reviewed/merged, then a successor connects generated HUD RunSpecs to unambiguous source resolution, namespaced cache/render paths, append-only persisted RunRecords, and the first real paired pilot day."
restaufwand: 3
next_three_acts:
  - "Merge DuckTyper PR #77 and org PR #46 after review."
  - "Implement the HUD render adapter so a generated RunSpec drives actual identity-aware source/cache/output resolution."
  - "Set the operator active-time budget and run one real pair through full MP4/review/ACCEPT evidence."
ledger:
  - claim: r374-paired-pilot-foundation-implemented
    state: SHIPPED
    commit: "ducktyper@f30f8bd2"
    check: "npm run lint --workspace=@sa/run-contract && npm run typecheck --workspace=@sa/run-contract && npm test --workspace=@sa/run-contract -- --run -> 17 passing; npm run lint --workspace=@ducktyper/cli && npm run typecheck --workspace=@ducktyper/cli && npm test --workspace=@ducktyper/cli -- --run -> 34 passing; `npx tsx packages/cli/src/main.ts hud-pair-plan --input=content/hud-pilot/fixture-2026-08-25-pair.json --out-dir=<fresh tmp>` writes one pair-plan + two RunSpecs and a second identical run succeeds."
    gate: "focused contract and CLI gates"
  - claim: full-gate-inherited-capabilities-drift-recorded
    state: SHIPPED
    commit: "ducktyper@f30f8bd2"
    check: "make verify reaches doctor successfully with the media link, then fails at existing `capabilities-check`: committed census differs from regenerated. This stream did not alter the census; focused affected-package gates pass."
    gate: "full gate diagnosis"
open_questions: []
---

# SOW 03 — paired-pilot foundation shipped; held for review and render adapter

## Delivered foundation

DuckTyper PR #77 delivers the RULING-374 foundation without manufacturing a fake fourteen-HUD
success claim:

- `@sa/run-contract` owns a closed eight-mode vocabulary; stable `hudId` derived from
  brand/date/content id; a canonical pair plan; a deterministic joint selector; accepted-history
  cooldown checks; 14 named technical checks; and per-HUD RunSpec construction tied to the
  pair-plan hash.
- Same date / two brands is a joint computation. It rejects duplicate IDs, same primary mode,
  silhouette, or hero character, absent evidence, incomplete preflight, and blocked cooldowns.
- `dt hud-pair-plan` emits the canonical plan and optional content-addressed immutable plan plus
  two RunSpec receipt files. A replay may only write byte-identical receipts.
- RunRecord admits a sequenced `operator-effort` event, preserving the RULING-374 cadence ledger
  in the append-only record rather than mutating plan truth.

## Honest remaining boundary

This does not yet make `hud-render` consume `--hud-id` or route generated audio/cache/render
paths by that identity. RULING-374 specifically required identity before paired operation; this
tranche establishes identity/planning semantics and proves them with a fixture. The next adapter
must wire source resolution and every namespace before a real pair can count. No current HUD was
rewritten, no art was generated, and no candidate was represented as an accepted daily publish.

## Gate note

Full `make verify` is not green because its capabilities census is already stale on the fresh
base; it reaches that unrelated gate after doctor. The stream deliberately did not regenerate or
commit unrelated capability output. All affected package lint/type/test gates and the CLI
immutable-replay proof are green.

## Operational resume

After merge, create the two real editorial sources and a pair input based on
`content/hud-pilot/fixture-2026-08-25-pair.json`, replacing fixture identities/evidence/hashes
and setting the active-time budget. Run:

`dt hud-pair-plan --input=<pair.json> --out-dir="$SA_MEDIA_ROOT/tmp/hud-pilot/<date>" --json`

That is the single atomic planning act. Do not render it through old date-only `hud-render` yet;
the successor must make the render adapter consume the two generated RunSpecs and retain its
events/evidence under those identities.
