**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** HANDOVER — isolated qualification pending

# Installed seat-poll version parity

This closes the remaining startup-banner behavior from original Python commit
`f61fe7b5ba4fceaeb0964e90616ff1d7ebbc4489`. Root CLI supplies its installed
productVersion through tooling.CLIOptions. Before the first poll, the actual
seat-poll command writes that version, seat, handle, repositories and once/interval
mode to stderr. An unspecified version is visibly unknown. This is a version
label, not source verification or execution authority.

The test exercises the real CLI through a writer that captures the banner and
returns an intentional error before provider access. It verifies once, interval,
unknown-version and invalid-argument behavior without performing a network query.
Existing PollOnce cursor/output tests remain unchanged. The host ran no build or
test; gofmt and diff checks only. Parent owns isolated test/gate qualification.
