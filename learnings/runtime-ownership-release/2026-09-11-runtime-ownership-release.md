- date: 2026-09-11
  stream: runtime-ownership-release
  sow-ref: SOW-07
  kind: gotcha
  genre: learnings
  lesson: >
    A pre-flight check chained to the act with && is not a check, because you read
    its output only after the act has already run. Make the check its own call and
    read it, or do not claim to have checked.
  ground: >
    Pushed the shared sows branch with git log origin..HEAD && git push in one call.
    The range printed two commits, mine plus a8b91fed from runtime-unattended-bridge,
    and I published a foreign commit I had earlier and correctly declined to publish.
    Gate passed 271/0 and the commit was a SOW its own seat had titled confirmed
    published, so no harm; the process was still wrong.

- date: 2026-09-11
  stream: runtime-ownership-release
  sow-ref: SOW-07
  kind: gotcha
  genre: learnings
  lesson: >
    The label you print beside a tool's output can assert the opposite of what the
    tool said, and a skimming reader believes the label. Read the tool's actual
    contract before writing the banner, especially for tools that print on FAILURE.
  ground: >
    Printed EXIT=${PIPESTATUS[0]} in a shell that does not expand it, so an empty
    output plus an empty exit line looked like a pass; re-ran with rc=$? and got a
    real RC=0. Then printed gofmt -l output under the banner (empty = formatted)
    when gofmt -l had in fact listed the filename, which is how it reports a file
    NEEDS formatting. Same shape as the finding this stream reported: OpenSession
    returning REFUSED after work.go:127 already wrote the attacker's bytes.

- date: 2026-09-11
  stream: runtime-ownership-release
  sow-ref: SOW-06
  kind: craft
  genre: learnings
  lesson: >
    Before fixing an ordering defect, find out what silently depends on the current
    order. The obvious reordering can be a worse bug than the one it repairs.
  ground: >
    The wedge at work.go:127-130 invites writing the session record before the
    ownership claim. BeginAttempt at work.go:132-137 never consults the claim, so a
    session record is de-facto authority to begin an attempt and is safe ONLY
    because the claim precedes it; reordering would let a session that lost the race
    begin an attempt. Fixed by re-entrancy instead, with the reason in a code comment.

- date: 2026-09-11
  stream: runtime-ownership-release
  sow-ref: SOW-05
  kind: craft
  genre: learnings
  lesson: >
    Transmit a cross-stream contract by POINTING at the filed artifact, never by
    paraphrasing it in a message. A paraphrase drifts silently and its author is
    the least able to see the drift, because they will defend their own summary.
  ground: >
    Master declined to relay SOW-05 section 4 and pointed runtime-bridge-supervisor
    at the chain on origin instead. Reading it at the source, that seat corrected an
    error in Master's own paraphrase: Master had framed this stream's store-minted
    epoch and their expected-epoch fence as COMPETING approaches when they are two
    distinct requirements their package already satisfied simultaneously. Master
    reported he would have defended the paraphrase.

- date: 2026-09-11
  stream: runtime-ownership-release
  sow-ref: SOW-08
  kind: gotcha
  genre: learnings
  lesson: >
    A skipped test and a passing test are the same colour in a suite summary.
    Never let a test skip on an environmental precondition; assert the
    precondition loudly so a runner that cannot satisfy it is told, not congratulated.
  ground: >
    I wrote if os.Geteuid() == 0 then t.Skip in ownership_test.go. CI-55 ran as
    root, so the one case distinguishing ownership_held from ownership_unwritable
    removed itself from the run and reported green. Only CI-56, a deliberate rerun
    as nobody, caught it. Making it fail loudly under root is stronger than making
    it pass.

- date: 2026-09-11
  stream: runtime-ownership-release
  sow-ref: SOW-08
  kind: gotcha
  genre: learnings
  lesson: >
    A loop body is not an assertion when the loop can be empty, and a before/after
    snapshot of two empty trees is vacuously equal. Assert the population exists
    before asserting a property over it.
  ground: >
    My no-vacuum handover check ranged over the claim directory and would have
    passed on an empty chain, proving nothing. My record-id traversal test
    snapshotted a root that starts empty, comparing an empty string to itself.
    Both reported success having examined nothing.

