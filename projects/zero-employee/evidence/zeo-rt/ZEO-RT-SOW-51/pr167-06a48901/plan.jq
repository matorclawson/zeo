.id = "ci-review-06a48901-v1"
| .repository_path = "/Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee-seat-socket-20260925"
| .timeout_seconds = 3600
| .commands |= map(
    gsub("RELEASE_BASE=a53c7767978003ccbee04b3e9a2ba36db62a4fad"; "RELEASE_BASE=7b0f37f3a724512996c0d01d7df8a8b4537d03c8")
    | sub("go test -race ./internal/selfdeploy -count=5 -v; "; "go test -race ./internal/selfdeploy -count=5 -v; go test -race ./internal/service -run \"TestSeatSocket|TestSeatNeverServes|TestSeatIsRefusedOnBothSockets|TestOperatorSocketRefusesAnUnsafeDirectory\" -count=5 -v; go test -race ./cmd/zeo -run \"SeatSocketConfig|Gateway\" -count=3 -v; ")
  )
