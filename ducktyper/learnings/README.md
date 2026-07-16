# learnings/ - the little Claudes diary

Created: 2026-07-14 . Doctrine-Rev: 13 . Ruled by: Master + Sparring (SOW-54, SOW-57, SOW-58, RULING-004)
Genre: learnings (teaches; binds nothing). Siblings: sow/ (records), ruling/ (binds), charters (assign).

## What this is
The craft you learned that is not already doctrine. Not a SOW (no ledger, no claims). Not a
ruling (binds no one). It COLLECTS candidates and PROMOTES nothing on its own - that is what
makes it safe: an entry here is not a CLAUDE.md addition.

## Filing an entry - one append, same cost as saying it in chat
Append to learnings/<your-stream>/<date>-<stream>.md . That is the whole ritual.
If filing ever costs more than typing it in chat, the diary has failed its design
requirement (friction-parity, SOW-58 section 3b) - say so.

## The entry (5 lines max, all fields required)

    - date: 2026-07-14
      stream: docs-sort
      sow-ref: SOW-53          # or a block-id, or a commit
      kind: craft              # craft | gotcha | doctrine-candidate
      genre: learnings
      lesson: >                # 3 sentences max
        Prefer a LOCAL invariant over a GRAPH-integrity invariant when the graph
        has legitimate gaps.
      ground: >                # the incident that taught it - REQUIRED
        SOW-53 Option B (key on distinct rev) chosen over Option A (walk the
        supersedes chain) because hud-recovery intentional rev-b gap would trip
        a strict walk.

ground is the field that matters. An ungrounded lesson is an opinion the distiller
cannot count. Cite a block-id, a file:line, a commit, or one line of what happened.
Template shape harvested from the strongest corpus exemplar (SEAM-2 delivery-discipline:
paid-failure -> root-cause -> the rule).

## The rules (ruled: SOW-54 section 1, SOW-57, SOW-58, RULING-004)
- Cheap or worthless. 5 lines max. A stream that learned nothing worth banking writes nothing.
- Optional, never a tax. Value is in the AGGREGATE over many sessions.
- A section of your checkpoint, not a new ritual (section 9 already mandates handoff notes).
- Append-only, dated, uniquely-named (section 5). One file per session-entry.
- Three kind-tags, no taxonomy beyond them. Clustering is the distiller read-time job.
- THE TWO DOORS (A.6, binding). CLAUDE.md admits doctrine through exactly two doors:
  (1) the LOUD door - one paid failure named in a revision header (section 12);
  (2) the RECURRENCE door - a distiller-produced candidate whose lesson appears in 3+
  entries from 2+ distinct streams, each ground intact.
  THE DIARY IS NEVER A DOOR. Nothing flows diary -> CLAUDE.md without the distiller
  AND one of the two doors.
- Promotion prefers a MECHANISM, not a paragraph (section 12 mechanize-then-compress).
- An adherence failure gets a GATE or a FRICTION-FIX, never a re-statement (SOW-58
  section 3, standing principle). Scolding is not on the ladder.

## Closeout self-audit (mandatory line, SOW-58 section 3a)
Every handoff/closeout carries:
    Channel audit: all decisions/ruling-requests this session are filed in the SOW
    chain: yes / <list exceptions>
Chat is lower-friction mid-flow; that is WHY the rule gets violated. The audit makes the
violation lint-visible at the moment it is cheapest to fix.

## Layout
learnings/<stream>/<date>-<stream>.md - flat, mirroring flat sow/<stream>/, migrating
alongside it. learnings/ is a GENRE-dir, not a project - do not move it under a <project>/
at migration (SOW-59 section 5d).
learnings/_validation.md - recurrence counts for rules ALREADY in CLAUDE.md. Validation is
recorded as counts, never as longer prose - and the counts are tomorrow SHRINK evidence
(a heavily-validated rule is the safest to compress once mechanized).

## Provenance
Seeded 2026-07-14 from the 8-postmortem corpus (946 lines, 7 streams; SOW-56 analysis,
SOW-57/58 disposition, RULING-004). The ad-hoc postmortem/ practice produced high-signal
material - this formalizes what was working rather than inventing a new ritual.
postmortem/ is tombstoned, frozen, never rewritten.
