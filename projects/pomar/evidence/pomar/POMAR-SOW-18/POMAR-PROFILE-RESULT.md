# Login-shell tool discovery result

- Operation: `codex-login-shell-tool-discovery-v4`, a new bounded environment verification following terminal v2/v3 provider tasks; no previous task was replayed.
- Original operation: `codex-listen-port-validation-v1` remains unresolved/UNKNOWN under its separate external-controller disposition.
- Exact check from `/work`: `/bin/sh -lc 'command -v go; go version; go env GOTOOLCHAIN GOPROXY GOFLAGS; go test ./cmd/pomar-shim'`. PATH was not set and no absolute Go executable was invoked.
- Discovery: `command -v go` returned `/usr/local/go/bin/go`; version was `go1.27.0 linux/arm64`. Environment output was `GOTOOLCHAIN=local`, `GOPROXY=http://127.0.0.1:7070`, `GOFLAGS=-mod=readonly`.
- Actual verdict: focused shim test PASSED (`cached`); the exact login-shell command exited 0. Command, output, and exit status are retained in `POMAR-PROFILE-CHECK.txt`. Provider turn completion alone is not evidence of passing commands.
- SHA-256 checks before and after confirmed that `cmd/pomar-shim/main.go`, `cmd/pomar-shim/main_test.go`, `POMAR-GUEST-TESTS.txt`, and `POMAR-GUEST-RESULT.md` remained unchanged. Only the two separate v4 evidence files were added, uncommitted.
- No unrelated package tests, installations, extra downloads, code edits, publication, deployment, account/permission changes, credential inspection, or external actions were performed. No crash-durability or whole-milestone acceptance claim is made.
