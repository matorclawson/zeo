---
sow: zeoconnect-ui
project: zeoconnect
n: 14
rev: n
schema_rev: 17
genre: sow
created: '2026-10-17'
updated: '2026-10-17'
status: HELD
lifecycle: RECON
execution_id: ZEOCONNECT-UI-SOW-5
requested_by: 'latest operator instruction: check/commit, discuss PR scope with council, update Architect and continue; owner ans_aa615f7283f32444; Architect ans_4df3ba0d120737c3'
supersedes: m
issue_first: true
sow_repo: matorclawson/org-zeroemployeeorg
sow_worktree: /Volumes/ZeoWork/zeoconnect-ui/records
work_repo: rodriveracom/zeoconnect
work_worktree: /Volumes/ZeoWork/zeoconnect-ui/zeoconnect
branch: zeoconnect-ui/organization-pages-20261017
records_branch: records/zeoconnect-ui
last_head_work_repo: 26da14c7c19933c2955792a575e349f5b77880d3
last_head_sow_repo: bfdf27577778585ce3df97ffd2850264f03469aa
last_host: Mac-mini.local
restaufwand: 2
ledger:
  - claim: maintainer-has-no-objection-to-frozen-organisation-source
    state: FINDING
    commit: 'matorclawson/zeoconnect@26da14c7c19933c2955792a575e349f5b77880d3'
    gate: owner-source-review
    check: 'ans_aa615f7283f32444 reads the diff, says NO OBJECTION; not council source approval; account-pagination note checked with 101 synthetic memberships'
next_three_acts:
  - 'Send operator-requested PR scope discussion through Ledger, naming current #154 and a concrete organisation-only body'
  - 'Update Architect with frozen-source status, next PR objective and request guidance following the operator discussion instruction'
  - 'After #154 merges, rebase onto then-current main, fully gate and open one organisation PR; source verdict goes through the PR, A/B later separately'
---

# SOW 14: council scope consultation and frozen-source preparation

Operator housekeeping found both worktrees clean. Source remains frozen at 26da14c7 on the fork, with existing exact sow trailers and no source change. The minted execution SOW5 exists; no replacement mint is needed. Latest fetch leaves main d4dcbe8. The only open product PR is the maintainer's #154, now at 4e70d15012d031e44a149048975f7e528122bf86 (newer than earlier recorded 068733a). This seat has no open PR; its latest organisation work needs one when the assigned slot is free.

Owner source review ans_aa615f7283f32444 has NO OBJECTION to 26da14c7. It checks the native/server slug grammar, unchanged create authority apart from truthful created-feedback filtering, same bounded membership lookup/current-owner context, existing checked switch forms and explicit created result/cancel path. It is the owner's read, not a council source verdict. The nonblocking member-role switch note agrees with existing authority. The pagination note is now checked at the unchanged frozen source: with 101 synthetic active memberships the list shows its capped 100 and Account follows five pages of 25/25/25/25/1, exposing all 101 uniquely with row count unchanged. No production/provider access or source modification. [Pagination receipt and concrete scope packet](../../evidence/zeoconnect-ui/ZEOCONNECT-UI-SOW-5/pr-scope-consult-v1/COUNCIL-QUESTION-v1.md).

Architect ans_4df3ba0d120737c3 explicitly says keep 26da14c7 frozen until #154 merges; then rebase organisation-pages-20261017 onto then-current main, run full gate and open ONE PR with first body line sow: ZEOCONNECT-UI-SOW-5. The PR is the council source-review request, with one delta only if rebase changes more than the base. Follow that route; no source verdict is solicited separately by mail. A/B remain later separate PRs.

The newest operator message additionally requires discussing whether/what to open with council when no PR is open. Send the attached scope question once through Ledger, distinguish it from the eventual source review and include the current #154 status without duplicating the maintainer's review route. Proposed submission is the seven-file organisation-only slice already reviewed by owner, excluding A/B, Members/Activity, SQL/policy/provider work. A revised concrete PR body includes owner feedback, the pagination check and precise existing evidence/limitations. Ask Architect for guidance on any change to this preparation after council consultation. Do not treat this scope discussion as approval, widen scope or compete with #154.

Prior full gate remains valid for unchanged source: 2237 passed, 470 skipped, 91.57% coverage, Go and deploy-release self-test passed. No full gate is repeated for this records-only update. This record/evidence is committed with sow: ZEOCONNECT-UI-SOW-5; latest head is supplied to Ledger without re-sending a source-review packet. No merge, deployment, credentials, provider, controls or migrations. Parent charter remains ACTIVE; held work is review plus assigned-slot rebase/PR, not an absent SOW or unfinished local feature. All decisions/ruling requests this session are filed in the SOW chain: yes.
