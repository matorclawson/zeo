.id = "ci-review-7a83c80b-v1"
| .repository_path = "/Users/rodbot/code/zeroemployeeorg/zero-employee-r31-grants-20260923"
| .commands |= map(
    gsub("RELEASE_BASE=f7cd7df654b24b11aa1bd02cf26a2ef2f2693f9e"; "RELEASE_BASE=fd56359e265012be10fb4f49e7cec9d29d4f7fbe")
    | gsub("TestWorkerPhaseDeadlineBlocksWithPhaseNamed\\|"; "TestSupervisorRestartsOnlyStaleJobsAndRecords|TestSupervisorRecordsFailedRestartAndMissingHeartbeat|TestHeartbeatBeatsPerCycleAndPulsesOnPhases|TestWorkerTransportOutlivesItsEstablishmentDeadline|TestWorkerPhaseDeadlineBlocksWithPhaseNamed|")
    | sub("go test -race ./cmd/zeo -run TestWorkerServeStaysAliveWhileBlocked -count=5 -v; "; "go test -race ./cmd/zeo -run TestWorkerServeStaysAliveWhileBlocked -count=5 -v; go test -race ./internal/selfdeploy -count=5 -v; go test -race ./internal/delivery -run TestMarkServerDeployable -count=5 -v; go test -race ./internal/localci -run \"TestLoggedArtifactDigest|TestExtractArtifactRefusesUnrecordedBytes\" -count=5 -v; ")
  )
