> 2026-09-19: Historical design/evidence below. Its runtime Actions gate and automatic hosted-trigger instructions are superseded by [the Woodpecker CI policy](../ci-gate.md). Historical results and unrelated repository policies are unchanged.

**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** FINDING

# H1 — signed CI policy generations with provider CAS

Commissioned implementation design against runtime integration
`c1c1ec1f2475a6a005e6ff5376be429e3ef5705c`. This proposes a concrete replacement
for the held administrative operation. It does not close H1, authorize a remote
write, weaken the existing approval, or claim that Git fencing makes REST writes
conditional. Principal requested this design before implementation/execution.

The recommended architecture stores effective provider and required-check policy
as one signed, immutable document in the protected source branch. Administrative
apply and rollback append a policy-only source commit using GitHub's documented
`updateRefs` compare-and-swap. Existing required check contexts and publisher
bindings remain permanent outer gates; their qualified callers enforce the
selected policy on the exact source commit. Rollback appends a new generation
restoring prior settings, without rewinding unrelated source changes.

This preserves the administrative effects of selecting the CI execution provider
and the checks/publishers whose successful results are required. It changes the
location and visible representation of those settings. Exact mutation of the
old GitHub ruleset/Actions-variable fields remains impossible under the current
strict contract with the reviewed provider interfaces. Principal must explicitly
approve that compatibility disposition; a new name alone cannot cancel H1.

## Provider boundary and counterexample

Current `internal/runtimecutover/ci.go` computes the complete replacement ruleset,
captures the provider variable, verifies publisher checks, and applies ruleset
before variable; rollback restores the variable before the ruleset.
`ci_authority.go` binds exact canonical plan bytes, directory, repository/ruleset,
proof source, reference, action and expiry to the established Operator key.
Production writes correctly remain refused by
`ErrCIConditionalMutationUnsupported`.

The current comparison requirement is over the complete pair of ruleset and
provider variable. A client cannot implement that comparison at the provider's
effect boundary using two ordinary REST reads and an unconditional write:

1. Client observes approved pair R0/V0, then completes every local check.
2. An administrator changes R0 to R1 after the client's final read.
3. Client writes the previously computed R2. The provider accepts it because the
   request expresses no enforceable R0 precondition. R1 is overwritten.

Another read, local lock, distributed lease, ETag obtained by GET, history
version, webhook or after-write repair cannot remove this schedule. Even a CAS
on only R would not establish a comparison over the R/V pair. GraphQL serial
execution of unrelated mutations would not itself supply rollback or atomic
preconditions. A credential proxy only solves this if the provider actually
fences every other writer; a cooperation agreement is not such a fence.

Primary sources checked on 2026-09-12:

