.id = "ci-review-afc0e6ac-v1"
| .repository_path = "/Users/rodbot/code/zeroemployeeorg/zero-employee-token-watch-20260925"
| .timeout_seconds = 3600
| .commands |= map(
    gsub("RELEASE_BASE=a53c7767978003ccbee04b3e9a2ba36db62a4fad"; "RELEASE_BASE=6d73648b24f508e55ab779492c8a24bea1450071")
    | sub("go test -race ./internal/selfdeploy -count=5 -v; "; "go test -race ./internal/selfdeploy -count=5 -v; go test -race ./internal/delivery -run TestTokenWatch -count=5 -v; go test -race ./internal/localci -run TestForgeLinkCause -count=5 -v; ")
  )
