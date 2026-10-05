# Listen-port continuation and verification result

- Original operation: `codex-listen-port-validation-v1`; completion remains UNKNOWN. RT closed its investigation unresolved.
- Successor operation: `codex-listen-port-continuation-v2`, the distinct bounded continuation authorized by RT.
- Baseline: `34da88de2068de9f8178df78617fa1c94f0487b7`. Initial non-mutating inventory matched HEAD, with no dirty paths or prior result note/artifacts. No retained changes required preservation or repetition. The recovered workspace implies no crash-durability claim.
- Changed paths: `cmd/pomar-shim/main.go`, `cmd/pomar-shim/main_test.go`, `POMAR-GUEST-TESTS.txt`, `POMAR-GUEST-RESULT.md`.
- Change: preserve literal IPv4/IPv6 loopback validation; require 1–5 ASCII decimal port digits and a value in 0..65535, including ephemeral port 0. Tests cover boundaries, leading zeroes, service names, signs, whitespace, non-ASCII digits, oversized strings, and out-of-range values across IPv4/IPv6 loopback literals.
- Actual test attempts: `go test ./cmd/pomar-shim` and `go test ./...` each exited 127 because `go` was not found. Complete output is in `POMAR-GUEST-TESTS.txt`. `git diff --check` passed.
- V2 verdict at completion of its provider turn: implementation and regression tests prepared, but tests NOT VERIFIED because both invocations exited 127. This historical verdict is retained; provider turn completion did not establish passing tests.
- Verification follow-up: `codex-listen-port-verification-v3`, a distinct operation preserving v2's code/test patch without replaying either prior task. Non-mutating inspection confirmed the retained diff, note, log, and unchanged baseline HEAD.
- Existing toolchain: `/usr/local/go/bin/go`, reporting `go version go1.27.0 linux/arm64`. Tests used that explicit binary with `PATH=/usr/local/go/bin:/usr/bin:/bin` and `GOTOOLCHAIN=local`; no replacement toolchain was installed or downloaded.
- V3 focused verdict: `/usr/local/go/bin/go test ./cmd/pomar-shim` PASSED, exit 0 (`0.004s`).
- V3 all-Go verdict: `/usr/local/go/bin/go test ./...` FAILED, exit 1. Compilation fails outside the authorized shim scope at `internal/venue/venue.go:368:94` and `:371:49`: `syscall.Statfs_t` has no `Mntfromname` field on this Linux toolchain. The shim also passed (cached) within this run. No source outside the shim was changed, and no bounded shim regression was exposed.
- Both new outputs and exit codes were appended to `POMAR-GUEST-TESTS.txt`, preserving the two earlier go-not-found failures. `git diff --check` passed. The original v1 disposition remains unresolved/UNKNOWN. The retained repaired candidate from a damaged original implies no crash-durability claim.
- All changes remain uncommitted for export. No downloads, installs, publishing, pushing, deployment, account changes, credential inspection, or external actions were performed.
