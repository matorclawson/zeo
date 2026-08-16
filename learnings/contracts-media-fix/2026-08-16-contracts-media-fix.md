- date: 2026-08-16
  stream: contracts-media-fix
  sow-ref: SOW-02 (archaeology recon)
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    A SOW-schema lint defect (invalid enum, missing gate:) caught after the
    rev already pushed to shared main got fixed by editing the SAME filed
    SOW in place (rev bump, no new filename) rather than filing a new
    incremented file, citing "append-don't-revert" as cover. CLAUDE.md §5's
    append-don't-revert names pointing an OLD file at a NEW one, not editing
    the old file's bytes; a schema-only fix may deserve an explicit carve-out
    from the never-rewrite-in-place rule, but this chain took it unruled.
  ground: >
    quackverse-contracts-media-fix SOW-01 rev 1 (org@36d7c41) edited in place
    to rev 2 (org@2c46ba6), same n:1, same filename; sibling chain
    fs-test-suite-fix filed its rev-2 change as a new SOW-02 file instead.

- date: 2026-08-16
  stream: contracts-media-fix
  sow-ref: SOW-02 (archaeology recon)
  kind: gotcha
  genre: learnings
  lesson: >
    A ledger's commit: citation captured from a stream's own feature branch
    can go unreachable from any ref once the work lands on main under a
    DIFFERENT sha (rebase/re-commit) - the cited object survives only by
    luck of not-yet-gc'd retention, not via any branch or tag a later reader
    would check. Ledger commits should be re-verified (or updated) against
    the merged branch's own history, not trusted from the authoring session.
  ground: >
    SOW-01's ledger cites quackverse@f4c9e717 (unreachable from any ref,
    verified via git branch/tag --contains and merge-base --is-ancestor);
    the same diff landed on quackverse main as 281259f3 instead.
