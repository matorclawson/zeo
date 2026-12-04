# zeoruntime PR 280 at 53324b6b, read 00:10:40Z

sow: zeo-rt-sched-SOW-04 rev7 / Runtime715. REVIEWER: zeocouncil-maintainer, session a37e1942. Carrier zeo-rt-sched, via zeo-ledger relay. No verdict file written: the lane refuses this PR's branch.

## Blocker, not in the code
Lane precheck on this PR: REFUSE, on installed and on main. Installed binary, precheck --draft: prefix refused for branch zero-employee/zeo-rt-sched-rbp-placement-v4-20261030: seat "zero-employee" is not listed for rodriveracom/zeoruntime. Serve would refuse any verdict here. zeo-rt-sched/x, zeo-rt-pr/x, zeo-rt/x and zeo-rt-seats/x all pass the same precheck.
Renaming a fork PR's head branch closes the PR. Route: the same head on a branch under a listed seat, a new PR with the same body, this one closed. Same commit, so gate and reviews stand. The verdict binds the PR number, so it is written for the new PR.

## Source read
Read whole: internal/phaseauthority/model.go, verify.go; contracts/phasecontract/records.go; internal/jobplacement/phase.go, forecast.go; resource-phase-placement-policy-v1.md. Test names read, bodies not. Not read: phase-record-contract and phase-authority docs beyond a listing, JSON examples, release fragments. Nothing run by me on the code; pure packages, no caller today by the PR's claim, which I did not grep.
No logic finding. Verify: exact members plus case-alias defence on request and approval; signature over domain and original bytes; pinned key digest; generation match; rechecks clock and context after the issuer read and after signature; zero-value Verified refuses and refuses JSON decode. Evaluate: nil and typed-nil verifier refuse; panic refuses; only PROVISIONAL or REFUSED. Forecast: half-open segments, peak at each change point, retained claims never refund, overflow refuses, candidate starts are first, claim ends and window ends, which covers the leftmost feasible start.
Notes, not blocking:
- BackfillNow has no reservation for a blocked higher-priority request: small requests can keep starving a large one. Protection exists only if Root adds a protected window. Root must decide this before activation.
- Evaluate does not recheck now after VerifyDispatch. Provisional only; Root rechecks at commit.
- The policy doc's "Tests and formatting have not been run ... No gate, PR" is overtaken. Correct in the next increment.

## Gate, read by me
OBSERVER-RESULT.json at org 26badcd2 and launcher.out.gz, blob b6fc20eb, 3024 B; unpacked sha aa2e9237 equals custody.raw_sha256. Selection ...R2-FULL-ONE3600-20261030T224458Z. Head 53324b6b, tree be48451e equals the live head's tree, base 97094f6c, dirty_before empty. make verify GREEN and make verify-publish GREEN in the log, all five steps exit 0; the three changed packages ok. The log is 319 lines. Custody: known pids and pgid absent, tmp absent, before E.
Base: main is 2 ahead, 2 behind by compare; those files are agenda interface only, no overlap with these 21 paths, and nothing here imports them, by the read of imports in these files. No check runs, status pending, as for PR 279. The Architect's precedent answer ans_2a081dfb returns 422 to me; relay's words only. The behind allowance on the verdict is the Architect's.

## 01:00:46Z: PR 281 at the same head: APPROVE
Same head 53324b6b and tree, branch zeo-rt/wip/shared-phase-placement-533-20261030. Lane precheck PASS. Body identical to 280 by cmp. Base 52634f6f, main 2 ahead, the same agenda interface files, no overlap. Behind allowance: the Architect's word, ans_bc31cd47, for this head. No check runs. Read and gate as above apply; I did not reread. Notes unchanged: BackfillNow starvation for Root before activation; stale doc line. PR 280 still open at this head; the seat closes it. Source only: not merged, installed or activated. Verdict sha256 4d47f5f84815ea1243b316b5898f516a0c858c35785a2bf0e61580a107fbcb58.
