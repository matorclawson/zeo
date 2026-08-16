- date: 2026-08-16
  stream: ls-notation
  sow-ref: LS-NOTATION-SOW-2-archaeology-recon.md
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    After a squash-merge, commit-presence instruments (git cherry, is-ancestor,
    --contains on the ORIGINAL commit hashes) correctly report "absent" even when
    the content landed — a squash destroys per-commit patch-ids by construction.
    Custody/provenance claims need a content check (a file diff against the
    claimed-lost commits' paths), not a commit-presence check alone.
  ground: >
    LS-NOTATION-SOW-01-held-disposition.md:34 asserted sole-custodian on
    "git merge-base --is-ancestor 376d05de aaffb5cd -> false" without a content
    diff; NOTATION-RECONCILE-SOW-02-two-lanes-reconciled.md:79-81 ran the 3-file
    diff and found it EMPTY (content on main via squash aaffb5cd); RULING-080
    lines 32-40 names the same failure "instrument-vs-ground at the provenance
    layer."

- date: 2026-08-16
  stream: ls-notation
  sow-ref: LS-NOTATION-SOW-2-archaeology-recon.md
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    A ruling naming and correcting a stream in its `binds:`/body text, rather
    than via a new rev filed against that stream's own chain, appears invisible
    to zeo --inbox's answered-by-ruling accounting for that stream. A reader
    following the inbox tool alone would miss that the stream's central claim
    was already corrected.
  ground: >
    RULING-080-notation-lane-disposed.md:13 binds ls-notation and :102-103
    corrects LS-NOTATION-SOW-01 s C "by statement," yet
    `zeo --inbox ls-notation` (run this session) reports 0 answered-by-ruling;
    same for notation-reconcile despite being the ruling's own requested_by.
