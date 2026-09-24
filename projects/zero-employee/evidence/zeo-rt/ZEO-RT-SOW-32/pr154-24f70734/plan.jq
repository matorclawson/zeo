.id = "ci-review-24f70734-v1"
| .repository_path = "/Users/rodbot/code/zeroemployeeorg/zero-employee-drain-20260924"
| .commands |= map(
    gsub("RELEASE_BASE=a53c7767978003ccbee04b3e9a2ba36db62a4fad"; "RELEASE_BASE=c5f539ee3fb9478b8271a390b623d65c1eaa6f2d")
    | sub("go test -race ./internal/selfdeploy -count=5 -v; "; "go test -race ./internal/selfdeploy -count=5 -v; go test -race ./internal/localci -run \"SwitchDrain|DrainRequest|ServeDrains|TestWorkerAdmission|Heartbeat\" -count=5 -v; go test -race ./cmd/zeo -count=1; ")
  )
