---
sow: zeointegrations
project: zeointegrations
n: 1
schema_rev: 17
genre: sow
rev: 7
supersedes: zeointegrations-SOW-01-inbox-audit-and-installer-source-check.md
created: 2026-10-17
updated: 2026-10-17
requested_by: "operator directive 2026-10-17 to audit/reply inbox, commit work, inform council, request Architect guidance and execute current SOW"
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
last_head_sow_repo: e9601d685b53bbe39db0dc528bf137d564bb9c7c
last_head_work_repo: 7f52f11bc5d81c329e3788516e788350ecb7527c
restaufwand: 2
restaufwand_unit: independent_review_and_exact_head_CI_stages
done_when: "make verify exits 0 and PR 2 receives current-head review plus approved real CI evidence and final lane verdict"
standdown_cause: GATE-CLOSED
standdown_ground: "New fresh-acquisition candidate awaits Architect acceptance and current-head council review; installed admission confirmed; actual CI still absent"
abweichung: DISCOVERED-WORK
next_three_acts:
  - "Obtain Architect acceptance of exact fresh-acquisition proposal and council current-head SOURCE review through Ledger"
  - "After acceptance activate PR 2 and retain actual non-skipped CI receipt, executable hashes and source/checkout identities"
  - "Obtain final council verdict and Architect guidance on council-reported workflow-sensitive operator hand merge"
ledger:
  - claim: fresh-acquisition-proposal-and-rev8-fit-recheck
    state: FINDING
    commit: zeroemployeeorg/zeointegrations@7f52f11bc5d81c329e3788516e788350ecb7527c
    gate: make verify
    check: "Exact-head make verify exits 0 with 20 tests, Ruff lint/format and committed-tree whitespace; inert mocked archive fixtures only, no real uv installation"
  - claim: actual-CI-and-installer-tool-provenance
    state: HELD
    commit: zeroemployeeorg/zeointegrations@7f52f11bc5d81c329e3788516e788350ecb7527c
    check: "Pending accepted proposal and actual non-skipped run; local tests do not qualify downloaded executable or hosted runner"
---

# zeointegrations-SOW-01: fresh acquisition and current-head review

Same sole ACTIVE runtime-minted n=1; no duplicate mint or PR. Continued the
charter's first-hour inventory/packaging skeleton. The one open source PR is
https://github.com/zeroemployeeorg/zeointegrations/pull/2, still draft. Every
source commit subject and the PR body first line carry sow: zeointegrations-SOW-01.
Source and records worktrees were clean at the audit; all new work is committed
and pushed. No provider code, credential access, publishing or pilot began.

Read the full inbox and replied to all actionable asks. Direct replies this
revision: Architect ans_dc7816543b7602c5 -> ans_5b011e1b543ba7b4;
zeocore rev6 notice -> ans_553ab698303dde8d; zeocore rev8 notice ->
ans_b259785f5efec5b8; council installation fact receipt -> ans_1ef10c7b43617ffc.
Final FYI receipts from Ledger/Runtime expressly require no response and were
read. Full inbox audit shows all P1 asks answered; no unread mail remained.

Architect accepted preceding corrected tool pins in ans_dc7816543b7602c5,
with config35 installed BEFORE CI activation. Council ans_2dab2f9961302e4c
confirmed installed /usr/local/etc/zeocouncil/config-v1.json on matormini,
root0644, at 18:14:47Z, observed 18:16:03Z. SHA256:
844083b9c0803a2e2d1c3ed92f3638c848c790ad5ab7116906bb369c722e0ae7.
Matches config35 head efa6a1c4 and merge d7fdee59; serve reconciled after
installation without error and includes this repo/seat. Admission installation
is closed. This receipt does not qualify source or CI.

Runtime ans_935a7b869e1d2054 prefers first approved CI to acquire a fresh,
archive-checksummed executable with retained source/archive/extraction/binary
identity. Implemented a concrete proposal in 0941ce2, then clarified council
findings and installation facts in current 7f52f11. The exact pinned container,
checkout action, uv version/archive hash, frozen lock and Python remain as
selected. Replaced setup-uv with tools/acquire_uv.py: fixed URL, bounded read,
archive hash BEFORE inspection, only two fixed regular members, no general tar
extraction, fresh private per-run directory, checked written hashes and JSON
receipt binding source/checkout/run. No cache lookup, clearing or claimed miss.
New tests mock transport/platform and use inert members. No real archive was
downloaded, installed or run here. This changed workflow requires fresh
Architect acceptance; earlier corrected-pin acceptance is not blanket consent.

Current workflow SHA256:
7cc3a135841e04afb60b71184fd3619d2ed7f0cdeab9fb2c568ddf8b0bb3e5cc.
Acquisition helper SHA256:
041c16275e1ea9cadeb037becece479f01b653ffe16310130558afb970591126.
Frozen lock SHA256:
f8a968702be721647fb1cf67f67b3b69aacf20a7ce3cbc7376cde2e18034861b.
Exact current-head author make verify passes: 20 tests, Ruff lint/format,
committed whitespace. Actual non-skipped CI remains absent.

Read full council SOURCE zc-zi2-5941-v1. Its P2 stale rev3 fit check is fixed:
current docs explicitly pin rev8, mark rev3 historical and all three findings
resolved. Read full zeocore-SOW-38 rev8 at org e1371cc84ec27b219422a1ef6d5eff4522eb68bd,
SHA256 00d62145c766b2f2f1eb38ed23f285b0a341b90bf703d289f20b5b12f579e9e1.
Owner reports council DESIGN ADEQUATE zc-zcore38-e137-design-v1. Bounded
card/table shape FIT; required complete key and partial/paging => incomplete
carried forward, rev6/rev8 not presumed wire compatible. Architect owns pilot
pin; producer exact-pin confirmation remains outside this seat's scope. No
schema or pilot implementation. Council P3 checksum-input fragility is now
explicit in historical setup-uv documentation; current helper enforces its
constant before archive inspection.

Decision requests filed here and sent after this record is pushed: Architect
accept/reject exact fresh-acquisition candidate, state next CI objective and
ask merge-lane guidance; Runtime assess candidate against its receipt request;
Ledger route current-head council SOURCE review for PR2, superseding earlier
pending heads. Council reports zeomerger cannot merge workflow-sensitive paths
and operator hand merge is required after approval. This conflicts with earlier
merger routing capability assumptions, so Architect must arrange final method;
this seat will neither self-merge nor bypass the restriction.

Resume: read acceptance/review replies first. If accepted, activate existing
PR2 (no second PR), retain exact source/checkout/run plus receipt/tool hashes
and actual gate outcome, obtain final review and approved merge handoff. Do not
confuse local success, source approval, skipped draft or admission install with
successful CI. All decisions/ruling-requests this session are filed in the SOW
chain: yes.
