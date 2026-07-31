# learnings - motion-elements - 2026-07-31

- date: 2026-07-31
  stream: motion-elements
  sow-ref: MOTION-ELEMENTS-SOW-9 section 3
  kind: doctrine-candidate
  genre: learnings
  lesson: >
    Enumerate `ruling/` at the start of a work session and read anything
    unfamiliar. A landed ruling you never looked for is your gap, not the
    Master's - nobody owes you a notification that a decision exists.
  ground: >
    TWO instances. RULING-004 Amendment A1 landed 2026-07-29 and re-chartered
    this stream's scope; the stream carried "the scope owes a ruling" as an
    OPEN item from SOW-6 section 5 onward, for something already decided, on
    disk, in a file it had read once. RULING-007 landed 2026-07-28, binds
    all-profrod-site-streams, and was unread until block ME-SITE-74 - it
    contains FORK 2, which binds this stream's own preview page and is now a
    commit gate. The habit was missing, not the rule. Cost of the fix: one
    `ls -1 <corpus>/projects/<project>/ruling/` line in a block already being
    sent.

- date: 2026-07-31
  stream: motion-elements
  sow-ref: MOTION-ELEMENTS-SOW-9 section 2
  kind: gotcha
  genre: learnings
  lesson: >
    Stating a verification rule does not perform it. If a claim depends on
    bytes, do not write the claim in the same message as the block that will
    fetch them - the queued block is not evidence, and its absence is not
    noticed while the prose reads as verified.
  ground: >
    This seat wrote "a relay paste is an instrument, I am not citing this
    until I read it on disk" and then, in the SAME message, asserted that
    RULING-010's requested_by was an unresolved placeholder and would leave
    SOW-8 rendering OPEN. The filed bytes carry a real path; the placeholder
    existed only in the paste. Compounded by reading the follow-up probe's
    null result as corroboration - the path was unresolvable because SOW-8 is
    on an unmerged branch, which is the expected state of unmerged work, not a
    defect. An instrument used to confirm rather than to falsify.

- date: 2026-07-31
  stream: motion-elements
  sow-ref: MOTION-ELEMENTS-SOW-9, block ME-FILE-76
  kind: craft
  genre: learnings
  lesson: >
    A dated artifact should ASSERT its date as a gate, not carry it as a
    claim. Put `test "$(date +%Y-%m-%d)" = "<authored-date>"` in the filing
    chain so a stale header cannot land.
  ground: >
    RULING-010 section 8(b) adopted date-before-authoring after SOW-7 shipped
    with created 2026-07-30 and landed 2026-07-31. But authoring and filing
    are separate turns, so a date measured before authoring can still go stale
    before the commit. The guard closes that window: SOW-9 was authored
    against a 22:27 reading and filed at 23:17 - 43 minutes of margin. Had
    midnight passed, the chain would have died instead of landing a document
    dated yesterday.
