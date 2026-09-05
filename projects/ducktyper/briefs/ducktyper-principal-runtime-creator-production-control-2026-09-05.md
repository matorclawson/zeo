---
brief: ducktyper-principal-runtime-creator-production-control
n: 01
slug: runtime-controlled-creator-fed-private-production
project: ducktyper
genre: brief
created: '2026-09-05'
updated: '2026-09-05'
status: ACTIVE
prepared_by: 'Principal (DuckTyper)'
provenance: >-
  Operator-directed hard-byte recon at DuckTyper
  05a0f00f57557214c3edfb424f6c1c07b5d389a6, zero-employee
  d7e232db35831a6954937f7d674497e294e0ce3e, ZEO Creator
  6e6f5d0b67be3fb746b344525441474c4cc3d3bf, and Zeocore
  227738ce851963b33259ef80b0295062ed843b7f on 2026-09-05. The
  architecture is a Principal decision for DuckTyper's private adapter and a
  scoped proposal for the separately-owned runtime, Creator, and connector
  repositories. It performs no provider effect and authorizes no publication.
---

# Principal brief: ZEO Runtime controls the loop, ZEO Creator contracts the work, DuckTyper produces it, and Zeocore publishes it

## 1. Decision

DuckTyper becomes a private, release-pinned producer controlled by ZEO Runtime.
ZEO Creator supplies the public, typed editorial and delivery contracts.
DuckTyper alone interprets its opaque producer extension, lowers accepted
briefs into the repository's existing YAML/Markdown entry points, compiles and
renders them, runs its quality gates, and emits byte-grounded artifact
manifests. ZEO Creator validates the returned delivery and proposes
destination-specific publication operations. ZEO Runtime owns cadence,
authority, actor coordination, attempts, retries, approval policy, attention,
and reconciliation. Zeocore—and later hosted Zeoconnect—owns the credentialed
connector execution.

The cast's creative conversation is not a rename of organizational authority.
ProfRod, Mator, Quackster, and Benu are durable creative participants in a
writers' council. They may replace Principal/Master/Sparring-style conversation
inside the *creative refinement loop*, but they do not silently acquire merge,
release, credential, or publication authority. Runtime binds each participant
to an actor endpoint and an explicit capability lease; effect authority stays
separate.

The first production invariant is:

```text
DailyProductionReady =
  immutable DuckTyper engine release
  AND immutable DuckTyper asset release
  AND exact ZEO Creator wheel plus schema catalog digests
  AND one accepted ProfRod assignment per content kind
  AND one accepted Zero Employee assignment per content kind
  AND content kinds = animated episode, HUD, comic-slide publication
  AND every produced byte has one digest proof
  AND every required DuckTyper attestation is backed by real gate evidence
  AND every delivery review is ready_for_approval
  AND every publication effect is separately authorized and reconciled
```

This yields six daily publication units: two animated episodes, two HUDs, and
two comic-slide publications. “Comic-slide publication” means one intentional
carousel/slide-set assignment, not an accidental count of individual PNGs.

“70% of Kurzgesagt quality” remains the north-star comparison, not a fake scalar
the code can truthfully measure today. The executable approximation is a
multi-axis rubric against Operator-approved goldens: factual traceability,
story coherence, character fidelity, visual hierarchy, mobile legibility,
collision/bounds safety, motion continuity, audio intelligibility, brand
identity, and novelty. Operator attention falls to sampled calibration and
material divergences; it does not remain a mandatory decision on every output.

## 2. Hard-byte findings

### 2.1 DuckTyper already owns the real production entry points

At the pinned DuckTyper commit:

- `packages/cli/src/ops/brief-derive.ts` reads
  `content/briefs/<slug>.md`, requires declared targets, and lowers into the
  existing episode, HUD, and comic-slide content trees;
- the episode branch calls the existing narrative-author generator, while HUD
  and comic slides use `briefToHud` and `briefToComicSlides`;
