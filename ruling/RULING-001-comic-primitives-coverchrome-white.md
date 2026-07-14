---
ruling: 001
title: "comic-primitives colors.white fork - coverChromeText becomes the 10th comic ref"
authority: master
scope: stream:arch-sep
status: ACTIVE
supersedes:
requested_by: sow/arch-sep/SEAM-2-Comic-Primitives-Swap-Ruling-Request-Rev1.md
created: 2026-07-14
updated: 2026-07-14
landing_commit:                  # filled by the follow-up ack commit (see SCHEMA NOTE)
binds: [arch-sep]
---

# RULING-001 — comic-primitives coverChrome white: option (b)

**Decision.** ARCH-SEP rev-n fork A is ruled **(b)**: add a 10th comic ref `coverChromeText`
mapped to bubbleBg's palette key. The two ComicCover sites (:625, :636) consume it via the
resolved brand surface. Adapter contract change **authorized**: comic slice 9→10, adapter +
proof + resolve-matrix extended in the SAME atomic commit, per the bubbleText 9th-ref precedent.
AIPE fail-closing for brands that haven't filled the key is correct behavior and part of the design.

**Rejected, with reasons on the record.**
- (a) semantic abuse: painting cover chrome with a key named for speech-bubble background moves
  the leak from the value layer to the naming layer; it compounds silently and someone re-derives
  this fork later without the evidence.
- (c) pixel change: a separation refactor must not change rendered pixels as a side effect. The
  warm-white-vs-pure-white canon question is REAL but is an operator-eyes decision — it stays on
  the FORK-COLORS wart list as a deliberate future canon-correction candidate, not a rider.
- (d) component-local constant: the leak class this phase exists to remove.

**Grounding.** Ruled after byte spot-check (MASTER-VERIFY-10) of the request's two load-bearing
facts: cover chrome currently renders hsl(40, 40%, 98%) = bubbleBg's value at both sites, and the
descriptor palette `white` is pure #ffffff (i.e. NOT what the cover renders today). Stream evidence
AS6-RECON-21..26; charter-cause-is-an-instrument (CLAUDE.md Rev 13, §3) satisfied at both layers.

**Conditional push clearance (round-trip saver, fail-closed).** When the swap commit passes the
full rev-l C.3 gate — A (tsc) / A2 (resolve-matrix) / B (eslint file-scoped) / C (package grep → 0,
incl. tokens.ts deletion) / bundle-completes D-proxy on BOTH hosts — with zero deltas beyond the
pinned list recorded in rev-n B.4, the batched force-with-lease push of
`feat/seam-2-brand-token-data` (2c788d5d + the swap commit) is CLEARED without a further Master
round-trip. Any red, or any delta not on the pinned list, VOIDS this clearance and returns here.
Part B of rev-n (consumer wiring, the 12 lines, tokens.ts re-export deletion, gate shape) is
confirmed as decided — no ruling was needed and none is added.

**SCHEMA NOTE (first-use friction, routed to the ruling/ design round).** `landing_commit` cannot
contain its own commit SHA, so the schema-as-written forces a two-commit fill (land, then ack).
Proposal for Sparring + DS-5: permit `landing_commit: self`, meaning "the commit that introduced
this file," mechanically resolvable by the linter via `git log --follow -- <path>` — zero fill
friction, still content-addressed. Until ruled, this file uses the two-commit fill.
