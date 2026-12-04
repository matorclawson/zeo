---
sow: zeoconnect-ui
project: zeoconnect
n: 21
rev: u
schema_rev: 17
genre: sow
created: '2026-10-18'
updated: '2026-10-18'
status: HELD
lifecycle: RECON
execution_id: ZEOCONNECT-UI-SOW-5
requested_by: 'Architect ans_4102315c3bfca074; operator continue/status directive'
supersedes: t
issue_first: true
sow_repo: matorclawson/org-zeroemployeeorg
sow_worktree: /Volumes/ZeoWork/zeoconnect-ui/records
work_repo: rodriveracom/zeoconnect
work_worktree: /Volumes/ZeoWork/zeoconnect-ui/zeoconnect
branch: zeoconnect-ui/members-activity-pages-20261018
records_branch: records/zeoconnect-ui
last_head_work_repo: b8ec011b9f6148e93afa598d07db5837a9a73520
last_head_sow_repo: e028401a0e48e4a37b70a1d95dc276c23b213e2c
last_host: Mac-mini.local
restaufwand: 1
ledger:
  - claim: members-activity-presentation-preparation-is-committed-and-gated
    state: FINDING
    commit: 'matorclawson/zeoconnect@b8ec011b9f6148e93afa598d07db5837a9a73520'
    gate: make verify
    check: 'make verify exits 0 at exact head: 2292 passed, 537 venue cases skipped, 91.26% coverage; Go checks and deploy-release self-test pass; sixteen browser captures pass; three template/CSS files only'
  - claim: organisation-pr155-remains-unchanged-and-review-holds-pr-slot
    state: HELD
    commit: 'matorclawson/zeoconnect@0d7c211f4f3e95fbe183896c84c85c48b7aae5a7'
    gate: Architect-no-new-PR-order
    check: 'PR155 OPEN/DRAFT at unchanged head; owner NO OBJECTION; council source verdict pending and routed once; no preparation PR opened'
next_three_acts:
  - 'Publish exact preparation receipts, push fork branch after passing gate, send finished status/head to Architect and owner'
  - 'Inform existing Ledger/council route of owner NO OBJECTION on155 without a duplicate verdict request; retain155 as only PR'
  - 'Prioritise155 council findings as ONE delta; request Architect guidance for follow-on preparation, keep new slice off PR queue'
---

# SOW 21: Members/Activity preparation finished and held off the PR queue

Main initiative is the charter owner-flow web UX programme under minted execution SOW5, parent charter ACTIVE. Organisation PR155 remains sole OPEN/DRAFT at0d7c211 with exact sow body line; owner NO OBJECTION is recorded in SOW20 and council verdict remains pending. No155 source/head changes occurred. Architect authorised main-based Members/Activity preparation only, to commit/gate without a PR. This slice implements that instruction; no new SOW mint required.

Preparation source b8ec011b9f6148e93afa598d07db5837a9a73520, branch zeoconnect-ui/members-activity-pages-20261018, base main e172fcf. Only members.html, invocations.html and scoped Activity CSS change. Baseline populated Activity scrollWidth3117 at320px/390px and3220 at1440px reproduced. Named focusable table regions, scoped horizontal scroll and column-header scope now contain it; ArrowRight works on the focused table. Activity exact-filter help/reset and existing state headings/recovery improve navigation. Members has explicit pending-code empty state and target-specific accessible action names. Long member labels already wrapped, so that candidate needed no code change. No new action or changes to APIs/router/identity, authorities, POSTs, CSRF, tenancy, SQL/migrations, report outcome/caps, code lifecycle, dependencies, provider or production. Presentation proposal was sent to owner before editing; Architect authorisation permits the work, not source/merge approval.

[Exact-head evidence](../../evidence/zeoconnect-ui/ZEOCONNECT-UI-SOW-5/members-activity-preparation-v1/RESULT-v1.md): make verify exits 0 at exact head: 2292 passed, 537 venue cases skipped, 91.26% coverage; Go checks and deploy-release self-test pass. Sixteen fresh browser captures/checks pass at this head:1440/720/390/320, keyboard table scrolling, filtered-empty/reset, pending metadata/empty states, synthetic503/recovery, real empty report, member404 and expired-session401. Zero observed page overflow/page errors/unexpected browser origins. Existing relevant route/service tests remain in full gate; no new markup-mirroring tests or security mutations. Synthetic SQLite/MockTransport only, no PostgreSQL/native-zoom/provider or independent packet-egress qualification. No invitation code/session is captured; temporary DB/TLS removed. Source hashes, main-requiring bundle, baseline/final observations/screenshots and manifest bind receipts. Helper scripts are local host-specific fixtures, not product endpoints.

Both worktrees were clean on entry; preparation is committed with sow: ZEOCONNECT-UI-SOW-5. Publish records with the same exact line; push fork only after full gate and read back. No PR for preparation, per Architect, and no numbered changelog until a later assigned PR number plus its own full gate. Parent charter's remaining flows are not complete. Next objective is answer155 council findings as ONE delta when received, then carry this preparation through owner review and a future assigned slot. Ask Architect guidance for permitted follow-on priority; never infer silence/old record passes as approval. All new actionable inbox messages answered; final Ledger receipt acknowledged without reply loop. Current155 status already routed once as msg-zeo-ledger-20261017T213934Z-9ff238; only new owner-review status is sent as update, not repeated scope/source question. All decisions/ruling requests this session are filed in the SOW chain: yes.