- the returned next acts are the real `dt episode-render`, `dt hud-render`, and
  `dt comic-slides-render` commands;
- `packages/narrative-author` already owns brief-to-surface provenance,
  including source hashes; and
- engine release and asset-lock machinery already provide the immutable
  production boundary that runtime must bind into every occurrence.

The private integration should therefore adapt into `content/briefs` and
`dt brief-derive`; it must not invent a parallel production model.

### 2.2 DuckTyper's writers' room exists, but it is not production-ready control

`packages/sa-agents/src/bridge-protocol.ts` and
`services/character-agents` already define typed review requests, objections,
severity, sign-off, round summaries, convergence, and escalation. The bytes
also expose five material gaps:

1. `orchestrate_episode.py` is episode-only; it cannot refine a six-deliverable
   portfolio or reason across related surfaces.
2. Character responses travel through polling directories with a 300-second
   timeout. A timeout is logged and silently omitted; zero returned objections
   can therefore be mistaken for convergence.
3. Relevant memory is sent as an empty list even though the documentation says
   it is curated.
4. The fallback draft explicitly contains “awaiting LLM” content and is not
   publishable, while the orchestration loop can still continue over it.
5. `_episode_id_for_slug` uses Python's process-randomized `hash()`, so the same
   slug is not a durable cross-process identity.

The current revision engine is deliberately thin: first qualifying objection
wins per moment. It is not the previously discussed Loopie Louie mechanism of
bounded coherent revisions, blind comparisons, and marginal-value stopping.

### 2.3 ZEO Runtime has the control substrate, not the creative protocol

The pinned `zero-employee` bytes already provide:

- immutable `WorkPacket`, `DeliverySession`, `Attempt`, and occupancy records;
- capability leases bound to organization, project, attempt, operation,
  resource, expiry, and an effect allowance;
- `OutcomeLoop` triggers for calendar, interval, event, condition, and exact
  time, with overlap, misfire, catch-up, failure, and attention policy;
- managed actor endpoints with binding, lease-epoch, generation, controller,
  provider-session, worktree, and isolation fences; and
- durable command receipts and effect-safe reconciliation.

An outcome occurrence currently becomes a text instruction injected into one
managed actor session. The runtime does not yet carry typed creator requests,
producer manifests, creative-round state, a multi-stage DAG, or joined batch
completion. No `RefinementRound`, blind-comparison, or Loopie Louie domain type
exists in the runtime tree. The runtime can schedule the work today, but it
cannot yet prove the creative workflow described here.

### 2.4 ZEO Creator has already absorbed most of the quoted contract advice

The proposal supplied to this recon is useful but stale against current main.
At the pinned commit ZEO Creator already has:

- cadence-neutral `PerformanceAssessment`;
- per-destination `DistributionVariant` values carrying channel, selected
  artifacts, destination-specific content, accessibility text, extensions, and
  schedule;
- canonical SHA-256 digests in the packaged schema catalog; and
- documentation of the independent package, capability, and schema-version
  axes.

Its `PortfolioConstraints` already takes content kinds and quantities. With two
publication profiles and quantities of one for each of the three DuckTyper
kinds, the current planning algorithm yields the required six assignments.
`ArtifactManifest`, `DeliveryReviewBundle`, and
`ProposedPublicationOperation` are the right public boundary.

The remaining important gaps are different:

- the shipped strategies are deterministic reference logic, not injected
  editorial/research/brief/performance intelligence;
- validation trusts a producer's typed attestation claims after checking their
  shape and binding—it cannot make a fabricated producer observation true;
- no public creative-refinement transcript/decision contract exists;
- ZEO Creator remains `0.2.0.dev0`, is not yet published to PyPI, and pins
  `zeocore==0.6.0` while the inspected Zeocore main declares `0.7.0`; and
- the package exposes contracts and individual capabilities, not a runtime
  execution protocol. That separation is correct and must remain.

