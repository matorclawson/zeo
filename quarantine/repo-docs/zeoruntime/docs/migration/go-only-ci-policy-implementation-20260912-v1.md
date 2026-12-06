**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** HANDOVER

# H1 implementation checkpoint and qualification boundary

This checkpoint implements the Principal-approved signed-generation design
`go-only-ci-policy-generation-design-20260912-v1.md` (design commit `ca15e6f`)
against source `c1c1ec1f2475a6a005e6ff5376be429e3ef5705c`. The implementation
chain is `fdcb78c`, `e747bd3`, `878bece`, `abf5bcc`, `74dd7f2` on
`stream/go-only-ci-policy-20260912`. The parent owns integration, SOW33, isolated
execution, bootstrap disposition and final H1 acceptance. This report does not
assert a passing test result or a completed provider qualification.

## Implemented administrative effect

`internal/runtimecutover/ci_policy*.go` stores effective provider/check policy at
`.zeo/ci-policy.json`, inside the exact source commit. A signed policy certificate
binds a generation, preceding policy digest, transition base and proposed check
contracts to the admitted trust digest. A separate signed execution approval
binds the complete prepared plan, exact target commit/tree/policy blob and
canonical execution directory. The private key remains offline. `Prepare`
creates immutable Git objects and a local plan; it does not activate refs.

`Execute` verifies the exact policy-only tree change, accepted predecessor,
approval window, current protected ref and permanent outer checks on the target.
It writes an unreferenced annotated tag object containing the signed approval,
then uses one GraphQL `updateRefs` request containing both:

- Protected source branch: `beforeOid` is the exact approved base, `afterOid` is
  the exact approved target, `force:false`.
- Fixed approval tag: `beforeOid` is forty zeroes, `afterOid` is the validated
  annotated-tag object, `force:false`.

Both refs move atomically under the documented primitive. A branch race or tag
collision must reject the whole ref transaction. Creating an orphan immutable
Git object before that transaction conveys no accepted policy authority.
Uncertain responses preserve an activation intent and require reconciliation;
they do not cause blind transaction retries. Observed accepted state can complete
local bookkeeping without repeating the mutation.

Rollback appends another signed generation restoring the previous provider/check
semantics while preserving newer unrelated source. It does not rewind the source
branch. Accepted lineage requires the approval tag, exact introduction, accepted
predecessor, and introduction ancestry of both the selected source and protected
branch. A bounded history walk rejects reintroduction of an old policy blob after
a later transition, while permitting legitimate historical builds and older side
branches merged while retaining the new generation.

The old `zeo.ci-cutover/v1` REST plans remain held by
`ErrCIConditionalMutationUnsupported`. They are not converted, re-signed or
replayed as policy-generation plans. This compatibility disposition changes the
representation of effective administration; it does not make unconditional REST
ruleset/variable updates safe.

## One production admission boundary

Production authority loads only `/etc/zeo/ci-policy-admission.json`, or
`/Library/Application Support/ZEO/ci-policy-admission.json` on macOS. The registry
and its ancestry must be root-owned, nonsymlink and not group/world writable.
There is no environment or CLI override. Registry schema
`zeo.ci-policy-admission/v1` contains:

| Field | Admitted meaning |
| --- | --- |
| `trust` | Repository name and node ID, protected ref, genesis base, permanent outer contexts and publisher IDs. |
| `github.executable` | Absolute, root-owned, executable, SHA256-pinned `gh` file and safe ancestry. |
| `github.config_directory` | Canonical private credential directory; only `config.yml` and `hosts.yml` may be present. |
| `github.config`, `github.hosts` | Exact corresponding file paths and SHA256 pins; private files owned by root or the trusted publisher UID. |
| `caller_policy` | Optional root-owned SHA256-pinned permanent caller proof configuration. Gate consumers require their separately admitted pins to agree. |
| `coordinator_state_directory` | Optional existing canonical private directory for pending signed approvals. Root or trusted publisher ownership and safe ancestry are mandatory. No candidate-selected path. |

The Operator public anchor uses the established fixed system path. Every provider
request rechecks registry bytes, Operator key, caller pin, coordinator custody and
GitHub transport admission. Missing actual installation/pins refuses authority;
no example hash is an admitted value. The credential owner is a trusted publisher
process, isolated from candidate execution. Hash pins detect changes but do not
claim to resist a hostile process that already controls that same trusted UID.

