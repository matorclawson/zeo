.id = "ci-review-051c72cd-v1"
| .repository_path = "/Users/rodbot/code/zeroemployeeorg/zero-employee-bootout-20260924"
| .commands |= map(
    gsub("RELEASE_BASE=a53c7767978003ccbee04b3e9a2ba36db62a4fad"; "RELEASE_BASE=439225765d3d4b58d71a4b5258f343319c9736e3")
    | sub("go test -race ./internal/selfdeploy -count=5 -v; "; "go test -race ./internal/selfdeploy -count=5 -v; go test -race ./internal/selfdeploy -run \"Bootout|Bootstrap|Restart|Rollback|FailedRollbackLeavesTheJobLoaded\" -count=10 -v; go test -race ./cmd/zeo ./internal/localci -count=1; ")
  )
