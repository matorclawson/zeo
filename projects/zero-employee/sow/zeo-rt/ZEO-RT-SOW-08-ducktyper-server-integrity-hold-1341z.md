---
sow: zeo-rt
rev: h
n: 8
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-23
updated: 2026-09-23
supersedes: g
requested_by: "operator 2026-09-23 ~13:49Z, elders' ruling: the DuckTyper server is a runtime job in the re-pin package, so R-29b applies; record the hold's reason and class with its held file, then clear it with the server's own pinned binary"
status: FINDING
lifecycle: RECON
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-zeo-rt
work_repo: zeroemployeeorg/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee
branch: records/zeo-rt
last_host: matormini
last_head_sow_repo: 973646b7
last_head_work_repo: e0892043
issue_first: true
next_three_acts:
  - "ZEO-RT clears this integrity hold with the DuckTyper server's own pinned binary (ci server retry) and does not restart it"
  - "ZEO-RT runs repin-1-v2.sh --preflight-only and notifies the operator when it passes"
  - "operator runs repin-1-v2.sh once DuckTyper confirms its archival is done; ZEO-RT then verifies live acceptance"
ledger:
  - claim: ducktyper-server-integrity-hold-1341z
    state: FINDING
    commit: 973646b7
    check: "server-ci/held/ducktyper-production-20260919-v2.json = {\"reason\":\"ci.github_source_observation_changed\",\"state\":\"BLOCKED\"}, mtime 2026-09-23T13:41:20Z; last cycle report 13:40:04Z; stdout ends with the BLOCKED report; launchctl print: state = not running, last exit code = 0, runs = 3"
---

# ZEO-RT-SOW-08: DuckTyper CI server integrity hold at 13:41:20Z, reason and class

## What happened

- **13:40:04Z:** the DuckTyper CI server (`org.zeroemployee.zeo.ci.server.ducktyper.20260919`, old
  program `c1894690…`) completed a cycle. It had three candidates, including PR 188, which was
  still `BLOCKED ci.server_source_capacity_refused`, and PR 187.
- **13:40:55Z:** DuckTyper PR #187 merged (operator's timing), so `main` moved while the next pass
  was running.
- **The next pass:** the server observed its target branch move between reads and refused the whole
  pass. Report: `{"reason":"ci.github_source_observation_changed","state":"BLOCKED"}`.
- **13:41:20Z:** hold file
  `/Volumes/ZeoWork/runtime/ducktyper-ci-migration-20260919/server-runtime/server-ci/held/ducktyper-production-20260919-v2.json`.
- **Exit:** the old binary exits `serve` cleanly on a hold (exit code 0). `KeepAlive {SuccessfulExit:
  false}` did not restart it, and it has been `not running` since then.

- **Reason:** `ci.github_source_observation_changed`.
- **Class (R-28a):** **integrity**. The source changed mid-pass: the target branch moved between
  observations, so the pass could not bind a stable source. It is not a credential and not a
  transport failure.
- **Recurrence:** the same event as the 11:45Z stop after #183's merge (R-31, amendment 1). The
  re-pin 1 binary (PR 142) aborts such a pass without holding, and its `serve` stays alive.
- **Not in the report:** the report file was last written at 13:40:04Z, before the held pass, so
  it has no `source_change` before/after values for this event.

## Clearing (after this record)

Under the elders' ruling, R-29b applies to this runtime job, so ZEO-RT clears the hold with the
server's own pinned binary:
`/Volumes/ZeoWork/runtime/ducktyper-ci-migration-20260919/qualified-ci-integration/zeo-darwin-arm64 ci server retry --runtime-root /Volumes/ZeoWork/runtime/ducktyper-ci-migration-20260919/server-runtime --policy ducktyper-production-20260919-v2`

- **Not restarted:** re-pin 1 v2 starts the job on the new binary.
- **Store untouched:** DuckTyper is archiving five superseded requests from its store while the
  server is stopped, on the operator's go-ahead. ZEO-RT does not touch `local-ci/`. Clearing the
  hold file touches neither DuckTyper's agent, nor its claims, nor its secrets (R-9).

## Evidence

`projects/zero-employee/evidence/zeo-rt/ZEO-RT-SOW-08/` contains:
- the held file copy;
- the server stdout tail (the last two cycles and the BLOCKED report);
- the `launchctl print` output.
