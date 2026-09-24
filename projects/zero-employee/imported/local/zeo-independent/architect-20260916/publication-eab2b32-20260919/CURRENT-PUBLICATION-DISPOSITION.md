# Current disposition — publication pending

Operator withdrew the publisher-consumed delegation-record requirement. No independent
such requirement was found in CONTRIBUTING.md, README.md, .githooks/pre-push,
cmd/zeo/publish.go or internal/publish/publish.go. The existing route requires an
exact-source signed isolated receipt, pinned plan, clean source, separate trusted
publisher checkout and permitted destination/credentials. No adapter is needed.
Earlier adapter-gap conclusions are superseded, not publication policy.

Execution preflight: zeoci is running, no Docker containers listed, pinned worker
576052efdfe4d6d1effa1f113892eebfdcbf2de558a610012d7c406c73b93ab6 and image
sha256:93d0d69b1ca8d0aaca00014f76c4b721b503b50e17ca674bfaa5ce27fadcdd64 verified.
Its /home/rodbot.guest and /tmp filesystem has only 1592 KiB available (100% used).
/var/lib/docker has 29147752 KiB available but is a separate filesystem.
The controller stages under $HOME/zeo-ci-jobs; its retained jobs occupy 13295336 KiB.
Those are other commissions' retained jobs, not authorized disposable cache.
No deletion, relocation, resizing or job dispatch was performed.

Prepared exact-source-gate-plan.prepared.json derives from the existing complete
Go-only controller plan, changes only job identity/source/commands for the authorized
gate, and retains worker/image/executor pins. It is not installed and no receipt
is claimed. Existing controller store is
/Users/rodbot/.local/share/zeo/go-only-migration-20260911;
existing proven controller/publisher executable is
/Users/rodbot/.local/share/zeo/runtime-principal-boot-20260910-v2/publisher-binary-b9dc578-v1/zeo.
Its digest was reverified as 8d6290cf2067483b32c612073f2a881ce058411c593bc1d95ef06cb4a5c095d0.
Signing-key existence/mode were inspected by stat only; no key content was read.

Next prerequisite is restored staging capacity in this supported isolated venue,
through owner-reconciled historical-job retirement, not a new publication admission.
Do not automatically delete jobs or reinterpret their process status as permission.
After capacity passes, install the prepared plan through ci local install, prepare
exact c2cfbfd129a3d59ff8ac8b015b14d1f19ea507fd with base
df65a6c714497e45f1b7b7ed8f25824173de0caa, run once through ci local run, and verify
the controller's exact receipt before the already prepared publication operation.
Full gate has not run; qualification result remains NOT_EXECUTED_STORAGE_PREFLIGHT.
