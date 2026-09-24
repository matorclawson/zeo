.id = "ci-review-854517bd-v1"
| .repository_path = "/Users/rodbot/code/zeroemployeeorg/zero-employee-r31b-self-deploy-20260923"
| .commands |= map(
    gsub("RELEASE_BASE=f7cd7df654b24b11aa1bd02cf26a2ef2f2693f9e"; "RELEASE_BASE=e0892043629e0d9c1043cea45c1e8937401306ab")
    | gsub("TestWorkerPhaseDeadlineBlocksWithPhaseNamed\\|"; "TestSupervisorRestartsOnlyStaleJobsAndRecords|TestSupervisorRecordsFailedRestartAndMissingHeartbeat|TestHeartbeatBeatsPerCycleAndPulsesOnPhases|TestWorkerTransportOutlivesItsEstablishmentDeadline|TestWorkerPhaseDeadlineBlocksWithPhaseNamed|")
    | sub("go test -race ./cmd/zeo -run TestWorkerServeStaysAliveWhileBlocked -count=5 -v; "; "go test -race ./cmd/zeo -run TestWorkerServeStaysAliveWhileBlocked -count=5 -v; go test -race ./internal/selfdeploy -count=5 -v; go test -race ./internal/delivery -run TestMarkServerDeployable -count=5 -v; go test -race ./internal/localci -run \"TestLoggedArtifactDigest|TestExtractArtifactRefusesUnrecordedBytes\" -count=5 -v; ")
  )
