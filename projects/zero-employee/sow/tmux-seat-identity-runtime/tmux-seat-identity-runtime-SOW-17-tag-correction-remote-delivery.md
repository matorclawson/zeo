---
sow: tmux-seat-identity-runtime
n: 17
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
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: operator directive 2026-09-07 on merged PR 87 and subsequent external
  review
---

# Tag correction remote delivery and filing identity repair

Created 2026-09-07. Continues SOW-16; its implementation and evidence remain valid.
SOW-16 accidentally inherited the authoring model's scaffold sow_repo value
example-org/org. This revision explicitly supplies the real corpus identity
rodriveracom/org-zeroemployeeorg. No repository, worktree or credential changed;
the earlier record remains preserved. The model validator emitted a warning, not
an error; I should have supplied the identity explicitly before the filing.

Correction commit 88adecffea23c393ba5373bbf5cfec84c2c23e86 is pushed and verified
in origin/principal/zeo-runtime/recovery-20260907. PR 88 is open:
https://github.com/rodriveracom/zero-employee/pull/88.
The normal pre-push gate passed 1156 tests with one existing structural skip.
The prior full runtime gate also passed Go vet and uncached race tests. No gate
was bypassed. Runtime worktree is clean. This PR's CI is pending at this filing.

Packet directory: projects/zero-employee/review-packets/issue-602-tag-following-v1/.
After enabled CI passes, run its build-packet-v1.py with the full commit above and
88; it checks the current clean head, embeds exact source objects and records
source offsets/hashes, the complete patch, reviewer comment, red/green regression
logs and full gate output. Commit/push generated Markdown and manifest, verify
remote bytes at the org commit, then post the immutable download link to issue
602 and PR88. The completed packet's CI snapshot is the definitive later state,
not this filing's pending observation.

There is one new external review on issue 602, comment 5574789900. No second new
review or inline comment on PR87 was found at the repeated API checks. That
review calls for only the focused annotated-tag correction and regression, and
considers the other PR87 mechanisms sound. The new correction is not self-accepted.

Full SOW-01 restoration remains HELD on its existing reservation, persistent
activation budget, crash acknowledgement, real provider/authentication and
production cutover requirements. No real actors, daemon or credentials changed.
All decisions and findings this session are filed in the SOW chain: yes.
