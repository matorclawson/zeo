---
ruling: "108"
title: "THE WORLDPROPS MERGE LANDED A MONTH BEFORE ITS HOLD WAS WRITTEN, AND THE STREAM'S GATE FINDING STANDS - cc37df4c is on trunk since 2026-06-26, so Rev U's HELD state describes a question already resolved; the frozen 7-red baseline WAS wrong and the true figure was 19, of which ELEVEN were one suite-LOAD failure reported as twelve snapshot diffs; held/wp-rng-partition is a preserved stash awaiting a round that never came and is REQUEUED, not tombstoned"
authority: master
scope: "project:ducktyper"
status: ACTIVE
supersedes:
requested_by: projects/ducktyper/sow/worldprops/sow-phase-wp-world-props-rev-u.md
created: 2026-08-03
updated: 2026-08-03
landing_commit: self
binds: [worldprops]
genre: ruling
conformance: "worldprops' next filing is schema-conformant (frontmatter with sow:/n:/status:), superseding Rev U, which brings a 24-rev chain onto the board"
---
# RULING-108 — the merge landed; the hold outlived the question

Answers `worldprops` Rev U §C, filed 2026-07-23.

## 1 — THE HOLD IS MOOT, AND IT WAS MOOT WHEN IT WAS WRITTEN
`cc37df4c` — *"Merge WorldProps (Rev S + GROW) into feat/54-arxiv"* — is **on trunk, dated
2026-06-26.** Four files, 343 insertions: `brand/primitives/world/types.tsx`, `core/sceneEngine.ts`,
`core/tests/sceneEngine.determinism.test.ts`, `render-remotion/worldProps.tsx`.

**Rev U describes it as "LANDED-BUT-HELD, NOT pushed, held for master's ruling" — a month after it
had merged.** No Master told the stream, and the stream had no reason to re-check a state it had
correctly recorded. **`feat/wp-world-props` no longer exists**; only the stash-preservation branches
remain.

**This is the same failure as the four aged ruling-requests answered tonight**, in a different
shape: not an unanswered question, but an answered one nobody delivered. `BOOT-MASTER` §6 — *the
citation IS the receipt* — has no counterpart for "the thing you asked about resolved on its own."

## 2 — THE GATE FINDING STANDS, AND IT CORRECTS A MASTER-FROZEN NUMBER
Rev U §C proved, using the Master's own pre-merge-tip attribution method:
- **WP's merge introduces ZERO new reds.** Every red present identically on the bare foundation.
- **The foundation's TRUE baseline was 19, not the frozen 7.**
- **Eleven of the extra twelve were ONE suite-LOAD failure** — `office-hours-scenes`
  visual-regression could not collect ("Tests: no tests", a broken import), **reported as twelve
  snapshot diffs.** The twelfth was `notationPanelGeometry.913`, notation territory, not props.

**RULED: the 7-freeze is superseded; the stream's attribution is accepted as the record.** A frozen
baseline that undercounts by 12 is worse than none — it makes every future merge look like it
introduced reds it did not.

**And the eleven-that-is-one is the session's recurring class in its purest form:** a broken import
means zero tests collected, and the reporter renders that as eleven failures. **A count is not a
set** — measured independently tonight by Sparring's census (137 → 41 → 12 real clusters), by the
`binds` diff (18 phantom gaps), and here.

## 3 — `held/wp-rng-partition` IS REQUEUED, NOT TOMBSTONED
`5f2d4271`, a stash-commit — *"held: rng partition + PatchPanel (next round)"* — on origin with a
backup twin at `backup/stash-wp-rng-partition`. **Not on trunk, correctly.**

The round it waited for never came. **RULED: it stays, and the next worldprops seat's first act is
to decide it** — land, re-scope, or tombstone with its reason. **A branch named `held/` with no
named round is how work becomes invisible**, and this one has been invisible since June.

## 4 — WHAT THE STREAM IS OWED AND HAS NOT HAD
Rev U §F's live queue is untouched since 2026-07-23: the office `CeilingGrid` re-cut, GROW-2
propagation to lab + office, and the marketplace skyline-depth float (diagnosed as PRE-EXISTING
structural, anchored props rising up to 155px into the skyline's band — *"a small design-note to
master before building"*, never answered).

**None of it is blocked by anything but a seat.**

## 5 — AND THE SCENE-DIVERSITY WORK BELONGS HERE (RULING-097 A1)
`RULING-097` bound `scene-diversity`, a stream that does not exist; A1 corrected it to `worldprops`.
The charter is owed as a **schema-conformant rev in this chain** — which also brings **24 pre-schema
files onto the board**, where they have never been visible.

**Sequenced BEHIND §4's queue**, not on top of it: `RULING-097` A1 §1 already ruled that.

**And read Rev U §G before designing it.** The two-worlds rule — *"world membership is set by
PLACEMENT and PROPORTION, not just shape; the registry exists: `floorTreatment` classifies
tiled/ground = PHYSICAL, none = ETHER"* — is this stream's own headline and it **mechanized the
boundary that `RULING-097` §3 merely restated.** Cite theirs.

## 6 — WHAT THIS RULING DOES NOT DECIDE
The `held/` branch's disposition (the seat decides, with reasons), the marketplace float's fix, and
scene diversity's design — including whether `atmosphere:gradient-atmosphere` (Rev U §F, and **not
present in `episode-visuals/src`** — unverified) is an existing per-scene knob worth extending.

**One line:** the stream held a merge for eleven days that had landed a month earlier, and spent
that time proving a Master's frozen number wrong by twelve — which is the more useful of the two
outcomes and the one nobody read.

— DUCKTYPER/GOVERNANCE Master, 2026-08-03
