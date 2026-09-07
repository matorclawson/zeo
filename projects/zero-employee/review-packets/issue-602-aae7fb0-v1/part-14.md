## Self-contained implementation packet — Part 14/14

Snapshot: `aae7fb06ce0f774e843da521619ed60a3a16caf0`. All source and evidence in this comment are inline; repository access is unnecessary to read them. Source identifiers locate files in the issue-body index. Older comments are historical; the updated issue body defines the current review scope.

### Actual operator-run log: `terminal-console-live-aae7fb0.log`

Original SHA-256: `fed569eb33a7ae41fa4382506cbe5ed0ce21743210727431035b3a4f3d192ea4`. ANSI terminal escapes removed for display; no result lines omitted. This is implementer-provided evidence, not an independent run.

````text
Profile master
=== RUN   TestLiveConsoleLaunchAndCoordinatorCrash
    terminal_live_test.go:316: real console input, single birth across exec and coordinator SIGKILL, repeat launch, and server-loss no-respawn passed
--- PASS: TestLiveConsoleLaunchAndCoordinatorCrash (6.54s)
PASS
ok  	github.com/zeroemployeeorg/zero-employee/internal/service	6.888s
Profile sparring
=== RUN   TestLiveConsoleLaunchAndCoordinatorCrash
    terminal_live_test.go:316: real console input, single birth across exec and coordinator SIGKILL, repeat launch, and server-loss no-respawn passed
--- PASS: TestLiveConsoleLaunchAndCoordinatorCrash (5.86s)
PASS
ok  	github.com/zeroemployeeorg/zero-employee/internal/service	6.082s
````

### GitHub check result snapshot for the exact head

These fields were read from GitHub; no reviewer needs access to the linked CI pages to see the reported conclusions.

```json
{
  "headRefOid": "aae7fb06ce0f774e843da521619ed60a3a16caf0",
  "statusCheckRollup": [
    {
      "__typename": "CheckRun",
      "completedAt": "2026-09-07T14:34:08Z",
      "conclusion": "SUCCESS",
      "detailsUrl": "https://github.com/rodriveracom/zero-employee/actions/runs/34133602107/job/101779294850",
      "name": "python",
      "startedAt": "2026-09-07T14:33:34Z",
      "status": "COMPLETED",
      "workflowName": "CI"
    },
    {
      "__typename": "CheckRun",
      "completedAt": "2026-09-07T14:34:01Z",
      "conclusion": "SUCCESS",
      "detailsUrl": "https://github.com/rodriveracom/zero-employee/actions/runs/34133601872/job/101779293725",
      "name": "zeo",
      "startedAt": "2026-09-07T14:33:45Z",
      "status": "COMPLETED",
      "workflowName": "zeo"
    },
    {
      "__typename": "CheckRun",
      "completedAt": "2026-09-07T14:33:31Z",
      "conclusion": "SKIPPED",
      "detailsUrl": "https://github.com/rodriveracom/zero-employee/actions/runs/34133601872/job/101779295055",
      "name": "zeo-deep-governance",
      "startedAt": "2026-09-07T14:33:32Z",
      "status": "COMPLETED",
      "workflowName": "zeo"
    },
    {
      "__typename": "CheckRun",
      "completedAt": "2026-09-07T14:36:57Z",
      "conclusion": "SUCCESS",
      "detailsUrl": "https://github.com/rodriveracom/zero-employee/actions/runs/34133602107/job/101779294677",
      "name": "go",
      "startedAt": "2026-09-07T14:33:33Z",
      "status": "COMPLETED",
      "workflowName": "CI"
    },
    {
      "__typename": "CheckRun",
      "completedAt": "2026-09-07T14:34:31Z",
      "conclusion": "SUCCESS",
      "detailsUrl": "https://github.com/rodriveracom/zero-employee/actions/runs/34133602107/job/101779294957",
      "name": "macos-unit1",
      "startedAt": "2026-09-07T14:33:39Z",
      "status": "COMPLETED",
      "workflowName": "CI"
    }
  ]
}
```

