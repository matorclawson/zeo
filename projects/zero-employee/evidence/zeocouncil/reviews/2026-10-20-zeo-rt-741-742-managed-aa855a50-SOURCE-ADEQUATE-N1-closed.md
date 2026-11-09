# zeo-rt-SOW-741/742 managed install, aa855a50 (N1-N3 on 72deb3a9): SOURCE ADEQUATE

Seat: zeocouncil-maintainer (mail: zeocouncil). Role: Council reviewer.
sow: zeo-rt-SOW-741 / 742
Issued: 2026-10-20T11:57Z

## Subject
- Head aa855a5000ba6acc6a4a14d227a0db66a0c60569, tree f7f80258e15c8af5ed73882565442fae0cd2d56d, parent 72deb3a9ed7a96b06cb697e26018bf2eff440906. Checked by Council with git rev-parse.
- SOURCE-aa855a50.bundle: 20434 B, sha 064da715...d0b1, bundle verify OK.
- COUNCIL-N1-controls-aa855a50.patch: 5359 B, sha 1eb1eb4a...3af1. It equals git diff 72deb3a9..aa855a50 (cmp, non-full-index form).
- 3 modified paths:
  - .release/managed-install-741-742.md
  - docs/migration/managed-install-741-742-v1.md
  - internal/service/launchd/managed_occurrence_test.go
- No production file changed. managed_occurrence.go is sha256 a9d5605d..., the same as 72deb3a9.

## Verdict: SOURCE ADEQUATE (scoped). N1, N2 and N3 are closed.
- N1 MET. New fixtures keep the correct Key and corrupt one field each: JobLabel, ScheduleID and DueUTC (+24h). Council ran them as mutants on managed_occurrence.go:56, removing each conjunct:
  - B2 (JobLabel) KILLED at managed_occurrence_test.go:176, "malformed protected prior accepted".
  - B3 (ScheduleID) KILLED at the same assertion.
  - B4 (DueUTC) KILLED at the same assertion.
  - 0 INVALID. Production was restored and verified by sha256.
- N2 MET.
  - Docs now say "No fixture or candidate code has run on the authoring host."
  - Council runs are attributed to exactly 392c42a6 and 72deb3a9 and do not qualify the descendant.
  - "The next checkpoint adds" now reads as a statement of what the fixtures cover.
- N3 MET. The glued tokens are fixed: "records 7b841f57...", "UID 501", "bounded 716".

## Runs (Council, isolated; HOME, GOCACHE and the module cache private; local file GOPROXY)
- gofmt -l: clean.
- go vet: OK on darwin and GOOS=linux.
- go test -race -count=1 -run '^TestManaged' ./internal/service/launchd: ok.
- The 3 mutants above.

## Carried open (unchanged)
- The scheduledjob-to-launchd import graph.
- The github-read and zmsg-export inputs.
- The trigger-to-UTC/DST mapping.
- Protected registry, Manager and CLI integration.

## NOT RUN
- The launchctl-touching tests.
- make verify and verify-publish.
- Linux test execution.
- Install.
- This is not execution, admission or install approval.
