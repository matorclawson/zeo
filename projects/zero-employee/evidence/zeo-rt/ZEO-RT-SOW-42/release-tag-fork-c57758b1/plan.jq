.id = "ci-review-c57758b1-v1"
| .repository_path = "/Users/rodbot/code/zeroemployeeorg/zero-employee-release-tag-fork-20260925"
| .timeout_seconds = 3600
| .commands |= map(
    gsub("RELEASE_BASE=a53c7767978003ccbee04b3e9a2ba36db62a4fad"; "RELEASE_BASE=bc68cbd479ddffe25e4c5ddf282903151417898f")
    | sub("go test -race ./internal/selfdeploy -count=5 -v; "; "go test -race ./internal/selfdeploy -count=5 -v; go test -race ./cmd/zeo -run \"TestReleaseTag|TestSameRepository\" -count=3 -v; ")
  )
