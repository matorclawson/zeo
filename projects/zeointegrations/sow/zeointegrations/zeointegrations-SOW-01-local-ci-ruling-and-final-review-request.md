---
sow: zeointegrations
project: zeointegrations
n: 1
schema_rev: 17
genre: sow
rev: 13
supersedes: zeointegrations-SOW-01-recovery-and-dependency-adoption-decision.md
created: 2026-10-17
updated: 2026-10-18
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
last_head_sow_repo: 467262eda1a9cc7afd082d8419c5d608094d6424
last_head_work_repo: c1634f2df383e0f71ea701cd4de6bc83829f0b38
restaufwand: 3
restaufwand_unit: skeleton_CI_final_review_dependency_decision_and_pilot_qualification_stages
done_when: "make verify exits0 at exact source head, council independently runs the full gate and gives final verdict, and approved PR2 is handed to the operator workflow-merge batch"
standdown_cause: GATE-CLOSED
standdown_ground: "New operator local/pomar CI ruling supersedes Actions blocker; exact local gate passes at c1634f2; council independent gate/verdict and operator merge pending; pilot dependency checkpoint separate"
abweichung: DISCOVERED-WORK
next_three_acts:
  - "Council reviews minimal workflow class and runs full make verify independently at c1634f2 before final verdict"
  - "After final approval notify Architect for operator workflow hand-merge batch; no Actions-run chase"
  - "Read operator-through-Architect dependency checkpoint decision before pilot adoption or further acquisition/build/install"
ledger:
  - claim: local-full-gate-and-minimal-public-smoke
    state: FINDING
    commit: zeroemployeeorg/zeointegrations@c1634f2df383e0f71ea701cd4de6bc83829f0b38
    gate: make verify
    check: "Exact-head make verify exits0:11 inventory/artifact tests, Ruff lint/format, committed whitespace; retained unsigned author log/receipt, not council or pomar proof"
  - claim: independent-council-gate-and-final-verdict
    state: HELD
    commit: zeroemployeeorg/zeointegrations@c1634f2df383e0f71ea701cd4de6bc83829f0b38
    check: "Requested independent council execution and final lane verdict on new workflow head; old SOURCE APPROVE7f52f11 does not cover these bytes"
---

# zeointegrations-SOW-01: apply local CI ruling and request final review

Continuation of the same recovery operation, not a repeated assignment/check.
Operator's new CI ruling arrived while completing the prior checkpoint. It
materially changes the gate, so this revision explicitly supersedes rev12's
Actions blocker and advances the existing PR without waiting for another reply.
Same sole ACTIVE runtime-minted SOW-01; no new SOW or duplicate source PR.

## New instruction and obligations

Read Architect ans_e86749d038ad9111, ans_378acc63ede27221 and
ans_4c5578a4ce1d297f, answered respectively ans_ff9940dea9c42237,
ans_824c30c5ef5c3a92 and ans_f38c29c394de46cf. The first instructs: stop chasing
Actions, apply at most one pull_request smoke job <=3 minutes, no secrets,
contents read, SHA-pinned; full local make verify plus council's own run at
head is the transitional gate, approved hand merge in Architect batch. Second
confirms Actions absence superseded and dependency packet is a checkpoint under
CLAUDE section 8 when ready. Third points to same concrete PR2 steps.

Read full decision at
/Volumes/ZeoWork/zeo-evidence/architect/threads/DECISION-local-ci-on-pomar-actions-minimal-v1-2026-10-18.md.
Permanent full gate is pomar on ENG-UK, isolated/scheduled by zeo-rt-sched, signed
receipt and non-seat zeo-ci/gate identity. Until then local author gate plus
council's own execution. Public Actions minimal, no heavy checks required.
Required checks must align; Runtime owns that update. No new CI runner, identity,
scheduler, secret/tailnet exposure or environment invented by this seat.
Read CLAUDE section 8 dependency checkpoint: do not install unapproved packages;
registry/age/download evidence belongs with the decision. Our dependency packet
is still candidate and operator-through-Architect approval remains outstanding;
no install/build permitted from resolution metadata alone. No credentials ask.

