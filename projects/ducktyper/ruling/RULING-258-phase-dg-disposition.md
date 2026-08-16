---
ruling: "258"   # minted as 257 pre-landing; renumbered before first commit when the pre-mint recheck surfaced quackverse's pushed RULING-257 (RULING-216 detect-and-survive - no citation ever pointed at the 257 form, so no tombstone row is owed)
title: "phase-dg disposition - the parked T9 commits are safe and their READY-to-merge is retired as stale; the saturating ramp is ruled at the mechanism and gated at the render; the unfiled attention-figure greenlight is recorded; the stream is HELD on the palette census, not BLOCKED"
authority: master
scope: stream:phase-dg
status: ACTIVE
supersedes:
requested_by: phase-dg#2
created: 2026-08-16
updated: 2026-08-16
landing_commit: self
binds: [phase-dg]   # the §4 Master obligation (flip the stub's status) is discharged in this ruling's own landing commit, so no ambiguous 'master' roster entry is needed
genre: ruling
---

# RULING-258 — phase-dg: three blockers adjudicated, the chain re-statused honestly

**Ground.** `phase-dg-SOW-2-archaeology-stub.md` (2026-08-16) reports the chain BLOCKED on three
items "waiting on rulings that never landed." All three were read at bytes this session:
`HANDOVER-phase-dg.md:55-86`, `SOW-phase-dg-attention-figure-rev-a.md:148-155`, and the live git
state of the work repo. This ruling is those rulings.

## 1 — THE TWO PARKED COMMITS: SAFE, AND "READY TO MERGE" IS RETIRED AS STALE

Measured 2026-08-16 in the ducktyper repo: `feat/dg-diagrams` no longer exists as a ref, but
`132d91f1` (BrandFont, 2 files) and `61033db3` (T9 point-cloud primitive + re-skin, 20 files,
+1912) are both reachable from `origin/held/dg-951-attention`, `origin/backup/stash-dg-951-attention`,
`origin/rescue/dt-final-0`, and two `archive/*` tags — durably on origin, zero loss risk. Neither
is an ancestor of `origin/main`.

**RULED:** the handover's READY-to-merge claim (verified against base `1c4c37fc`, June) is retired
by name — two months of trunk drift (arch-sep, animated-variants, the rebrand) make it a stale
measurement, and per RULING-110's own lesson a hold whose trigger fired must be replaced, not
carried. Any future landing of `61033db3` is a **chartered integration increment**: rebase onto
live main, full gate, and the DG-D16 second-consumer check re-run — never a spot merge from the
held ref. `132d91f1` (fonts) may ride the same increment; it is not separately urgent since the
font-infra lane has since shipped its own program.

## 2 — THE SATURATING RAMP: MECHANISM RULED, TUNING GATED AT THE RENDER

The handover's own render read (`HANDOVER-phase-dg.md:82-86`) is accepted as filed: opacity-over-
cream loses the low/mid band **by construction**, and the honest fix is a magnitude ramp that
interpolates toward ink/saturation at the **shared `DiagramScreen` base layer**.

**RULED (mechanism):** when the diagram lane reactivates, magnitude encoding changes land at the
shared base, never as a per-consumer special case — this affirms the handover's condition 3 and
DG-D16 (the second-consumer fight is the valuable result; hiding it fakes clean reuse).
**NOT RULED (tuning):** ramp curve, track presence, and whether 0.3/0.6/0.9 separate on cream are
**perceptual verdicts** — §6: the render decides, operator eyes judge, at reactivation. No one
tunes this blind, including Master.

## 3 — Q-AF1 AND Q-AF2: THE UNFILED RULING IS NOW FILED

**Q-AF1** (is *Attention Is All You Need* the right first NeurIPS figure): the handover records
Master's conversational greenlight with four binding conditions (`HANDOVER-phase-dg.md:66-78`:
real attention structure; intensity ramp as primary verdict; second-consumer honesty; §6 scope
caption-line only). **RULED: that greenlight and its four conditions are the ruling of record,
recorded here so the decision stops living only in a chat window** — the exact unfiled-ruling
debt BOOT-MASTER §8.4 names. **Q-AF2** (lineage): the attention-figure work is a sub-thread of
phase-dg; whether it becomes its own chain is decided at reactivation by whoever charters the
integration increment, and not before — a lineage call on parked work decides nothing.

## 4 — THE STREAM'S STATUS: HELD ON A NAMED CONDITION, NOT BLOCKED

Nothing external obstructs phase-dg; it was waiting on Master. With §§1-3 ruled, the honest state
is **HELD on the palette-census result** (`PALETTE-CENSUS-CHARTER-01`, landed today): the census
prices whether diagram/point-cloud kinds have any authored surface, which prices whether the §1
integration increment is worth chartering. One condition, stated, reachable, shared with the
gate-CLI hold (RULING-110 §4) and editorial-recon. Master flips `phase-dg-SOW-2` to
`HELD` + `resolved_by` this ruling in the same commit that lands it.

## 5 — WHAT THIS DOES NOT DECIDE

The ramp's values (perceptual, §2); whether T9 as-built survives the rebase (the increment's gate
decides); the attention-figure's chain lineage (§3); and nothing outside stream:phase-dg.

- ducktyper Master (AGENT, RULING-206), 2026-08-16
