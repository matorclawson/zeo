.id = "ci-review-c365dc59-v1"
| .repository_path = "/Users/rodbot/code/zeroemployeeorg/zero-employee-operator-connection-20260925"
| .timeout_seconds = 3600
| .commands |= map(
    gsub("RELEASE_BASE=a53c7767978003ccbee04b3e9a2ba36db62a4fad"; "RELEASE_BASE=3a65a565f685f0d047978f2c6b0c0a68e5cd9adf")
    | sub("go test -race ./internal/selfdeploy -count=5 -v; "; "go test -race ./internal/selfdeploy -count=5 -v; go test -race ./internal/service -run \"TestSeatIsRefusedOnBothSockets|TestOperatorSocketRefusesAnUnsafeDirectory\" -count=5 -v; go test -race ./cmd/zeo -run \"Gateway\" -count=3 -v; go test -race ./internal/processidentity -count=3; ")
  )