### 2.5 DuckTyper PR #132 proves envelope plumbing, not production

PR #132's head `084910a1e03219c75e1896bb446ec39b04563e19` is valuable and must be
finished forward, not discarded. It installs a built ZEO Creator wheel, pins
and verifies copied schema digests, parses the opaque DuckTyper extension,
re-reads selected files, computes byte digests, invokes Creator delivery
validation, and produces provider-free distribution proposals.

It is not an end-to-end producer proof:

- the adapter returns Markdown in memory but never writes it into
  `content/briefs`, invokes `dt brief-derive`, compiles, or renders;
- its proof selects arbitrary pre-existing MP4/PNG files from `SA_MEDIA_ROOT`,
  so no output is causally derived from the brief under test;
- `buildArtifactManifest` sets every requested attestation to `result: true`
  and invents `ducktyper://attestation/...` evidence without running the named
  gates;
- its `source_commit` pin is the abbreviated `cb1f593`, not a full immutable
  commit identity; and
- its singular extension `target` cannot describe or bind a multi-surface
  production transaction by itself.

The PR should be revised into the first real consumer proof. Its schema and
digest work are retained; its artifact-selection and attestation paths are
replaced.

### 2.6 Zeocore has a safe effect kernel but only one social connector

The pinned Zeocore main declares version `0.7.0`. Its connection layer admits
immutable connector revisions with explicit origins, methods, closed request
schemas, secret bindings, redaction paths, scopes, and reconciliation. Its
effect orchestrator records `DISPATCH_STARTED` before provider code runs and
routes uncertain outcomes to reconciliation instead of blind retry. This is
the correct publication executor.

The only concrete social connector in the tree is Bluesky. LinkedIn,
Instagram, YouTube, and other required destinations are named only as future
possibilities or test strings; Buffer is not a connector on main. Therefore
“publish through Zeocore/Zeoconnect” is the correct boundary but not yet the
same as “all required channels can publish.” Zeoconnect should host the
connections, secrets, and connector workers; DuckTyper and ZEO Creator should
never receive those credentials.

## 3. Target architecture

```text
ZEO Runtime OutcomeLoop
  -> ZEO Creator research synthesis
  -> ZEO Creator portfolio plan: 2 brands x 3 kinds x quantity 1
  -> ZEO Creator ContentBrief per assignment
  -> Runtime CreativeCouncil round
       ProfRod: editorial clarity and audience value
       Mator: systems truth, reproducibility, and teachability
       Quackster: adversarial framing, novelty, and hidden assumptions
       Benu: added only after bible, memory, voice, and capability contract exist
  -> Runtime Loopie Louie refinement ledger
       one coherent candidate revision per round
       blind candidate identities at comparison time
       marginal value / cost / opportunity / risk disposition
       bounded allowance and explicit no-cell return
  -> private DuckTyper adapter
       validate exact Creator schema digest
       validate private extension digest
       write canonical content/briefs source
       invoke dt brief-derive --write
       compile and render with pinned engine/assets/fonts
       run real per-format and cross-brand gates
       collect only causally-produced outputs
       emit byte proofs plus real attestation receipts
  -> ZEO Creator validate_delivery
  -> runtime approval policy
       auto-approve inside calibrated golden envelope
       sample or hold only material/unknown divergence
  -> ZEO Creator prepare_distribution
  -> runtime exact effect authorization
  -> Zeocore/Zeoconnect destination connector
  -> PublicationReceipt and reconciliation
  -> metrics observation
  -> ZEO Creator PerformanceAssessment
  -> next OutcomeLoop observation
```

## 4. Ownership boundary

