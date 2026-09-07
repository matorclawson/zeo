---
sow: tmux-seat-identity-runtime
n: 16
schema_rev: 17
project: zero-employee
status: HELD
lifecycle: SELF-CORRECTION
created: '2026-09-07'
updated: '2026-09-07'
genre: sow
done_when: Full SOW-01 restoration acceptance including authenticated activation,
  fault recovery and controlled cutover passes.
restaufwand: 1
sow_repo: example-org/org
work_repo: rodriveracom/zero-employee
requested_by: operator directive 2026-09-07 on merged PR 87 and subsequent external
  review
---

# PR 87 merge and automatic tag publication correction

Created 2026-09-07. Continues SOW-15. Full restoration remains HELD.
PR 87 merged at 2026-09-07T17:39:19Z as
4d11daae14a32a70159f57fe452b18e1ca01dae6; its tree equals reviewed head 20855f1.
The runtime session worktree fast-forwarded to that merge before this correction.

External comment 5574789900 on issue 602 accepts the other follow-up mechanisms
but requires changes for automatic tag following. Only one new external comment
was available at this check; PR 87 had Operator approval and no inline comments.
The full review is preserved in review-packets/issue-602-tag-following-v1/.
The merge is not treated as external acceptance of this defect or full restoration.

The review falsified SOW-15's broad branch-only push guarantee: explicit refspecs
still allow push.followTags=true to publish reachable annotated tags. I reproduced
this with the strengthened disposable bare-repository test: the old implementation
published refs/tags/v9. Correction commit 88adecffea23c393ba5373bbf5cfec84c2c23e86
injects --no-follow-tags into internally constructed argv. The original user
argument grammar still refuses caller-controlled tag flags. terminalTool invokes
the normalizer immediately before exec after the existing verification path.

The regression enables push.followTags, creates an annotated v9, retains the
lightweight same-name seat/test tag and foreign main upstream, and checks the
complete remote ref set plus unchanged main and the correct assigned commit.
It failed before the fix and passed after. Full make verify passed, including
1156 Python tests, one existing skip, Go vet and uncached race tests. The corpus
gate first refused because the shell Python lacked pytest; RETRY using the
existing runtime virtual environment passed all configured corpus checks. No new
dependency was installed and no gate was bypassed.

Evidence logs: tag-following-regression-red-v1.log,
tag-following-regression-green-v1.log, tag-following-verify-v1.log,
tag-following-org-verify-v1.log and tag-following-org-verify-v2.log, all in the
preserved 20260907-runtime-outage recovery directory. The red test retained the
old normalization expectation so it reached the behavioral remote-ref assertion.
No new live terminal canary is claimed: existing 20855f1 canaries remain historical
lifecycle evidence; the local bare-repository regression proves this Git change.

Next acts: finish the normal checked push and create the correction PR; wait for
its enabled CI checks; export the complete source, patch, review and logs as one
flat Markdown packet with verified source hashes, commit/push that packet and
publish its immutable download link on issue 602 and the new PR. The packet
builder is new and append-only. No second architecture review is requested by the
reviewer after this focused correction and regression.

No real provider, credential store, production daemon or seat was changed. Full
SOW-01 reservation release, persistent budget exhaustion, crash/acknowledgement
recovery, actual provider/auth and production cutover gates retain their holds.
All decisions and findings this session are recorded in this SOW: yes.