## Source changes executed

Changed existing skeleton branch, PR2 only. Workflow now exactly one
pull_request-only smoke job, timeout 3 minutes, no provider/repo secrets,
contents:read, persist-credentials:false, checkout commit
11bd71901bbe5b1630ceea73d27597364c9af683 and Python container digest
647fc2dbb7df74521c75aac3f21668234b7e91433bda558abcf2547ee84c3ad3.
No push, workflow_dispatch, schedule, matrix or second job. Commands compile
skeleton Python and run the standard-library inventory/artifact fixtures using
absolute container Python. Hosted image still GitHub-managed, not immutable.
No uv/Ruff/provider/backend acquisition in the optional smoke.

Removed now-unused tools/acquire_uv.py and its nine installer-only mock tests,
rather than retaining an unnecessary installer after dropping the proposal.
Retained all eleven real inventory/artifact behavior checks. Root dependency
set and uv.lock unchanged. Updated AGENTS, CONTRIBUTING and ci-toolchain docs
to distinguish full local/council gate, optional smoke, future pomar identity
receipt, Runtime ruleset alignment and operator workflow batch. Old source
acceptance applies only to old bytes and is not claimed as new-head approval.

Committed/pushed c1634f2df383e0f71ea701cd4de6bc83829f0b38 with subject exactly
sow: zeointegrations-SOW-01. Full make verify after commit EXIT 0: 11 tests PASS,
Ruff lint/format PASS, empty-tree-to-HEAD whitespace PASS. Elapsed 0.372 seconds
is author command timing only, not a platform/performance promise. Separate
compileall smoke passed locally. No new tools/dependency installation, native
media, provider calls or tool archive acquisition. Log and UNSIGNED AUTHOR
receipt retained under evidence/zeointegrations-SOW-01/local-gate-c1634f2-20261018
with README and SHA256SUMS. Council has not independently run it yet; no actual
container smoke, signed pomar status or final approval claimed.

PR https://github.com/zeroemployeeorg/zeointegrations/pull/2 is ready for review,
sole open source PR; body first line retains exact sow line and now gives the
new head, full local command/count/outcome and specific council class-check/
independent-gate/final-verdict request. Previous 7f52f11 SOURCE approval explicitly
historical. Missing Actions run no longer an unblock request; superseded per
operator ruling. No repeated run polling, empty commits, policy bypass or
self-merge. Frozen new head while council reviews unless actionable feedback.

Read effective main rules via GitHub: only required status is council/approve,
integration id 5289508. No stale verify/full-CI requirement exists to remove in
this repo. Report to Runtime for its required-check owner role; do not modify
rulesets here. Future smoke/zeo-ci alignment remains theirs under ruling.

## Separate pilot checkpoint retained

Pilot branch remains 87628bb with the owner ceiling fix and 28 author tests.
Its minimum 0.24.0/open dependency floor and proposed backend 1.32.0 are candidate
only. Dependency decision packet was filed to Architect in
msg-zeointegrations-zeointegrations-sow01-recovery-dependency-decision-20261018,
record 467262eda, explicit DEPENDENCY-DECISION.md and v2 lock hash
 efafb80304c9d3e9737d0a579e4f2da4433f991e49c49b5f5cdaaae29213f580.
The ready checkpoint is separate from skeleton gate/ruling; no authorization
inferred. Artifact payload/wheel/executor qualification, installed discovery/
duplicate refusal, fake media-operation behavior, core transition smoke and
publication remain open. No second PR before skeleton lands and qualifications.

Next actions: route exact c1634f2, local log/receipt and class scope through Ledger
to council, explicitly asking its own full gate and final verdict; notify Runtime
of new local/pomar ruling and current required check; send structured Architect
milestone with new source and superseded blocker. After final approval tell
Architect to include hand merge in its operator batch. Maintain dependency
checkpoint as pending, do not chase obsolete Actions approval. All decisions/
ruling-requests this session are filed in the SOW chain: yes.
