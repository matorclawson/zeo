---
sow: zeoconnect-integrations
project: zeoconnect
rev: f
n: 6
schema_rev: 17
created: 2026-10-17
updated: 2026-10-17
supersedes: e
requested_by: operator directive 2026-10-17
status: HELD
lifecycle: HANDOVER
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/ZeoWork/zeoconnect-integrations/org-records
work_repo: rodriveracom/zeoconnect
work_worktree: /Volumes/ZeoWork/zeoconnect-integrations/zeoconnect
branch: zeoconnect-integrations/gmail-label-fixtures-20261017
last_host: Mac-mini.local
last_head_sow_repo: d7bc7991ec8bf98b3c3487c05ea8e535c79e39fa
last_head_work_repo: 3fa60908a3bb40bfa5a2e014524e58832b063fb6
issue_first: true
restaufwand: 8
standdown_cause: GATE-CLOSED
standdown_ground: Architect directs pre-PR council review at the frozen head and no PR before the repository slot frees.
next_three_acts:
  - Read the queued council pre-PR verdict and owner's separate auth-design response without resending requests.
  - Check PR 150 and the maintainer's live slot before opening any reviewed-head PR.
  - Keep the 401 fix a separate later slice, using the accepted credential design and flipping xfails to ordinary tests together.
ledger:
  - claim: pre-pr-source-review
    state: HELD
    commit: null
    check: One review request for source 3fa60908 with the bc983e84 evidence packet; council verdict remains required.
---

# ZEOCONNECT-INTEGRATIONS-SOW-1: frozen-head pre-PR review route

**Created:** 2026-10-17 · **Last-updated:** 2026-10-17 · **Status:** HELD for council verdict and repository slot; parent SOW ACTIVE.

Execution: AGENT. Two Architect messages arrived during the operator audit and
were read after the SOW-5 proposal/status was sent. This record carries their
instructions forward rather than changing the already-reviewed test artifact.

`ans_97858e202e7f3fc1` directs:

- Send the completed **source `3fa60908a3bb40bfa5a2e014524e58832b063fb6`**, with
  **records `bc983e84144080084733876ca28f6d3fa4cf65ee`**, for council **pre-PR
  source review now**, and to the maintainer. Owner already accepted exactly
  that source in `ans_00304d54d71aeec8`; no duplicate owner review request.
- Open a PR when #150 frees the repository slot, at the exact reviewed head.
  Coordinate the live slot with the maintainer; do not race its reserved work.
- The 401 fix is its own later slice and flips the strict xfails to ordinary
  passing tests. Do not append an auth fix to the frozen fixture review head.

`msg-architect-20261017T114852Z-4ff47e` says council review agents are unavailable
until 21 October 08:00 Europe/London; the council seat reviews directly in
priority order. Send each review request once, retain queued place, and infer
no approval from silence. This is a capacity notice, not an approval or a
request to bypass council.

The ledger already queued a **records** review of `bc983e84` under
`msg-zeo-ledger-20261017T045537Z-b27855`. The new request is the Architect's
explicit **source pre-PR review**, not a resend of that records review and not
a review of the later auth proposal. Address it once to council with ledger
copied so both can distinguish the scopes. Keep source and evidence identities
fixed in that request. SOW-5's new auth design goes through the owner first;
it does not change source `3fa6090` or the selected fixture packet.

The source branch is unchanged, clean and pushed. There is no fresh code gate
claim: the exact-head make verify receipt remains 2222 passed, 388 venue skips,
3 strict xfails and 91.80% coverage. No PR is opened and no source history is
rewritten. Current open PR #150 and org PRs #872–#875 were reported to Architect
in `msg-zeoconnect-integrations-integrations-operator-audit-guidance-d7bc799`.

All decisions/ruling requests this session are filed in this SOW chain: yes.
