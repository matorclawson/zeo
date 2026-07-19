# learnings - gov-master - 2026-07-19

- date: 2026-07-19
  stream: gov-master
  sow-ref: GOV-MASTER-SOW-01 (block GM-AMEND-09 vs GM-AMEND-11)
  kind: gotcha
  genre: learnings
  lesson: >
    Build mutation anchors from the file's on-disk line structure, never from
    context-reflowed text; a sentence that wraps is two lines to grep.
  ground: >
    gm-amend-v1 died at its first anchor: the RULING-023 anchor phrase spans a
    line wrap on disk; grep counted 0; the prose-gated commit ran anyway and
    f39d885's message overclaimed (corrected RULING-027 A1).

- date: 2026-07-19
  stream: gov-master
  sow-ref: GOV-MASTER-SOW-01 (blocks GM-SPAWN-14/15/17, f39d885)
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    A multi-step relay sequence gates on a marker FILE the next block tests,
    never on a prose instruction; a gate that is not bytes is a suggestion.
  ground: >
    The v1 failure's commit block ran despite the sentinel never printing
    because its gate was a sentence; v2's .gm-amend-v2-done marker mechanized
    it and the class has not recurred since.

- date: 2026-07-19
  stream: gov-master
  sow-ref: GOV-MASTER-SOW-01 (GM-REPAIR-04; DS6-charter sha mismatch b9429682 vs ace6f4de)
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    Verify the artifact under test or under install contains what you shipped
    BEFORE acting on it: wheel METADATA for binaries, sha-fingerprint for
    delivered files. This is diary count 2-of-2 for the stale-artifact class.
  ground: >
    Installed sow-lint was 0.9.0 against source 0.10.0 (SOW-79 s D was count 1;
    this is count 2, second independent actor - recurrence bar CLEARED); the
    same session a sha-gate caught a stale downloaded charter in one line.
    The dev-loop preflight gate Sparring refined (SOW-79 guidance s5) is now
    earned; DS-6 charter s4 routes the proposal.
