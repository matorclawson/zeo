.id = "ci-review-e2649560-v1"
| .repository_path = "/Users/rodbot/code/zeroemployeeorg/zero-employee-combined-20260924"
| .timeout_seconds = 3600
| .commands |= map(
    gsub("RELEASE_BASE=a53c7767978003ccbee04b3e9a2ba36db62a4fad"; "RELEASE_BASE=c5f539ee3fb9478b8271a390b623d65c1eaa6f2d")
    | sub("go test -race ./internal/selfdeploy -count=5 -v; "; "go test -race ./internal/selfdeploy -count=5 -v; go test -race ./internal/localci -run \"Orphan|CancelsNothing|SwitchDrain|DrainRequest|ServeDrains|InventoryReadsAListing|KnownActive|DrainActive|TestWorkerAdmission\" -count=5 -v; go test -race ./internal/streamup ./internal/paneseat ./internal/authorityjson -count=5; go test -race ./internal/tooling -count=1; go test -race ./cmd/zeo -run TestStream -count=5; ")
  )
