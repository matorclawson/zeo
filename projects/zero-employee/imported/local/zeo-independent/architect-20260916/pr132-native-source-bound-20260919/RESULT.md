# PR 132 fix — local completion, publication pending

Commit: 4b9e0f84e4dcda1299043d35086b473eb80edb7d
Parent / reviewed PR head: 23c5c2e49dc2698d37a8e240ae6cf02707da093d
Worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee-pr132-native-source-bound
Destination PR branch: principal/ducktyper-ci-bounds-20260919

Protected native controller now consumes cibounds.MaxSourceBytes. Framed requests
constructed by nativeci are validated at 256 MiB, 256 MiB + 1, 456 MiB, 1 GiB,
1 GiB + 1, and zero. No large payload allocation or live guest mutation required.

Focused validation PASS, exit 0:
go test -p 2 -race -count=1 -timeout 120s ./internal/nativecontroller ./internal/nativeci ./internal/localci -run 'Test(ProtectedSourceRequestBounds|Controller|ControlReply|SourceBound)'

Source-tested.tar SHA256 c2c5da4fdea22785c3b32ef75b0a4650ef8be0b08eb5311c5be083eb22e7dc04.
It includes the changed tracked bytes committed above. Logs in focused-race.log.
Pinned existing Go 1.27 image 93d0d69b1ca8d0aaca00014f76c4b721b503b50e17ca674bfaa5ce27fadcdd64;
unprivileged container UID/GID 65534, network none, read-only root, capabilities
dropped, no-new-privileges, 256 PIDs, 3 GiB RAM / 2 CPUs, 2 GiB private tmpfs.
Only trusted go mod download had network in a separate bootstrap container.
Two bootstrap setup failures (tar ownership and Go temp-root refusal) preceded
successful dependency preparation; neither ran candidate tests.
Containers exited and were removed; own dependency volume removed. Existing VM,
profiles and retained CI jobs unchanged. No host candidate execution occurred.

This is development validation, not a signed full-gate receipt. PR 132 has not
been updated remotely. Before publication obtain the existing trusted controller's
full exact-commit make verify receipt, then use the supported publisher for the
PR branch after reconciling its current head. Do not force push or bypass hooks.
Original publication snapshot c2cfbfd remains unchanged.
