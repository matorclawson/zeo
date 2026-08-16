- date: 2026-08-16
  stream: repo-hygiene
  sow-ref: SOW-69
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    A stream's own "push succeeded" claim on its sow_repo commit needs the same
    containment-by-sha re-verification already mandated for work_repo pushes
    (RULING-113 s4) — an exit-0 push is not proof the ref landed on origin.
  ground: >
    quackverse-repo-hygiene-SOW-46-tier1-lint-merged.md:85-93 names this the
    SECOND silent sow_repo push failure in one session (first at SOW-44, for
    SOW-42's own filing) — both caught only by Master's git merge-base
    --is-ancestor, never mechanized into a gate.

- date: 2026-08-16
  stream: repo-hygiene
  sow-ref: SOW-69
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    A ruling-fork answered verbally in chat should carry a filing deadline, not
    just a request to file — two forks in this chain sat unfiled and
    unexecuted for ~24-30 days after their in-chat answer, both closed only
    when a later, unrelated ruling happened to subsume them.
  ground: >
    quackverse-repo-hygiene-SOW-34-stale-open-rows-measured.md:138,145-146 (the
    f1c0f9ea mypy-scope fork and the hygiene-check gate-widening fork, both
    answered in chat at rev 17 / SOW-28, both stayed uncitable and unexecuted
    until RULING-111 landed a month later).

- date: 2026-08-16
  stream: repo-hygiene
  sow-ref: SOW-69
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    zeo --locate's "latest" derivation trusts the highest filename number, not
    the supersedes/rev chain — on any corpus with a historical n:/rev:
    inversion (a migration, a renumber-on-collision) this silently points a
    fresh stream at the wrong predecessor.
  ground: >
    quackverse-repo-hygiene-SOW-34-stale-open-rows-measured.md:31,60 first
    named this against this chain's own 32-file legacy-numbering inversion;
    this recon (SOW-69 §0) reconfirms the inversion is real and the tool's
    behavior is unchanged as of 2026-08-16.
