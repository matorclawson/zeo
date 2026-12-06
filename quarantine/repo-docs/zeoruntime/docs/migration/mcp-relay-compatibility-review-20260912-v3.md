**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** FINDING

# Relay full-gate failure correction

This extends [v2](mcp-relay-compatibility-review-20260911-v2.md) after the actual
isolated gate at request
`0de87c8f6cedf87b0c0e100f917b25ea0939fd607abd7a258138a423df99b6aa` failed two relay
tests. The full captured log is under the Principal's migration root at
`local-ci/requests/<request-id>/output.log`. Verification lines 111-116 report both
failures; the final verification and make results are nonzero. No success of other
packages makes this gate pass.

## Diagnosis and falsification

1. **Hypothesis: wrapped absence is incorrectly treated as a fatal discovery error.**
   The log reports `TestRelayCorpusDiscoveryPrecedenceAndAliases` failing its valid
   environment fallback with `corpus unavailable ... file does not exist`.
   `nearestCorpus` wraps `os.ErrNotExist` with `fmt.Errorf` and `%w`, but
   `discoverCorpus` classifies it using `os.IsNotExist`. The installed Go standard
   library source at `src/os/error.go` explicitly limits that helper to historical
   os wrappers; its `underlyingError` does not unwrap arbitrary errors. It therefore
   returns before consulting `ZEO_SOWS_ROOT`. The correction uses `errors.Is` for
   absence classification. Falsifier: the existing isolated valid-env and home-env
   cases still fail after this change. Blind spot: no corrected candidate has been
   executed by this author; the existing tests remain the behavioral verdict.
2. **Hypothesis: the lock test's ordinary CLI fixture does not supply its corpus
   precondition.** The log reports the child returning the corpus error before the
   held canonical lock. `projectionFixture` creates a marker-free direct
   `Store{Corpus: temp}` and its ledger under `executions/relay`. The helper passes
   that temp path to ordinary CLI `--root` with `IgnoreEnvironment: true` and no
   managed root. The original fixture is not a managed-runtime caller. Falsifier:
   after adding a real corpus marker only to this CLI case, the child still returns
   before lock release or stale projection overwrites its metadata. Blind spot: the
   original helper's lock timing is tested in a subprocess and needs isolated rerun.

The Principal explicitly accepted this distinction on 2026-09-12. This correction
does not loosen ordinary invalid-root refusal or expand the SOW-21 exception.

## Changes and preserved checks

The ordinary cross-process test now supplies its actual corpus marker and retains
every lock, mutation, stale-observation rejection and fresh-observation metadata
assertion. Its shared helper is also used by a new managed-root case: that case
reuses the exact existing private ledger as `ManagedRoot`, supplies the identical
explicit CLI root, and introduces no corpus marker. It checks that neither marker
directories nor a nested fallback ledger appeared. Both cases exercise the actual
CLI parser in a separate test process while the parent holds the canonical lock.

Direct Store fixtures remain marker-free. They still exercise the same direct Store
contract. The original source tests and production projection implementation were
imported unchanged from already integrated commits `9bfb5ec` and `7a65873` into this
contributor's worktree before preparing the corrective diff; those imports are local
dependencies, not new changes for the Principal to integrate again.

Validation here is source inspection, gofmt and diff checks only. The Principal
must rerun the failed discovery test, both ordinary and managed cross-process cases,
the existing invalid-root/no-effects controls and the appropriate isolated gate.
No host candidate execution, activation, native custody or completed migration is
asserted by this correction.
