**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** HANDOVER

# Registered preparation commits produce local signed receipts

This implements the Principal's remaining exact-C producer assignment. Worktree
`stream/go-only-ci-policy-pending-20260912` starts at caller checkpoint `c0def08`,
imports caller custody checkpoint `e6e5a24` as `4e4d4d1`, and adds role separation
`a632b58` and immediate pre-effect expiry validation `1882a2d`. The latter closes
a test gap in prior proof-staging qualification; a passing earlier test suite did
not cover expiry crossing the final provider reads. Parent owns isolated testing,
caller integration, credentials, bootstrap and actual provider qualification.

## Credential boundaries

The fixed root-owned CI policy registry now has optional `observation_github` and
`proof_github` profiles alongside the existing explicit admin `github` profile.
Each role selects only its own pinned private configuration directory. Missing
role configuration refuses, and role directories cannot be shared. A hosted
observation/proof installation may omit administrative configuration entirely.

`LoadCIPolicyObservationAdmission` permits bounded repository observations only.
`LoadCIPolicyProofAdmission` additionally permits the exact create-only proof-ref
transaction. Neither can create Git objects, activate the protected branch/tag
pair, or fall back to administrative credentials. `LoadCIPolicyAdmission` remains
the explicit cutover administrator interface. No credentials were generated or
read during implementation. Actual token permissions and qualified executable
behavior remain bootstrap evidence, not inferred from different filenames.

## Registered source to frozen request

`DiscoverPendingPolicyCI` runs at the start of the existing local CI daemon poll.
It loads the fixed caller admission, requires its admitted live receipt root to
match the local store, and selects matching installed repository enrollment.
Per Principal disposition, exactly one matching FleetCIPolicy takes precedence;
DeliveryPolicy is fallback only when no matching fleet enrollment exists.
Multiple matches of the selected kind hold. This preserves the fleet's admitted
read-only fetch/checks-only publisher scope and configured resource bounds.

Delivery fallback requests contents-read or checks-write installation tokens for
the exact enrolled repository through the existing credential provider. It does
not use the broader merge-capable delivery client. Its conservative local caps
are 16 outstanding requests, 256 MiB per source, 1 GiB aggregate pending sources,
and a 60-second fetch timeout. Fleet enrollment uses its own existing bounds.

If artifact-backed pending custody is admitted, restore must succeed before any
pending source is processed. Restore failure is never converted into an empty
inventory. Each registered source is revalidated through PendingApproval and the
engine's PreparationRequirements. Every `zeo-receipt-v1` contract in the old/new
union must match the admitted local plan, its publisher/context, and the exact
currently installed Store.Plan digest. Missing or changed plans hold the entire
source before fetch/enqueue; no candidate plan is installed and no contract is
silently dropped.

Artifact-backed local replicas use only ReconcilePendingProof against an imported
attempt. They never initiate a second proof-ref mutation. Persistent local-only
custody may use StagePendingProof. Both require observed STAGED state for exact C
and current B. The registered proof branch is not accepted policy authority.

The producer freezes exact C and B via FreezeFleetSource into one bounded file.
It revalidates registered authority, complete union and installed plan digests
after acquisition. PrepareFrozen streams the bundle into one request per required
plan, generation `policy1`. Repeated polls deduplicate those exact plan/source/base
identities and do not refetch. Source size, aggregate pending bytes and outstanding
request counts are bounded. Temporary acquisition storage is cleaned on success
and failure.

## Execution to publisher

The existing runLocalCI loop executes/reconciles each policy1 request through the
real localci store and isolated worker path. It skips generic single-request
publication for that generation. At the end of the poll, PublishPendingPolicyCI
revalidates registered source policy and publishes every distinct local receipt
context through PublishPolicyReceipt, which verifies the full signed receipt
union against live admitted inventory. Missing proofs remain observable holds
and are retried on later polls rather than permanently holding the request.

The local App publishes the outer gate only when its identity matches the admitted
outer publisher. Runtime App outer checks use PublishPolicyGate after receipt
attestations. Actions-owned org outer checks remain with the admitted hosted
coordinator; the local App transports its signed receipt attestations and cannot
impersonate that Actions publisher. Hosted observers can therefore read the actual
signed local receipts without sharing the local filesystem.

## Qualification scope

Source-written tests cover complete old/new union selection, no effects for a
missing/unadmitted plan, wrong publisher, unobserved proof and resource bounds;
revalidation and cleanup when authority changes during acquisition; exact request
identity and repeat deduplication; artifact-backed read-only proof observation;
fleet/delivery precedence and same-kind ambiguity; every receipt context plus
outer publication dispatch; and a real local Git repository frozen into bundles
whose head, base and file contents are checked after cloning. The Git test runs
only in the parent's isolated test venue, never on the host during this task.

Additional tests cover separate credential role selection and allowed provider
operations, plus a deterministic clock advance on the last proof preflight read
that must produce zero mutation attempts. Formatting and diff checks are local
static evidence only. No passing result is claimed for the new producer until
the parent runs the integrated source in the approved isolated venue. Actual
credential issuance, hosted artifact barrier, source-triggered execution,
receipt readback and protected activation remain separate qualification evidence.
