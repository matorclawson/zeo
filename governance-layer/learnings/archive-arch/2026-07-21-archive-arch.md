- date: 2026-07-21
  stream: archive-arch
  sow-ref: ARCHIVE-ARCH-SOW-08 (c77110a); gate-read block AA-AUTH2-02
  kind: gotcha
  genre: learnings
  validates: >
    _validation.md row "content-address git-facts; presence != content;
    ancestry not position (s15)" - a 5th sighting - AND its sibling
    "green-compile != behavior; run the real validator (s6/s14)" at the
    git-log layer. Recorded as a COUNT, not craft: the rule is already in
    CLAUDE.md and held because it was loaded. No new prose owed.
  ground: >
    Reading the RULING-026 s2 migration gate, `git log origin/main | grep -iE
    'promote|backfill|migrate.?run'` matched FOUR commits (dc4d23c project-
    promotion; resolved_by/genre/DS-5 backfills; charter references) and NOT
    ONE was the citation-backfill event. The token was present; the event was
    absent. The verdict came only from the bytes of RULING-026 s4 and
    RULING-041 s4, not the grep. Presence of a keyword in a log is context;
    the event is confirmed at the ruling that records it.
