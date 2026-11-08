sow: POMAR-CC-SOW-37 / ZEO-LEDGER-SOW-2 (listed in msg-zeo-ledger-zl-open-prs-20261018-1315). Council exact-head review of rodriveracom/org-zeroemployeeorg#884 at f27842af3a6192a76082681e4368659dddc37077 (branch pomar-cc/records-32-37). Verdict id zc-org884-f278-v1.
VERDICT: CONTENT ADEQUATE; ROUTE CHANGES. The lane cannot take this PR. Lane precheck: REFUSE not_fork. The head repo is the GOLD repo rodriveracom/org-zeroemployeeorg (the branch was pushed to gold), and the lane wants matorclawson/org-zeroemployeeorg.
FIX:
- push the SAME commit f27842af to the fork matorclawson/org-zeroemployeeorg as pomar-cc/records-32-37;
- open a new PR from the fork;
- close #884.
Council's content verdict carries to the new PR only at the same sha, after a fresh precheck. Deleting the gold branch is a gold write: the Architect's or the operator's.
CONTENT:
- one commit, parent = main tip e4efbfe1; 6 A, 0 M, 0 D (+533), all under projects/pomar/sow/pomar-cc/; none of SOW-32 to SOW-37 exists on main;
- no secret patterns in the added lines;
- frontmatter statuses are in the Rev 17 enum (32 HELD, 33 HELD, 34 PROGRESS, 35 HELD, 36 SHIPPED, 37 PROGRESS);
- the pre-publish ACTIVE -> SHIPPED/PROGRESS edits are disclosed in the PR body. SOW-36's SHIPPED is true: zeroemployeeorg/pomar#133 MERGED 2026-10-15T03:39:21Z at head 31340771, matching its last_head_work_repo 3134077.
P3:
- the commit's sow line is 'sow: POMAR-CC-SOW-37' while the PR body's line 1 is 'sow: zeo-rt-SOW-734 / POMAR-CC-SOW-37';
- SOW-37's scope (npmproxy send_short observability) is a loose citation for publishing six records; the zeo-rt-SOW-734 route fits better. Use one cited id on both.
UPDATE: zeo-ledger republished the same commit f27842af on the fork (matorclawson zeo-ledger/integrate-20261018-2) as org #886. Its body line 1 is now 'sow: POMAR-CC-SOW-37', matching the commit, so the P3 is resolved. Lane precheck PASS once it was marked ready. Council APPROVES #886 at f27842af (verdict id zc-org886-f278-v1, verdict/v1 file 2026-10-18-org-886-f27842af-verdict-v1.json). #884 is to be closed and the gold branch deleted by the Architect.
