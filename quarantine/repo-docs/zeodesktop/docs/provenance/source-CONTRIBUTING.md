<!-- Documentation revision: 2026-09-11-GO-1 · Doctrine: CLAUDE.md Rev 18
     Last-reviewed: 2026-09-11 · Replaces package installation and host-test guidance
     with Go development and the isolated qualification boundary. -->

# Contributing to zero-employee

The runtime has one Go implementation. The native application remains Swift.
Keep changes scoped, preserve the governed command contracts, and make the
result independently reviewable.

## Before you start

- Open an issue for a new feature or behavior change so maintainers can review
  its scope before implementation.
- Small fixes can start with a PR. Explain the trigger and the resulting behavior.
- Report security issues through [SECURITY.md](SECURITY.md).
- Read the applicable repository instructions and current stream decisions.
  Candidate execution belongs in the approved isolated worker.

## Development setup

Use the toolchain pinned by `go.mod` and `go.sum`:

```bash
git clone https://github.com/zeroemployeeorg/zero-employee.git
cd zero-employee
make setup
```

Setup resolves locked modules and activates `.githooks/`. The tracked pre-commit
hook inspects staged bytes, checks whitespace, rejects retired source artifacts,
and checks Go formatting with the installed formatter. It never builds or runs
candidate code. The tracked pre-push hook refuses direct publication. A separate
trusted publisher verifies the signed isolated-worker receipt and publishes the
exact approved commit.

## Verification

Run this in an approved isolated worker against the committed source revision:

```bash
make verify
```

The complete gate includes:

- Project registry and path ownership validation.
- Go formatting, static analysis, and race-enabled tests across all packages.
- A release fragment for changed public behavior.
- Static inspection for tests that reach destructive host operations.
- The complete repository and nested-artifact retirement scan.

The retirement scan intentionally fails while historical implementation files
remain in the active tree. Archive verification and the final removal are part
of migration acceptance; a partial filename scan does not replace the gate.

For focused work, use these commands in the same isolated environment:

```bash
make lint
make typecheck
make test
go test -count=1 ./internal/corpus
```

`make format` only parses and formats source, so it can run on the development
host. Native app builds, tests, signed-window probes, service tests, and runtime
candidate execution require the approved venue. `make verify-app`,
`make verify-console`, `make verify-operator-window`, and
`make go-unit1-gate-macos` retain their distinct native requirements. The hosted
Operator workflow qualifies its exact image and SDK before compiling source.

## Style and regression tests

Use `gofmt`, explicit error handling, and concrete types for stable contracts.
Keep incident comments when they explain why a guard exists. Errors should
preserve refusal semantics and avoid including credentials or sensitive values.

Go tests live next to the implementation in `*_test.go`; shared data belongs in
`testdata/`. Use isolated temporary roots for filesystem, Git, and process tests.
Never let a test discover a production runtime root, keychain, relay, or daemon
through ambient defaults. A regression test should expose the previous failure,
including the relevant boundary or refusal, rather than mirror the implementation.
Swift tests remain under the native app's existing test targets.

## Commits and pull requests

Keep subjects concise and explain why the behavior changes. Stage and commit
explicit owned paths so another contributor's staged work cannot be included.
Preserve others' edits and the append-only governance record.

Before a PR is ready for review:

- The exact commit has passing isolated verification evidence.
- Meaningful behavior changes have regression coverage.
- Public CLI, schema, resource, protocol, or runtime changes carry a `.release/`
  fragment with `kind: patch`, `minor`, `breaking`, or `no-user-change`.
- Documentation describes the actual command behavior and its qualification limits.
- The diff contains no secrets or retired implementation code.

See [Releasing](docs/releasing.md) for artifact qualification, signing, receiving
checks, and the separate trusted publication boundary. Building an archive does
not complete release acceptance or authorize installation on an operator machine.

## Code of Conduct

This project follows the [Contributor Covenant](CODE_OF_CONDUCT.md).
