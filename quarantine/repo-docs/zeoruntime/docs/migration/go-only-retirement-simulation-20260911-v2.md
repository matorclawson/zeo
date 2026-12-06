**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** FINDING

# Retirement simulation caller correction

Continues [the simulation handoff](go-only-retirement-simulation-20260911-v1.md).
Parent reported that isolated request
`9c2b3d8286f66c981f1042674d17d4e2053163558d6440d9ffe7060dcaf7dafa`
at simulation commit `f213e4f792717166e0f2f7e5e6213f77e7164642` failed the
no-Python gate on an embedded package-upgrade shell command in
`docs/codex-swap.md`. The previous suffix scan did not establish content-gate
success; this is a retained caller missed by the cleanup proposal.

The correction changes only documentation. It replaces the package upgrade with
selection of a qualified Go bundle, `command -v zeo`, `zeo --version --json`
and `zeo --help`. The inspected implementation in `cmd/zeo/migrated.go:47`
emits `language: go` and the source identity object. The guide names the actual
source SHA/available/modified checks and links current installation/operations
instructions. It separates its original August 24 walkthrough from this
source-reviewed revision; no new live Codex qualification is claimed.

No scanner exception, active integration deletion, host candidate execution or
push occurred. Parent must rerun the content gate and complete simulation
qualification against the new exact commit in the approved isolated venue.

Additional retained references found in the bounded source search:

- `docs/continuous-capacity-operations.md:13` describes the former split. Its
  opening notice explicitly makes the original descriptions historical and
  routes to a correction document; preserve that dated record.
- `docs/operator-seat-restoration-v1.md:194`, v2 lines 5/194 and v3 lines 17/237
  describe retaining the earlier doctrine executable. They are historical
  restoration records, not current Go installation instructions. Current reader
  navigation should use operations v7; do not re-label their original proof.
- `docs/operator-console-window-proof-20260908-v2.md:13` contains an inline
  historical reproduction command naming the retired harness. The current
  operations guide points to the Go/Swift gate; earlier screenshot evidence
  must retain its actual provenance.
- Two retained bridge-uninstall harness scripts mention the interpreter only
  in comments prohibiting host execution. No executable interpreter caller was
  found in the remaining shell/YAML/plist/TOML search. This lexical inspection
  is not a replacement for the Go content/archive gate.

Historical rulings, decision docs, release evidence, oracle JSON and scanner
test inputs retain their legitimate original terminology. The new correction
does not expand the 262-path simulation deletion set or claim archive custody.
