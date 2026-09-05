---
brief: ducktyper-principal-zeo-creator-causal-producer-proof
n: 02
slug: pr132-reconciliation-and-released-causal-proof
project: ducktyper
genre: brief
created: '2026-09-05'
updated: '2026-09-05'
status: ACTIVE
prepared_by: 'Principal (DuckTyper)'
supersedes: >-
  Sections 1, 3, 4, 5, 6, and 8 of
  ducktyper-principal-runtime-creator-production-control-2026-09-05.md where
  this brief is more specific. The earlier hard-byte inventory remains valid.
provenance: >-
  Operator-directed reconciliation of DuckTyper PR #132 exact head
  084910a1e03219c75e1896bb446ec39b04563e19 against DuckTyper base
  05a0f00f57557214c3edfb424f6c1c07b5d389a6, ZEO Creator public baseline
  6e6f5d0b67be3fb746b344525441474c4cc3d3bf, ZEO Runtime
  d7e232db35831a6954937f7d674497e294e0ce3e, the external PR disposition,
  and the external review of Principal brief 01. No PR #132 code was changed
  during this decision pass and no provider effect is authorized.
---

# Principal brief 02: PR #132 becomes a causal producer in two mechanically necessary stages

## 0. Verdict

**Do not merge PR #132 at its current head. Do not discard it. Revise it
forward after this brief is reviewed.**

ZEO Creator commit
`6e6f5d0b67be3fb746b344525441474c4cc3d3bf` remains the accepted public
contract baseline. PR #132's installed-wheel, schema-catalog, opaque-extension,
manifest, delivery-review, destination-variant, and zero-provider-effect work
is useful scaffolding. Its current milestone claim is rejected: the branch
proves a contract-envelope spike, not a private producer proof.

The two external reviews are directionally correct. This brief adopts their
causality, trust, generic-runtime, writers-room, and readiness corrections. It
also records four incompatibilities they could not see without DuckTyper's
bytes: the generated Markdown cannot pass the real brief boundary, the private
schema digest is fictional, the ZEO Creator source pin is unresolvable, and the
proof scans legacy render locations.

P0 is split into **P0-A code admission** and **P0-B immutable-release proof**.
This is not scope reduction. DuckTyper's release command refuses to tag a head
that is not already on `origin/main`; therefore a released engine containing a
new producer command cannot exist before that command lands. P0 is complete
only after both stages. Tagging an unmerged PR head or weakening release policy
is rejected.

## 1. Ground: what PR #132 actually proves

At exact head `084910a1e03219c75e1896bb446ec39b04563e19`:

| Surface | Hard-byte result | Disposition |
|---|---|---|
| Built-wheel installation | The external proof imports installed `zeo_creator`, not a sibling source checkout | Retain |
| Exported schema catalog | `catalog.json` is byte-identical to ZEO Creator `6e6f5d0`; the adapter recalculates every catalog schema digest | Retain, repair provenance |
| Private extension parsing | Zod restricts namespace, schema id, target, brand, and slug | Retain shape, replace fake digest |
| ContentBrief lowering | Returns a Markdown string in memory | Retain concept, replace emitted contract |
| Artifact reads | Re-reads caller-selected files and hashes their bytes | Retain byte reader, remove caller-selected scope |
| ArtifactManifest | Emits a public-schema-compatible envelope | Retain construction after evidence redesign |
| Delivery validation | Installed Creator validates the supplied JSON graph | Retain as structural validation only |
| Distribution variants | Two destination-specific proposals preserve selected artifacts and channel | Retain |
| Provider effects | Zero writes | Retain as a hard P0/P1 boundary |
| Causal rendering | No derive, compile, render, or gate command is invoked | Reject current milestone |

The six-brief loop is therefore evidence of cardinality and contract plumbing:
two publication profiles times three declared kinds yields six briefs, six
reviews, and twelve proposed operations. It is not evidence that any of those
briefs produced the media placed in their manifests.

## 2. New hard-byte findings

### 2.1 The lowered Markdown is not a DuckTyper brief

`lowerContentBrief()` emits `schemaVersion`, `title`, `slug`, `brand`, singular
`target`, `cast`, and a `zeoCreator` block. DuckTyper's actual
`brief-derive` loader requires a non-empty plural `targets` array. The comic
lowerer additionally requires non-empty `id`, `slug`, and `title`; HUD requires
`slug` and `title`; both extract a non-empty `## Story` section. The episode
generator requires the slug to begin with a numeric episode id.

