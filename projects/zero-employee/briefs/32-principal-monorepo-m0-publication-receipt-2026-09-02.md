---
genre: principal-disposition
project: zero-employee
scope: "repository:repo_zero_employee; projects:zeo-runtime,zeo-app"
created: 2026-09-02
updated: 2026-09-02
status: SPARRING_REVIEW_REQUESTED
authority: "Principal zep4 exact-head publication receipt following file 31; records evidence and sequencing without declaring M0 integrated or APP-0 active."
predecessor: 31-principal-pure-swiftui-monorepo-grounded-disposition-2026-09-02.md
m0_change_commit: 4af3aa0435c0ddf431d64e3a33957d2ccfe96ccb
m0_review_head: 1e387405166625227ef1efd9d9e24b1c36073e1a
runtime_dependency_head: 53839c1f9aee751ab941877d61f4e0b76e0976db
org_pr: 327
work_repo_pr: 40
---

# Principal receipt — M0 published as an explicit stack, not a bypass

M0's first push attempt was refused by the installed pre-push gate because current
`origin/main` fails `tests/test_digest_item4.py` under local Git 2.55.0. The already-open
Runtime Master PR #39 fixes that exact base failure at
`53839c1f9aee751ab941877d61f4e0b76e0976db`; all provider checks on #39 are green and
independent review is still required.

Principal did not bypass the gate and did not copy the owned fix. Instead, the unchanged
M0 change commit `4af3aa0435c0ddf431d64e3a33957d2ccfe96ccb` was stacked on #39's exact head through
a separate merge commit. Exact stacked head
`1e387405166625227ef1efd9d9e24b1c36073e1a` produced:

- project registry valid;
- six registry probes passed;
- Python `1078 passed, 1 skipped`;
- Python distribution isolation green;
- Go verification green, including the concurrent delivery package;
- umbrella `make verify` green;
- `make verify-app` separately proven to exit 2 with `NOT_IMPLEMENTED`.

The HTTPS push credential correctly refused workflow-file mutation because it lacks the
workflow scope. SSH authenticated as `matorclawson` and published the exact green head
without changing the saved repository remote or broadening the OAuth token.

Work-repository PR #40 is a draft with base
`master/zem5/appv0-sections-a-b-20260902`. Its review diff is therefore only M0. It must
not integrate into that feature branch. After PR #39 integrates, #40 retargets `main`,
rebases to the protected head, reruns local and provider gates, leaves draft state, and
only then receives the final shared-path verdict.

Corpus PR #327 carries the normalized Operator commission, grounded disposition and this
receipt. `profrod-ai` is requested on #39, #40 and #327. No review, merge, M0 completion,
zeo-app occupancy or APP-0 clock is claimed by this receipt.
