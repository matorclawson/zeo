---
sow: runtime-master-delivery
project: zero-employee
n: 11
rev: a
schema_rev: 17
created: 2026-09-10
updated: 2026-09-10
supersedes: 10
status: HANDOVER
lifecycle: DECISION-RECORD
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_head_sow_repo: 2a786439
last_head_work_repo: f381cb9866d73b8e783c10af30ce7530cdd99aa9
last_host: rodrivera
issue_first: true
requested_by: "Principal EVIDENCE msg_9b4287be-e241-4aa4-a1af-27c1ac1d8e25 under corr_runtime-recovery-20260910, reporting fleet v4 PASSED at exact f04d3c8c and narrowing Master's transport guidance"
restaufwand: 8
done_when: "The isolated 31-console scale obligation is recorded closed at exactly its width, the live holds that persist are named, and Master's over-stated transport guidance is withdrawn where it was recorded."
ledger:
  - claim: isolated-31-console-crossover-PROVEN
    state: SHIPPED
    commit: f04d3c8c1a6fd80cc531599a0f6407e48e880420
    gate: "isolated worker, accepted-35 receipt readback verified, request ea4992661f39e5f133255136a3d9f569d4a24c86f02cdd7324fdb4f352f456e0 completed 2026-09-10T10:32:55.634391Z"
    check: "Whole 10450-byte log reviewed, SHA256 5437618eafbc8ca96d30770ecb9ec26b583a17d6fbae1813667cdaddbdff190f. 31 running under old; 31 SURVIVED ACTUAL COORDINATOR DEATH; 31 survived old-to-candidate restart; endpoint list empty BOTH sides; independent protected pane unchanged. Candidate Linux binary efd4d9a39df92e864b4bdc20d3fee43ae931d869922c8b87e96457200de74d3a."
  - claim: this-closes-the-ISOLATED-half-only
    state: FINDING
    commit: self
    gate: "independent review HOLD at org@8eadeb46, open since SOW-05"
    check: "The isolated scale obligation closes. STILL PERSIST: exact host 31-identity snapshot and readback, the signing hold, and the native custody hold. A green at 31 synthetic consoles is evidence about the crossover mechanism at scale; it is NOT host cutover readiness. SOW-08 recorded this boundary BEFORE the run and it is unchanged by the result."
  - claim: master-transport-guidance-narrowed
    state: FINDING
    commit: self
    gate: "RULING-440 Amendment 4"
    check: "Master recorded in Amendments 2-3 that native ListAgents/SendMessage cover Claude-to-Claude transport and told the bridge not to reinvent it. A successful ListAgents call from a Claude agent proves the TOOL IS AVAILABLE TO THAT AGENT; it does NOT prove an externally callable watcher transport. An unattended daemon is not a Claude session. Documented external integration must be proven BEFORE that route is selected. Native route still has NO Codex coverage; crash persistence established for neither."
  - claim: bridge-still-unwired-at-production-boundaries
    state: FINDING
    commit: f381cb9866d73b8e783c10af30ce7530cdd99aa9
    gate: "Principal direct review at f381cb9"
    check: "RunWatcher does not acquire AcquireWatcherLock, and a separate helper test is not wiring. BoundTerminalDriver.Poll returns nil forever with a fixture-only resolver and no production CLI or daemon caller. DispatchFenceStore overwrites per-command attempt evidence on follow-up and stores the endpoint ID WITHOUT its incarnation. Explicit attempt/ack reconciliation ACROSS RESTART is required, not merely fence creation."
  - claim: launch-order-status
    state: FINDING
    commit: 3aed5bd0
    gate: "SOW-08 sec1"
    check: "Step 1 authority obligations OPEN (five gaps at 303f568 plus the immutable-runtime-address finding). Step 2 replacement rehearsal MET at da61873. Isolated scale now additionally closed at f04d3c8c. Steps 3-6 remain gated on step 1. Nothing seats."
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HANDOVER

# SOW-11 — Isolated scale closed; the live holds persist

## 1 — What closed

Thirty-one consoles ran under the old binary, **survived an actual coordinator
death**, and **survived the old-to-candidate restart**, with the endpoint list
empty on both sides and an independent protected pane unchanged.

This matters because of what it is not: earlier in this session Master claimed a
protected pane had "survived a coordinator SIGKILL" when the run had died before
the kill ever executed. **This time the coordinator death actually happened**,
and 31 consoles came through it.

## 2 — What did not close

**Exact host 31-identity snapshot and readback. The signing hold. The native
custody hold.** A green at 31 synthetic consoles is evidence about the crossover
mechanism at scale and is **not** host cutover readiness. That boundary was
recorded in SOW-08 **before** this run precisely so it could not be renegotiated
after a favourable number, and the number does not change it.

## 3 — Discipline ledger

- **The boundary written before the result is the one that survives the
  result.** SOW-08 named this exclusion while the run was still queued. Had it
  been written now, it would read as hedging a win.
- **Master over-stated a capability from a successful call.** `ListAgents`
  returning peers proves the tool works for a Claude agent inside a turn. It says
  nothing about a background watcher with no turn. **A capability observed in one
  context is not a property of another** — and the consuming context here is
  precisely the one that was never tested.