PR #132's fixture uses slugs such as `zeo-creator-proof-episode`, emits no
`id`, emits `target` rather than `targets`, and supplies body content beginning
`# Production proof` with no `## Story`. If its in-memory result were written
to `content/briefs`, the real DuckTyper entry points would refuse it before
rendering. The existing unit test only searches the string for `zeoCreator`
and the fixture heading; it never invokes `dt brief-derive`.

A direct Node 24 ESM probe at the exact PR head reproduced all four cells:
`id=null`, `target=episode`, `targets=null`; comic lowering refused the missing
`id`; episode id parsing refused `proof-episode`; and story extraction refused
the absent `## Story` section.

Required correction: one private lowering function must emit the canonical
DuckTyper shape, including:

```yaml
id: "<numeric-id>"
slug: <numeric-id>-<safe-slug>
title: <accepted title>
format: brief
brand: <explicit publication brand>
cast: [<private cast ids>]
targets: [episode]
zeoCreator:
  briefId: <public brief id>
  contentRevision: <revision>
  contentDigest: <current public digest>
```

The body must contain a non-empty `## Story`. P0 uses one `episode` assignment
because `episode-run` is the strongest existing governed kernel: it stages,
observes, hashes, validates, promotes, and writes an append-only review-pending
RunRecord. HUD already has a governed kernel but requires a separately planned
RunSpec; comic slides still lack equivalent RunRecord coverage. Those surfaces
join after the first causal seam is proven, not inside the first proof.

### 2.2 The public pin names no resolvable source commit

`contracts/pin.json` records:

```text
package_version = 0.2.0.dev0
source_commit = cb1f593
```

`cb1f593` does not resolve in the inspected ZEO Creator repository. The
accepted baseline is full commit
`6e6f5d0b67be3fb746b344525441474c4cc3d3bf`. Although the copied catalog is
byte-identical and its canonical schema digests verify, the wheel provenance
claim is not independently reproducible.

Required correction: build a fresh wheel from exact `6e6f5d0...`, record the
full source commit, wheel SHA-256, package version, catalog SHA-256, and every
schema digest, then install that wheel into the proof environment. If the same
development version produces different wheel bytes, the private pin must bind
the wheel digest; the version string alone is never identity.

### 2.3 Neither public nor private input identity is actually validated

The TypeScript adapter uses a handwritten partial Zod model. It checks that
`content_digest` looks like `sha256:<64 hex>` but does not recompute the public
ContentBrief's RFC 8785 digest. The tests deliberately pass sixty-four zeroes.
Verifying that the copied schema files match their catalog does not prove that
an input instance satisfies the selected schema.

The private extension repeats the problem: its proof sets `schema_digest` to
sixty-four zeroes, and PR #132 contains no canonical private extension schema
whose digest is recalculated. A syntactically valid string is not a schema
binding.

Required correction:

1. Validate the input with the exact installed ZEO Creator contract class or
   its exact exported JSON Schema.
2. Recompute and compare the public contract content digest under ZEO
   Creator's RFC 8785 rules.
3. Add a closed DuckTyper private-extension schema, canonical digest, and
   validator.
4. Refuse unknown extension versions and any public/private digest mismatch.
5. Cross-language digest vectors must prove Python and TypeScript agree before
   a TypeScript implementation is trusted.

PR #132 introduces `canonicalize@4.0.0`, a dependency not present on base. It
must receive the repository's new-dependency review before landing. Do not
replace it with a hand-written approximation of RFC 8785 merely to avoid that
gate.

### 2.4 Artifact discovery points at legacy, non-causal locations

The proof recursively scans:

```text
$SA_MEDIA_ROOT/renders/episodes
$SA_MEDIA_ROOT/renders/hud
$SA_MEDIA_ROOT/renders/comic-slides
```

Current episode and HUD commands write beneath explicit brand partitions:
`renders/<brand>/episodes/...` and `renders/<brand>/hud/...`. Comic slides
remain unpartitioned, a known gap already recorded in DuckTyper's acceptance
command. The proof then sorts every matching historical artifact and assigns
one by list position to each brand.

This is wrong on three axes: it can read legacy layout, it does not establish
brand identity, and list position is not causation. Required correction: the
producer creates a unique attempt root before execution, takes a before
census, runs the declared commands with that root, takes an after census, and
admits only new paths declared by the attempt's RunRecord. Storage references
are attempt-relative, never absolute host `file://` paths.

### 2.5 Attestation JSON is currently a truth-minting function

