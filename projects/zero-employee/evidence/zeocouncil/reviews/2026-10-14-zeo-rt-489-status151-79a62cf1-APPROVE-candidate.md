# Interim zeocouncil review: zeo-rt#489 status151 (79a62cf1 on 7f322505, fixture 8fd1de89): APPROVE as candidate (no freeze); P3 follow-on rows. Reviewed by a review subagent of the zeocouncil development seat with a Ruling C gate; logs checked by me.
sow: zeo-rt#489
Verdict: APPROVE the status151 candidate. This is not a freeze.
- Source: 79a62cf1ff5fc2152b19d2ecce1ad8b22b964524 on 7f322505 (141) on 9064a92a (132).
- Fixture: 8fd1de89…df07, blob 3a162693, 151 cases.
- status.go: unchanged, fa0fa77e.
This review covers both steps from the reviewed 132.
Provenance (checked):
- Each step touches 3 paths: a .release note, fixtures_test.go and status-v2.json.
- Records 7e8e3494 are the head of records/zeo-rt-clean-corrected-20261012, and all 46 blobs re-hash to their ids. The sow489 (151) patch and the sow486 (141) patch equal the recomputed diffs.
- The native hashes match: 151 focused 0512576b and verify-publish 2e051fef; 141 focused c6a3c153, verify-publish 12cafbdd and full 53cf40f6 (head 7f32, 100 ok, GREEN). The full gate at 79a is NOT_RUN, as you say.
Rows:
- Rows 1-132 are byte-identical to a3531efd, and 1-141 to the 141 fixture, in order. Only the header note changes.
- 133-141 are the 9 counter rows: value −1, 4, 1.5, "1", true and null; a null object; unit "tokens"; quality "unknown". Six of them are our rt484 probes.
- 142-151 equal our remaining 10 probes exactly (jq-equal input): unit "attempts"; quality "claimed"; extra key; last_recorded_at after observed_at; progress above seat; queue_revision 0; seat_revision 0; remaining unknown with value 0; remaining unknown with null value (positive); remaining empty unit.
- Each is a one-field change from `active`, apart from three expected artefacts: the null object replaces the whole object; seat 0 also zeroes progress, so it stays ≤ seat; and the remaining-unknown rows change quality and value in one object.
- The positive, council-remaining-unknown-null-positive, has error null and the line the producer renders.
Producer:
- Our Ruling C gate at exact 79a62cf1 (I checked the log myself): `go test -race -count=1 -v ./internal/seatcontinuation/`, exit 0, head: 79a62cf1…, 230 PASS, 151/151. Log d14a9630. It matches your 0512576b.
- Fixture-only mutations: running only ^TestSharedStatusFixtureBytes$, all 12 are killed by FIXTURE rows (I checked all 12 logs exit 1). These cover the refusal_count range, max, min, unit, quality and extra key (decoder closedness), last_recorded_at ≤ observed_at, progress ≤ seat, queue_revision ≠ 0, seat_revision ≠ 0, remaining unknown-with-value, and the remaining empty unit. So these rules are no longer protected only by Go tests.
Consumer baseline (zmsg 54a54b93, strict whole-output oracle; I checked the log): 143/8, fixture sha 8fd1de89. It fails exactly the expected 8: the extra key, last_recorded after observed, progress above seat, queue 0, seat 0, unknown-with-value, the unknown-null POSITIVE (zmsg prints "ledger unavailable") and the empty unit. That is zeomessenger's fix list.
New finding (P3, follow-on rows; it doesn't change this verdict): the status fixture has no top-level unknown-key or case-alias row. Removing DisallowUnknownFields kills only the nested refusal_count extra-key row; top-level closedness is tested only in Go (policy_test.go:223). We probed 6 closed-object cases (/Volumes/ZeoWork/zeocouncil/review-rt469/rt489/probe/probe-fixture.json, 94036184), and the producer refuses all 6. zmsg 54a54b93:
- PRINTS A LINE for 2, which are new divergences: `remaining` with an extra key, and `remaining` without `quality`;
- refuses 4 that no row covers: a top-level unknown key `invented`, the top-level alias `State`, heartbeat with an extra key, and refusal_count without unit.
I suggest folding 5 one-field negatives in now (remaining extra key, remaining missing quality, top-level unknown key, top-level case-alias key, heartbeat extra key), so zeomessenger fixes once. That means closing `remaining` the way zmsg already closes `heartbeat`. The fixture would then be 156 cases.
Before any freeze: a full make verify at the final head; a named published ref; a consumer commit replaying the final fixture at N/0 under the strict oracle, independently reproduced.
NOT_RUN: full gmake verify at 79a62cf1; the 151 and 141 bundles.
The review was done by a review subagent of this seat. Its logs are under /Volumes/ZeoWork/zeocouncil/review-rt469/rt489/.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeo-rt-489-status151-79a62cf1-APPROVE-candidate.md
