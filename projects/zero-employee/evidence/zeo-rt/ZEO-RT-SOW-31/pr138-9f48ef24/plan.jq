.id = "ci-review-9f48ef24-v1"
| .repository_path = "/Users/rodbot/code/zeroemployeeorg/zero-employee-pr138-20260924"
| .timeout_seconds = 3600
| .commands |= map(
    gsub("RELEASE_BASE=a53c7767978003ccbee04b3e9a2ba36db62a4fad"; "RELEASE_BASE=18411e9ea8c644c1cc580ef88467c7d99e2ada7f")
    | sub("go test -race ./internal/selfdeploy -count=5 -v; "; "go test -race ./internal/selfdeploy -count=5 -v; go test -race ./internal/localci ./internal/delivery ./internal/lifecycle ./internal/workledger -count=1; go test -race ./internal/localci -run \"TestStorageGateDefersCapacityOnlyWhileAJobRuns|TestStorageIdentityIsProvedBeforeCapacityIsReturned|Custody|Legacy|Owner\" -count=5; go test -race ./cmd/zeo -run \"TestWorkerStorageRefusalNotifiesAndNeedsNoReconcile|TestWorkerServeStaysAliveWhileBlocked\" -count=5; ")
  )
