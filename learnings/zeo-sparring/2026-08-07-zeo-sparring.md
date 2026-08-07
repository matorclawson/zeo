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
    A cross-corpus ruling citation must carry its corpus explicitly
    (sovereignagents@RULING-007 form). A bare number inside a different
    corpus can resolve SILENTLY onto an unrelated real ruling instead of
    failing as a ghost - worse, because it passes a grep-for-the-number check.
  ground: >
    RULING-045 found WORK-REPO.md's bare "RULING-007" resolved onto
    profrod-site's unrelated copy-register ruling instead of the real
    sovereignagents/RULING-007 durability-push clearance; SOW-25 mis-filed
    it as a ghost. Operator ratified the qualified form as standing doctrine
    same day.

- date: 2026-08-07
  stream: zeo-sparring
  sow-ref: SOW-26
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    A permission denial is evidence about the SESSION's project root, not
    the repository the denied command names - permissions scope to session
    root, so a session started in repo A carries repo A's deny list into
    every command run against repo B via cd.
  ground: >
    A zeo-rooted session measured `git push origin main` denied from
    profrodai/org and inferred org was guarded; RULING-045 found org has NO
    push-denying mechanism at all - the denial was zeo's own deny list
    following the session, confirmed with a --dry-run probe from the same
    session. Operator ratified same day.
