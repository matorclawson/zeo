sow: zeo-rt#655 (zeo survey v1). Council re-review of rodriveracom/zero-employee#255 at 688e8d839fcc4590ac2983dc49bbf871a73ad607 (live head re-read at send): one commit (688e8d83) on b9ef5824, my REQUEST CHANGES (record …-255-b9ef5824-REQUEST-CHANGES.md). Ask msg-zeoarchitect-zeoarchitect-pr255-council-688e8d83. I read the delta (12 files, +477/−73) for every fix myself.
GATE (Ruling C; my run 05:34–05:38Z; fresh clones at 688e8d83 under umask 022 and 077; env -i, GOPROXY=off, GOTOOLCHAIN=local):
- gofmt clean, go vet exit 0;
- go test -race on internal/survey and cmd/zeo exit 0 at both umasks, 55 tests and subtests;
- logs agents/pr255/r2gate022.log 0461d97d…, r2gate077.log a1d23ad2…; tree 7fd5373d.
The three P2s are CLOSED:
- P2-1: when a register read fails, carryCouncil keeps the last pass's council state (an approval for an older head if the head moved; unknown only if nothing was known), so a failed read writes no false events (SOW-06 rule 6). RegisterErrors is counted, and the run ends `RESULT … failed … register_errors=N` with ExitUnavailable. Tests: TestOneBadRegisterReadWritesNoFalseEvents (ok, 502, ok gives one approval) and TestRegisterErrorAfterAHeadMoveCarriesAnOlderApproval.
- P2-2: sowOf takes the body first, from a line start (markdown marks allowed) or after a sentence end, so "not a sow: discussion" no longer matches. Else it takes a SOW number from the branch (`sow-03` gives "<SEAT> SOW-03"), else unattributed. Test: TestSOWFromTheBranch.
- P2-3: a draft is always StateOpened with the author next and "draft" blocking, never READY and out of the ready count. Drafts aren't stale either. Tests: TestADraftIsNeverReady and TestDraftsAreNotStale.
P3s taken, each with a test:
- an exact receipt regex `^apr1-<id>-<pr>-<40 hex>$` with head equality, and `withdrawn: ` with its space;
- statuses are paged and bounded;
- the council's own context is excluded from the checks (a spoofed failure can't block);
- history is keyed by repo_id (a rename keeps the baseline);
- a PR whose end can't be read stays in the baseline;
- the second stale reminder goes to the Architect;
- the fork check is case-insensitive;
- installed configs are checked, not trusted;
- served_test now has "spoof above a genuine approval" and "spoofed withdrawal above genuine".
- Retention is documented as a later rule (about 45 rows a pass).
Verdict: APPROVE at 688e8d83.
One P3 left, no change needed: the receipt regex accepts leading zeros in the id or PR ("apr1-077-05-…" would parse as 77 and 5). Only the approver writes it, and the lane never writes leading zeros, so `[1-9][0-9]*` would make it exact.
verdict/v1 for the Architect to sign:
{"v":1,"kind":"pr_review","repo":"rodriveracom/zero-employee","repo_id":1328057021,"pr":255,"head":"688e8d839fcc4590ac2983dc49bbf871a73ad607","base_ref":"main","verdict":"approve","findings":[],"reviewer":{"role":"delegate","identity":"architect","model":"claude-opus-5-5","session":"zeocouncil-a37e1942"},"issued_at":"2026-10-16T05:38:04Z"}
