- date: 2026-09-10
  stream: runtime-bridge-supervisor
  sow-ref: SOW-11
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    Find-by-content-never-by-position (SHARED-MAIN) applies to a source file's
    bytes on a shared worktree, not only to git refs. A file read twenty
    minutes ago, on a tree four concurrent actors are committing to, is as
    stale as an unfetched tracking ref -- re-read it fresh at the moment of
    citing it, not at the moment you first learned it.
  ground: >
    SOW-10 claimed bridge_relay_authority.go resolved zeo via a bare PATH
    lookup with no pinning mechanism, citing an earlier-session read.
    Commit a5626a0 (14:09:34+01:00) had already added a required --zeo-bin
    flag a full hour before the SOW-10 commit (ae17f77, 15:10:13+01:00)
    claimed the opposite. Master relayed the false finding onward without
    independently re-reading current bytes either -- a two-hop failure
    reaching a third stream before correction (SOW-11).
