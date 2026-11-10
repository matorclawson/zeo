# Go Unit 1 substrate — decision log

Date: 2026-08-25
Scope: SOW-01 Unit 1 only

## Decisions

- **Toolchain:** Go 1.27.0 is pinned in `go.mod`; CI selects 1.27.x.
- **Coexistence:** Python 0.10.0 keeps the installed `zeo` entry point. Go
  builds to `bin/zeo`. Python wheel and sdist contents are explicitly checked
  so the root Go tree cannot enter either artifact accidentally.
- **IDs:** Unit 1 types organization, execution, receipt, coordinator lease,
  runtime, and turn IDs. The prefix syntax is stable; future prefix names are
  non-exhaustive and become typed only with their owning model.
- **Authority:** immutable files and ordered event files are authority.
  `state.json` and SQLite are rebuildable projections.
- **Events:** every organizational transition is one atomically installed,
  monotonically sequenced JSON file. Provider-volume streams and segmented
  JSONL recovery are deferred to Unit 6.
- **Receipts:** exclusive-create plus schema, execution-ID, and request-digest
  validation makes recovery idempotent. A valid existing receipt is terminal
  truth and is never rewritten.
- **Coordinator fence:** an advisory exclusive file lock is held for the
  process lifetime. Only the lock owner removes a stale Unix socket.
- **Unix API:** version 1 uses a four-byte big-endian length prefix, a 1 MiB
  maximum frame, deadlines, structured errors, owner-only filesystem
  permissions, and same-UID peer credentials on Linux and macOS.
- **Process recovery:** synthetic children carry a token in their argument
  vector and publish a matching identity file. PID alone is never sufficient.
  Unit 1 terminates only exact matches and quarantines all nonterminal work
  because provider resume does not arrive until Unit 6.
- **macOS service:** `install`, `start`, `stop`, and `status` are idempotent
  over `launchd`; status separates installed, loaded, and running.
- **Verification:** `make verify` is the Python+Go umbrella. Portable recovery
  runs race-enabled on Linux/macOS; real `launchd` bootstrap, kickstart,
  bootout, UDS, permissions, and fencing run in
  `make go-unit1-gate-macos`.

## Remaining risks carried to later units

- Unit 2 must prove the overlapping Python governance-corpus compatibility
  boundary against sanitized real corpora. It does not require behavioral
  equivalence with every Python CLI or workflow limitation. Unit 1 deliberately
  does not parse or mutate a corpus.
- Unit 6 must define segmented provider-event journals and provider-specific
  resume evidence before any child can be reattached after restart.
- Unit 7 must replace debug-only synthetic dispatch with outcome, authority,
  repository, capability, budget, approval, and fleet admission.
- macOS cannot honestly claim hard network isolation; later admission must
  refuse requirements it cannot prove.
- Signing, notarization, Homebrew, upgrades, backup/restore, and the complete
  `make acceptance-macos` gate remain Unit 11 work.
