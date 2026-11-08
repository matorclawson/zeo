---
sow: zeointegrations
project: zeointegrations
n: 1
schema_rev: 17
genre: sow
rev: 5
supersedes: zeointegrations-SOW-01-council-fixes-and-operator-status.md
created: 2026-10-17
updated: 2026-10-17
requested_by: "operator directive 2026-10-17 to commit work, inform council, report status/next goal and request Architect guidance, then execute under the current SOW"
status: HELD
task_state: ACTIVE
lifecycle: HANDOVER
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/ZeoWork/zeointegrations/org-records
work_repo: zeroemployeeorg/zeointegrations
work_worktree: /Volumes/ZeoWork/zeointegrations/zeointegrations
branch: zeointegrations/first-hour-skeleton
records_branch: records/zeointegrations-sow01-first-hour
last_host: Mac-mini.local
last_head_sow_repo: 2c3348b4ef6728baa6b26d1b61a4c48e685ea021
last_head_work_repo: 7f7816789ab7b7fd31e7247f47564e0019572484
restaufwand: 2
restaufwand_unit: independent_review_and_exact_head_CI_stages
done_when: "make verify exits 0 and PR 2 receives current-head SOURCE/lane review and actual approved CI outcome"
standdown_cause: GATE-CLOSED
standdown_ground: "Architect tool-pin/readiness guidance pending; council config PR 35 is OPEN and installation unproved; no actual CI run"
next_three_acts:
  - "Read Architect pin/readiness guidance and current-head council review without repeating the initial request"
  - "After accepted pin guidance, activate PR 2 CI and retain exact source-head/run/environment/tool identities and whole gate result"
  - "After config admission is installed and real CI is green, request the final lane verdict and Architect signature/merger handoff"
ledger:
  - claim: reviewed-minor-source-corrections-and-shape-fit-input
    state: FINDING
    commit: zeroemployeeorg/zeointegrations@7f7816789ab7b7fd31e7247f47564e0019572484
    gate: make verify
    check: "Exact-head make verify exits 0: Ruff lint/format, 11 unittest controls and empty-tree-to-HEAD whitespace check; source-only shape-fit observations introduce no contract/runtime code"
  - claim: current-head-independent-CI-and-lane-approval
    state: HELD
    commit: zeroemployeeorg/zeointegrations@7f7816789ab7b7fd31e7247f47564e0019572484
    check: "pending current-head delta review, Architect pin/readiness guidance, actual CI and installed council configuration"
---

# zeointegrations-SOW-01: source approval and shape fit review

**Created:** 2026-10-17 · **Last-updated:** 2026-10-17 · **Status:** HELD for
external review/CI readiness. Execution mode AGENT. Same runtime-minted n=1,
sole ACTIVE task. The operator's instruction was executed under this SOW.

At the new audit, both worktrees were clean and remote heads matched local:
source 68e94a8ec2191a952e99e38abb69b7712bea5450, records
2c3348b4ef6728baa6b26d1b61a4c48e685ea021. No uncommitted work needed recovery.
The only open source PR is https://github.com/zeroemployeeorg/zeointegrations/pull/2,
draft on zeointegrations/first-hour-skeleton, with its exact SOW first line.

Council verdict **zc-zi2-68e9-v1**, message msg-zeocouncil-zc-zi2-68e9-v1,
is SOURCE APPROVE on 68e94a8: every prior P1/P2 closed. This is explicitly
not a lane approval. Its four gates are draft status, no real CI, pending
Architect pin review and council config merge plus installation. Live config
PR https://github.com/rodriveracom/zeocouncil/pull/35 remains OPEN, now at
7cc97604e9c8af2c79b790b15b8688bbc7f0cbdc. Installation is not assumed.

Continued work in commit 7f7816789ab7b7fd31e7247f47564e0019572484 closes the
two minor review notes: the veyrax adapter is a per-user Supabase users_memory
store, not workflow support, and CONTRIBUTING reflow is corrected. The label
change is consistent across tool, JSON and table; the 11-test author gate
passes. Workflow, lockfile and tool pins are unchanged from the source-approved
head; no CI approval or test run is implied by that prior source approval.

zeocore requested a shape FIT CHECK on SOW-38 rev 3. The exact design at
7179ffe2cea91eaa0c83028fc6aa7510a4072aac was read fully and its supplied SHA256
8aa231381ffd3e74ee7d11b44ec5061f0ef1d813528d729e0b816ceeed22343e verified.
Response ans_ffeffd26db31c720 is CONDITIONAL SHAPE FIT for bounded cards/tables,
not lossless raw exports or a new schema implementation. It identifies three
owner/council clarifications: section 3 and V9 still use 200 rows/1000 points
while section 5 says 100/500; 100 rows need at least 200 row/cells object nodes
before metadata, exceeding the 100-node budget; and 4 KiB whole-result fallback
needs explicit summary/omission semantics for larger authoritative results.
The exact-source reasoning is in docs/inventory/component-shapes.md. No schema,
renderer, provider route, effect or new dependency was written.

Architect update/guidance request:
msg-zeointegrations-sow01-operator-audit-source-approved-20261017-1725.
Next objective is accepted exact-head CI, then normal final lane review and
signature/merger, not a new package or a self-minted successor. Current source
delta goes through Ledger to council; the prior source approval is not carried
forward as approval of unreviewed bytes. Public/private reference and skipped
draft-check awareness points remain recorded for the Architect.

Current inventory SHA256:
1157057995fe7b538ae532955f963ca42dc0dfabeec173991346161b6b99b777.
Workflow remains d5a6036c4850d655eaabaaf374990a95b0361b260b52d37929bfe9ff744f6238;
lock remains f8a968702be721647fb1cf67f67b3b69aacf20a7ce3cbc7376cde2e18034861b.

All decisions/ruling-requests this session are filed in the SOW chain: yes.
All source commits and PR body line 1 use sow: zeointegrations-SOW-01.
