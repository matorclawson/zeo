**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** FINDING

# Independent H1 signed policy engine review

Reviewed complete commits `fdcb78c6ee1c2b16efaf94b2c5b881223664e8ee` and
`e747bd3` in the isolated CI-policy worktree: all new engine, provider, policy,
CLI and test source, the main dispatch diff, and the consumed legacy
`CI.checksGreen` and production `ExecRunner` implementations. Tests are authored,
not observed passing. No candidate, key, build, test or authenticated provider
operation was executed. Public API documentation was read independently.

**Verdict: HOLD production admission for two concrete boundary corrections.**
Principal confirmed both belong to this implementation and the owner is fixing
them. The atomic activation, generation lineage and forward rollback design
otherwise have no additional blocking source finding from this descent. A later
revision must review the actual corrected source and qualification evidence.

## H1-R1: live trust is caller-selected and fixed floors are not enforced

`cmd/zeo-cutover/ci_policy.go` accepts and requires `--trust-file` for every
subcommand, then constructs the live engine from that file.
`ci_policy_execution.go:20` reads it with `ReadRegular` and structural validation;
it is not compared with a fixed root-owned administrative registry or admitted
digest. `ValidateCIPolicyTrust` at `ci_policy.go:134` permits any nonempty outer
check set with positive publisher IDs. `ValidateCIPolicyBody` validates the
chosen trust digest and generic evidence syntax, without an independent fixed
publisher/native floor.

The signature binds the chosen trust, which prevents silent edits to an existing
certificate. It does not make the required floor immutable. Concrete countercase:
construct a reduced trust without the native check, sign a policy using that
trust digest with the established fixture authority, then select that trust for
execution. The current validators accept that contract. The existing test removes
a trust entry without re-signing its policy, so it proves digest binding rather
than refusal of an independently forbidden reduced contract.

Required closure: live prepare/execute/status/reconcile/resolve and preparation
requirements use the fixed independently provisioned trust admission, including
noncandidate publisher/native floors; candidate paths and environment cannot
select replacements. Offline signing may consume an explicitly reviewed and
pinned trust input, but it cannot enroll that input as live authority. Keep the
existing fixed system public-key anchor. Test re-signed reduced/mis-published
contracts as well as unsigned mutations and absent/unsafe registry refusal.

## H1-R2: production provider identity is inherited from the caller

`ci_policy_provider.go:41` constructs bare `gh api` commands without a fixed
hostname. The CLI supplies `ExecRunner`, whose `exec.CommandContext` lookup uses
the ambient executable search path; setting the child's PATH afterward does not
pin that executable. Its inherited environment also retains GitHub host/config/
credential selectors. Therefore the exact reviewed engine can execute a different
program or address a different provider/configuration from the admitted one.
The signed repository node ID is not a substitute for the provider transport
identity that reports it.

Required closure: a production provider adapter with the admitted absolute
executable/hash and custody, fixed github.com endpoint, explicit credential-config
boundary and sanitized environment. Injected runners remain test seams, not live
caller options. Carry this adapter through **both** new engine requests and the
legacy `CI{Runner: e.Runner}.checksGreen` calls at execution lines 371-417.
Exercise actual inert process dispatch with ambient PATH/GH_HOST/config canaries;
the current map-based provider fixture does not test this production boundary.

## Positive source findings and precise limits

The policy decoder bounds size, UTF-8 and nesting, then rejects duplicate,
unknown and trailing JSON. Committed policy and local plan/approval consumers
require canonical bytes. An established-key certificate signs the policy body
and trust digest; the separate approval signs the exact target plan, including
before/target/tree/blob OIDs. Preparation and activation check validity windows,
while accepted historical generations retain durable signature validity.

`Prepare` first validates the certificate and current branch/tag preimage, then
creates unreferenced blob/tree/commit objects. These are remote preparation
effects, not activation. The candidate has exactly one parent equal to beforeOID;
the recursive tree comparison preserves unrelated entries and permits only the
policy file and its immediate `.zeo` tree identity to differ. The policy blob's
Git SHA1 object identity is recomputed from exact bytes. Provider-reported commit
and tree metadata still require the corrected trusted transport; the fake fixture
does not independently prove a remote Git provider's behavior.

Accepted resolution requires the annotated approval tag, signed exact target,
policy/blob agreement, target/tree/parent verification, ancestry to the requested
source and protected branch, and predecessor generation/digest chain. Missing
policy/tag refuses without old-variable fallback. The e747bd3 inheritance walk
also examines intervening policy blobs: restoring an older blob after a newer
introduction/removal refuses, while merging an older side branch and retaining
the current policy is permitted. Traversal bounds refuse rather than guessing.

Activation sends one `updateRefs` mutation with two updates: branch beforeOID to
the approved target and approval-tag zero beforeOID to the verified annotated tag
object; both use force=false. This matches GitHub's documented atomic primitive,
including zero-before create-only behavior. This documentation supports the
chosen operation, not an observed live qualification.
[GitHub GraphQL Git reference](https://docs.github.com/en/graphql/reference/git#updaterefs).

The engine checks exact-target outer proofs, reads back the prepared tag, refreshes
local plan/approval and proofs, then durably saves activation intent before the
mutation. A lost or malformed response is not success. An unresolved intent is
never automatically resubmitted. Reconciliation makes provider observations only;
accepted replay can save completion without a second update. Locally, loadPlan
still invokes privateDirectory, which may create a missing local directory before
refusing a missing plan; provider-read-only is the supported reconciliation claim.

Rollback is a new signed generation from the current beforeOID, restores prior
accepted provider/check semantics, and preserves intervening unrelated source.
It uses the same proof and atomic ref path. Previous/new inner requirements are
returned as a union for the permanent outer verifier; this engine alone does not
execute those inner proofs. Correct permanent caller integration is a separate
required wiring check. The old REST backend remains explicit and its unsupported
conditional mutations remain held; the new CLI never silently converts its plans.

## Authored coverage and next proof

Current source tests cover activation versus preparation, exact target/tag
binding, concurrent branch/tag conflicts, lost response and nonresubmission,
forward rollback preserving README changes, old-policy reintroduction, historical
expiry, altered approval, outer self-dependency, failed proof without activation,
merge inheritance, orphan tags, unrelated target changes and bounded malformed
JSON. One test compares blob hashes with real Git in the isolated venue. Their
provider is an injected in-memory model; only the CLI legacy-refusal route is
currently exercised through actual command dispatch.

After the boundary fixes: review the frozen production registry/adapter, run the
new canary/CLI controls and existing package suite in isolation, then separately
qualify actual scoped refs and concurrent branch/tag precondition failures through
the real admitted provider. Permanent outer workflow/receipt callers, source-C
proof transport and branch/tag publication custody must be qualified before
claiming H1 operational completion. No live activation authority follows merely
from this review or a passing injected provider test.
