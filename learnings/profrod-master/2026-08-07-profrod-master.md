- date: 2026-08-07
  stream: profrod-master
  sow-ref: MASTER-SOW-8
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    A probe whose failure is indistinguishable from a true negative is not a
    probe. Emit the count, then test it separately - never let the measurement
    and the verdict be the same expression.
  ground: >
    Six instances in one session, one family. `grep -c` exits 1 on zero matches
    and killed four `&&` chains where zero was the PASSING condition
    (PM-DROP-51, PM-ZBO-105, and two earlier). Two `awk`/`grep` section patterns
    matched nothing and printed nothing - PM-H03-118's uppercase pattern against
    a lowercase heading, PM-OPENS-146 the same - and in both cases this seat
    nearly reasoned from the empty output. `build` recorded corrections 52-56 of
    the identical class in BUILD-SOW-19 s4, independently, the same day.

- date: 2026-08-07
  stream: profrod-master
  sow-ref: RULING-031
  kind: gotcha
  genre: learnings
  lesson: >
    A standing board signal that never changes stops being read. Check whether
    the report is TRUE before deciding it is not urgent.
  ground: >
    `sow-lint --triage` printed NEEDS MASTER 4 open questions on every
    regeneration across a full session while this seat wrote nine articles. At
    PM-OPENS-146 all four proved answered - two by RULING-025, one by
    RULING-016/-020, one recorded false at RULING-021 s5 a week earlier. A
    stream (typeface) sat HELD since 2026-08-01 on a question answered that same
    week.

- date: 2026-08-07
  stream: profrod-master
  sow-ref: RULING-029
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    The seat that writes a boundary is the one whose crossings cost the most.
    A rule-owner's exception is not an exception; it is a repeal with extra
    steps.
  ground: >
    RULING-027 s1 bound this seat to content/ and gave src/ to `build`. This
    seat then crossed four times in the following hours - 76a3ea2
    (tailwind.config.ts), the markdownComponents.tsx mermaid edit reverted at
    PM-MERGE-99 on finding build's better version at 3601a52, 41fd565 and
    869be27 (asset vendoring). Two were one-line unblocks at operator request;
    two were plainly build's work done because build was not running. Recorded
    at MASTER-SOW-8 claim 6.

- date: 2026-08-07
  stream: profrod-master
  sow-ref: RULING-029-A1
  kind: gotcha
  genre: learnings
  lesson: >
    Discussing an unlanded draft in chat makes it citable. A draft that exists
    only in a conversation can still be quoted back as authority.
  ground: >
    A first draft of RULING-025 fenced /school on RULING-005 s4; it was
    discarded and rewritten before landing, and exists in no commit. BUILD-SOW-22
    s3(c) later cited "RULING-025 s1 fences it" - text that was never in the
    corpus. Corrected at RULING-027 s2. The reverse of RULING-014 s1's hazard:
    not an unfiled decision treated as absent, but an unfiled draft treated as
    present.
