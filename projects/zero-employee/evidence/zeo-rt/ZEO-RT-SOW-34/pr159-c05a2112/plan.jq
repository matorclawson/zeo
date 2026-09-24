.id = "ci-review-c05a2112-v2"
| .repository_path = "/Users/rodbot/code/zeroemployeeorg/zero-employee-rerun-20260924"
| .timeout_seconds = 3600
| .commands |= map(
    gsub("RELEASE_BASE=a53c7767978003ccbee04b3e9a2ba36db62a4fad"; "RELEASE_BASE=3f2197aadd656d66ab1ea27b123fc4061e976413")
    | sub("go test -race ./internal/selfdeploy -count=5 -v; "; "go test -race ./internal/selfdeploy -count=5 -v; go test -race ./internal/delivery -run \"Server|PreTest|CloneFailure\" -count=3; go test -race ./internal/localci -run TestPreTestCause -count=5 -v; go test -race ./internal/service -run TestRecoveryCanonicalCheckpointThroughAuthenticatedRuntimeSocket -count=10 -v; ")
  )
