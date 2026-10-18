.id = "ci-review-48ca68e9-v1"
| .repository_path = "/Users/rodbot/code/zeroemployeeorg/zero-employee-r31-binding-20260923"
| .commands |= map(
    gsub("RELEASE_BASE=f7cd7df654b24b11aa1bd02cf26a2ef2f2693f9e"; "RELEASE_BASE=a53c7767978003ccbee04b3e9a2ba36db62a4fad")
    | gsub("TestWorkerPhaseDeadlineBlocksWithPhaseNamed\\|"; "TestSupervisorRestartsOnlyStaleJobsAndRecords|TestSupervisorRecordsFailedRestartAndMissingHeartbeat|TestHeartbeatBeatsPerCycleAndPulsesOnPhases|TestWorkerTransportOutlivesItsEstablishmentDeadline|TestWorkerPhaseDeadlineBlocksWithPhaseNamed|")
    | sub("go test -race ./cmd/zeo -run TestWorkerServeStaysAliveWhileBlocked -count=5 -v; "; "go test -race ./cmd/zeo -run TestWorkerServeStaysAliveWhileBlocked -count=5 -v; go test -race ./internal/selfdeploy -count=5 -v; go test -race ./internal/delivery -run TestMarkServerDeployable -count=5 -v; go test -race ./internal/localci -run \"TestLoggedArtifactDigest|TestExtractArtifactRefusesUnrecordedBytes\" -count=5 -v; ")
  )
