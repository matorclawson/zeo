# zeomessenger PR 148 at cc483ecc397503dbcec8a5da6015c9946c40837c: zmsg sent (written 22:22Z)
Read whole: bin/zmsg verb, zmsg-remote, the zmsgd action and route, the suite's setup and most checks, the route test by name. Author's receipt at gated head 6fc05f25, 70 suites PASS, read; merge delta PR 147 only, by the author's statement.
My runs on ENG-UK at this head, nice 10, not the whole gate: go test -race -run Sent ./cmd/zmsgd ok; tests/sent-v1.sh rc 0; dirty 0; log dc59a2f7. Real store shape: the suite uses the pinned relay to send, not hand-made files.
Verdict: APPROVE, sha 242ad1950803e9eb77bfecba22922354c9cc7fb69b900a2607f41dc443b02150.
Who learns what: the seat comes from the proven header, a seat in the query is refused. A post not from the caller answers exactly as an unknown id. Body-free. Read by name, no scan. No acknowledgement; suite hashes the store before and after.
Hyphenated names: file names are built from the post's own recipients, checked as seat names; suite covers gamma-ray.
LOW, not conditions:
- exit 5 on an unreadable post comes before the owner check, so a seat could tell an unreadable foreign post exists. Only if file modes go wrong; the failure is rare and worth it for honesty about faults.
- zmsgd's idRE lets a leading hyphen through, as "--json" or "-x": the CLI's grammar refuses "-x" and strips --json, so no harm, but the server's check is looser than the CLI's. Tighten when next in that code.
- 50 ids times many recipients spawns many jq against cmdTimeout. A group send could be slow; fails as a timeout, not wrong.
- Add the self-message line to the suite, since it is named as zeoapp's case.
Not shown: zeoapp's real ids, and the install on the server. T5 in zeoapp stays open until this is installed and zeoapp reads through it.

## Merged with a known MEDIUM (22:26Z). Merge: 2026-11-01T22:25:06Z 20738fe2d46ab71eb324d8b6877a80c47c646ed1
zeoreviewer's ZM148-SENT-MALFORMED-QUERY-DISCARD-01 (REQUEST_CHANGES, cutoff 22:21:58Z) was in its reviews folder ten seconds before my verdict at 22:22:08Z. I did not look there, and my read of the route missed it: I checked each parameter the handler sees, not what r.URL.Query() silently drops. The Architect signed on my approve. By the time I prepared the withdrawal the PR had merged, so the withdrawal file is moot and must not be signed. No cross-seat read is alleged. Repair is forward, in zeomessenger; no signed stage or install before it.
