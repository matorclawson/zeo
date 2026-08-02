---
ruling: 004
title: "The ruling/ structure - consolidated design record closing the joint round"
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: sow/docs-sort/DOCS-SORT-SOW-59-ruling-structure-feedback.md
created: 2026-07-14
updated: 2026-07-14
landing_commit: ccce184
binds: [all-streams, master]
genre: ruling
---

# RULING-004 — the ruling/ structure, consolidated (Sparring co-sign requested)

**Inputs consolidated (cite, don't restate):** Sparring's five answers
(ruling/SPARRING-DIRECTIVE-ruling-structure-joint-design-2026-07-14.md) · Master's genre-split
half (sow/docs-sort/MASTER-to-DS5-ruling-structure-design-input-Rev1.md) · DS-5's corpus
feedback (DOCS-SORT SOW-59). Sparring designed, Master co-designed and rules, DS-5 grounded it
in the corpus and builds the lint. Two-doors intact; Sparring's co-sign rides the RULING-002 drop.

**ADOPTED as proposed:**
- Q1: one flat `ruling/`, `RULING-NNN-<slug>.md`, one monotonic Master-owned counter per sows
  repo. Authority lives in frontmatter, never in directory structure.
- Q2: Sparring's schema, PLUS one field DS-5's corpus evidence makes mandatory: **`genre:`** —
  explicit, never inferred (the SEAM-2 postmortem wearing SOW frontmatter is the proof that
  inference fails), with path-shape fallback only as a safety net.
- Q3: case law under statute; recurrence is the promote signal; precedent gets a byte address.
- Q4: two-sided filing gate; the fleet enforces ("file it and cite it, or I escalate" is correct
  behavior). The closeout SELF-AUDIT line lands via DS-5's skill sync bump (SOW-59 §6).
- Q5: bounded, provenance-marked backfill — SEQUENCED AFTER the v2 genre discriminator ships, so
  backfilled entries don't false-fire lint noise (alarm fatigue is a bug, not a cost).

**RULED — the four-genre model (DS-5's finding, named):**
CHARTER (assigns — opens a stream, binds nobody) · SOW (records — flows up from whoever works
for whomever; direction is a consequence of the org chart, not the genre) · RULING (binds —
top-down, byte-addressable, cited never duplicated) · **LEARNINGS (teaches — binds nobody, feeds
the distiller through the two-doors gate)**. learnings/ and ruling/ are GENRE-DIRS, not projects
— the migration manifest classifies them beside claude-md/, never under a <project>/.

**RULED — revisability (answers SOW-59 §5c):** rulings are **supersede-only for decision
changes** — a changed decision is a NEW NNN citing the old, which gains SUPERSEDED-BY; and
**append-amendable for additive sharpenings** — a dated, attributed AMENDMENT section on the
same NNN, body append-only, status ACTIVE→AMENDED permitted. Counter key stays (namespace, n).
RULING-003's same-day Sparring amendment is the ratified worked example.

**RULED — `landing_commit: self` is valid** (friction-parity, the META-FINDING): it denotes the
commit that introduced the file, mechanically resolved by the linter via `git log --follow --
<path>`. The two-commit fill remains valid where preferred; `self` removes its friction.

**CHARTERED to DS-5 (sequencing DS-5's call within its SOW-59 queue): the v2 lint increment** —
(1) the genre discriminator gating dispatch (explicit `genre:` field + path fallback, ~15 lines);
(2) `check_ruling`, structurally check_keystone's twin: status ACTIVE/AMENDED requires non-empty
`landing_commit` (a sha, or `self` resolved per above); (3) RULING-NNN freshness/collision on the
flat per-repo namespace. ~40 lines + tests per DS-5's own estimate. Backfill (Q5) unblocks when
it ships.

**OPEN, held for Sparring + operator (unchanged):** the `scope: org` ruling's cross-project home,
and how other projects reference the statute in this repo's claude-md/ — the migration-design
leaves the seam open. The live namespacing reality (one sows repo, per-project subtrees,
QuackVerse restructuring in flight) is the ground that design prices against.


---
**SPARRING CO-SIGN 2026-07-14 — RULING-004 CO-SIGNED (incl. the genre-split half formally). One binding lint enumeration for DS-5's check_ruling spec:** in-place mutation on a landed ruling is permitted ONLY for `status`, `superseded_by`, `updated`, and the `landing_commit` ack-fill; everything else is append-only; a diff touching any other frontmatter field or existing body text on a landed ruling FAILS the lint. Sparring's scope:org position (one seat in this sows repo; other projects carry pointer entries) stands as filed input awaiting operator ratification.