- date: 2026-09-11
  stream: runtime-ownership-release
  sow-ref: SOW-08
  kind: craft
  genre: learnings
  lesson: >
    A detector whose reach is fixed in advance cannot catch an attack whose reach
    the attacker chooses. Compute the check from the payload, not from a root you
    picked before seeing it.
  ground: >
    snapshotTree walks from a root, but a path traversal by construction escapes
    that root, so ../../Library/LaunchAgents/com.attacker.plist was outside what
    my detector could ever see. Replaced with an assertion on the exact path the
    pre-change code would have written, derived from the attack string itself.

- date: 2026-09-11
  stream: runtime-ownership-release
  sow-ref: SOW-09
  kind: gotcha
  genre: learnings
  lesson: >
    A test that asserts only refusals passes on an implementation that refuses
    EVERYTHING, so it cannot tell a working guard from a total outage. Pair every
    negative suite with a positive control using inputs production actually sends.
  ground: >
    My three validator tests asserted only that bad identifiers were refused. A
    validateOwnershipKey rejecting rasa/outreach, the key the meetings API really
    passes, would have broken every meeting-released packet while every assertion
    in the file still held. Added positive controls for the four key shapes
    production uses.

- date: 2026-09-11
  stream: runtime-ownership-release
  sow-ref: SOW-09
  kind: craft
  genre: learnings
  lesson: >
    Do not over-apply the empty-loop rule. It governs populations computed at
    runtime, where the count is a fact about the world; a loop over a source
    literal has its count visible to the reader and needs no length guard.
  ground: >
    After SOW-08 required a length assertion before ranging over os.ReadDir
    output, the same guard on a five-element literal in the same file would have
    been noise that trains readers to skip guards. Recorded the distinction so the
    rule is not applied mechanically.

- date: 2026-09-11
  stream: runtime-ownership-release
  sow-ref: SOW-09
  kind: gotcha
  genre: learnings
  lesson: >
    An acceptance is bound to the PIN it ran at, not to your branch. If your tree
    moved past that pin, say so before the acceptance is read as covering the
    newer commit, especially when the decider wrote it without sight of yours.
  ground: >
    CI-59 passed at d2f871d and Master declared completion. My test file was
    already at acd0a4b, nineteen lines of positive controls added after that pin,
    which Master had not seen because I had not filed them yet. Letting the
    completion stand unqualified would have been a skip reported in the colour of
    a pass, one layer up, and mine rather than the harness's.

- date: 2026-09-11
  stream: runtime-ownership-release
  sow-ref: SOW-10
  kind: craft
  genre: learnings
  lesson: >
    Audit a test by asking what it would do against a WRONG implementation, not
    whether it passes against the right one. It needs no runner, no fixture and no
    permission, and it finds holes a green run cannot.
  ground: >
    Asking it of my three validator tests showed every assertion would hold on a
    validator that refused EVERYTHING, so a total outage and a working guard were
    indistinguishable. Master had demanded a true valid baseline from another seat
    for four consecutive rounds and did not see the same hole here, having applied
    the rule where it was paid for rather than where it applied.

- date: 2026-09-11
  stream: runtime-ownership-release
  sow-ref: SOW-11
  kind: craft
  genre: learnings
  lesson: >
    On a shared branch the line is the COMMIT BOUNDARY, not the authorship. Never
    commit another actor's staged content; always publish their committed content
    when it falls in your push range. A commit is the author's own filing act.
  ground: >
    I held a push carrying runtime-principal-definition's committed SOW-69, on the
    earlier ratified rule against publishing a co-actor's work. Master ruled it is
    one rule and not two: staging is not yet a declaration, a commit is, and the
    message, authorship and gate result are all already the author's, so
    publishing cannot misattribute. My SOW-10 and SOW-11 both reached origin
    carried by other seats' pushes, so the branch is mutually carried both ways.

- date: 2026-09-11
  stream: runtime-ownership-release
  sow-ref: SOW-11
  kind: gotcha
  genre: learnings
  lesson: >
    A ruling-request asked in chat prose and answered in chat prose leaves NOTHING
    durable. If you are asking for a decision, it belongs in open_questions where
    the answer can be cited back as a receipt.
  ground: >
    I asked whether a committed SOW in my push range was publishable in a report
    message rather than as an open_questions row, and the ruling came back in a
    message too. My chain was at CLOSEOUT with no row to close, so the craft half
    is banked here and the binding half is Master's to file. Both halves would
    otherwise have died with the session.
