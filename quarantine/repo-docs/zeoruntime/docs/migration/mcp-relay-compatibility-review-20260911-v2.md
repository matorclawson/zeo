**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** FINDING

# G07 managed-root compatibility addendum

This addendum narrows F8 in [v1](mcp-relay-compatibility-review-20260911-v1.md).
The ten-tool inventory and remaining findings stand. A corpus marker cannot be
imposed on every explicit Go relay root: a retained managed-runtime caller has a
different, grounded contract. No runtime was activated or executed for this review.

## Positive caller trace

At Go `6aa34c0452a2b362ab6d4b4c1f10b68e8c10b17c`:

1. `internal/terminalactivation/project_relay.go:62` computes the assigned
   `ProjectStore.RelayRoot` beneath that project's private runtime directory.
2. `cmd/zeo/terminal_tool.go:177` resolves the console's actual project assignment,
   validates its private relay directory and injects `ZEO_RELAY_ROOT` and
   `ZEO_INSTANCE_ID` into the managed console environment. It does not create a
   governance marker in that runtime directory.
3. `internal/service/project_relay.go:91` opens the shared canonical relay Store
   with `Corpus: c.RuntimeRoot, ManagedRoot: projectRoot`. Its records live directly
   under the managed root, without an `executions/relay` suffix.
4. `internal/service/terminal_live_replacement_test.go:605` invokes the actual
   candidate CLI with `relay resolve --root <captured managed root> --instance ...`
   and the same captured `ZEO_RELAY_ROOT`. It compares the CLI output to the actual
   Go projection and forbids creating a nested fallback ledger.

By contrast, the bridge subprocess's `--relay-root` is explicitly documented as a
governance/SOW corpus in `cmd/zeo/bridge_watcher.go:402`; the optional managed ledger
is a separate argument. `bridge_relay_messages.go:26` forwards the corpus selector
and separately filters/sets the managed environment. Existing bridge test corpora
already contain markers (`bridge_relay_messages_test.go:38`).

## Principal decision

On 2026-09-11 the Principal authorized this exact reconciliation: an explicitly
supplied canonical `--root` may be marker-free only when it equals the already
validated existing, private, owned managed root. The managed root retains the
existing Store validation; the exception is not permission to choose an arbitrary
existing directory. Validate before effects and preserve the managed layout.

Normal corpus selection remains explicit nearest corpus, then cwd, then the
direct-marker `ZEO_SOWS_ROOT` fallback. A different invalid explicit root refuses
even if an ambient managed root, cwd corpus or environment corpus is valid.
An invalid, noncanonical or nonprivate managed root cannot earn the exception.
The direct Store API's existing explicit-root contract remains unchanged.

The Principal will record this reconciliation in SOW-21 before activation. This
document records the bounded implementation decision and source evidence; it does
not grant service activation, native execution, acceptance or mutation authority.

## Verification to obtain in the isolated venue

The focused relay tests must exercise the same CLI arguments and managed environment
as the existing terminal integration, verify the actual ledger record and absence
of a nested fallback, and prove wrong-root refusals leave all fixture bytes and
directories unchanged. Preserve tests for ordinary corpus precedence and nullable
reply persistence. The existing actual terminal integration remains the venue for
live project/provider evidence; a package test does not establish native custody.
