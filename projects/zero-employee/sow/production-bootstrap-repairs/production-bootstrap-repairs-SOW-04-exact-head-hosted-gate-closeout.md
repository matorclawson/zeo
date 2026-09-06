---
sow: production-bootstrap-repairs
n: 4
schema_rev: 17
project: zero-employee
incarnation: 033277ec
created: '2026-09-06'
updated: '2026-09-06'
supersedes: 3
predecessor: production-bootstrap-repairs-SOW-03-serving-build-identity-forward-repair.md
requested_by: "operator directive 2026-09-06"
status: HELD
lifecycle: HANDOVER
standdown_cause: GATE-CLOSED
standdown_ground: "Runtime PR #77 and org PR #556 are exact-head hosted-green after an A/A rerun falsified a deterministic macOS regression; independent QA, acceptance, merge, and all production effects remain closed."
next_three_acts: ["independent reviewer adversarially delta-reviews runtime c70de3931a16273e64e5c0f7b5f4a0d0857a10fa..496206d8fd4ff905584f83754084ecbbd4609519", "Principal accepts or rejects exact runtime head 496206d8fd4ff905584f83754084ecbbd4609519", "only after separately explicit authority may merge or production transition occur"]
restaufwand: "independent build-identity QA; Principal acceptance; merge authority; separate production-effect authorization"
issue_first: true
corpus: zeroemployeeorg
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /private/tmp/org-production-bootstrap-repairs
work_repo: rodriveracom/zero-employee
work_worktree: /private/tmp/runtime-production-bootstrap-repairs
branch: stream/production-bootstrap-repairs/runtime-01
last_host: matormini-01.local
last_head_sow_repo: f4ae831d117365b48b7de5e8bf50c977713cb545
last_head_work_repo: 496206d8fd4ff905584f83754084ecbbd4609519
done_when: "runtime PR #77 exact-head Python, Go, macOS Unit 1, and zeo checks succeed; org PR #556 exact-head zeo check succeeds; independent QA and production effects remain closed"
ledger:
  - claim: runtime-exact-head-hosted-gates-green
    state: HELD
    commit: zero-employee@496206d8fd4ff905584f83754084ecbbd4609519
    check: "PR #77 headRefOid equals 496206d8fd4ff905584f83754084ecbbd4609519; hosted python, go, macos-unit1, and zeo checks SUCCESS; zeo-deep-governance expected SKIPPED"
    gate: "independent exact-head QA and Principal acceptance"
  - claim: org-exact-head-sow-gate-green
    state: HELD
    commit: org-zeroemployeeorg@f4ae831d117365b48b7de5e8bf50c977713cb545
    check: "PR #556 headRefOid equals f4ae831d117365b48b7de5e8bf50c977713cb545; hosted zeo check SUCCESS; SOW-03 authoring doctor and push-hook lint passed"
    gate: "append-only SOW-04 itself passes authoring doctor and exact remote equality"
---

# Production bootstrap repairs — SOW-04 exact-head hosted gate closeout

> **Created:** 2026-09-06 · **Last-updated:** 2026-09-06 · **Status:** `HELD`

## 1. Hosted ground

Runtime PR #77 reports exact head
`496206d8fd4ff905584f83754084ecbbd4609519`. Python, Go, macOS Unit 1, and
ZEO checks passed; deep governance was expected-skipped. Org PR #556 reported
exact SOW-03 head `f4ae831d117365b48b7de5e8bf50c977713cb545` and its ZEO check passed.

The first macOS Unit 1 attempt failed the unchanged second idempotent `Stop`
when `launchctl print` observed a loaded service but the following `bootout`
reported `No such process`. None of the serving-build correction touched this
path, the prior PR head had passed it, and rerunning only the failed hosted job
passed the real launchd gate in 49 seconds. That A/A observation falsified a
deterministic regression at the exact head; no out-of-scope stop change was
made.

## 2. Closed effects and resume pointer

No provider allocation/adoption behavior changed. No daemon or actor was
started locally or in production. No production state was provisioned, no
merge was attempted, and canary PID 11318 was not touched.

Resume at runtime `496206d8fd4ff905584f83754084ecbbd4609519` and SOW-03 commit
`f4ae831d117365b48b7de5e8bf50c977713cb545`. Independent adversarial QA,
Principal acceptance, merge, and production-transition authority remain closed.

All decisions and ruling requests from this session are durably filed: yes.
