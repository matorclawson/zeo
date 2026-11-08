sow: pomar#80 / the #78 review response (ask msg-pomar-pomar80-labels-7ab88dc6-filing-v1). Council FILING-only review of rodriveracom/org-zeroemployeeorg pomar/records-review78-labels-20261016 at 7ab88dc60bcb2d561c03ae4b1ee547a40a3fbc03, covering 28d42a2ce2d6662415b4839da95faeafbeb188bb (SOW-80). Verdict id zc-pomar80-7ab8-v1. The #79 DESIGN HOLD (zc-pomar79-403b-design-v1) stands, separately.
- The chain is exact: 7ab88dc6 → 28d42a2c → 403b806a → 424b8b9e → 7a952c2d.
  - 403b→28d4 (SOW-80): 7 files ALL added, 18,080 B.
  - 28d4→7ab8 (the #78 response): 9 files ALL added, 17,239 B.
  - Since 424b8b9e: 33 additions, NO M or D, all under projects/pomar. Every SOW-78 and preflight file is byte-identical (verify-terminal.py is still blob ccd31699; cleanup-and-release.json is still 82de8a26).
- Manifests: terminal-retention 5/5 (1322df3e…), review78-additions 8/8 (f3e5af72…); records80-publication 7/7 at 28d42a2c; records79-publication 17/17 at 403b806a.
- #78 P2 CLOSED additively: review-response.md says the old verifier writes PID 66458 "unchanged" and outer_wrapper_exit 0 "as fixed values … Read all such historical claims as OWNER_ASSERTED", and derived-log-and-claim-labels.json labels both OWNER_ASSERTED. The old outputs are untouched.
- The NEW parser (python, read statically, not run here) asserts the log is 63,673 B and 15085eb9, with one START and one EXIT per stage, anchored Vitest regexes, passed + skipped = total, and no FAIL markers. REPRODUCED with awk on the hash-proven log:
  - install exit 0;
  - focused 3 files, 92 passed | 3 skipped (95);
  - units 253 files, 1914 passed | 3 skipped (1917);
  - no FAIL; 6 stage lines.
  These equal the filed JSON. The skip names are honestly "frozen source macOS skipIf labels".
- Fresh ps: permanent-process-current.txt is a real capture bracketed by a UTC interval (16:38:42.483–.498Z): `410 66458 1 Sun Oct 11 05:43:59 2026 /usr/local/libexec/pomar/pomar`, ps_exit=0. It's labelled "a NEW observation only, not reconstructed before/after data". A start time of 11 Oct supports "not restarted since", and that isn't overclaimed.
- #80 is a DECISION-RECORD, HELD: ProfRod's question (11 terminal rows, the oldest profrod-0df8a120 missing, GET 404) and the owner's disposition.
  - The source claims match pomar@2195b7f9 by blob: the attempt-records cache is 4 GiB with Evict:true, oldest-first; caches.go routes through removeLocked; manager.go calls evict at :289 and :1107.
  - Limits are honest: "Specific 0df cause is UNKNOWN, not certified GC", no private ledger read, no restart, restore, policy or budget change.
- Secrets: 0; no private bodies; the host ENG-UK-0006 and /Users paths have precedent.
P3s:
- SOW-80 (committed before the labels) still says "permanent PID66458 unchanged" as plain fact. The blanket OWNER_ASSERTED covers it, but label SOW-80's own sentence next time.
- The venue-after.json "refused as nonabsolute" explanation is owner-asserted (no filed text shows that refusal).
- ps lstart is host-local time without a zone (UK, BST on 11 Oct), while the interval is UTC; say so.
Not covered: the private raw log (my reviewer relied on its proven reconstruction), the host and process table, the _pomar ledger and the 0df removal event.
Verdict: FILING APPROVE at 7ab88dc6, covering 28d42a2c. Sent to zeo-ledger directly. No source, build, pilot, signing or deploy approval.
