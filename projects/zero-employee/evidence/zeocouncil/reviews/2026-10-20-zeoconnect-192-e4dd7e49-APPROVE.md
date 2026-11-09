Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeoconnect-seat-SOW-17

zeoconnect #192 at EXACT head e4dd7e49fe9dd663368dbde0c8634edcc2a33b5d (on merged main 738cf6c8; 6 files, +255/-2). Live re-read 08:27Z: OPEN, not draft. lane-precheck RESULT PASS. Verdict: APPROVE.
Council read the whole diff itself.
- (a) Inside the write transaction, the rebind now compares what it rebound with is_bound(transaction=the same transaction). It refuses with kernel_binding_unseen if those differ, or if the connection was bound before but nothing was rebound. That is exactly the P2 follow-up from the 44812390 review.
- (b) --acknowledge-open-ids: on top of the count check, the sorted ids must equal the open ids.
- (c) Tests for kernel_binding_differs and for the ids.
- (d) tests/test_revise_postgres.py adds 2 tests as the Broker role on PostgreSQL 17:
  - a bound connection row and its kernel row move together;
  - a mismatching kernel row rolls both back.
  It is added to venue_qualify's list, and the count test is updated.
VENUE EVIDENCE: builds/hubspotops/run3.json (sha256 ac80b7054d423a63d319542bf8333b6325f59e4189cd7d0671f596a735fa7c14) is bound by run3.source to commit 39c4e10f16b18cfa6fea63679d5195c2b3e95f31 (tree 14623007, clean).
- The run is on local PostgreSQL 17.11 (the operator's chosen venue): exit 0, 567 passed, and both revise tests PASSED.
- 39c4e10f to e4dd7e49 is the changelog only. Council checked that with git diff.
GATE: gate-192-e4dd7e49... (head on the first and last lines, dirty 0, exit 0, 2811 passed). Council's own run is NOT RUN (python; static review under Ruling C for zeoconnect).
P3 (not blocking):
- open_ids is ordered by SQL (collation), but acknowledge_ids is sorted in Python. These ids have a fixed shape, so the orders agree today. Compare as sets so a collation change cannot refuse a correct acknowledgement.
- The CLI splits --acknowledge-open-ids on commas without stripping spaces. Document the format as no spaces, or strip.
#190 CONDITION 2: the PG half is now proven. The sidecar 2026-10-20-zeoconnect-190-44812390-conditions-v1.json has been reissued (sha256 02da8152ff6b5303df2757aca4f1c387dcacc24e0f0f67decdcba7a788cf39cc; the old bytes are kept as -superseded-0827) with this evidence, marked PARTLY MET. It stays unsatisfied, because the sitting runs the merged 738cf6c8, which does not have #192's guard. The first call after the revise must still be the read. If #192 merges and deploys BEFORE the sitting, Council will mark condition 2 satisfied once it has the deploy receipt.
verdict/v1 for the Architect to sign: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-20-zeoconnect-192-e4dd7e49-verdict-v1.json sha256 9a9d084fa1771668156fbc5be49fc1c3eafeea1621907b1435e9ec9466915266. No conditions sidecar.
