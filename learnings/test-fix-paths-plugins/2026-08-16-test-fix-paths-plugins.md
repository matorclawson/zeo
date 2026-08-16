- date: 2026-08-16
  stream: test-fix-paths-plugins
  sow-ref: quackverse-test-fix-paths-plugins-SOW-2-archaeology-recon.md
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    An escalation finding filed as prose-only ("a real design question that
    deserves a ruling if anyone wants that coverage back") with no
    RULING-REQUESTED state is invisible to later work on the same bug class —
    four separate rulings (RULING-238/240/243/245) independently rediscovered
    and fixed the identical module-vs-instance PathService caller bug in
    production code without any of them citing the test-fix chain that named
    the same shape first, in tests, the same day.
  ground: >
    quackverse-test-fix-paths-plugins-SOW-1-baseline-to-green.md:106-119,138
    names the module-level-vs-instance-method PathService/PathResolver drift
    and declines to build new API surface; RULING-238:53-56 and
    RULING-240:36-38 hit the identical AttributeError shape in
    google/mail/service.py and google/drive/service.py, resolving with the
    same disposition (instantiate PathService, fix the caller) this chain
    already chose, with zero cross-reference either direction.