| Concern | Owner |
|---|---|
| Calendar cadence, occurrence identity, attempts, retries, joins, attention, authority | ZEO Runtime |
| Actor lifecycle, cast-agent endpoints, capability leases, round allowance | ZEO Runtime |
| Research, portfolio, public brief, public delivery review, distribution proposal, performance semantics | ZEO Creator |
| Provider-neutral strategy interfaces and deterministic reference strategies | ZEO Creator |
| Character bibles, cast memory source, story grammar, private extension, YAML/Markdown lowering | DuckTyper |
| Compilation, rendering, brand geometry, animation, audio, mobile legibility, goldens, artifact evidence | DuckTyper |
| Connector definitions, request normalization, credentials, effect dispatch, reconciliation receipts | Zeocore / Zeoconnect |
| Taste calibration and material brand exceptions | Operator, progressively reduced by accepted goldens |

## 5. Required changes

### 5.1 DuckTyper

1. Revise PR #132 so one accepted public brief causes a clean, isolated,
   release-pinned production run and only that run's outputs enter its manifest.
2. Replace fabricated attestations with an allow-listed mapping from Creator
   `check_id` to a real DuckTyper command, exact exit, evidence artifact, tool
   version, and observed constraint. Unknown required checks refuse.
3. Pin a full 40-hex Creator commit for private testing, then a wheel version
   plus wheel digest and schema-catalog digest. Never import a sibling source
   checkout.
4. Make the private extension express brand, Duck content schema revision,
   source slug, permitted surface, engine release, asset release, font release,
   and cross-assignment/campaign identity. Creator remains opaque to it.
5. Add a `dt producer run --brief <json> --out <dir>` boundary that performs
   validate -> lower -> derive -> compile -> render -> gate -> manifest as one
   idempotent attempt. Existing commands remain the implementation; the new
   command is orchestration, not a replacement renderer.
6. Replace the legacy writers-room filesystem poll as the production controller
   with runtime-managed typed rounds. Preserve the current objection schema and
   bibles as migration inputs.

### 5.2 ZEO Runtime

1. Add a durable `ProductionBatch`/DAG projection linking plan, six
   assignments, briefs, producer attempts, delivery reviews, publication
   operations, receipts, and the all-six completion predicate.
2. Add typed `CapabilityInvocation` and `CapabilityReceipt` records with input
   and output schema digests, payload digests, tool identity, causation, and
   idempotency. A plain injected instruction is insufficient for contract
   integration.
3. Add service/tool execution endpoints in addition to conversational actor
   endpoints, while retaining the same leases, isolation, and receipt fences.
4. Add `CreativeCouncil`, `RefinementRound`, `Candidate`, `Objection`,
   `BlindComparison`, `MarginalDisposition`, and `RoundAllowance` records.
   Runtime owns ordering and durability; Creator/DuckTyper own the semantic
   payloads.
5. Fail closed on missing/late cast reviews. Timeout is `HELD`, never implicit
   sign-off. Permit a declared quorum policy only as explicit data.
6. Bind every producer occurrence to immutable engine/assets/fonts identities
   and refuse moving branches.
7. Add an approval policy that learns only from accepted records, compares
   against versioned goldens/rubrics, and wakes the Operator on material
   divergence, exhausted allowance, uncertainty, or scheduled sampling.

### 5.3 ZEO Creator

1. Introduce injected strategy protocols only where current reference behavior
   needs judgment: research synthesis, portfolio selection, brief composition,
   performance interpretation, and optionally creative comparison. Keep the
   deterministic implementations as conformance references.
2. Add a producer conformance command that verifies brief/manifest identity,
   artifact bytes, evidence completeness, and attestation trust policy without
   knowing DuckTyper internals.
3. Add a typed relationship/campaign reference so the six assignments and
   their cross-surface narrative relationship are machine-joinable without
   making a ContentBrief multi-purpose.
4. Define attestation trust: a producer cannot self-assert an unknown check.
   Validation should accept configured producer/check/tool-version trust roots
   and retain evidence digests.
5. Reconcile the Zeocore dependency: test and pin an exact compatible released
   version before the first public alpha.
