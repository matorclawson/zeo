- date: 2026-07-23
  stream: archive-arch
  sow-ref: AA-AUTH3-02
  kind: gotcha
  genre: learnings
  lesson: >
    sow-lint --help UNDERSTATES the tool. Read the source or the flag itself before
    concluding a capability is absent, and never grade a version claim off --help.
  ground: >
    AA-AUTH3-02 [A1] showed four flags and no migrate; ds-6-SOW-01 sB records
    migrate_check wired at cli.py:184 and absent from _USAGE. AA-AUTH3-06 [K6] then
    printed the v0.4 banner on the LINT surface, which --help never shows.
- date: 2026-07-23
  stream: archive-arch
  sow-ref: AA-AUTH3-06
  kind: craft
  genre: learnings
  lesson: >
    Retracting a predecessor's warning needs the SAME evidentiary bar as making a
    claim. Read the surface the warning actually names before overturning it.
  ground: >
    I wrote in a successor spawn that the inherited "banner prints v0.4" warning was
    stale, having graded --help. AA-AUTH3-06 [K6] printed "sow-lint v0.4" one block
    later. The predecessor was right the whole time.
- date: 2026-07-23
  stream: archive-arch
  sow-ref: AA-AUTH3-05
  kind: craft
  genre: learnings
  lesson: >
    A truncation guard with an ESTIMATED expected line count is not a guard - it
    cries wolf by construction. Derive the number or verify STRUCTURALLY instead.
  ground: >
    AA-AUTH3-05 predicted ~101 lines and got 96; the file was intact. The real proof
    was AA-AUTH3-06 [K1]-[K5]: fence count, claim count, 5/5/5 state-commit-check,
    no elision, no heredoc-delimiter leak, sections A-E present.
- date: 2026-07-23
  stream: archive-arch
  sow-ref: AA-AUTH3-08
  kind: gotcha
  genre: learnings
  lesson: >
    The shell prompt's ahead/behind arrow is NOT the push-scope guard. s15 already
    names the rewrite hook as making that count lie; trust git log @{u}..HEAD only.
  ground: >
    A ⇡1 at AA-AUTH3-06 led me to predict a foreign commit in my push range and to
    hand the push decision to the operator. [L] and [M] both returned exactly one
    commit, mine. Doctrine had already named this liar and I read it anyway.
- date: 2026-07-23
  stream: archive-arch
  sow-ref: ARCHIVE-ARCH-SOW-15
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    A successor SPAWN has no genre and no home. It currently rides inside a SOW
    section, borrows the charter shape, or is typed into chat and lost on session end.
  ground: >
    SOW-11 sH carries this seat's spawn inside a SOW; DS6-CHARTER-02 uses the charter
    shape for the same job; my own 3rd-incarnation spawn was drafted in chat this
    session and was one closed window from gone until this entry.
