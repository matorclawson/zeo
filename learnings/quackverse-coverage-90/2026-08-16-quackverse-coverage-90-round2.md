- date: 2026-08-16
  stream: quackverse-coverage-90
  sow-ref: SOW-12 (archaeology recon, n:12)
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    A ruling filed and landed as `status: ACTIVE` is not proof its authorized code
    change shipped -- ruling-authorship needs the same landing-tracked discipline a
    SOW's own `done_when` gets, not just a filed document.
  ground: >
    RULING-243 authorized `drive/service.py:416`'s `coerce_path(...).parent` fix and
    landed ACTIVE the same session it was filed; RULING-246 s0/s1.3 found, six
    ruling-numbers later, that the fix was never committed anywhere in the file's
    history (`git log --all -p -- ...service.py | grep coerce_path` empty).

- date: 2026-08-16
  stream: quackverse-coverage-90
  sow-ref: SOW-12 (archaeology recon, n:12)
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    Two independent writers can compute the same next `n` from a stale `zeo --locate`
    read and both commit before either sees the other's file -- the collision is only
    detected by birth-order timestamp, not by content review.
  ground: >
    `quackverse-coverage-90-SOW-10-*-two-new-bugs-*.md` (e10a860, 15:57:35) and
    `...-82pct-to-90pct-*.md` (6118ee5, 16:02:35) both carry `n:10 rev:9`; SOW-11 s0
    names it "a genuine duplicate-filing collision" and supersedes both rather than
    editing either (append-don't-revert).

- date: 2026-08-16
  stream: quackverse-coverage-90
  sow-ref: SOW-12 (archaeology recon, n:12)
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    A shared repo-wide gate (a coverage floor) certified held by one stream's own
    chain can tip back under threshold from a SIBLING stream's later merge, and get
    restored under that sibling's own stream id -- the certifying chain never
    reopens to record the dip.
  ground: >
    `quackverse-coverage-90-SOW-10` (e10a860) s4 warned the 90.04% margin was
    "~4 statements... thin enough that ANY sibling-stream merge... could tip it back
    under"; `quackverse-lint-mypy-backlog-SOW-39/41` confirm exactly that (89.97%,
    restored to 90.06% by 9 guard tests under the OTHER stream's own chain).
