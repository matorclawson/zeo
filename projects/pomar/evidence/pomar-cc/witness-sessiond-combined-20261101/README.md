# Witness-channel + sessiond fixture combined candidate — 2026-11-01

PR: https://github.com/zeroemployeeorg/pomar/pull/169
Branch: `matorclawson/pomar:pomar-cc/witness-and-sessiond-combined-20261101`
Base: `zeroemployeeorg/pomar` main at `a692be6d074e8621aadde2db485edd2cb376bf16`

Merges two independently-reviewed series, plus one further fix found via native CI feedback on the open PR:
- `pomar-cc/track3-term-zero-timeout-witness` (4 fixes to `tools/track3-preflight.sh`'s `bounded_run` timeout-witness mechanism, per pomar's four-round review)
- `pomar-cc/sessiond-flaky-fixture-repair` (3 fixture fixes in `internal/sessiond`, found while gating the above)
- `internal/seatterm/host_test.go`'s `TestASessionOutlivesItsClients`, fixed in a further three rounds of review after native CI caught a real timing-margin failure on the open PR's exact head

Full change-set as of the final head (`8aeead1`): exactly 6 files —
`internal/seatterm/host_test.go`, `internal/sessiond/opjournal_test.go`,
`internal/sessiond/p2_ready_giveback_test.go`, `internal/sessiond/presence_test.go`,
`tools/track3-preflight.sh`, `tools/track3_preflight_test.go`.

## Full gate results

**`fullgate-GREEN.log`** — initial combined head (`6a78f04`), full repo-wide `make verify`, exit 0, zero FAIL, sha256 `e0916c1e1f36e9c40ac97a4f9f68852d6dfcce8ea5dc90fcc3a5838120b66fff`, 45075 bytes. The first fully clean full-gate run across this cycle's four witness-channel review rounds.

**`fullgate-8aeead1-GREEN.log`** — final head (`8aeead1`), after native CI caught the `TestASessionOutlivesItsClients` timing-margin issue and three rounds of review refined its fix. This is the exact pre-push hook's own gate run that gated the push to this head (extracted from the push transcript, not a separate standalone run): exit 0, zero FAIL, terminal line `=== make verify GREEN ===`, sha256 `bfbf81710b80ab88f703537b92128f0e74778ac00c7241bae8ae6061f2e20f9f`, 44435 bytes.

Every failure encountered across both rounds was independently traced to either a real bug (fixed, each with its own mutant-verified or otherwise-reasoned regression test) or pre-existing host-contention flakiness confirmed via clean-canonical-main reproduction and diff-scope exclusion.
