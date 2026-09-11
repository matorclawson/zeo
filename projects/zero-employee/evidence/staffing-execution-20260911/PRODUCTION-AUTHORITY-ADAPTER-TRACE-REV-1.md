**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** FINDING
**Author:** team_native, bounded read-only production-authority trace for zeoapp Principal and Master.
**Inspected source:** zero-employee@b9326795441113d31c32bbbdd19b8b4bfb96ffed, worktree `/Users/rodbot/.local/share/zeo/staffing-execution-20260911/workspaces/master-zeoapp-provenance-fix-20260911`, branch `master/zeoapp-provenance-fix-20260911`.
**Scope:** Direct interface definitions, implementation references, constructors and reachable operator approval writers. Source inspection only; no deployment census, runtime test or fleetwide absence proof.
**Implementation status:** No authority adapter, writer wiring, lock integration or activation implemented by this trace. This finding grants no new authority or code-owner responsibility.

# Reachable authority wiring

At source `b9326795441113d31c32bbbdd19b8b4bfb96ffed`, the reachable wiring is:

| Dependency | Concrete implementation/writer | Existing lock |
|---|---|---|
| `MandateLoader` | Only `fakeMandateLoader.LoadMandate`, `internal/authorization/authorization_test.go:150`; in-memory fixture map. No production writer or adapter found. | None in fixture |
| `ReceiptResolver` | Only `fakeReceiptResolver.ResolveScope`, `internal/authorization/authorization_test.go:141`; fixture map. No production adapter found. | None in fixture |
| Operator device/settings state | `operator.Store.Configure:247`, `Enroll:278`, `Revoke:611`, in `internal/operator/store.go`; writes `<runtime>/operator/state.json`. CLI callers: `cmd/zeo/operator.go:102,115,123`. | `transaction:146`, cross-process flock on `<runtime>/operator/lock` |
| Operator operation ledger | `operator.Store.Handle`, `internal/operator/store.go:340`; records `<device>/<operation>` in the same state file. Wired through `internal/service/operator.go:38`. | Same operator flock |
| Actual document approval | `internal/service/operator.go:145` → `meetings.AuthorizeDocumentChangeReview`, `internal/meetings/document_change_store.go:149`; writes `<runtime>/meetings/document-change-authorizations/<id>.json`. | Meetings store's in-process mutex; no common admission gate |

No non-test import of `internal/authorization`, production `AuthorityDeps` constructor, or concrete mandate/receipt adapter was found in the inspected Go sources. This is source-wiring evidence, not a deployment census.

The bounded search followed `MandateLoader`, `ReceiptResolver`, `AuthorityDeps`, `LoadMandate`, `ResolveScope`, `ResolveAuthority`, and imports of `internal/authorization` through Go source definitions and call sites. Testdata was excluded from the implementation census. The only concrete mandate/receipt implementations found were the fake maps named above; their successful authorization fixtures do not establish production issuance or consumption.

`ResolveOperatorEvent`, `internal/authorization/resolve.go:95`, reads the real operator snapshot, checks device liveness, then **unconditionally returns `ErrUnavailableAuthority`**. The document-approval writer therefore exists independently; it does not make this trust root operational. Its approval binds the actual proposal digest and effect identity through `internal/meetings/document_change.go:197`.

The corresponding interfaces are `ReceiptResolver` at `internal/authorization/resolve.go:236` and `MandateLoader` at line 421; `AuthorityDeps` is declared at line 363. The standing-mandate path calls those interfaces at lines 458 and 465. There is no production loader/writer path to enumerate behind those interfaces in the inspected tree. A new adapter cannot infer effect authority from a reachable mandate document, a receipt identifier or an enrolled device.

# Required gate participation before consuming these roots

- Operator configuration, enrollment/revision, revocation and approval-producing operation paths.
- The actual document-approval writer and proposal-supersession writer, `ProposeDocumentChange`, `internal/meetings/document_change_store.go:59`.
- Existing organization binding changes underlying those approvals: `Bind`, `internal/organization/organization.go:120`, and `Cutover:204`, currently protected by `.binding.lock` at `internal/organization/organization.go:436`.

`internal/meetings/document_change_store.go:164` checks the current organization operator binding before authorizing a document change. The operator submission path independently rechecks it in `internal/service/operator.go:179`. Those live paths are distinct from the unused mandate/receipt adapters. Merely wiring or locking helpers in `internal/authorization` would not protect these existing approval writers.

# Nested operator-lock hazard

`Handle` invokes its backend while holding the operator flock (`internal/operator/store.go:445`). A future staffing backend calling `ResolveAuthority` → `Operator.Snapshot` would reacquire that lock. Gate-first ordering alone does not fix this; the active transaction's validated view needs a reviewed reuse seam.

The source chain is concrete: `internal/operator/store.go:146` acquires the operator transaction flock and retains it through its callback; `Handle` enters that transaction at line 346, then calls its backend at line 449. `Snapshot` at line 330 enters the same transaction helper. `ResolveOperatorEvent` calls `Snapshot` at `internal/authorization/resolve.go:100`. A raw `AuthorityDeps.Operator` injection into that nested backend must not be presented as sufficient wiring without resolving this lock re-entry and preserving current authority checks.

# Limits and disposition

No implementation, owner reassignment, host tests or builds were performed. No original source or live state was modified. This separately authorized new evidence file is the sole filing mutation; Root owns commitment and routing before writer implementation.
