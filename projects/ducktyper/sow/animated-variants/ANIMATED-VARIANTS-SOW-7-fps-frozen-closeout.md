---
sow: animated-variants
project: ducktyper
n: 7
schema_rev: 17
predecessor: ANIMATED-VARIANTS-SOW-6-episode-render-path-wired-and-rendered.md
supersedes: "6"
created: 2026-08-17
updated: 2026-08-17
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
execution_model: AGENT
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: rodbot
done_when: "the one item SOW-6 left open (operator eyes on the render, per RULING-102 §3)
  is discharged and the resulting freeze is landed on main - met this filing"
restaufwand: 0
ledger:
  - claim: "operator looked at 926-fixture-rope-jump-animation's rendered mp4 and confirmed
    10fps directly, in-session, relayed by Master via AskUserQuestion"
    state: SHIPPED
    commit: 08230ca7
    check: "packages/assets/src/characters/ProfRodRegistry.ts:113 now reads
      'const ROPE_JUMP_FPS = 10;' (renamed from
      ROPE_JUMP_FPS_PENDING_OPERATOR_VERDICT), comment block above it records the
      operator sign-off. git log -1 --oneline main -> 08230ca7 'fix(animated-variants):
      freeze rope-jump fps at 10 per operator sign-off'. Full gate chain (hygiene-check,
      lint-ci, typecheck, test) ran clean pre-commit and again at the husky pre-push hook
      before landing on origin/main (a139a41c..08230ca7, two merges: 7836ff08 the
      SOW-6 capability merge, 08230ca7 this freeze)."
    gate: "husky pre-push chain: content-lint, hygiene-check, lint:ci, typecheck, full
      test suite — ran twice this session (SOW-6's merge and this freeze), both green"
genre: sow
---

# ANIMATED-VARIANTS SOW-7 — fps frozen on operator sign-off; stream CLOSEOUT

SOW-6 shipped the real capability (AnimatedVariant's frame clock wired into the actual
episode-render path via `resolveCharacterAssetAtFrame` in `CharacterDispatcher`) and its
proof (`926-fixture-rope-jump-animation`, rendered to a real `.mp4`, frame-level behavioural
difference confirmed between the animated and static beats) but correctly held CLOSEOUT
open for exactly one reason: `ROPE_JUMP_FPS_PENDING_OPERATOR_VERDICT` is a taste value
RULING-102 §3 reserves for the operator's own eye, not a seat's or Master's judgment call —
this org's bypass doctrine names "eyes on a render or a listen" as one of exactly three
things that must reach an actual human.

## What this filing discharges

Master relayed the render to the operator directly (path:
`/Users/rodbot/Documents/SA_Media/renders/episodes/926-fixture-rope-jump-animation/
926-fixture-rope-jump-animation_9x16_social.mp4`) and asked for a verdict. The operator
confirmed 10fps — the same candidate value the stream's own frame-level inspection had
already found legible (SOW-6 §5), now actually frozen rather than merely proposed.

`ROPE_JUMP_FPS_PENDING_OPERATOR_VERDICT` renamed to `ROPE_JUMP_FPS` in
`packages/assets/src/characters/ProfRodRegistry.ts`, comment updated to record the
sign-off. Gated (hygiene-check, lint-ci, typecheck, test — all green, twice: once
pre-commit locally, once at the husky pre-push hook) and landed directly on `main`
(commit `08230ca7`), following SOW-6's own capability merge (`7836ff08`) earlier the same
session. Both merges pushed and confirmed on `origin/main`.

## Disposition

**animated-variants: CLOSEOUT.** The stream's actual DoD (per the chain SOW-6 traced) is
met: a real, previously-missing capability (animated character variants reaching the
episode-render path, not just the cover/watermark path) is built, proven behaviourally by
a rendered fixture, and the one human-reserved checkpoint is discharged.

## What is still explicitly NOT this stream's to close (carried forward, unchanged)

Per SOW-6 §7, restated here so a future reader does not assume CLOSEOUT means all adjacent
work is done:

1. `comic-slides`/`CharacterAdapter.tsx` (the sibling slide-format path) is not wired to
   `resolveCharacterAssetAtFrame` — same shape of fix, no fixture in this repo currently
   exercises that format. A future SOW with a slide-format fixture should close this.
2. The RULING-241 archaeology-program stub gap (systemic across many sibling streams, not
   local to this one) — flagged for whoever owns RULING-241's conformance, not fixed here.
3. `content/episodes/002-loops-forever.md:216-220` still authors the pre-RULING-115
   mechanism rather than `variant: rope-jump` — an editorial call this stream does not make
   unilaterally.

— ducktyper Master (AGENT, RULING-206), 2026-08-17
