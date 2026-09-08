The launchd unsafe-permission fixture depends on the shell umask. Under `umask 077`, its `os.Mkdir(path, 0o755)` creates a safe `0700` directory. The test then wrongly expects installation to refuse it. This reproduced on untouched trunk before PR 90 and is unrelated to the new console transport.

Source: `internal/service/launchd/launchd_test.go`, `TestInstallRefusesUnsafeExistingBindingRoot`, subtest `unsafe mode`. The fixture requests 0755 but never asserts or establishes the resulting mode.

Reproduce in the runtime repository:

```sh
(umask 077; go test -count=1 ./internal/service/launchd -run 'TestInstallRefusesUnsafeExistingBindingRoot/unsafe_mode')
(umask 022; go test -count=1 ./internal/service/launchd -run 'TestInstallRefusesUnsafeExistingBindingRoot/unsafe_mode')
```

Observed: the first fails, the second passes. Proposed correction: explicitly chmod only the test-owned fixture to the required unsafe mode, assert it, and leave production checks unchanged. Acceptance: the fixture and full gate pass under both 077 and 022; an unsafe directory still refuses installation.

Filed separately following reviewers on org issue 614. Existing console certification uses umask 022 and discloses that environment; this issue is not a claim that the fixture has been repaired.
