.id = "ci-review-42e77b39-v1"
| .repository_path = "/Users/rodbot/code/zeroemployeeorg/zero-employee-release-0.13.0"
| .timeout_seconds = 3600
| .commands |= map(
    gsub("RELEASE_BASE=a53c7767978003ccbee04b3e9a2ba36db62a4fad"; "RELEASE_BASE=a58ecde98280e5c12c514a59a48fe3c17bfe3e14")
    | sub("go test -race ./internal/selfdeploy -count=5 -v; "; "go test -race ./internal/selfdeploy -count=5 -v; go test -race ./internal/releasecut -count=5 -v; ")
  )
