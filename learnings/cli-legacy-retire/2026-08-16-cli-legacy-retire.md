- date: 2026-08-16
  stream: cli-legacy-retire
  sow-ref: SOW-01
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    RULING-118's smoke-test floor (retire dead tests but pin one import as a
    floor) has a boundary condition: it only applies when the SOURCE module
    still exists and imports cleanly. When the source package itself is gone
    (not renamed, deleted wholesale), a smoke test imports nothing real and
    should be declined, not added reflexively.
  ground: >
    SOW-01:271-279 declined RULING-118's floor for quack_core.interfaces
    (deleted at 175956c8, zero rename) after confirming zero of ten files'
    import targets survived under any current name (SOW-01:53-56) - unlike
    test_prompt/, where the source module survived and one name salvaged.