For every requested delivery requirement, `buildArtifactManifest()` currently
sets `result: true`, invents a `ducktyper://attestation/...` URI, and writes
“verified from produced artifact bytes.” No check is selected or run. ZEO
Creator then verifies only that a required check id/version is present with a
true result and internally consistent references. This is valid structural
validation and invalid epistemic proof.

A positive attestation must be projected from an immutable command receipt,
never constructed from a request. The minimum private receipt binds:

```text
check_id and check_version
producer and tool identity plus version
attempt id and runtime occurrence id when present
public brief id, revision, and digest
private extension schema digest
engine tag, commit, and tree
asset tag object, commit, manifest digest, and materialization receipt
font release tag and manifest digest
command argv digest and sanitized environment-policy digest
start, finish, true exit status, observed value, and expected constraint
evidence path and evidence digest
artifact digests covered by the observation
```

An unknown required `check_id`, an unexecuted command, missing evidence, or a
non-zero gate produces refusal or a negative attestation. None can produce
`result: true`.

### 2.6 Current release identity is strong but incomplete for this seam

`episode-run` already refuses production unless the checkout is detached at
one annotated, origin-durable `engine/vX.Y.Z` tag. The release inspection also
requires locked assets in portable copy mode. Its emitted `engineData` carries
the engine tag, version, full commit, tree, remote, and release predicates.

It does not emit the complete asset receipt or font release identity into the
RunRecord. P0 adds a producer-attempt identity receipt that aggregates—not
replaces—the engine inspection, `ducktyper-assets.lock.json`, materialized
asset receipt, font catalog/release manifest, exact ZEO Creator wheel, schema
catalog, and private schema.

## 3. Reconciled ownership

| Responsibility | Owner |
|---|---|
| Public ContentBrief, ArtifactManifest, evidence/attestation shapes, delivery review, destination variants | ZEO Creator |
| Private extension, canonical DuckTyper source, compile/render/gates, attempt receipt, output census | DuckTyper |
| Attempt/occurrence witness, invocation and receipt durability, trust roots, leases, clocks, retries, approval/effect authority | ZEO Runtime |
| Generic review process, rounds, participants, submissions, comparisons, budgets, and dispositions | ZEO Runtime |
| ProfRod/Mator/Quackster/Benu semantics, Loopie Louie prompts, bibles, memory retrieval, revision and comparison criteria | DuckTyper |
| Connector operation admission and safe execution | Zeocore |
| Hosted connections, credentials, and connector workers | Zeoconnect |
| Actual external publication | Destination provider |
| External receipt reconciliation | ZEO Runtime |

The phrase “Zeocore publishes” in brief 01 is superseded. Runtime authorizes an
exact effect; Zeocore executes an admitted operation; Zeoconnect hosts the
connection and worker; the provider performs the publication; Runtime
reconciles the receipt. Receipt of a proposal never authorizes execution.

Runtime must remain domain-generic. It should eventually expose
`ReviewProcess`, `ReviewRound`, `ParticipantBinding`, `Candidate`,
`ReviewSubmission`, `Objection`, `Comparison`, `RoundBudget`, and
`RoundDisposition`. It must not contain `CreativeCouncil`, `LoopieLouie`, or
cast-character semantics. Brief 01's named-runtime types are superseded.

Attestation trust is three-party:

- ZEO Creator defines the generic evidence contract and validates bindings;
- DuckTyper implements checks, runs them, and emits evidence;
- ZEO Runtime witnesses the invocation and supplies the accepted
  producer/check/tool-version trust policy.

Creator validation alone cannot make a producer assertion true.

## 4. Separate state predicates

The prior `DailyProductionReady` name and its inclusion of completed provider
effects are superseded. Cadence is configuration, not type identity.

```text
ProductionBatchReady =
  six accepted assignments
  AND two publication profiles x three content kinds
  AND six causal ArtifactManifests
  AND every required gate has a trusted receipt
  AND every artifact still matches its post-gate digest
  AND six delivery reviews are ready_for_approval
```

```text
PublicationBatchComplete =
  ProductionBatchReady
  AND every required operation is approved or explicitly waived
  AND every approved operation is executed exactly once
  AND every uncertain result is reconciled
```

The durable Runtime object is `ProductionBatch` or `ProductionOccurrence`.
Daily scheduling is the first `OutcomeLoop` configuration. A valid production
batch may be deliberately held, rejected, deferred, or waived without being
misclassified as a failed render.

## 5. Immediate writers-room defects: separate atomic packet

The external review is correct that these are immediate defects. They do not
belong in the same code diff as the adapter because they touch an independent
Python service and creative state machine. They receive a separate atomic PR
before Runtime creative-round migration and before any writer-room output can
be accepted as P0 input:

