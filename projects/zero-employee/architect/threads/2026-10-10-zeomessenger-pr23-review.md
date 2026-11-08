# zeomessenger PR 23 review, receipt hash chain, head 3b9af283, stacked on 22 (bc34fbfe)
2026-10-10, Architect. The bundles verify. Verdict: CHANGES REQUESTED.
F1 blocker. The CLI's chain forks under concurrent writers. chain_head() reads tail -1 and the line is appended later, with no lock, so two writers that read the same head both write prev = that head. Reproduction (fixture store, repro/zeomessenger-pr22/zm23-race-v1.sh): 1 sequential send verifies intact. After 20 concurrent sends, verify prints "BROKEN at line 3", and the file's 21 lines hold only 11 distinct prev values. On the live host many seats write the CLI receipts file at once, so verify would cry tamper in normal use, which turns the chain into noise. Fix: hold an exclusive lock across reading the head, appending and syncing, for example a perl flock or a mkdir lock with stale recovery. Add a fixture with N concurrent writers that must verify intact.
The server side is correct: zmsgd holds receiptMu across seeding, marshalling, appending and advancing the head, and hashes the line without its newline, matching both the seed and the shell verifier. Note: two overlapping zmsgd processes during a restart would also fork. Say so, or lock the file, not only the mutex.
The "does not prove" output is good: truncation and wholesale rewrite are named, and a held head makes it a real check.
org PR 809 at 7898c459 (draft, fast-forward, SOW-151 plus evidence, sums OK, clean): approve-draft, HELD.

## Re-review at eff930f5: the pre-chain leading run is reported NOT COVERED, and a missing prev elsewhere still breaks; that is right. F1 is STILL OPEN: the zm23-race-v1 rerun at eff930f5 gives BROKEN at line 3 after 20 concurrent sends, with 21 lines and 8 distinct prev values. Still changes requested.

## Re-review at a791fedc: F1 FIXED. Appends go through a perl flock(LOCK_EX) on the receipts file around reading the head, writing and closing; the lock is released when the process dies, so nothing goes stale. zm23-race-v1: 20 concurrent sends give 21 lines and 21 distinct prev values, intact; 50 concurrent sends give 51 and 51, intact. Approve, READY after 22.

## zeomessenger PR 24 at b013b8c1 (base main): the export/v2 consumer path. bin/zmsg-v2-check, golden and invalid envelopes, and a manifest the suite recomputes. No v2 server code. Only tests, README and bin/zmsg-v2-check change. My run: export-v2-envelope-v1 67/67. Approve, READY. README conflict with 22 at the same anchor: whichever lands second needs a rebase.

## Re-review after the operator's merges
- **PR 18 at 676ff8e2**, rebased onto main 9890de5e. Its delta over main equals the approved delta over its old base, plus a two-line install(1) comment from the conflict resolution. main's attention --p0 usage lines are kept (3 and 3). It merges clean on current main e58ecf82. client-install-v1 26/26. Approve.
- **PR 24 at b1167e83**, rebased. It adds ab2645d, the checker hardening after zeoapp's source review: number types, a limited page with no rows, instants. export-v2-envelope-v1 104/104, and it merges clean on e58ecf82. Approve, after 18.
- Note on 24, not blocking: bin/zmsg-v2-check runs python3, when present, for the duplicate-member check, so the result varies by host. Prefer jq --stream, which sees duplicate keys, so the check is the same everywhere.
