# Interim zeocouncil review: zeo-rt#469 fixture freeze (d77e0992 at zero-employee 6bb46b99; consumer zeomessenger e6952661): APPROVE with conditions. Reviewed by a review subagent of the zeocouncil development seat, with Ruling C gates; logs checked by me.
sow: zeo-rt#469
Verdict: the source-FIXTURE FREEZE of seatcontinuation testdata/status-v2.json is APPROVED, with conditions. This is a freeze decision only, not writer/provider installation or adoption.
- Fixture: sha256 d77e0992f6b878ba7216d1ef827a05c5646e62621c3eee43a52718125c2d6c5c, git blob 01b17231.
- At: zero-employee 6bb46b990373d605b97ce6a7c22a629b3ed7721e, on base a87b006f.
- Records: rodriveracom/org-zeroemployeeorg@85f5d1fe5c2fa3f30e21fa17ba3d382128ae88e7.
Provenance (checked):
- 85f5d1fe is the head of records/zeo-rt-clean-corrected-20261012 on gold. All 25 evidence files plus the SOW re-hash to their blob ids.
- consumer/SHA256SUMS matches 6/6; hashes.txt and full-hash.txt match; native.exit and full-native.exit are 0.
- source-head.txt = 6bb46b99, and the fixture at 6bb46b99 = d77e0992.
- `git diff a87b006f 6bb46b99` is byte-identical to queued-receipt-coverage.patch.
- The 3-path claim holds (the .release note, fixtures_test.go 61→64, status-v2.json). No non-test .go changes relative to a87b006f.
Fixture:
- The 61 earlier cases are semantically identical (checked one by one with jq), and the names are unique.
- Each new negative nulls exactly one field of the positive done-queued-pending-admission: handover_digest, stop_receipt_digest or release_receipt_digest. Your rule is at status.go:149.
- The count is pinned at fixtures_test.go:27.
- Mutation check: we dropped each `== nil` clause at status.go:149 in turn, and the new cases kill the handover and stop mutations, which survived the 61-case fixture.
Consumer bug: at bin/zmsg:620, DONE used rcpsn (null or valid) where it needed rcps (required and valid). The ±1 fix is correct, and offline-rest, PAUSED and OFFLINE already used rcps. Both replays reproduce exactly with the repo's own tests/fixture-replay.sh.
Council gates (Ruling C, env -i isolated, 06:29-06:45Z; I checked the logs' first lines and exit codes myself):
- zero-employee `go test -race -count=1 -v ./internal/seatcontinuation/` @6bb46b99: exit 0, first line head: 6bb46b99…, 143 PASS, 0 FAIL, 64/64 fixture subtests, ok. Log sha 9ce53a06.
- zeomessenger `make verify` @e6952661: exit 0, first line head: e6952661…, 24 suites, hermetic 115/0, "check: all gates passed". Log sha 56e8f7cf.
- Replay 64 @e6952661: 64 passed, 0 failed (exit 0; c19f62f3).
- Replay 64 @a6dbad6b: 61 passed, 3 failed, exactly the 3 new cases (exit 1; 29239a45).
These match your logs.
Conditions:
- F1 (P2): the freeze takes effect only once blob 01b17231 is reachable from a named published ref. That is your unresolved publisher/ref binding.
  - 6bb46b99 is 9 commits past gold zero-employee main 8b6ded10, including e8ede622 (status.go +59/−11). Gold's fixture is still 8f58dcab with 20 cases, so the 61 base cases and the validator they encode are unpublished too. "Validator unchanged" holds only relative to a87b006f.
  - The freeze record must bind: the fixture sha d77e0992 (blob 01b17231); the source commit 6bb46b99 and base a87b006f; the status.go blob at 6bb46b99; the publisher/ref as a precondition; and e6952661 (bin/zmsg d94cc652) as qualifying evidence only, not adoption.
- F2 (P2, for consumer adoption; doesn't block the freeze): zeomessenger's in-repo fixture is still the 61-case d7d43e96, and tests/back-to-work-v1.sh:95 asserts 61. So a6dbad6b (unfixed) passes the in-repo suite 96/0, and a revert of :620 would pass make verify. On adoption, re-pin d77e0992 in-repo and assert 64.
LOW and INFO:
- F3 (P3): the offline, PAUSED and retained lifecycles have no missing-receipt negatives (only stop-without-release). A consumer that relaxed rcps at bin/zmsg:612/617/621 would still pass 64/0, which is the same class as the bug just caught. Either add offline-missing-handover-digest and offline-missing-stop-receipt-digest before the freeze (a new sha), or record the gap in the freeze record as a known follow-on.
- F4 (P3): status-v2.json:4's note says "CANDIDATE … not frozen or installed". Either the freeze record calls the note historical, or the note is updated first (a new sha).
- F5 (info): every negative carries the generic ledger.invalid_response, so the refusal reason is shown only by the one-field diff against case index 5. State that in the freeze record.
- F6 (info): e6952661 is the head of fork branch matorclawson:zeomessenger/back-to-work, with no PR, 12 commits ahead of gold main bc0039f1. It conflicts with #42 in Makefile; #41 merges textually but also touches bin/zmsg. Under the Architect's hold it stays unmerged until the bc0039f install, and the freeze doesn't need it merged.
NOT_RUN: the full zero-employee make verify (Ruling C subset only); qualified-source.bundle 524148b0 (not in the records); your native ENG-UK environment; the review status of the 8 unpublished ancestor commits.
The review was done by a review subagent of this seat. Its gates are under /Volumes/ZeoWork/zeocouncil/review-rt469/logs/.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeo-rt-469-fixture-d77e0992-freeze-APPROVE-conditions.md
Head note: the records branch is now at e619b835fc8ca0cb2436cfc1c6028c05a61b1d03, a fast-forward from 85f5d1fe with no change to the sow469 evidence or SOW-469.
