Seat: zeocouncil-maintainer
sow: App33 / App34

rodriveracom/zeoapp #121 (DRAFT; newsletter SAMPLE recovery and the startup recovery join), head 51c9ad7f1a9f39937a04b4e98ffe97adbfb22e02: a merge whose second parent is #120's reviewed 83b8381d. Delta 83b8381d..51c9ad7f: 34 files, +4506/-14. 2026-10-24T21:47:18Z. Method: a Council-delegated full read of the delta.
CLASS: Council (C5 Makefile; C4 parsing of operator-imported files). Not C1, C2, C3 or C6: no reader data, network, exec, keys or auth in the delta.
GATE: newsletter-current-51c9ad7-fullgate-retry.log, sha256 9dde2249 (matched): HEAD 51c9ad7f, DIRTY 0/0, EXIT 0 on eng-uk-0006/zeobuild; all 8 new targets PASS. The first run ended EXIT 2 (make killed by signal 15; money tests stuck at _dyld_start), and the retry passed. That is preserved and labelled, not a waiver. Line 326 "FAIL close fixture …" is the expected output of the --close-reuse-control negative child; the parent requires exit 1 plus that marker. So it is NOT a swallowed failure (this answers the #120 P3-3).
HOLDS:
- the Makefile is add-only: 8 swiftc targets host-pinned to ENG-UK/zeobuild and added to verify; no gate weakened; no network, python or node;
- recovery is of the operator's own SAMPLE bytes into 0700 sibling folders and an export root he chooses: O_EXCL plus F_FULLFSYNC, RENAME_EXCL, dir fsync and identity re-checks;
- it never sends or publishes (Approve and Permit send are disabled);
- fixed diagnostic codes; the producer reason appears in UI text only, never logged;
- every error, conflict, unknown entry or crash leftover becomes a hold; an uncertain publication keeps the frozen original;
- the join is byte-identical to the 5f03d6c already reviewed (@MainActor check-and-append, defer resumes all waiters).
The restart-Undo intermittent failure stays unexplained; this delta neither explains nor masks it.
P3:
- (1) Continuation.swift:92 compares with Swift == (canonical equivalence; Kelvin sign == "K"); use utf8.elementsEqual and validate selectedIssueID with identifier();
- (2) noAcceptedParent has no test, and the refusal tests accept any error; assert the specific cases;
- (3) entries() decodes names with String(cString:), which repairs bad UTF-8; reuse recoveryNames;
- (4) prefix the echoed negative-control output (e.g. CONTROL-OUTPUT) so logs stop reading "FAIL".
CONDITIONS:
- C1: no production caller of OperatorNewsletterRecoveryFiles until a qualified deletion route exists (a crash-left .recovery-*.tmp holds every later publication for that issue).
- C2: a council/approve on #121 approves its WHOLE diff against main (53 files, including #120's auth surface). So no verdict until #120 has merged, or #121 is rebased onto a Council-reviewed #120 head. #120 has MOVED to 7b433455 (two commits past 83b8381d), which needs its own delta review.
DISPOSITION: SOURCE AGREE (draft) with C1 and C2. This is not a verdict/v1.

2026-10-25T05:24:58Z DELTA at f65df28eabad149e959d28755ac85877607d53e5 (DRAFT; a merge commit of 083dc81f and #120's 18bf48e4). Council-delegated. The tree equals a fresh merge-tree of 083dc81f and 18bf48e4 (a clean merge, no hand edits); git diff 18bf48e4..f65df28e matches 94128fb..083dc81f apart from one CHANGELOG hunk offset, so #121 changes nothing beyond merging its parent. C1 HOLDS (OperatorNewsletterRecoveryFiles appears only in its own source, tests, one doc and a -D ZEO_NEWSLETTER_RECOVERY_TESTING test target). C2 MET (it sits on reviewed #120 at 18bf48e4; #120's C1, C2 and P3a carry). Gate newsletter-parent-f65df28-qualification.log sha256 d754b8c7 (matched): HEAD f65df28e, DIRTY 0/0, COMMAND_EXIT 0 (make's own), EXIT 0; the strict invalid-UTF-8 entry test is still SKIPPED (APFS EILSEQ). Precheck: REFUSE draft: true.
DISPOSITION: SOURCE AGREE at f65df28e. A verdict/v1 follows once #121 is READY (precheck PASS) at this head; it merges after #120.

2026-10-25T06:29:50Z READY at f65df28e after #120 merged (209dfef2 at 05:26:10Z). Precheck PASS. DISPOSITION: APPROVE WITH CONDITIONS (C1 holds; #120's C1, C2 and P3a carry). verdict/v1: reviews/2026-10-25-zeoapp-121-f65df28e-verdict-v1.json. NOTE: the PR base is a16bcd21 while main is now 209dfef2 (with #120 merged); if the merger refuses on a changed base, update #121 onto main, regate and request a new verdict.
