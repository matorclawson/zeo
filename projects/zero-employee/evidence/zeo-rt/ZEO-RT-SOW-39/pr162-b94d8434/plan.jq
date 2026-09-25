.id = "ci-review-b94d8434-v1"
| .repository_path = "/Users/rodbot/code/zeroemployeeorg/zero-employee-no-workflows-test-20260925"
| .timeout_seconds = 3600
| .commands |= map(
    gsub("RELEASE_BASE=a53c7767978003ccbee04b3e9a2ba36db62a4fad"; "RELEASE_BASE=48d5541e8267fbb68be4cf4a767247447ae6ff95")
    | sub("go test -race ./internal/selfdeploy -count=5 -v; "; "go test -race ./internal/selfdeploy -count=5 -v; go test ./internal/runtimepublication ./internal/cipolicyrelease -run TestPrivateGold -count=1 -v; ")
  )
