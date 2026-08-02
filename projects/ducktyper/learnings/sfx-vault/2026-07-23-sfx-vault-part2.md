# learnings - sfx-vault - 2026-07-23 (second entry-file, session part 2)

- date: 2026-07-23
  stream: sfx-vault
  sow-ref: SFX-VAULT-SOW-09 (v2->v3 edit, block SV-INGEST-18)
  kind: gotcha
  genre: learnings
  lesson: >
    A targeted edit that changes how a value is COMPUTED must be checked for a later
    line that recomputes it. The old line survives the diff review because it reads
    as familiar, and it silently reverts the change downstream of the guard.
  ground: >
    v3 implemented RULING-074's stripped-path destination, then v2's surviving
    'rel = sfx/library/{pack}/{base}' reassigned it two lines later - after the
    collision guard had already passed. Female/1.ogg and Male/1.ogg would have
    overwritten each other on disk while the id table looked correct.

- date: 2026-07-23
  stream: sfx-vault
  sow-ref: SFX-VAULT-SOW-09 (blocks SV-COMMIT-14 -> SV-DIAG-15, commit 4ac39d9)
  kind: craft
  genre: learnings
  lesson: >
    Splitting preview from mutation is right, but the split must not leave bytes
    UNCOMMITTED across the gap in a shared checkout. Commit in the block that places
    the file; preview the PUSH, not the commit.
  ground: >
    SOW-08 was placed and self-linted, then held uncommitted pending a trunk-push
    question. Another seat swept it up as 'rescued from the untracked pile' at
    4ac39d9. Bytes were identical (sha 66378c44 both sides), so nothing was lost -
    but the record briefly depended on another seat noticing.
