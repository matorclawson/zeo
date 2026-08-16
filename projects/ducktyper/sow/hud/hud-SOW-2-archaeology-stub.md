---
sow: hud
project: ducktyper
rev: b
n: 2
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: hud-SOW-1-archaeology-recon.md
status: HELD
lifecycle: HANDOVER
issue_first: true
sow_repo: org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: matormini-01.local
last_head_sow_repo: 9de632942ff8ad9e02a988853972fce08dfeff8e
last_head_work_repo: 9de632942ff8ad9e02a988853972fce08dfeff8e
carry_forward:
  - "twin VideoFormat union was pinned to be unified in HUD-3 (SOW-phase-hud-rev-c.md:186) but never was; rediscovered as a live finding 11 revs later (sow-phase-hud-rev-o-handover.md:36-39)"
  - "tokens.dead/ + katex dependency removal, pinned as HUD-3 scope through Rev E (sow-phase-hud-rev-e.md:237), never confirmed executed anywhere in Revs F-Q"
  - "Phase HUD-M (templates-compile-to-moments, the C2 convergence path) sketched in full with 4 named open problems (sow-phase-hud-rev-d.md:272-274), slated to prototype once 'announcement' shipped, never mentioned again after Rev E despite announcement shipping at HUD-8a (sow-phase-hud-rev-p.md)"
  - "HUD-LS 'seam sign-off' decision item 14 carried by number through Rev L (sow-phase-hud-rev-l.md:109), then dropped from the ledger format entirely with no resolution line"
  - "extract-post zod-validation gate BLOCKED on an unscheduled still-to-tsx unification cut; still open at chain end (sow-phase-hud-rev-q-handover.md:103)"
  - "HUD-5.1b (secondary-text contrast over living-bg scrim) deferred as its own cut, never built; still open at chain end (sow-phase-hud-rev-q-handover.md:101)"
  - "HUD-positioning-engine (spatial measure-and-fit primitive) raised on the HUD-8a render, deferred, never built; still open at chain end (sow-phase-hud-rev-q-handover.md:102)"
  - "a multi-stream merge hazard (HUD's DailyPost-chain deletion vs integration's still-live copies) was open and unverified at the chain's last file (sow-phase-hud-rev-q-handover.md:83-89)"
  - "LS-fork trigger fired at the HUD-8a commit but was never confirmed landed within this chain (sow-phase-hud-rev-q-handover.md:94)"
ledger:
  - claim: board-visible-stub
    state: FINDING
    commit: self
    check: "zeo --board | grep hud"
    gate: "none — archaeology stub, not a code gate"
---

# STUB — `hud` (chain-archaeology program, RULING-241)

The chain (16 pre-schema files, `SOW-phase-hud-consolidation-rev-b.md` through
`sow-phase-hud-rev-q-handover.md`) is Phase HUD: a `sovereignagents-platform` monorepo tarball
program that consolidated a hud-format vocabulary out of a shared render substrate, then finished
and elevated the `hud-sm-shorts` social-video product (watermark, living backgrounds, motion
signatures, three new formats, deferred audio/guards) under a paste-relay "master ↔ operator"
execution model distinct from this org's current tooling.

Status is **HELD**, not CLOSEOUT: the chain's last file (Rev Q) is explicitly filed as a HANDOVER
to a fresh session in a new worktree, mid-DoD (6 of 9 formats shipped, HUD-9/HUD-10 unbuilt),
with a named, unresolved cross-stream merge hazard, an unconfirmed cross-stream dependency
(Phase LS's fork), an unpushed branch, and three previously-deferred cuts never built. This is a
live, ownerless chain waiting on its own next session, not a completed or externally-obstructed
one — see full derivation in the RECON.

Full findings, all citations, and the DoD/dropped-ideas/unchecked-claims/open-questions/blocked-items
extraction: `hud-SOW-1-archaeology-recon.md` (same dir).
