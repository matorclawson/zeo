---
sow: integration-environments
n: 8
schema_rev: 17
project: zeocore
status: DESIGN
lifecycle: DESIGN-MEMO
created: '2026-09-09'
updated: '2026-09-09'
genre: sow
done_when: make verify and make build pass on consolidated head; only one Zeocore
  PR remains open
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: profrodai/zeocore
requested_by: operator one super PR 2026-09-09
---

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** DESIGN

Operator explicitly requests one consolidated PR to approve instead of three open Zeocore PRs. Live inventory identifies PR60 at 4fc56b46a75d653663077b8d912bbba8d24f4d90, PR61 at 492e67b6b12785eea1b642594d9a3a513e90f859 and stacked PR62 at bc7b3d737a0d2b2af7d523a6f74a30510724c113. PR62 contains PR60 by verified ancestry. Main remains e630cc5c. All three component heads have green hosted gates.

Reuse this principal session branch and PR61 as the consolidated PR. Merge the exact PR62 head into it, preserving all three component commits and current main. Source scopes are disjoint: environment/Supabase follow-up versus notebook execution and authoring reference. Assert every changed path's resulting bytes equal the owning component head; fail on unexpected overlap. Run the full gate/build with the already declared locked notebook dependencies, fix actual integration failures, and publish the exact combined head. Only after combined validation and publication, close PR60 and PR62 as superseded without deleting their branches/worktrees. Verify the remote open-PR inventory contains only the consolidated code PR.

Rewrite PR61 title/body around the entire final behavior, prior-head provenance and combined validation. Prior E1/E2 elder acceptance remains scoped to that component; it is not independent approval of the combined notebook/reference implementation. Preserve staging-only, trusted-code and external qualification limits. Publish a new single flat Markdown combined review packet in the existing private org PR647 and link it in GitHub issues; retain old packets as history. Other org PRs are distinct repositories/scopes and are not folded into the public implementation PR. No protected merge is attempted: the requested outcome is one concrete code PR for Operator approval.

All decisions this session are filed in this SOW chain: yes.
