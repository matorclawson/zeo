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

- date: 2026-07-19
  stream: gov-master
  sow-ref: GOV-MASTER-SOW-02 (GM-PROBE-26 vs the RULING-032 first draft)
  kind: gotcha
  genre: learnings
  lesson: >
    An instrument documented as blind to X cannot serve as a negative witness
    for X; board-OPEN rows proved nothing about resolver absence.
  ground: >
    RULING-032's first draft mapped 18 writes from board-OPEN rows; the probe
    found 15 already carried DS-5's landed resolvers; the refuse-whole-run
    guard stopped the wrong write at file one.

- date: 2026-07-19
  stream: gov-master
  sow-ref: GOV-MASTER-SOW-02 (SOW-26 canary, GM-R030 run vs gm-resolved-by-v2)
  kind: craft
  genre: learnings
  lesson: >
    A superseding script re-derives EVERY embedded target list, not only the
    part that failed; verification greps hunt the stale VALUE, not the edits.
  ground: >
    gm-resolved-by-v2 narrowed the write MAP but kept v1's spot-lint targets;
    the run died on SOW-26, a file it never touched, failing a pre-existing
    condition - the fourth anchors-from-memory instance, one family.

- date: 2026-07-20
  stream: gov-master
  sow-ref: GOV-MASTER-SOW-03 (RULING-040 s2; the RULING-037 A1 misfiling)
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    An amendment is never a verdict: a new decision takes a new RULING number
    whose requested_by names the asking artifact by exact path; a verdict
    inside another ruling's amendment is unfindable to the request-answer loop.
  ground: >
    The archive-arch stand-down was granted first as RULING-037 A1 (no
    requested_by named SOW-02 anywhere); the operator caught it; RULING-040
    refiled it machine-closably. Second stream on this lesson (archive-arch
    filed the first at 6a84af6) - one entry short of the recurrence door.

- date: 2026-07-21
  stream: gov-master
  sow-ref: GOV-MASTER-SOW-05 (RULING-047 s5; the 030 hole; 036 A1 before it)
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    A map sentence without its enumeration block-id is prose, not fact: twice
    this seat's landed counter-maps carried relay-derived claims the disk never
    backed. Snapshots cite the enumeration that produced them or they do not
    assert.
  ground: >
    039 s5 recorded 030 as ducktyper-landed; GM-ENUM-58 found no home holds it.
    036 A1 was the first instance. RULING-047 s5 ruled the block-id requirement.

- date: 2026-07-21
  stream: gov-master
  sow-ref: GOV-MASTER-SOW-05 (RULING-047 s3; RULING-039 s1)
  kind: gotcha
  genre: learnings
  lesson: >
    An order premised on an unconsumed window must name the window's expiry:
    039 s1 ordered a re-file valid only while zero citations existed, a state
    that died to a peer's next landing before the order could travel.
  ground: >
    voice-cast rev b (8bbf408) cited the collided 036 hours after 039 landed;
    the DT Master correctly applied the consumed-branch instead; 047 s3
    recorded the order overtaken-by-events.

- date: 2026-07-23
  stream: gov-master
  sow-ref: GOV-MASTER-SOW-08 (profrodai-org@0828e1c, removed at c6b2542)
  kind: gotcha
  genre: learnings
  lesson: >
    A script that accepts free-text names must verify each against disk: two
    projects were created from the scaffold's own usage-example placeholders,
    one hour after the ruling forbidding exactly that was authored.
  ground: >
    profrodai/RULING-001 s5 says a project name comes off disk or the org
    listing, never from memory; pr-org-scaffold-v1 took repo-two/repo-three off
    its usage line. v2 gates on <repo>/.git resolving and prints the ruling.

- date: 2026-08-01
  stream: gov-master
  sow-ref: GM-FIX-121 (the overwrite), GM-GATE-123 (the false WARNING)
  kind: gotcha
  genre: learnings
  lesson: >
    `grep -c` prints 0 AND exits 1 on no-match, so under `set -o pipefail` a
    check like `grep -c X f | grep -q '^0$'` takes the non-zero status and the
    || branch fires on a SUCCESSFUL check. CLAUDE.md s2 warns that a pipeline
    hides a failure; pipefail makes one.
  ground: >
    GM-FIX-121 printed "WARNING: restored file carries an inherited banner"
    when the file carried none. GM-GATE-123 measured opener=0 sha=0 and the
    phrase absent entirely. Test a count with `test "$(grep -c X f)" = "0"`.

- date: 2026-08-01
  stream: gov-master
  sow-ref: GM-GATE-123
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    A class-marker a transform keys on must be MACHINE-WRITTEN, never a prose
    phrase an author could type. UPSTREAM-SHA is written only by the derivation;
    "INHERITED DOCTRINE" is a sentence anyone might use.
  ground: >
    pr-resync-v1 destroyed a locally-authored BOOT-SPARRING by assuming class
    without reading it (profrodai/RULING-001 A3); v2 keyed on a prose phrase;
    v3 keys on UPSTREAM-SHA, which doubles as the re-sync currency check.

- date: 2026-08-01
  stream: gov-master
  sow-ref: GM-GATE-123
  kind: gotcha
  genre: learnings
  lesson: >
    When an instrument disagrees with the ground, run the one command that
    falsifies it BEFORE stating a cause. A plausible story that fits the symptom
    is not a diagnosis.
  ground: >
    This seat read a false WARNING and published "the file contains the phrase
    in prose" as the cause. One grep -n showed the phrase absent. s6's
    suspect-the-instrument rule, skipped by its own enforcer.
