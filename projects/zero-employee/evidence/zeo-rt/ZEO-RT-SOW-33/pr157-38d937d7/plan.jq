.id = "ci-review-38d937d7-v1"
| .repository_path = "/Users/rodbot/code/zeroemployeeorg/zero-employee-ops-20260924"
| .timeout_seconds = 3600
| .commands |= map(
    gsub("RELEASE_BASE=a53c7767978003ccbee04b3e9a2ba36db62a4fad"; "RELEASE_BASE=05bb71f52441f615c9338250b74ef5df8434f847")
    | sub("go test -race ./internal/selfdeploy -count=5 -v; "; "go test -race ./internal/selfdeploy -count=5 -v; go test -race ./internal/releasecut -count=5 -v; go test -race ./cmd/zeo -run \"Repin|ResolveRepin|ReleaseIsDispatched|Stream\" -count=5; ")
  )
