---
sow: zeo-rt
rev: o
n: 15
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-23
updated: 2026-09-23
supersedes: n
requested_by: "operator 2026-09-23 ~19:05Z: PR 147 approved, merged and its branch deleted; the step-4 dialog is not remembered; R-31 amendment 1 and R-32 delivered in the session"
status: HANDOVER
lifecycle: HANDOVER
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-zeo-rt
work_repo: zeroemployeeorg/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee
branch: records/zeo-rt
last_host: matormini
last_head_sow_repo: 6527a50f
last_head_work_repo: fd56359e
issue_first: true
next_three_acts:
  - "re-pin 2 from main fd56359e, as SOW-14 §2 specifies (signed slots, supervisor, deploy-watch, org policy v2 with self_deploy: true, pinned build plan): repin-2-v1.sh, sandbox-tested, live preflight, operator notified"
  - "repin of the held checkouts to AIPEMedia1, after re-pin 2 (SOW-14 §3)"
  - "carried items (SOW-14 §4); R-32's duties for ZEO-RT (below)"
ledger:
  - claim: pr147-merged-on-green-exact-head-approval
    state: SHIPPED
    commit: zero-employee@fd56359e
    check: "gh: PR 147 APPROVED on d772a924 (19:02:29Z); ci/zeo/runtime success on d772a924 by App 4796237 (19:02:04Z); MERGED 19:02:36Z, merge commit fd56359e = origin/main"
  - claim: r31-amendment-1-recorded
    state: FINDING
    commit: 6527a50f
    check: "/Volumes/ZeoWork/tmp/zeo-rt/R-31-amendment-1-as-pasted.md sha256 6aaf656f1e8905b7…, matching the operator's stated 6aaf656f"
  - claim: r32-received
    state: FINDING
    commit: 6527a50f
    check: "/Volumes/ZeoWork/tmp/zeo-rt/R-32-as-pasted.md sha256 3b1260e9e1c9523a…; ruling number not assigned (R-30: never assign ruling numbers); landing is ZEO-LEDGER's"
---

# ZEO-RT-SOW-15: HANDOVER addendum: PR 147 merged, R-31 amendment 1 recorded, R-32 received

This supersedes SOW-14 only where it says otherwise. The next session reads SOW-14, then this.

## Changed since SOW-14

- **PR 147 is merged.** It was approved on `d772a924` at 19:02:29Z and was green there at
  19:02:04Z. It merged at 19:02:36Z; **main = `fd56359e`**. SOW-14's act 1 is done. Re-pin 2 builds
  from `fd56359e` or later.
- **R-31 amendment 1 is recorded.** The copy was saved in this session from the operator's paste,
  and its sha256 is `6aaf656f1e8905b7…`, matching the operator's value. It confirms what was built:
  - a rollback that restores health is recorded only; one that doesn't notifies (PR 146,
    `6dba8775`);
  - the least-privilege trigger under `self_deploy: true` (PR 146);
  - re-pin 2 is the last manual one.
- **Proof step 4's 23 s** (SOW-13): the operator does not remember whether a keychain dialog
  appeared, so it stays **unresolved**. Re-pin 2's live preflight should sign once from a
  gui-domain launchd job, time it, and record any dialog. Self-deploy defers, and never fails, if
  the keychain refuses (PR 147).

## R-32 (received; sha256 `3b1260e9…`): what it means for ZEO-RT

- **R-32a.** The next ZEO-RT session is a stream "under zeo":
  - a charter (this stream's records start from SOW-01, R-30);
  - a launch through `zclaude`;
  - its own checkouts on the work volume;
  - records on `records/zeo-rt`;
  - the current boot template.
- **R-32c.** ZEO-RT counts toward the **three-streams-awaiting-approval** limit. When it would be
  the fourth, it files, reports `HELD` on approval capacity, and continues work that needs no
  approval.
- **Wave 2's gate depends on ZEO-RT.** It needs **re-pin 2 live**, plus 48 hours with no CI outage
  whose recovery waited on an operator. So re-pin 2 is the first work, and the 48-hour window should
  be measured from the controllers' own records (as in SOW-12).
- **R-32f.** "Pomar's integration with the controller is a ZEO-RT SOW in `zero-employee`." It is
  owed later, after Pomar's shadow phase is designed. POMAR does not write it.
- **Nothing in R-32 changes** ZEO-RT's R-25, R-30 or R-31 constraints.

## Next session's work (replaces SOW-14's order)

1. **Re-pin 2** from main `fd56359e`, exactly as SOW-14 §2 specifies:
   - signed slots, including the supervisor's and deploy-watch's;
   - the org policy `org-runtime-production-20260920-v2` with `self_deploy: true`, since
     installed policies are immutable;
   - the supervisor and deploy-watch configs;
   - the pinned build plan with a dedicated clean clone;
   - first Removable Volumes grants for the DuckTyper server's and the supervisor's slots, answered
     by the operator at the screen.

   Script, sandbox, live preflight, notify. The operator runs it.
2. **Repin of the held checkouts to AIPEMedia1**, after re-pin 2 (SOW-14 §3).
3. **Carried items** (SOW-14 §4), and the R-32 duties above.
