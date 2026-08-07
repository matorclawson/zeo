- date: 2026-08-07
  stream: zeo-sparring
  sow-ref: ZCS-SOW22-01
  kind: gotcha
  genre: learnings
  lesson: >
    sow-lint 0.33.0 prints skill-stale warnings WITHOUT the filename, so a
    five-warning run is unactionable - you cannot tell which doc to re-sync.
  ground: >
    ZCS-SOW22-01 lint output, 2026-08-07: five anonymous "declares Rev 16"
    warnings interleaved with named passes; the stale set is only inferable
    by elimination. Instrument defect, not a doctrine gap.

- date: 2026-08-07
  stream: zeo-sparring
  sow-ref: SOW-26
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    A cross-corpus ruling citation must carry its corpus with an @
    (sovereignagents@RULING-007). A bare number inside a different corpus
    can resolve SILENTLY onto an unrelated real ruling instead of failing
    as a ghost - worse, because it passes a grep-for-the-number check.
  ground: >
    RULING-046 found WORK-REPO.md's bare "RULING-007" resolved onto
    profrod-site's unrelated copy-register ruling instead of the real
    sovereignagents@RULING-007 durability-push clearance; SOW-25 mis-filed
    it as a ghost. Operator ratified the @-qualified form as standing
    doctrine same day.

- date: 2026-08-07
  stream: zeo-sparring
  sow-ref: SOW-26
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    A permission denial tells you which config governed YOUR session, not
    which repo the command named - session root, not target directory. It
    does NOT mean the control is absolute: a denial refused you N times is
    not proof the control cannot be passed, only that your N attempts were.
  ground: >
    A zeo-rooted session measured push-to-main denied from profrodai/org
    and inferred org was guarded; RULING-046 found org has no push-denying
    mechanism at all - zeo's own deny list followed the session, confirmed
    with a --dry-run probe. Corrected before landing per RULING-046's own
    C1 (a Master draft that generalised "every attempt was refused" into
    "cannot be passed," falsified same day by a denied git-merge that ran
    to completion elsewhere). Operator ratified the narrower form.

- date: 2026-08-07
  stream: zeo-sparring
  sow-ref: SOW-27
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    sow-lint --inbox/--locate read the CURRENT CHECKOUT, not the trunk -
    running them from a branch that carries an unmerged filing reports it
    as present regardless of whether origin/main has it. "Visible to the
    fleet" can only be checked against origin/main directly (git show
    origin/main:<path>) or from a checkout that is actually on main.
  ground: >
    Proposed as this session's own "did SOW-25/26 stop being invisible"
    proof, run from a checkout sitting on zeo-sparring/sow-25-filing -
    caught before being reported, by a reviewer measuring --locate's next-n
    from the same checkout against origin/main's actual last touch to the
    chain dir and finding them disagree. Named as today's pattern INVERTED:
    every other instance this session was an instrument reading NARROWER
    than the binding state; this one reads WIDER - showing a state the
    fleet does not yet have. Same root (instrument vs. ground), opposite
    direction.