The `gh` subprocess uses the admitted absolute executable, private configuration
as cwd/HOME/GH_CONFIG_DIR, explicit `--hostname github.com`, and a replacement
environment. Ambient tokens, hosts, proxies, PATH and debugging configuration do
not flow into it. Output is bounded. Allowed REST requests are scoped to the
admitted repository. Ref query and atomic update GraphQL documents and variables
are validated before execution. Ruleset/variable writes and arbitrary GraphQL
operations are refused. The same runner supplies the existing outer-check reader,
so that helper cannot independently resolve an ambient `gh`.

## CLI and caller seams

`zeo-cutover ci <command> --backend git-policy` selects the new backend explicitly.
`policy-sign`, `trust-digest` and `approve` accept reviewed `--trust-file` bytes for
offline review/signing. All live commands refuse that selector and load the fixed
installed admission. Live commands are `prepare`, `apply`, `rollback`, `status`,
`reconcile`, `resolve` and `preparation-requirements`.

Offline copied-plan approval uses `approve --plan <local-copy> --plan-sha256
<exact-digest> --directory <original-remote-directory>` with the existing private
key, authority reference, expiry and new output file. It signs the copied plan
without opening or creating the remote execution directory. Execution supplies
the signed approval path and exact SHA256, plus the same authority reference.
The schemas remain strict and versioned; old REST plans are rejected.

`LoadCIPolicyAdmission()` returns `Trust`, `OperatorKey`, `Runner`, `CallerPolicy`
and `CoordinatorStateDirectory`. The separate caller owner consumes the same
admission; there is no import from runtimecutover into delivery/caller packages.

`CIPolicyEngine.PreparationRequirements` validates a currently active approval
window, exact prepared target/tree, accepted predecessor, current base and absent
tag, then returns the union of prior/new inner proof contracts. This is a
preactivation proof surface: it does not require the tag to already exist and
never declares the policy accepted. A caller must bind its proof to the approved
`TargetOID`. `ValidateCIPolicyAcceptance` is the postactivation surface and always
requires the full approved lineage/tag. The pending-approval carrier and permanent
caller implementation belong to the separate caller stream.

## Source-written tests and remaining qualification

`ci_policy_test.go` contains model-provider acceptance controls for atomic branch
and tag conditions, preparation/activation separation, concurrent writers,
uncertain response reconciliation, rollback source preservation, proof union,
old-blob reintroduction, historical builds/side merges, orphan tags, failed outer
proofs, altered authority, policy-only trees, bounded JSON and unresolved intent.
The offline approval test verifies that a nonexistent remote directory remains
absent. The Git blob identity test compares the implementation to real Git in the
isolated execution venue. The provider fixture is a model, not a live GitHub CAS
qualification.

`ci_policy_admission_test.go` adds an actual inert subprocess boundary test. The
current Go test executable emits its arguments, environment and cwd, with a fixed
check response; it makes no network call and reads no credential. The test asserts
exact sanitized transport state, then exercises `CI.checksGreen` through the same
runner. Additional cases cover admission drift/missing guard, cross-repository
requests, unsafe endpoints, REST mutation refusal, GraphQL guards, file owner and
mode checks, symlink ancestry, private coordinator custody, and the required
Actions/pull request GET routes. CLI tests assert that all live commands refuse a
caller-selected trust path before attempting to read it.

Host checks performed: formatting, complete diff review, `git diff --check`, and
explicit-path commits. No host candidate execution, test, build, provider mutation,
package installation or policy activation occurred. Proposed parent-owned
credential-free isolated command:

```sh
go test -count=1 -race ./internal/runtimecutover ./cmd/zeo-cutover
```

Completion still requires passing isolated execution of the integrated engine and
permanent caller, review of exact source/publisher/native floor enforcement,
installation of real immutable admission and credentials in the trusted venue,
and actual scoped GitHub ref qualification. That provider qualification must
observe successful atomic branch-plus-tag activation, stale-branch refusal,
create-only tag collision refusal with unchanged branch, and readback/reconciliation
on scoped refs without changing required rulesets. Permanent caller bootstrap must
be separately admitted before any live source policy activation. None of those
future observations is inferred from these source tests.