1. Replace `abs(hash(slug)) % 1000` with a namespaced SHA-256 identity over
   project, publication, slug, and revision.
2. Record every expected participant. Timeout becomes durable
   `MISSING_REVIEW`/`HELD`; it never disappears from `per_char` and can never
   count as convergence.
3. Add explicit quorum data: required participants, minimum responses,
   permitted abstentions, timeout disposition, and severity classes requiring
   unanimity.
4. Add candidate lifecycle `SKELETON -> DRAFT -> REVIEWABLE -> ACCEPTED` or
   `REJECTED`. Template fallback remains `SKELETON`; only `REVIEWABLE` enters
   comparison and only `ACCEPTED` enters production.
5. DuckTyper retrieves private curated memory from participant bible revision,
   relevant objections, accepted style precedents, and publication-scoped
   history. Runtime later carries opaque references and digests, not the
   private contents. Cross-publication memory leakage is prohibited.

P0's accepted fixture may be authored directly and therefore does not depend
on this legacy writers-room path. That prevents the adapter proof from being
blocked by a distinct migration while still making writer-room outputs
structurally ineligible until repaired.

## 6. P0-A: fail-closed producer code admission

Revise PR #132 only after this brief is reviewed. Preserve its useful contract
plumbing, but replace the proof CLI with:

```console
dt producer run \
  --brief ./accepted-content-brief.json \
  --output ./attempt-output \
  --allow-dev-engine
```

The development flag is permitted only for the P0-A causal exercise and must
be recorded as `devEngine: true`; its result can prove code causation but can
never satisfy `ProductionBatchReady` or P0-B.

Algorithm:

1. Verify the exact ZEO Creator wheel and schema catalog pin.
2. Validate and recompute the public ContentBrief digest.
3. Validate the private extension against its real schema and digest.
4. Resolve brand explicitly; reject ambient defaults.
5. Create an isolated attempt workspace at the exact source head with a clean,
   lockfile-exact dependency installation—never a borrowed `node_modules`.
6. Materialize locked assets and fonts and record their receipts.
7. Write exactly one canonical numeric-slug `content/briefs/...md` containing
   one `episode` target and a non-empty `## Story`.
8. Invoke existing `dt brief-derive --brief=<slug> --write`.
9. Invoke the existing governed episode run kernel against the attempt media
   root; do not add a second renderer or second promotion state machine.
10. Execute only allow-listed checks and retain complete stdout, stderr, true
    exit status, observations, and evidence digests.
11. Enumerate artifacts from the attempt RunRecord and before/after census;
    never accept paths supplied by the request.
12. Re-read artifact bytes after the last modifying step, build the manifest,
    invoke installed Creator delivery validation, and stop before effects.
13. Re-read every artifact once more immediately before returning; a mutation
    after proof invalidates the attempt.

PR #132 may merge after this implementation, the complete negative-control
suite, and one honestly labeled dev-engine causal run pass. The merge means
**producer code admitted**, not **P0 complete**.

## 7. P0-B: immutable-release causal proof

After P0-A lands on `origin/main`:

1. Add release notes and cut the next patch release through the existing
   release contract.
2. Require green release attestation and publish the GitHub Release.
3. Provision a detached release worktree with assets in portable copy mode,
   exact font release, and a lockfile-exact dependency install.
4. Run the same accepted ContentBrief through `dt producer run` without
   `--allow-dev-engine`.
5. Preserve the complete attempt directory, manifest, command receipts, gate
   evidence, and Creator delivery review.
6. File the append-only governance correction bound to the release tag object,
   full engine commit/tree, Creator wheel digest, schema catalog digest,
   private schema digest, attempt id, brief digest, artifact digests, and PR
   #132's landed commit.

Only this receipt completes P0. The earlier public report remains preserved but
is corrected forward: PR #132's original head proves installed-wheel,
schema-catalog, private-extension envelope, six-unit cardinality,
delivery-review, and provider-free proposal plumbing; it does not prove causal
brief-to-render production, fresh rendering, or gate-backed attestations.

The external feedback references “org PR #12,” but no relevant ZEO Creator PR
#12 resolves in the inspected repository and org-zeroemployeeorg PR #12 is an
unrelated 2026-08-22 handover. The correction must bind to immutable commits
and document paths, not an ambiguous PR number.

## 8. Required negative controls

P0-A tests all controls; P0-B repeats the release-identity and live-byte subset.