6. Keep scheduling, retries, approval state, credentials, provider execution,
   and reconciliation out of Creator.

### 5.4 Zeocore / Zeoconnect

1. Implement immutable connector revisions for LinkedIn, Instagram, and
   YouTube first, because they cover the current video/HUD/carousel slate.
2. Each write operation declares media constraints, scopes, redaction,
   idempotency behavior, and a real reconciliation strategy before admission.
3. Add upload-session handling for large media without letting caller payloads
   control origins, paths, headers, or redirects.
4. Return secret-safe `PublicationReceipt` bindings consumable by Runtime and
   Creator performance assessment.
5. Do not carry Buffer forward as a production dependency. Any useful Buffer
   request/receipt fixtures may inform connector tests, but direct platform
   connectors are the target.

## 6. Implementation sequence and gates

### P0 — repair the proof boundary

- Modify DuckTyper PR #132 rather than merge it as “complete.”
- One Creator fixture brief is lowered through real `dt brief-derive`, rendered
  in a clean worktree against immutable engine/assets/fonts, and returned as a
  manifest containing only those new bytes.
- Negative controls: pre-existing artifact substitution, fabricated
  attestation, stale schema digest, moving engine ref, wrong brand, missing
  media, and unknown required check all fail.

### P1 — one runtime-controlled dry run

- Runtime records one occurrence, invokes the exact installed Creator wheel,
  dispatches one private DuckTyper producer attempt, ingests the manifest,
  validates delivery, and stops before provider effects.
- Every edge carries correlation, causation, idempotency, schema digest, and
  byte digest.

### P2 — creative council and Loopie Louie

- Migrate ProfRod/Mator/Quackster review into typed runtime rounds.
- Preserve bible citations and objection severity.
- Add blind A/B comparison and marginal-value stopping.
- Prove missing review holds, non-progress terminates, round allowance cannot
  be exceeded, and the fallback skeleton cannot converge.
- Add Benu only after the same conformance fixtures pass for that participant.

### P3 — six-output daily batch without publication

- Two publication profiles × three kinds × one assignment each.
- Produce, validate, and join all six results.
- Enforce brand isolation and no cross-assignment artifact substitution.
- Run for seven consecutive scheduled days with zero manual recovery; measure
  operator minutes, failure classes, novelty, and gate refusals.

### P4 — governed publication

- Land and admit LinkedIn, Instagram, and YouTube connector revisions.
- Execute first in sandbox/draft/private visibility where the provider allows.
- Prove authorization digest invalidation, idempotency, ambiguous-result
  reconciliation, and receipt ingestion.
- Enable unattended effects only after the dry-run and reconciliation corpus is
  green.

### P5 — quality autonomy

- Build the accepted-golden corpus per brand, surface, aspect, and content
  density class.
- Run blind comparisons against current accepted references.
- Route only material deltas and periodic samples to Operator eyes.
- The release gate is seven consecutive days meeting the six-unit cadence with
  every hard gate green and a measured downward trend in operator minutes.

## 7. Must-not invariants

- Runtime never treats a cast persona as effect authority by name.
- Creator never imports DuckTyper, knows private paths, stores credentials, or
  publishes.
- DuckTyper never selects arbitrary old renders to satisfy a new brief.
- A producer never turns a requested attestation green by constructing JSON.
- A missing actor response never counts as approval.
- No development branch, mutable asset path, or sibling source checkout enters
  a production identity.
- Zeocore/Zeoconnect never exposes raw credentials or provider bodies in public
  receipts.
- A quality proxy never overrules a failing render or sampled human verdict.

## 8. Immediate disposition

The next DuckTyper integration act is P0: revise PR #132 into a causal
brief-to-render proof using the existing `dt` API and real attestation
receipts. Runtime, Creator, and Zeocore changes remain separately-owned packets
to be taken up when their seats resume. This brief gives those seats a complete
byte-grounded handoff; it does not pretend their code has already landed.
