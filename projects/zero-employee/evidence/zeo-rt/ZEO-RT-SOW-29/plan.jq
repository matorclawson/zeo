.id = "ci-review-29c3426d-v1"
| .repository_path = "/Users/rodbot/code/zeroemployeeorg/zero-employee-r34b-storage-20260924"
| .commands |= map(
    gsub("RELEASE_BASE=a53c7767978003ccbee04b3e9a2ba36db62a4fad"; "RELEASE_BASE=259676026202e032be12652eff79badb9d1ff7f7")
    | sub("go test -race ./internal/selfdeploy -count=5 -v; "; "go test -race ./internal/selfdeploy -count=5 -v; go test -race ./internal/localci -run \"TestStorageGateDefersCapacityOnlyWhileAJobRuns|TestStorageCapacityRefusalIsDistinguishable|TestStorageIdentityIsProvedBeforeCapacityIsReturned|TestStorageCapacityKeepsFloorAndReservedGrowth\" -count=5 -v; go test -race ./cmd/zeo -run \"TestWorkerStorageRefusalNotifiesAndNeedsNoReconcile|TestWorkerNotifierWritesRecordAndLine|TestWorkerServeStaysAliveWhileBlocked\" -count=5 -v; ")
  )
