---
sow: sfx-vault
project: ducktyper
rev: 26
n: 26
schema_rev: 17
seat: AGENT
created: 2026-08-27
updated: 2026-08-27
supersedes: 25
requested_by: "ruling: RULING-387"
status: HELD
lifecycle: HANDOVER
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-sfx-catalog-repair-20260827
work_repo: zeroemployeeorg/ducktyper
work_worktree: /private/tmp/ducktyper-sfx-catalog-repair-20260827
branch: stream/sfx-catalog-repair-20260827
last_host: matormini-01
last_head_sow_repo: 6339992c
last_head_work_repo: 0ca22216
issue_first: true
cites: [RULING-008, RULING-096, RULING-381, RULING-382, RULING-383, RULING-384, RULING-385, RULING-386, RULING-387]
done_when: "The Phase-0 catalog repair is committed with a regenerated sidecar, a vault-independent structural gate, and a non-selectable quarantine; no caller is wired and no production claim is made."
restaufwand: 8
held_on: "RULING-383 fixture-994 and Episode 004 evidence remain upstream release gates; RULING-387 forbids caller integration until that gate closes and Production Engine v1 exists."
ledger:
  - claim: phase0-catalog-repair-committed-not-production-proof
    state: SHIPPED
    commit: ducktyper@0ca22216
    check: "Live-vault `dt sfx-sidecar-check` and `dt sfx-inventory-identity-check` pass at 590 records; vault-independent `dt sfx-catalog-structure-check` verifies canonical source/sfx-library paths, inventory/sidecar identities, retired spoken packs, compatibility-only explosion, and zero approved assets; @sa/sfx typecheck, 20-test suite, and lint:ci pass."
    gate: "focused Phase-0 verification; full make verify intentionally deferred to Master integration"
next_three_acts:
  - "Master: review and integrate only after verifying the exact DuckTyper commit; do not wire episode, HUD, Studio, or CLI callers before RULING-383 closes and Production Engine v1 is cut."
  - "SFX catalog stream: add full measured fields and operator-auditioned premium entries only as a separately governed catalog phase; candidate, trial, retired, and compatibility-only entries are not production-selectable."
  - "Post-engine stream: add semantic SfxIntentV1 to episode/HUD SurfacePlans, deterministic SoundDesignPlanV1 compilation, and one shared episode/HUD render bus in the RULING-387 order."
---

# SOW-26 — RULING-387 Phase 0 catalog repair

> **Created:** 2026-08-27 · **Last-updated:** 2026-08-27 · **Status:** HELD
>
> Supersedes SOW-25 without rewriting it. This is a bounded pre-proof repair,
> not a release claim and not a render-bus integration.

## Ground and repair

RULING-387 measured the live SFX manifest at 590 records and found that every
committed sidecar path retained `sfx/library/` while every live manifest path
uses `source/sfx-library/library/`. The prior vault-dependent checker can see
that only when a vault is mounted, leaving a normal worktree falsely green.

DuckTyper commit `0ca22216` regenerates the measured sidecar against the live
manifest and adds a committed inventory-identity bridge. The new normal-gate
check compares the committed sidecar to that bridge, validates the canonical
vault-relative prefix, validates both content identities, and validates the
Phase-0 quarantine without reading `SA_MEDIA_ROOT`.

The separate `premium-sfx-catalog.v1.json` deliberately contains no approved
assets. Unlisted assets are candidates; legacy curated status is only trial;
both third-party spoken packs are retired; `explosion` is compatibility-only
because it is a glass-impact stand-in; and the named measured curated conflicts
remain trial-only. This makes the current catalog safe to integrate later, but
does not claim it is an operator-auditioned premium palette.

## Boundary held

No production caller was changed. In particular, episode dispatch, HUD audio,
Studio, `SFX_FILES`, and the orphan audio orchestrator are outside this commit.
The catalog checker does not pretend to hear a mix, compile a semantic intent,
or close RULING-383. It is only the allowed RULING-387 Phase-0 work while
fixture-994/E04 closure remains active.

The fresh worktree `dt boot` preflight refused Node 26 before mutation, as
required by the shared readiness guard. Focused non-render catalog work used
the existing installed dependency cache solely to run the measured generators
and tests; this does not count as a fresh-render readiness proof.

## Resume boundary

The next owner must preserve the fixed DAG: RULING-383 evidence closure first,
then Production Engine v1, then semantic intent before StoryPackage freeze,
deterministic cue compilation after freeze, and finally the shared render bus.
Two materially different operator-accepted bundle mixes remain required before
the six-output and ten-bundle claims can advance.

All decisions and findings from this stream are filed in this SOW chain: yes.