| Control | Required refusal |
|---|---|
| Pre-existing artifact substituted | Path absent from attempt delta/RunRecord |
| Artifact from another assignment or attempt | Brief/attempt/brand binding mismatch |
| Caller supplies arbitrary artifact path | Request schema rejects the field |
| Fabricated or missing gate receipt | Required check lacks trusted evidence |
| Unknown required `check_id` | No allow-listed implementation |
| Stale public schema catalog or schema digest | Installed-wheel pin mismatch |
| Stale ContentBrief content digest | RFC 8785 recomputation mismatch |
| Private extension digest/version mismatch | Private schema refusal |
| Abbreviated, branch, or moving engine identity | Full release conjunction fails |
| Wrong publication or brand profile | Explicit publication-brand map mismatch |
| Missing expected MP4 or required sidecar | Run artifact validation fails |
| Artifact modified after gate or manifest proof | Final digest re-read mismatch |
| Missing `targets`, `id`, numeric slug, or `## Story` | Canonical lowering fixture fails |
| Placeholder or `awaiting LLM` content | Candidate lifecycle is not ACCEPTED |
| Cross-publication memory or asset leakage | Publication scope mismatch |
| Attempt workspace borrows another dependency tree | Provisioning/doctor refusal |
| Any provider call in P0/P1 | Effect ledger must remain empty |

At least one positive test must falsify the substitution detector by first
showing a real attempt output is admitted, then replacing it with an old but
schema-valid file and observing red. A gate that has only ever refused has not
proved it can classify the intended good case.

## 9. Later sequence

### P1 — one Runtime-controlled dry invocation

Add only generic Runtime primitives required to invoke and witness the released
producer: `CapabilityInvocation`, `CapabilityReceipt`, service/tool endpoint,
schema and payload digests, causation, idempotency, attempt/workspace binding,
output/evidence bindings, and trust policy. Runtime calls the released P0
producer once and stops before effects.

### P2 — private creative refinement over generic rounds

Implement DuckTyper's writers' council and Loopie Louie semantics using generic
Runtime review primitives. DuckTyper owns prompts, bibles, memory, coherent
revision, blind-comparison criteria, and marginal-value rules. Runtime owns
ordering, leases, clocks, missing responses, durability, and round limits. A
changed accepted public brief always receives a new revision and digest.

### P3 — six-output scheduled production

Two publication profiles times episode, HUD, and comic-slide publication.
Every assignment produces fresh causal outputs and joins one
`ProductionBatchReady`. Operate seven scheduled days with zero manual recovery;
sampled human quality calibration remains allowed and measured.

### P4 — governed publication

Only after provider-free P1 and seven-day P3 reliability: admit required
LinkedIn, Instagram, and YouTube connector revisions; authorize exact effects;
prove idempotency and uncertain-result reconciliation; ingest provider
receipts. Resolve ZEO Creator's released Zeocore compatibility before PyPI
alpha; do not chase an unreleased Zeocore main branch by version string.

### Deferred public abstractions

Do not add public campaign references or strategy protocols during P0/P1.
`ContentPortfolioPlan` already groups assignments editorially and Runtime's
`ProductionBatch` joins them operationally. Add a public relationship only
after a non-DuckTyper consumer proves that identity must survive independently
of both. Extract strategy protocols only after a real producer run exposes the
smallest stable injection seam.

## 10. Merge and completion predicates

```text
PR132Mergeable =
  reviewed brief 02
  AND current fake proof paths removed
  AND real canonical DuckTyper lowering passes actual brief-derive
  AND attempt-local causation enforced
  AND real gate receipts replace asserted booleans
  AND full identity aggregation present
  AND every negative control green
  AND one dev-engine causal exercise honestly labeled
  AND provider effects = 0
```

```text
P0Complete =
  PR132Mergeable
  AND PR132 landed on origin/main
  AND immutable engine release contains landed producer
  AND release attestation and GitHub Release green
  AND released producer attempt succeeds without dev override
  AND all final artifact bytes equal their proofs
  AND installed Creator validates the released manifest
  AND durable correction filed
  AND provider effects = 0
```

No green JSON envelope, test count, PR badge, or summary substitutes for either
conjunction.

## 11. Required next act after review

Once the Operator circulates this brief and returns the reviewer disposition:

1. update PR #132 in place if the reviewer accepts the two-stage P0 topology;
2. file the writers-room correctness repair as its own atomic DuckTyper PR;
3. do not start Runtime, public Creator abstraction, or connector work until
   the released P0 receipt exists; and
4. preserve every original claim and correction append-only.

This brief authorizes no code change before review and no publication effect at
any stage.
