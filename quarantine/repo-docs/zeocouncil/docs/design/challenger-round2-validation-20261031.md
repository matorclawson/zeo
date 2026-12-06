# Round-two validation and release boundary

> Historical round-two record. The Python/Sovereign execution path and its qualification notes are superseded by [the native Go worker](go-review-worker-20261031.md). Current source has no Sovereign dependency.

This return is **not installation-qualified**. No live policy was enabled and no message, approval or provider
review was sent. All source changes are on one series above `8762bc81442c15bc4dda7d76908fa5f9f04f84ac`.
The bundle manifest identifies the exact final head and tree; accompanying logs record the commands and exits.

| Check | Result | Limit |
|---|---|---|
| Whole-module `go test -run '^$' ./...` | PASS | Compiles all tests, executes none; not a regression-suite pass. |
| `go vet ./...` | PASS | Static checks only. |
| Focused Go tests with race detector | PASS | Explicitly selected non-signing contract, probe, registry, fixture, scoring, commitment, spool, notifier and CLI tests. |
| Pure mutation checks in disposable copy | 23/23 killed by test assertions | Compile errors/panics do not count. This is the selected pure subset, not the complete repository mutation gate. |
| Full sandboxed `make verify` | BLOCKED before execution | Mandatory wrapper exits 127: `/usr/bin/dscl: No such file or directory`. |
| Signing tests and signing-dependent mutation checks | NOT_RUN | Repository explicitly forbids bypassing the sandbox wrapper, even for throwaway keys. |
| Real vendor catch rate / tokens saved | NOT_MEASURED | No production traffic or live vendor experiment in this return. |

The added signing tests cover successful attested commit/reveal, early reveal refusal, reported/tampered/expired
execution evidence even with matching commitments, quarantined heads, commitment replacement and duplicate batches.
They compile here but are not evidence that those integrated paths pass. The owner must run them, all existing
regressions and the complete mutation gate on the supported no-custody gate host at the final reconciled head.

The pure mutation runner copies source to a uniquely named directory and restores each edit in `finally`; the live
working tree is never mutated. An initial run had three compile-invalid substitutions; these were rewritten to
preserve expression references. A Git-metadata test initially relied on Git's own later rejection, so its assertion
now checks that Council refuses the input before invoking Git. Subsequent final pure mutation checks killed all 23.
These corrections are included; only the final results belong to this bundle's validation evidence.

Production prerequisites remain: meaningful owner probes; an authenticated Runtime executor transport; actual OS
worker/key/oracle separation; route typed review jobs and record receipts
without the long Council context; install the nonmerge registry in the running service before trials; qualify vendor
capacity and durable notification; capture actual usage. The implementation document explains commands and trust
boundaries. Do not interpret a returned ZIP or a clean patch application as permission to install.
