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