| Provider surface | Documented guarantee and design consequence |
| --- | --- |
| [REST conditional-request guidance](https://docs.github.com/en/rest/using-the-rest-api/best-practices-for-using-the-rest-api#use-conditional-requests) | Unsafe-method conditionals require an endpoint-specific documented exception. Do not infer them from GET validators. |
| [Ruleset update](https://docs.github.com/en/rest/repos/rules#update-a-repository-ruleset) and [variable update/delete](https://docs.github.com/en/rest/actions/variables#update-a-repository-variable) | No expected-version/preimage parameter or conditional-write exception is documented for these operations. This bounds what can be qualified, rather than proving every undocumented implementation detail. |
| [GraphQL ruleset input](https://docs.github.com/en/graphql/reference/repos#updaterepositoryrulesetinput) | Replacement fields and ruleset identity are present, but no expected version. `clientMutationId` is not a compare-and-swap token. |
| [GraphQL Git updateRefs](https://docs.github.com/en/graphql/reference/git#updaterefs) | Explicit `RefUpdate.beforeOid` condition and atomic updates of the supplied ref set. Use this plural mutation with a nonempty expected OID; ordinary `updateRef` is a different interface. |
| [Strict required rules](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-rulesets/available-rules-for-rulesets#require-status-checks-to-pass-before-merging) and [status troubleshooting](https://docs.github.com/en/pull-requests/how-tos/merge-and-close-pull-requests/troubleshooting-required-status-checks) | Required checks can bind a publisher, strict mode requires an up-to-date topic branch, and older commit results cannot satisfy checks on the new source SHA. The trusted gate must explicitly require success, even where the provider accepts skipped/neutral results. |

No policy mutation or authentication experiment was used to establish these
facts. Documentation supports the chosen primitive; actual scoped provider
qualification below remains required.

## Authority and immutable data

Proposed active policy path: `.zeo/ci-policy.json`. Its fixed path and admitted
genesis are trusted consumer configuration, not candidate-selected lookup paths.
The signed payload includes schema, immutable repository node ID and recorded
owner/name, protected ref, generation, previous-policy SHA256, transition base
commit OID, explicit action, authority reference, nonce, validity window,
provider mode, and nonempty unique check contracts. Each check pins context,
publisher App ID and qualified plan/receipt contract where that provider uses
ZEO receipts. The outer required contexts and mandatory platform floors are
trusted constraints, not removable entries in a candidate policy.

Use a distinct `zeo.ci-policy/v1` canonical signing envelope with Go's existing
Ed25519/SHA256/JSON implementation. Verify with the established public anchor
from trusted controller/workflow admission; no key from the candidate tree,
policy, network URL or environment override is accepted. Unknown fields,
duplicate JSON keys, invalid types, overlarge inputs, duplicate contexts,
unknown providers and cyclic check dependencies refuse.

Avoid a self-referential commit signature: the policy certificate binds its
payload, transition base OID and exact before/after semantic-policy hashes, not the future
commit containing itself. After constructing that policy-only commit, a separate
Operator execution approval binds the resulting target OID, tree digest,
before OID, exact prepared artifact bytes/directory, repository/ref, action and
expiry. The trusted executor checks that the tree differs from its exact parent
only at the policy path. Semantic-policy hashes cover the unsigned settings body,
not a certificate containing its own hash. This retains the current exact-plan
authority boundary.

The outer gate also needs the exact-target approval, not just the embedded
certificate. Publish it as a signed annotated-tag object under a fixed
`refs/tags/zeo-ci-policy-approvals/<nonce>` namespace, created with before-OID zero
and never overwritten. The tag carries the execution approval and identifies C;
the embedded policy nonce selects only this trusted fixed namespace. Validate
the Operator signature, exact target/tree/base, payload hash and repository/ref
bindings, ignoring GitHub's separate commit-signing badge as an authority source.
The gate proves the policy-introducing commit is C with sole parent B and the
permitted tree delta; copying its policy onto a different transition commit
does not satisfy that approval. Ordinary descendants may inherit that admitted
generation. This breaks the signature/hash cycle without accepting a new key or
candidate-selected URL. A missing or replaced approval ref causes refusal;
signed object verification prevents a different target being substituted.

Historical accepted policy certificates do not become invalid merely because
their activation window expires: activation checks the window; later builds
verify the accepted policy lineage and signature. A new application/replay still
requires a fresh valid execution approval. Genesis is explicitly pinned. The
consumer must trace the policy's introduction and its signed parent relationship,
not trust the largest generation number or a policy file copied onto a branch.
Ordinary code commits inherit the admitted policy unchanged.

## Actual apply, rollback and recovery

1. `ci prepare --backend git-policy` resolves the allowed repository/ref and exact
   current source OID B, reads the policy from B's Git blob, and validates its
   admitted lineage. Record all effective required platform floors and actual
   check publishers. Compute the desired policy generation G+1 and a policy-only
   commit C with sole parent B; no worktree configuration or source command runs.
   Immutable blob/tree/commit preparation may use the existing Git database API
   after approved transport admission. Those objects are not activation.
2. Offline approval signs the exact prepared generation/target/source/ref/action
   using the existing Operator key. Gate preparation separately obtains required
   exact-C verification, including any new selected provider/checks. Bootstrap
   and policy changes require the union of old/new mandatory proof contracts;
   changing policy cannot authorize its own otherwise-unqualified producer.
3. A trusted publisher validates approval, artifact/source identity and the
   required signed isolated receipts. It observes unchanged policy/protection
   compatibility and current check results. It issues one `updateRefs` mutation
   for the allowed protected source ref with `beforeOid=B`, `afterOid=C`,
   `force=false`. It never sends a ruleset or Actions-variable write and does not
   install a bypass if branch protection refuses. An intervening source or policy
   commit causes provider refusal, even when it changed unrelated files.
4. Read back the exact ref and blob, preserve provider request/error identifiers
   without credentials, and write a durable result. Timeout or uncertain response
   is `UNKNOWN`, not success or automatic retry. Reconciliation distinguishes B,
   exact C, an authenticated descendant containing the same accepted transition,
   and conflicting/unknown history. Later source progress cannot be overwritten
   to recreate C. A fresh plan/approval is required after an ordinary stale-base
   refusal; silently rebasing the signed target is forbidden.
5. Rollback reads the current source and policy. It creates generation G+2 with
   the prior semantic provider/check selection and a new nonce/certificate,
   preserving all current unrelated files. It qualifies restored-provider proof
   before activation and appends using the same CAS. It does not force-push an
   old source SHA, replay a consumed certificate or delete history. The old
   variable-first recovery sequence becomes unnecessary because the effective
   provider/check pair changes in one provider transaction; this is an explicit
   compatibility change, not a concealed ordering shortcut.

Concrete provider request shape, with values supplied only from the reviewed
prepared transaction, is:

```graphql
mutation ApplyCIPolicy($input: UpdateRefsInput!) {
  updateRefs(input: $input) { clientMutationId }
}
```

```json
{"input":{"repositoryId":"PINNED_REPOSITORY_NODE_ID","clientMutationId":"APPROVED_TRANSACTION_NONCE","refUpdates":[{"name":"refs/heads/APPROVED_REF","beforeOid":"EXACT_40_HEX_BASE","afterOid":"EXACT_40_HEX_TARGET","force":false}]}}
```

No placeholder above is a usable approval. The operation must pass the existing
trusted publication boundary and actual provider branch requirements. Do not
grant a candidate binary host execution or give worker processes mutation
credentials merely because the request payload is simple.

## Permanent gate wiring and stale-generation refusal

A moving policy ref read at build time is **not** sufficient. Its old green
result can survive a later policy change. Therefore the authoritative generation
is part of the source commit being checked. Applying a policy changes that
source SHA. A candidate based on an older policy must incorporate the latest
protected branch under strict rules and receive new checks. A committed old
policy restored over the current generation is an invalid lineage unless a
new signed rollback generation authorizes it.

The gate records `(repository, source OID, policy SHA256, generation, selected
provider, proof contract, publisher)` and refuses any mismatch. It resolves
required proof only for that exact source; old successful runs, wrong publishers,
skipped/neutral/cancelled conclusions and forged policy metadata refuse. The
controller's signed execution receipt is authoritative for local execution;
candidate-written check output is not an authority source. A post-bootstrap
missing/invalid policy must never fall back to the legacy variable.

Recorded existing bindings, from the policy-necessity audit, need fresh read-only
verification at adoption. This design does not assume that historical evidence
is current provider state:

| Existing required outer gate | Proposed qualified caller |
| --- | --- |
| Runtime `ci/zeo/runtime`, App4796237 | Existing trusted local CI check publisher becomes a policy-aware coordinator: validates immutable policy and local signed receipt contracts, or waits for exact-source qualified hosted proofs when that provider is selected. Keep the outer context and App identity. Execution contexts feeding it must differ from the outer gate to avoid a dependency cycle. |
| Runtime `macos-unit1`, Actions15368 | Retain this separately required native floor and publisher. Linux policy cannot remove it or translate Linux proof into native acceptance. Its workflow receives the admitted policy/source binding and preserves actual native gates. |
| Org `zeo`, Actions15368 | Qualified hosted `zeo` remains an always-running outer gate. Its pinned Go helper resolves policy, then runs the existing governed Go check for hosted mode or verifies the local App4796237 inner result/receipt for local mode. Local org discovery/coverage must be qualified before enabling that provider. No second job may emit the same outer name as a skipped success. |

Runtime `.github/workflows/{ci,zeo}.yml` currently use job-level
`vars.ZEO_CI_PROVIDER` selectors. Replace those with an admitted policy-resolver
job/step and explicit execution children. The outer gates must run regardless
of provider mode. Hosted runners may still run the small resolver/verifier when
local execution is selected; this is a disclosed operational cost difference.
The old variable becomes inert compatibility metadata and is never secretly
rewritten. In-flight jobs retain the policy of their accepted source; changing
the administrative generation does not reinterpret already-running work.

Consumer trust must be explicit: the outer gate implementation and anchor come
from qualified installed/pinned code. Candidate source must not select another
verifier or weaken its own proof contract. Gate/workflow implementation changes
need their existing independent review/admission. Existing bypass-capable
administrators can already defeat repository protection; this design does not
claim to prevent that. Its CAS still refuses to overwrite their intervening Git
commit. A concurrent REST protection edit is never overwritten because this
path performs no REST policy writes; it can cause refusal or an external
enforcement change, not a claim that the REST preimage was atomically preserved.

## Bootstrap and retained CLI disposition

Bootstrap is a real prerequisite: prepare and qualify policy-aware outer callers,
the fixed public anchor/genesis, exact current strict check bindings, and the
policy-only administrative publisher. Admit genesis with the existing stronger
gates still effective. Only then make absence/invalid policy an unconditional
refusal and replace workflow variable selection. Versioned caller plans must
cover the intermediate state; do not switch runtime mode before hosted inner
proofs exist, or org local mode before org discovery/publication is complete.

If current check bindings/branch protections cannot support the permanent gate,
stop at that explicit bootstrap boundary. This design does not repair it by an
unconditional ruleset write. Retaining currently compatible outer contexts makes
a no-ruleset-change bootstrap plausible; actual admission must prove it.

Compatibility proposal for Principal disposition:

- Preserve `ci prepare|approve|apply|rollback` and the existing v1 plan parser.
  V1 REST plans remain readable and honestly held; no old approval is reinterpreted
  as authorization to mutate Git refs.
- Add explicit backend `git-policy` with versioned plan/approval/result schemas.
  Preparation names `--ref` and policy contracts; `--check name=publisher` remains
  the effective requirement interface. The immutable outer native floor cannot
  be removed with that flag.
- Add `ci status`/`ci reconcile` for both backends, reporting `effective_policy`,
  source/generation/target, activation state and the unchanged REST metadata.
  Read-only observation does not claim completion of an old REST plan.
- Provide an explicit read-only conversion proposal from a v1 plan to a new
  Git-policy plan. It requires fresh exact-source approval. Do not silently
  migrate on `apply`, reuse signatures across schemas or claim the GitHub UI's
  required-check list/Actions variable changed when only effective policy did.

## Implementation slices and meaningful tests

No new dependency is required: use existing Go stdlib cryptography/JSON, shared
strict decoding, existing runner/approval/persistence patterns and the admitted
`gh` transport. Proposed source ownership is new `internal/runtimecutover/ci_policy*.go`
and targeted `cmd/zeo-cutover` dispatch. Permanent local/hosted caller wiring is
separate explicit owner work, coordinated by Principal; an uncalled library does
not close H1.

1. Implement canonical policy/certificate/plan validation and immutable Git
   objects, versioned authority and local journal/reconciliation. Tests cover
   fixed independent signing vectors, wrong root/key/repo/ref/source/action,
   expiry, malformed data, copied/stale lineage, missing policy after genesis,
   policy-only diff, outer-floor removal and dependency cycles. Compare actual
   Git object IDs with real Git in the approved isolated venue.
2. Implement `updateRefs` transport and CLI. Deterministic HTTP/runner cases
   verify exact variables, mandatory before OID, force=false, wrong repository
   refusal, stale source and generation, two competing administrators, unknown
   outcomes and interrupted durable result recovery. Prove zero REST policy
   writes. Test rollback after unrelated new accepted source changes preserves
   those files and creates a fresh generation.
3. Wire the permanent gate and workflow resolvers. Real compiled Go client tests
   feed exact-source signed receipts and independently constructed policy chains:
   positive local/hosted modes, stale-green/wrong-publisher refusal, missing inner
   proof, skipped outer job prevention, old-policy merge/reintroduction rejection,
   and restored-provider verification before rollback. Preserve all native floors.
   Existing checks and frozen contracts remain in the full gate.
4. Qualify actual GitHub CAS separately as below, then qualify the installed
   callers and protected-ref activation under the approved bootstrap. Fake
   providers prove client behavior only; they cannot substitute for that result.

Principal must review these changes/tests before any candidate execution.
The first two slices can be developed without provider credentials; isolated
tests use the existing approved image. Full `make verify` remains necessary for
the exact eventual candidate. This design alone is not a green execution plan.

## Actual scoped provider qualification without ruleset changes

Use the existing allowed repository and a new nonce-bound pair of refs under
`refs/heads/qualification/zeo-ci-policy-<nonce>-{a,b}`. Principal approves exact
repository node ID, nonce/ref names, base commit and immutable fixture objects.
The fixture adds only a neutral policy test file; it changes no workflows,
required rules, variables, default branches, permissions or deployments. Use
existing qualified trusted transport for the finite authenticated calls; never
run an unadmitted candidate on the credentialed host or expose credentials to
the isolated candidate worker.

The reviewed request sequence is executable with `gh api graphql --input` and
fixed JSON files, after immutable Git objects are available through reviewed
create-only Git database requests. Capture bounded complete response/status
artifacts without authorization headers:

1. Prove both scoped refs absent and create A/B using `updateRefs` with zero
   before OIDs. Repeat create to require refusal, retaining both exact refs.
2. From one exact A, submit two approved competing updates to distinct child
   commits C/D with the same before OID. Exactly one may succeed. Read back the
   winner and prove a stale retry cannot overwrite it. Failure to obtain both
   completed responses is inconclusive, not evidence of exclusive success.
3. Submit an atomic two-ref mutation with one deliberately stale before OID and
   the other current. Require the whole operation to refuse and both refs to
   remain unchanged. This tests the actual primitive's all-or-nothing guarantee.
4. Submit a current-base policy apply and forward rollback-generation update,
   checking exact tree/policy/source after each. Exercise absence, wrong expected
   OID and non-fast-forward force=false refusal using only these scoped refs.
5. Preserve fixture source/objects, request/response bytes, provider request IDs
   and all readbacks. Any cleanup is separately owned exact-ref deletion with
   current before OID; no wildcard deletion. Retaining the refs is acceptable
   until evidence review. Actual protected-ref/gate qualification remains a later
   bootstrap step, not established by permissive qualification branches. The
   signed approval-tag create/refusal/readback path also needs its own scoped
   nonce-bound fixture; it must not reuse an operating approval namespace entry.

This qualification needs authenticated contents mutation on the approved scoped
refs, but no ruleset/variable mutation or new package installation. It must not
be run as an exploratory live race against an operating policy. No such call,
candidate build/test, installation or source publication occurred in this review.

## Requested Principal disposition

Approve or reject the following concrete design contract before implementation:
effective provider/check administration moves into source-bound signed policy;
the current required contexts/publishers and native floors remain permanent;
v1 REST plans stay held without silent conversion; new policy apply/rollback
requires exact-target signed approval plus provider before-OID CAS; and bootstrap
must prove the qualified outer callers before any effective-policy activation.
Approval would authorize the bounded implementation/test slices above, not live
policy activation. H1 closes only after actual CAS, caller integration and
administrative apply/rollback effects pass their scoped qualifications.
