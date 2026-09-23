---
sow: zeo-rt
rev: r
n: 18
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-23
updated: 2026-09-23
supersedes: q
requested_by: "operator 2026-09-23 ~19:44Z: '148 approved, also check all the pull requests for org-zeroemployeeorg and ducktyper, the ci seems frozen'"
status: FINDING
lifecycle: RECON
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-zeo-rt
work_repo: zeroemployeeorg/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee
branch: records/zeo-rt
last_host: matormini
last_head_sow_repo: 96341d62
last_head_work_repo: a53c7767
issue_first: true
next_three_acts:
  - "operator: decide the org repo's venue (R-20). Either re-home its pipeline to the org venue, where ZEO-RT prepares the exact change and the operator or Master makes it, since it is a shared file; or give it its own venue again"
  - "operator, or the DuckTyper stream on the operator's go-ahead: run ducktyper-evict-v1.sh to unblock DuckTyper PRs 189/190/192/193 until re-pin 2's retention is live"
  - "re-pin 2 from main a53c7767 (#148 merged): it includes retention (PR 144)"
ledger:
  - claim: pr148-merged
    state: SHIPPED
    commit: zero-employee@a53c7767
    check: "PR 148 APPROVED on 7a83c80b (19:42:45Z); ci/zeo/runtime success on 7a83c80b (pipeline 125, 19:46:28Z); merged 19:47:19Z with --match-head-commit, merge commit a53c7767"
  - claim: org-repo-ci-has-no-agent-since-2026-09-19
    state: FINDING
    commit: 96341d62
    check: "org-zeroemployeeorg PRs 726/727/731: only status ci/woodpecker/pr/owned-corpus-governance-v7 pending since 2026-09-22; the pipeline requires labels pool=zeo-canary-20260914 and repo=rodriveracom/org-zeroemployeeorg, served only by agent 1 (canary worker, plan org-worker-20260914-v4). That worker's last observations: BLOCKED 09-17T22:23Z (ci.worker_provider_http_401), BLOCKED 09-19T00:06Z, RECONCILED 09-19T00:07Z; launchd state not running, last exit 0, KeepAlive {SuccessfulExit:false}. The canary venue's single ownership file is now held by the DuckTyper worker (agent 2, same VM colima-wp-linux-canary). Last org-repo merges: #709-#711 on 09-14"
  - claim: ducktyper-prs-refused-on-capacity
    state: FINDING
    commit: 96341d62
    check: "DuckTyper server report 19:44Z: PRs 189, 190, 192 and 193 BLOCKED ci.server_source_capacity_refused, main e2648a9a PASSED; store 7 requests x ~482 MB = 3.30 GiB against 4 GiB with 1 GiB reserved; five are superseded (heads 3c6c03d7, 82e1930f, 38c14186, 4b6d3e4e, 6fbe659d); the running re-pin 1 binary predates PR 144's retention"
---

# ZEO-RT-SOW-18: why the org repo's CI and DuckTyper's CI look frozen

The two repos stopped for different reasons.

## org-zeroemployeeorg: no agent has served its pipeline since the venue went to DuckTyper

- **What's stuck.** PRs #726, #727 and #731 wait on `ci/woodpecker/pr/owned-corpus-governance-v7`,
  pending since 09-22. There is no zeo controller for this repo; its gate is Woodpecker's own status.
- **Who can run it.** The pipeline requires agent labels `pool=zeo-canary-20260914` and
  `repo=rodriveracom/org-zeroemployeeorg`. Only **agent 1**, the canary worker (plan
  `org-worker-20260914-v4`, label `org.zeroemployee.zeo.ci.worker.canary.20260914`), matches.
- **What happened to agent 1.**
  - 09-17 22:23Z: blocked with `ci.worker_provider_http_401`.
  - 09-19 00:06Z: blocked again.
  - 09-19 00:07Z: its claim was reconciled (released), and the worker was never restarted.
  - Its plist still has `KeepAlive {SuccessfulExit: false}`, and its last exit was 0.
- **Why restarting it won't work.**
  - Worker admission keeps **one owner file per venue**, in the venue's colima home.
  - The canary VM (`colima-wp-linux-canary`) is now owned by the **DuckTyper worker** (agent 2,
    same VM), which took it over during DuckTyper's migration.
  - Agent 1 would be refused with `ci.worker_foreign_ownership`, whatever the credential. The token
    file both use is the Woodpecker server token, which the DuckTyper server uses successfully now.
- **The org worker can't take it.** The zero-employee org worker (agent 4) accepts only
  `pool=zeo-org-20260920`.
- **In short:** the org repo lost its CI when its venue was reassigned. The last org-repo merges
  were #709–711 on 09-14. SOW-12's ledger missed this, because it covered only the two
  controllers. **It is a new finding against R-31**, a human-waited outage.

**It needs a venue decision (R-20, the operator's).** Two options:

| option | what it takes |
|---|---|
| A. Re-home the pipeline to the org venue | Change `pool: zeo-canary-20260914` to `pool: zeo-org-20260920` in `.woodpecker/owned-corpus-governance-v7.yml`, and drop or widen the `repo` label if the org worker's `repo=*` needs it. The required context stays `ci/woodpecker/pr/owned-corpus-governance-v7`. The change's own PR runs on agent 4. The open PRs need main merged in to pick up the new config. It is a shared file, so the operator or Master makes it. It adds load to the org venue. |
| B. Give the org repo its own venue again | A new VM and pool for the org repo's worker. That is venue provisioning, the operator's. |

## ducktyper: capacity refusal again, until re-pin 2's retention is live

- **What's stuck.** PRs #189, #190, #192 and #193 show `ci/zeo/ducktyper` "Runtime qualification
  blocked" with `ci.server_source_capacity_refused`. #192 and #193 already passed Woodpecker, and
  main `e2648a9a` keeps passing.
- **Why.** The store holds 7 full source copies (about 482 MB each, 3.30 GiB) against a 4 GiB cap
  with 1 GiB reserved. The running binary (re-pin 1, `e0892043`) predates #144, which adds
  retention and thin sources and arrives with re-pin 2.
- **Interim relief, prepared and not run:** `ducktyper-evict-v1.sh` (sha256 `b658caad…`).
  - It does once what #144 will do: it moves the five superseded requests (heads `3c6c03d7`,
    `82e1930f`, `38c14186`, `4b6d3e4e`, `6fbe659d`) to `local-ci/evicted/`, never deletes, and
    logs each move to `events/`.
  - It keeps both requests for main's live tuple.
  - The dry run matched exactly those five. Freeing about 2.4 GB fits the four PRs and one more.
  - The operator or the DuckTyper stream runs it (R-31c: cleanup is the runtime's job, not a
    Claude session's).

## Evidence

`projects/zero-employee/evidence/zeo-rt/ZEO-RT-SOW-18/`:
- `observations.txt`: PR checks, the pipeline labels, worker policies, the canary worker's
  observations and launchd state, the DuckTyper report, and the eviction dry run;
- `ducktyper-evict-v1.sh`.
