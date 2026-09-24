---
sow: zeo-rt
rev: q
n: 17
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-23
updated: 2026-09-23
supersedes: p
requested_by: "R-31 amendment 2 execution order 4 (a fix PR first, since SOW-16 found the grant record missing); R-33 (briefs) received 2026-09-23"
status: HELD
lifecycle: DECISION-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-zeo-rt
work_repo: zeroemployeeorg/zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee-r31-grants-20260923
branch: records/zeo-rt
last_host: matormini
last_head_sow_repo: a4630ec2
last_head_work_repo: 7a83c80b
issue_first: true
next_three_acts:
  - "operator approves PR 148 on 7a83c80b; merge on green ci/zeo/runtime, pinned to that head"
  - "re-pin 2 from main after #148, in the slot shape (SOW-14 §2 as amended by R-31 amendment 2): the supervisor is the fifth switched slot, the stale 20260914 label is booted out and archived, and zeo ci deploy record-grants runs after each first grant"
  - "later PR: R-31d expiry notifications (14 and 3 days)"
ledger:
  - claim: pr148-qualified-and-open
    state: SHIPPED
    commit: zero-employee@7a83c80b
    check: "zeoci request ce4885de… PASSED 19:31:12Z-19:38:56Z, plan ci-review-7a83c80b-v1 (1b6e010e…), base fd56359e, log f84467bf…, 0 FAIL, make verify GREEN; retired receipt sha256:1b294080…; zeo publish -> PUBLISHED; https://github.com/rodriveracom/zero-employee/pull/148"
    gate: "make verify"
  - claim: r33-received-and-inbox-ready
    state: FINDING
    commit: a4630ec2
    check: "R-33-as-pasted.txt sha256 a00415ce… (evidence); ZEO-RT's brief inbox /Volumes/ZeoWork/tmp/zeo-rt/inbox/ exists (0700); no brief delivered yet"
---

# ZEO-RT-SOW-17: PR #148 meets R-31 amendment 2's slot conditions; R-33 received

## PR #148 (`7a83c80b`): the fix that comes before re-pin 2

SOW-16's audit found #147's swap already an atomic rename of verified bytes, but no grant record.
#148 adds that and amendment 2's other conditions:

- **Grant records.** One per slot path and signing requirement, written at the slot's first
  healthy cycle, by deploy-watch on every pass or by `zeo ci deploy record-grants`. A deploy
  touching an ungranted slot **waits**: no build, no failure counted. It records the wait and sends
  one `deploy_waiting_on_grant` notification per slot.
- **Verified rollback.** A job is switched only if its current slot bytes pass the requirement.
- **Plist digest** re-checked after the health check and after any rollback.
- **Signed-log binding.** The stripped signed build must equal the stripped log-proven build,
  except `__LINKEDIT` `vmsize`. `signing.json` records `stripped_equal`.
- **Supervisor deployable.** It has kind `supervisor`, a heartbeat and a `phase=supervise.pass` line
  on every pass, and a health check that requires a completed pass.

The gate passed on zeoci (see the ledger). It **awaits the operator's approval.**

## Re-pin 2, as amendment 2 reshapes it (for the next step)

What changes from SOW-14 §2:
- **Five switched slots:** org worker, org controller, DuckTyper worker, DuckTyper server,
  supervisor. Deploy-watch stays outside them, and a manual re-pin updates it.
- **After each first grant,** the script runs `zeo ci deploy record-grants --config <deploy config>`,
  and reports any slot still ungranted.
- **The stale `org.zeroemployee.zeo.ci.server.org.20260914` label** is booted out, and its plist is
  moved to an archive directory, not deleted.
- **Health means a cycle ran (R-31a.5):** every job's check needs a fresh heartbeat and a completed
  cycle, the supervisor's included.

## R-33 (briefs), received (sha256 `a00415ce…`)

R-33c names ZEO-RT's inbox on matormini: `/Volumes/ZeoWork/tmp/zeo-rt/inbox/`. It now exists
(0700). When a brief arrives, ZEO-RT's first act is fixed by R-33:
1. check its sha256 against the operator's;
2. commit it verbatim to `projects/zero-employee/briefs/YYYY-MM-DD-<slug>.md` on `records/zeo-rt`;
3. push;
4. cite it by path and sha256 in every SOW for that task.

No brief has been delivered yet.

## Evidence

`projects/zero-employee/evidence/zeo-rt/ZEO-RT-SOW-17/`:
- `pr148-7a83c80b/`: the plan, gate plan, request, run result, retirement, publication and PR body;
- the R-33 copy.
