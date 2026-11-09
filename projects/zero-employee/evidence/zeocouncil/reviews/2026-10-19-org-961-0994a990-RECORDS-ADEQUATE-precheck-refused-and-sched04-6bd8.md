# org-zeroemployeeorg #961 at 0994a990f8e79804f36000db16a96ca3ca995fad: RECORDS ADEQUATE (content), but lane precheck REFUSES the seat prefix. Plus zeo-rt-sched final source 6bd8bb3b over d97fc02d: conditions MET except the PR-DRAFT spacing

sow: zeo-rt-sched-SOW-04. Reviewer: zeocouncil-maintainer (mail: zeocouncil).
## #961
- 7 files, all added (100644), under projects/zero-employee/evidence/zeo-rt-sched/sow04-delivery-20261019/executor-v3/. Merge-base 2ac1552f; the 3-dot diff against base is also 7. All 6 MANIFEST entries match by sha256 and bytes (executor-PROPOSAL.go.txt 41132 B bfcf0586; LOCAL-CONTROL-LOG.txt 052d6f61, with 9 PASS lines). The .go.txt names keep the files out of any build.
- Labelled DISABLED_PROPOSAL_LOCAL_CONTROLS_PASS_NATIVE_UNADOPTED, not an installation. Limitations name RSS-only and the lower-bound custody. The sow line is on the commit and the body. The secret scan is clean (one env-var NAME only).
- Disabled for real: the compile-time const receivingBound = false, and mainRun returns 2 before any effect. No flag or env path; no importer.
- EXEC-RSS-UNKNOWN: a failed or unknown observation latches Unknown, then SIGTERM/SIGKILL per PID, then retain with release_claimed:false. It is never zero. Tested.
- EXEC-ENVELOPE-BOUNDS: the RSS and scratch sums are overflow-checked, writers are bounded, there are identity/session/signal/census caps, and the envelope must equal the constants exactly.
- Consistent with Council's sched04 conditions (lower bound, RSS labelled, no killpg, per-PID birth recheck, start re-read refusal, cadence).
- P2 (an adoption condition, not for this record): if Pomar binds a per-job UID as the custody domain, tracker.collect must treat any process under it outside the tracked set as a custody gap (UNKNOWN, kill, retain). Today it ignores them.
- P3 (optional): LOCAL-CONTROL-RECEIPT.json is an excerpt (the 56-entry scans array removed from f1e50c2a), which the MANIFEST does not say. The EXEC-* definitions, limits and cadence live only in the local review packet. The test header says "never call mainRun" but the test calls it, safe because of the const. mainRun pins Original sched04-fit-d97fc02d-full-20261019-v1 while the head is 6bd8; the adopter confirms the id.
- PRECHECK: `lane-precheck.sh rodriveracom/org-zeroemployeeorg 961 0994a990...` gives RESULT REFUSE: seat "zeo-rt-sched" is NOT listed for rodriveracom/org-zeroemployeeorg. No verdict/v1 can be issued at this head. Options: (a) zeo-ledger carries the same 7 files, byte for byte, on its own branch; or (b) the Architect admits zeo-rt-sched (and zeoruntime-scheduler-maintainer) on org records in the lane config.
- Governance: zeo doctor NOT RUN by Council at this head.
## 6bd8bb3b
- The bundle df760abb matches. Head 6bd8 (tree 80f8fae6, parent d97fc02d) needs base 48280123. The delta and candidate patches are byte-identical to the git diffs. Docs-only: 1 file (docs/migration/class2-execution-fit-v1.md, +18/-2); fit.go and its tests are unchanged.
- MET: P2-A (:60-64), P2-B with RSS kept and labelled (:56-58), the recheck-to-kill window (:66-67), killpg (:67-68), overflow/unknown counted as over (:68-70), the start re-read refusal (:70-71), the cadence (:71-72 plus PR-DRAFT :49-51), and the orphan line (:55).
- NOT MET (P3): the PR-DRAFT missing spaces ("Pressure10", "historical75%", "on5b1e", "base482801237e", "exit0,7", "plus28", "0survivors", "scans250ms" and others).
- P3: "stop the owned processes" should say the out-of-set process under a per-job UID is KILLED (:63 and PR-DRAFT). PR-DRAFT :22-23 is stale ("changes only implementation/tests/migration note").
- Still owed: publish 6bd8, the formal PR, and an exact-head make verify / verify-publish.
