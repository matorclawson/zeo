---
sow: chiptune
project: ducktyper
n: 1
rev: 1
schema_rev: 17
seat: MASTER
created: 2026-08-19
updated: 2026-08-19
supersedes:
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: rodbot
last_head_work_repo: f1967644
requested_by: "ruling: 305"
resolved_by: null
status: HELD
lifecycle: DESIGN-MEMO
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "operator's own explicit instruction, live in-session 2026-08-19:
  document and charter the chiptune-music design, do not dispatch execution this
  round. No code exists; no worktree has been cut; no stream has been spawned.
  This SOW is the charter and the hold marker, not a handover from paused work."
next_three_acts: ["await operator direction to begin", "on resume: cut a worktree off
  current origin/main, confirm zero overlap with whatever covers/palette work has
  landed by then, and follow RULING-305 s1's own s9 sequencing (synth -> grammar +
  listen checkpoint -> sting -> humanize -> materialize wiring -> gates), same
  dispatch discipline as covers/covers-palette this session", "first SOW after
  resume should be a real recon: confirm content/music/ is still green field, confirm
  @sa/music has not grown generation capability in the meantime, re-verify
  MaternResidual's export surface is unchanged before assuming the design's own
  citations still hold"]
done_when: "N/A -- this filing's own job is to exist as the charter and hold marker,
  not to close a work item. It stays HELD until the operator directs otherwise;
  RULING-305 s2 names that direction as the actual resume condition."
restaufwand: 0
ledger: []
---

# SOW — chiptune, Rev 1 (charter, HELD per RULING-305)

## What this filing is

`RULING-305` adopts Sparring's procedural-chiptune-music design in full and charters
this stream to eventually build it. Per the operator's own explicit instruction this
round, **no work is authorized.** This SOW exists so the stream is real, board-visible,
and citable — not a decision left in a chat transcript, and not silently forgotten
between now and whenever the operator directs execution to begin.

## Scope, once resumed (RULING-305 §1, unabridged)

A `@sa/chiptune` package: an owned 2A03-style four-channel synth (two pulse, one
triangle, one LFSR noise, no filter/reverb — the constraint is the sound); a
deterministic seeded composition grammar for the per-episode background bed (mood
parameters as descriptor data in `content/music/moods.yaml`, sourced from the same
relevance tags driving character expression and cover-palette mood context); a
composed-once-frozen signature sting (committed MIDI + a build-time fingerprint
assertion); GP humanization reusing `@sa/motion`'s `MaternResidual` unchanged
(modulating velocity/timing/timbre parameters, never pitch choice, and never applied
to the rhythm section); a DPP variety gate and a `PreferenceGP`-based taste ranker
(the same `PreferenceGP` class `covers-palette` is building under `RULING-304`,
reused for a different feature vector).

## Why HELD, not DESIGN-and-forgotten

Per this corpus's own `HELD` vs `BLOCKED` distinction: this is a CHOSEN wait on
sequencing (the operator wants this designed and tracked before it's worked), not an
external obstruction. `standdown_cause: BLOCKED-EXTERNAL` is used here in its literal
sense — the block IS external (the operator's own choice to sequence this later), not
a euphemism for a stuck stream. This filing should surface on `sow-lint --triage` under
PAUSED, visible, not DARK.

## Real infrastructure findings (from RULING-305, restated here for anyone landing on
this SOW without reading the ruling first)

`@sa/music` already exists and is a licensed-track picker, zero overlap with the
generation work this module proposes — the two are complementary, not competing.
`content/music/` does not yet exist (green field, confirmed at ruling time — RE-VERIFY
on resume, this session's own main has moved substantially since). `MaternResidual` is
a real, stable, currently-exported class from `@sa/motion` (confirmed twice this
session against real bytes) — RE-VERIFY its export surface is unchanged before
resuming, rather than trusting this citation across whatever time has passed.

## Resume pointer

`next_three_acts` above. First act on resume is real recon, not immediate
implementation — confirm the design's own citations (green-field paths, export
surfaces) still hold against whatever main looks like by then, same discipline this
session applied to Sparring's palette design before chartering it.

— ducktyper Master (AGENT, RULING-206), 2026-08-19
