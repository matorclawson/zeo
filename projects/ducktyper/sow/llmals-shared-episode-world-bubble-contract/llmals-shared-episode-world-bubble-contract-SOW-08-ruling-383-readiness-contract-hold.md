---
sow: llmals-shared-episode-world-bubble-contract
n: 8
schema_rev: 17
project: ducktyper
status: HELD
lifecycle: HANDOVER
created: '2026-08-27'
updated: '2026-08-27'
genre: sow
done_when: "A normally pushed exact head satisfies RULING-383 §5 items 1–5, then operator eyes/ears acceptance is recorded for both fixture 994 and Episode 004 packets."
restaufwand: 2
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
requested_by: "ruling: RULING-383"
depends_on:
  - "ruling: RULING-381"
  - "ruling: RULING-382"
  - "ruling: RULING-383"
supersedes: llmals-shared-episode-world-bubble-contract-SOW-07-render-evidence-false-green-escalation.md
resolved_by: "ruling: RULING-383"
---

# SOW-08: RULING-383 readiness-contract implementation hold

## Receipt

RULING-383 is incorporated in this Master session at `org@7b0d465b` after
Sparring's published ruling commit `org@87104921`. It binds every public
episode, HUD, comic, midpoint, contact-sheet, Studio/Ops, and documented direct
package render route to shared `RendererReadiness` plus artifact closure. This
successor closes SOW-07's ruling request; it does not claim the implementation
or its visual proof is complete.

## Current implementation ground

The dedicated entrypoint worker has committed `ducktyper@3a63dd91`. Its shared
render-cli preflight is consumed by boot, episode MP4, midpoint, and cover
paths; render-cli tests, strict lint, and CLI typecheck pass. Its fresh-worktree
execution correctly refuses to render when Remotion's browser installer exits
zero without leaving an executable. This is the required fail-closed direction,
not fixture evidence: the cache recovery still cannot prove an executable can
launch on this host, so no new 994 MP4/contact sheet and no E04 artifact exists.

## Binding next sequence

1. Finish the generic browser cache/extraction recovery and prove a fresh
   worktree readiness receipt, including negative missing-executable and
   missing/zero-output tests.
2. Extend the same contract to every RULING-383 public surface, including HUD,
   comic, contact-sheet, and Studio/Ops routes; record declared artifact sets
   and terminal results in the ProductionRun lifecycle.
3. Render fixture 994 through the public path to a valid full MP4, all expected
   midpoints, contact sheet, deterministic-plan receipt, and final obstacle
   verifier result.
4. Only then render Episode 004 through the identical path, including full MP4,
   full-duration contact sheets/midpoints, and declared audio checks.
5. Run `make verify` on the exact normally pushed integration head, request a
   fresh Sparring review, and request operator eyes/ears acceptance for both
   packets.

## Guardrails

- No E04-specific coordinates, solver exception, still substitute, or manual
  pre-boot workaround is authorized.
- A process exit, one midpoint, or a partial contact sheet is not render
  evidence.
- PR #83 remains merge-held; its published head cannot be approved from these
  local worker commits.
- This is not the RULING-382 six-output platform acceptance packet; that larger
  program remains independently held.

