---
sow: zeo-rt
rev: ac
n: 29
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-24
updated: 2026-09-24
supersedes: ab
requested_by: "R-34b.3 and R-31d; operator 2026-09-24: 'After re-pin 2: one PR so storage is checked only when a job is claimed, never mid-run'; 'yes, go and do it'"
status: HELD
lifecycle: DECISION-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-zeo-rt
work_repo: zeroemployeeorg/zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee-r34b-storage-20260924
branch: records/zeo-rt
last_host: matormini
last_head_sow_repo: 358705d3
last_head_work_repo: 29c3426d
issue_first: true
next_three_acts:
  - "ci/zeo/runtime on #150 (pipeline 132 on agent 4) goes green; the operator approves 29c3426d; ZEO-RT merges it"
  - "self-deploy installs it on its own (the first automatic deploy); ZEO-RT records the deploy"
  - "operator, in his Terminal: zeo ci server request for DuckTyper #196 (and main if pipeline 125 is refused), because Woodpecker restarts never qualify"
ledger:
  - claim: pr150-qualified-and-open
    state: SHIPPED
    commit: zero-employee@29c3426d
    check: "evidence/zeo-rt/ZEO-RT-SOW-29: zeoci request 09a048bb… PASSED 04:15:50Z-04:23:46Z, plan ci-review-29c3426d-v1 (768dc6a9…), base 25967602, log e958b10f…, make verify GREEN, the new tests ×5 under race; retired receipt b4af8989…; published through zeo publish; https://github.com/rodriveracom/zero-employee/pull/150"
  - claim: ducktyper-restart-never-qualifies
    state: FINDING
    commit: zero-employee@25967602
    check: "evidence/zeo-rt/ZEO-RT-SOW-29/ducktyper-rerun.txt: #196's pipeline 124 (a Woodpecker restart of killed 123) finished success, but the server refuses it with ci.server_outcome_unavailable, because run.RerunCount != 0 (server_policy.go:139; test 'rerun replaced execution'). The designed recovery, zeo ci server request, needs the App key from the login keychain, which ZEO-RT's Background session cannot read (app_auth.secret_source_failed)"
---

# ZEO-RT-SOW-29: #150. Storage is checked at claim time only, and a refusal notifies (R-34b.3, R-31d)

## The PR

zero-employee **#150** (`29c3426d`, branch `principal/r34b-claim-time-storage-20260924`):

- **Capacity gates the next job only.** On each periodic check, a worker short on storage
  defers the shortfall while a job is running in its guest: it logs
  `phase=worker.storage_deferred` once, and the job goes on. When the guest is idle, it refuses as
  before, so no new job is claimed. No job is cut off, so no reconcile is needed, and the HELD line
  says so.
- **Identity is still proved on every check, and first.** `validateLive` now checks both volumes
  and the root before returning a shortfall. Before, a shortfall on the venue returned early and
  skipped the parent's identity.
- **R-31d:** a storage refusal writes a notification record and a `NOTIFY kind=storage_refused`
  line, once at the start and then at most hourly.
- **Tests:** five new tests (in the PR body).
- **Qualification:** zeoci PASSED on the exact head, `make verify GREEN`. The branch was
  published through `zeo publish`, bound to the receipt.
- **Host notes:** on the host, `make verify` fails in `bootstraptools` and `service`, which fail
  identically on unmodified main (host-environment tests). `cipolicymirror` needs a clean tree and
  passes once committed.

It waits on `ci/zeo/runtime` (pipeline 132 on agent 4, running) and the operator's approval of
`29c3426d`. Once merged, self-deploy installs it on its own: **the first automatic deploy.**

## Found on the way: DuckTyper #196 and Woodpecker restarts

After #123 was killed, DuckTyper restarted it in Woodpecker as #124. It passed, but the server
refuses it with `ci.server_outcome_unavailable`. That is by design: a pipeline with
`rerun_count != 0` never stands for a candidate (`server_policy.go:139`, test "rerun replaced
execution"). Main's #125, a restart of #122, will be refused the same way.

**The designed recovery** is `zeo ci server request --pull N --generation G`: the server starts a
fresh pipeline itself, not a rerun. It needs the App key from the login keychain, which ZEO-RT's
Background session cannot read. So it goes to the operator, run in his Terminal:

```
/Users/rodbot/.local/share/zeo/bin/slots/org.zeroemployee.zeo.ci.server.ducktyper.20260919/zeo-darwin-arm64 ci server request --runtime-root /Volumes/ZeoWork/runtime/ducktyper-ci-migration-20260919/server-runtime --policy ducktyper-production-20260919-v2 --pull 196 --generation after-rerun-20260924
```

For main, if #125 is refused, use the same command with `--pull 0`.

**Finding for the runtime.** A killed or rerun candidate has no unattended recovery. The next
runtime PR should let the server request one fresh pipeline for it by itself, bounded like the
existing deadline retry.

## Evidence

`projects/zero-employee/evidence/zeo-rt/ZEO-RT-SOW-29/`:
- the gate plan and its derivation;
- the request, run result, retirement and publication records;
- the PR body;
- the commit;
- `host-checks.txt`;
- `ducktyper-rerun.txt`.
