---
sow: llmals-hud
n: 19
rev: a
schema_rev: 17
project: ducktyper
created: 2026-08-10
updated: 2026-08-10
supersedes: LLMALS-HUD-SOW-18-self-correction-guard-and-fingerprint.md
status: DESIGN
lifecycle: DESIGN-MEMO
sow_repo: org
sow_worktree: "<resolve live with `sow-lint --locate llmals-hud` before filing>"
work_repo: ducktyper
work_worktree: "<resolve live during BOOT; do not inherit the July host path>"
branch: feat/llmals-hud
last_host: "<resolve live>"
last_head_sow_repo: "<resolve live before filing>"
last_head_work_repo: "<resolve current origin/main during BOOT>"
issue_first: true
restaufwand: 7
done_when: "make verify-full && make llmals-hud-eval && make llmals-hud-author-smoke -> all rc=0"
ledger:
  - claim: "hud-gold-seed-corpus — materialize the human-authored HUD seed corpus defined by GOLD-PAIRS-KIT-hud-authoring.md: confirmed uncontaminated retro pairs plus fresh brief-first pairs, with at least one current pair per live format and workhorse formats weighted more heavily."
    state: DESIGN
    commit: none
    check: "none yet — WILL BE: eval-corpus validator enumerates every content/eval-gold/hud pair, parses its expected `video:` through current cc DailyVideoSchema and hud VideoPropsSchema, rejects provider-authored/unblessed provenance, and reports live-format coverage."
    gate: "operator human-authorship/blessing is required for seed truth; machine-authored unblessed output is forbidden"

  - claim: "hud-eval-harness — a repeatable evaluation command loads the HUD gold corpus, invokes the merged hudSuggestionProvider, scores format classification + bounded field output against the expected source, dual-parses every emitted result, records disagreements rather than smoothing them, and produces a durable machine-readable + human-readable report."
    state: DESIGN
    commit: none
    check: "none yet — WILL BE: `make llmals-hud-eval` rc=0 on a clean corpus, with per-pair results and aggregate metrics; deliberately corrupted expected/output fixtures make the harness red."
    gate: "behavioral eval, not provider-presence"

  - claim: "real-model-authoring-entrypoint — expose hudSuggestionProvider through the real operator authoring path: prose brief → real configured LLM → validated suggested `video:` source → human review/accept → authored file/render input. FakeLlmClient remains test infrastructure, not the production authoring experience."
    state: DESIGN
    commit: none
    check: "none yet — WILL BE: `make llmals-hud-author-smoke` or equivalent runs the composition root with an injected deterministic client in CI; an operator checkpoint with real credentials proves the same entrypoint against a real model without code-path substitution."
    gate: "real-model credential use is an operator checkpoint; no credentials committed"

  - claim: "gold-eval-quality-loop — run the real provider against the human gold corpus and iterate on actual measured failures. Preserve the ruled one-call design unless evidence shows it is inadequate; two-call classify→extract is an allowed fallback only if the gold eval demonstrates a material quality problem."
    state: DESIGN
    commit: none
    check: "none yet — WILL BE: eval report before/after any provider change shows the failure class being corrected with no regression across the corpus; make verify-full green."
    gate: "no speculative provider rewrite before eval evidence"

  - claim: "sustainable-authoring-verdict — the original charter DoD: the operator can author real HUDs by briefing LLMaLS instead of hand-writing YAML, repeatedly, at a cadence compatible with sustained publishing."
    state: DESIGN
    commit: none
    check: "none — operator behavioral/perceptual verdict after a real batch of HUDs authored through the production entrypoint; one successful emit or render is explicitly insufficient."
    gate: "operator verdict on repeated real use"

  - claim: "video-cover-bake — remove the known black-opening-frame gap by wiring the existing templated @sa/image HUD cover into the actual video opening through the current descriptor-fed brand boundary, after recon confirms the live cover/render seam and prerequisite architecture."
    state: DESIGN
    commit: none
    check: "none yet — WILL BE: full HUD render begins with the generated templated cover rather than a blank/black spring-entry frame; make verify-full green; operator eye-verdict on the rendered opening."
    gate: "first confirm current @sa/image cover conversion / descriptor-fed prerequisite and Master's prior routing; do not reintroduce direct brand imports"

  - claim: "whole-post-authoring-v2 — decide and, if still desired by the current product contract, extend authoring beyond the MVP `video:` object to the surrounding author-controlled publish metadata such as top-level `date` / `social`, so a brief can produce the complete reviewable authored post rather than only its video block."
    state: DESIGN
    commit: none
    check: "none yet — WILL BE, IF retained after recon: emitted complete authored post parses through the current DailyPost frontmatter contract and renders without hand-filling fields that the product has decided LLMaLS should own."
    gate: "RECON/RULING boundary: earlier SOWs explicitly deferred date/social to v2; do not assume that deferred scope is still wanted"

---

# LLMaLS-HUD SOW-19 — completion phase: turn the proven pipeline into a sustainable real authoring system

> **This SOW does not reopen the LLMaLS-HUD implementation that already shipped.**
> `hudSuggestionProvider` exists and is merged; the provider has dual-parsed against the two
> schema mirrors; a provider-authored HUD has rendered all the way to a complete MP4; the
> TweetSpotlight E2 regression was separately modernized and merged; and the historical
> lint/font/merge blockers were resolved.
>
> What remains is the difference between **a demonstrated pipeline** and **the product the
> original charter actually asked for**: a real operator authoring surface, a human-grounded
> evaluation corpus and harness, measured quality, repeatable authoring at sustainable cadence,
> and the separately identified cover integration. This SOW is the completion phase for those
> gaps.

## A. Identity and the real DoD

Stream: **`llmals-hud`**.

This stream's original north star remains binding:

**Does this let the operator author HUDs sustainably — by briefing LLMaLS instead of
hand-writing YAML — at the cadence required to publish continuously without returning to the
manual-work cost that killed prior efforts?**

The following statements are already true and are **necessary but not sufficient**:

- the `SuggestionProvider` seam has a HUD instance;
- the HUD provider is merged;
- a produced `video:` object can satisfy both schema mirrors;
- the provider→post→render path has produced a complete video;
- the operator has judged that end-to-end render as working;
- TweetSpotlight has been brought to the E2 sibling layout standard.

None of those answers the sustainability question.

**SOW-19 closes only when real authoring plus evaluation makes that question answerable and the
operator actually answers it from repeated use.**

## B. Why the stream wakes now

The historical hold was commonly summarized as “waiting on HUD gold pairs.” That wording is now
too coarse.

`GOLD-PAIRS-KIT-hud-authoring.md` already exists and defines:

- what one gold pair is;
- the human-drafted seed firewall;
- the historical candidate set;
- the hard exclusions;
- the fresh-pair procedure;
- expected format coverage;
- proposed pair storage;
- the evaluation sequence;
- and the later `promoted-blessed` growth model.

Therefore **the design dependency is discharged**.

What remains is an **operator content act**: populate/bless the seed corpus according to that kit.
Engineering yields to that act (`issue_first: true`) but does not confuse “the kit exists” with
“the corpus exists.”

## C. The completion sequence

The order is deliberate.

### C1. BOOT and live recon — before changing anything

The July worktree/repo paths are historical evidence, not current location truth.

At session start:

1. run `sow-lint --locate llmals-hud`;
2. run `sow-lint --inbox llmals-hud`;
3. perform the canonical Boot Block against the live repos;
4. determine current `origin/main`;
5. determine whether `feat/llmals-hud` is still the right execution branch or whether a fresh
   worktree/branch is required by current doctrine;
6. read the current:
   - `hudSuggestionProvider`;
   - HUD/cc schemas;
   - authoring entrypoints;
   - render entrypoint;
   - `@sa/image` cover API;
   - existing eval infrastructure;
   - `GOLD-PAIRS-KIT-hud-authoring.md`;
   - any ruling that now answers the cover/source-linter/CLI sequencing.

**Live bytes and current rulings win over this August reconstruction.**

Do not modify the provider merely because this SOW names it. First establish which gaps remain
true in the current trunk.

---

## D. Work package 1 — materialize the HUD seed corpus

### D1. Retro pairs

Review the historical candidates named by the kit and have the operator explicitly identify which
were genuinely hand-authored.

For each accepted candidate:

1. do not look at its expected YAML while drafting the brief;
2. reconstruct the brief from source material + remembered editorial intent;
3. only then pair it with the hand-authored expected `video:` block;
4. if the historical block no longer satisfies the current schema, hand-migrate it and record
   that provenance.

Any candidate known or suspected to have been machine-assisted is excluded from the seed set.

### D2. Fresh pairs

Create enough fresh examples to close format gaps:

1. operator writes a real brief first;
2. operator hand-authors the expected `video:` block without running LLMaLS;
3. validate the expected block;
4. preserve provenance.

Fresh pairs are the cleanest ground and should form the core of the seed where practical.

### D3. Coverage

The corpus must not achieve “~10” by duplicating one easy format.

At minimum:

- every **currently live** format has a gold example;
- workhorse formats have additional weight;
- schema-invalid historical examples are migrated explicitly rather than silently accepted.

Do not hardcode the format list into the corpus validator. Read the current vocabulary from the
current schema, as the provider itself does.

### D4. Gold growth

Seed truth remains human-authored.

After the seed, production examples may grow gold only through the already-ruled
**human-BLESSED promotion** path. Never promote unreviewed model output.

The eval corpus therefore becomes a flywheel:

**human seed → provider run → operator spot-check → blessed promotion → stronger corpus.**

---

## E. Work package 2 — build the evaluation harness

The gold corpus is useless if evaluating it requires a bespoke notebook or a one-off shell paste.

Build a first-class, repeatable harness.

For every pair it should report, separately:

1. expected format;
2. predicted format;
3. schema validity against the authoring/cc gate;
4. schema validity against the HUD render mirror;
5. field-level expected vs actual output;
6. exact or normalized source comparison, with the normalization contract explicit;
7. provenance;
8. failure class.

Do **not** collapse all disagreements into one scalar accuracy number. The useful distinction is:

- wrong classification;
- correct format / wrong field extraction;
- content omission;
- unnecessary invention;
- wording/composition disagreement;
- schema violation;
- mirror disagreement.

### E1. Byte-faithful means define the bytes

Earlier SOWs use “byte-faithful” as the mechanical target. At harness implementation, specify
exactly what is compared.

For example, distinguish:

- semantic object equality;
- canonical YAML serialization equality;
- literal source-byte equality.

Do not accidentally grade YAML key order, quoting style, or serializer trivia as semantic model
failure unless literal bytes are actually part of the frozen-source contract.

### E2. Negative tests

The harness itself needs falsification.

Tests must prove it becomes red for at least:

- out-of-vocabulary format;
- schema-invalid field;
- missing required field;
- wrong discriminated-union arm;
- mirror failure;
- deliberately mismatched gold output;
- invalid/unblessed provenance where provenance is enforced mechanically.

A harness that only demonstrates its happy path is another green proxy.

---

## F. Work package 3 — production authoring entrypoint

The rendered proof used `FakeLlmClient`. That proved pipeline wiring, correctly, but it is not
the daily authoring product.

Build or complete the composition root that makes the merged provider usable by the operator.

Conceptually:

```text
operator brief
      ↓
real configured LLM
      ↓
hudSuggestionProvider
      ↓
schema validation
      ↓
reviewable `video:` authored source
      ↓
HUMAN ACCEPT / EDIT
      ↓
freeze to authored post
      ↓
render / publish pipeline
```

Requirements:

- provider remains injection-pure;
- the composition root owns application-specific schema/model wiring;
- no content prose is placed into trusted `system` input;
- model output is never written as accepted source before validation;
- validation failure fails closed;
- accepted source stays human-editable;
- the author can inspect/edit before freeze;
- credentials are loaded through the existing secret/config path and never committed;
- CI/smoke tests use deterministic injected clients and do not require operator credentials;
- the real-model checkpoint exercises the **same composition root**, not a different demo path.

### F1. Do not rebuild the provider UI in shell glue

The CLI/entrypoint should be thin orchestration over the existing provider.

If authoring adoption demonstrates that the provider seam itself must change, record the finding
and route it; do not silently turn an entrypoint task into a `SuggestionProvider` redesign.

---

## G. Work package 4 — run the gold evaluation before speculative redesign

Once D–F exist:

1. run the merged provider against the entire gold corpus;
2. preserve the first report as the baseline;
3. inspect failure classes;
4. fix only measured failures;
5. rerun the same corpus.

The original design ruled **one model call** with bounded composition. That stays the default.

The previously documented fallback remains valid:

**If and only if the gold corpus shows that fused classify+extract materially harms quality,
consider a two-call path: classify → schema-narrowed extract.**

Do not pay 2× latency/cost because two calls sound cleaner. Sustainability is the governing metric.

Similarly, do not rewrite prompts against individual gold examples until the system overfits the
tiny seed. Improvements should address identifiable failure classes and remain valid across the
corpus.

---

## H. Work package 5 — sustainable-authoring trial

This is the actual stream verdict.

After the system reaches an acceptable mechanical eval state, use the real authoring entrypoint
for a real batch of HUDs.

The operator, not the agent, judges:

- how long authoring takes;
- how much YAML/manual structure still has to be written;
- how often output requires substantial repair;
- whether the format suggestion is useful;
- whether factual grounding is trustworthy enough with review;
- whether the workflow is faster than hand-authoring;
- whether it is credible as an everyday publishing workflow.

Do not pre-select an arbitrary percentage and call it sustainability.

Record:

- number of real HUDs;
- approximate authoring effort;
- notable repair classes;
- accepted/rejected outputs;
- operator verdict.

**One successful HUD cannot close this claim.** SOW-12 already proved one HUD.

---

## I. Work package 6 — cover bake / black frame 0

This remains a separate visible product defect discovered during the end-to-end proof.

Known historical shape:

- a templated HUD video cover exists under `@sa/image`;
- thumbnail generation was separated from the Remotion composition;
- therefore the generated cover and rendered MP4 exist as separate halves;
- Hook animation begins from an entry state that can leave the video's opening black/blank;
- the cover is not wired into the actual video's opening.

Before editing, recon the **current** architecture. The historical SOW deliberately refused to
guess whether the seam belongs in:

- the Remotion composition;
- render orchestration;
- generated cover assets;
- or another current adapter.

### I1. Architecture fence

RULING-053's inherited boundary remains conceptually binding unless superseded:

**templates are engine; brand values are descriptor-fed.**

Therefore cover-bake must use the converted/current `@sa/image` brand adapter. It must not
reintroduce direct hardcoded brand imports merely to make the first frame look correct.

### I2. Define “bake”

Do not implement to the ambiguous phrase “frame 0” without deciding the viewing behavior.

Recon/design should answer whether the cover is:

- literally a one-frame first frame;
- held for N frames;
- a real opening scene;
- or generated/composited another way.

The behavior must solve the operator-observed problem, not merely make a cover asset exist.

### I3. Verdict

A complete render must:

- begin with the intended templated cover behavior;
- contain no unexplained black opening;
- retain the rest of the HUD composition;
- pass the normal gate;
- be presented to the operator for eye-verdict.

Cover/layout is perceptual. Never self-grade it from code.

---

## J. Work package 7 — whole-post authoring v2 (`date` / `social`) — recon before build

SOW-03 explicitly scoped MVP to authoring the `video:` object and deferred top-level `date` /
`social` to the author or a v2.

No supplied later SOW records that v2 as shipped.

Therefore this is a real deferred capability, but **not automatically a requirement**.

During completion recon, answer:

> For the current desired authoring UX, should LLMaLS produce only the `video:` source, or should
> a brief produce the complete reviewable post frontmatter including the currently manual
> publish metadata?

If the current product contract still prefers manual `date` / `social`, explicitly close this as
**NOT-WANTED**, not forgotten.

If the desired experience is “brief → complete authored post,” charter/build it against the
current DailyPost frontmatter contract.

Do not silently expand provider ownership based solely on an old “v2” note.

---

## K. Separate successor charter — source-layer authoring linter JOIN

The original LLMaLS-HUD charter recorded a deliberate future JOIN:

- EDITORIAL-DESIGN builds the artifact-layer linter;
- LLMaLS becomes the shared authored-source front-end;
- once both halves exist, a **source-layer linter** becomes buildable across the products.

The charter explicitly said:

**Do not build that source-layer linter inside the LLMaLS-HUD instance stream; charter it after
both dependencies land.**

The supplied LLMaLS-HUD chain contains no record of that JOIN shipping.

Therefore SOW-19 must **recon its current status and route it**, but it must not quietly absorb
that cross-stream deliverable.

Required outcome of recon:

- if already chartered/shipped elsewhere: cite it and close the carry-forward;
- if prerequisites are now landed and no charter exists: request/trigger the separate JOIN SOW;
- if a prerequisite remains absent: name the dependency and leave it HELD.

This is missing roadmap work, but it is **not SOW-19's code scope**.

---

## L. Governance/tooling findings discovered by this stream — preserve, route, do not build here

The historical chain also contains unresolved system-level findings. They matter, but this SOW has
exactly one `work_repo: ducktyper`, so implementing org tooling here would violate the one-work-repo
rule.

Recon current status and route each; do not reach across repos.

### L1. Duplicate retired authoring skill

A freshen historically brought `docs/authoring/sow-authoring-SKILL.md` into the product repo even
though the canonical authoring skill had moved to the org corpus.

Risk: two sources of truth for currency-graded governance.

Action: verify whether the duplicate still exists. If yes, file/route to governance ownership.

### L2. Root-level guide-sweep scripts

Historical observation:

- `guide-sweep-edit-v1.py`
- `guide-sweep-edit-v2.py`

were present at product-repo root despite the instrument-home rule.

Action: determine whether they are proof instruments, temporary scripts, or already removed.
Route if still non-conformant.

### L3. RULING metadata drift

Historical SOW-17 recorded an `updated:` mismatch on RULING-058 after Amendment A3.

Ruling files are not this stream's write surface.

Verify whether already healed. If not, route to governance Master.

### L4. `sow-lint` banner/version behavior

Historical observation: installed version and printed banner disagreed, and `--version` behavior
was confusing.

Current runbook now documents `sow-lint 0.23.0`; therefore **verify current behavior rather than
carrying the old finding as true**. If corrected, close it as historical. If still reproducible,
route to toolsmith.

### L5. `work_repo` identity lint

This stream paid for conflating a worktree directory name with a repository identity.

Proposed systemic mechanism:

- lint that the declared `work_repo` resolves consistently with `work_worktree`;
- fail rather than relying on prose discipline.

This is an org/tooling improvement, not LLMaLS-HUD product code. Verify whether current
`sow-lint` already implements it. If not, diary/routing should preserve the paid lesson.

### L6. Safe-push guard

SOW-18 demonstrated that printing a guard and then unconditionally pushing is not a guard.

The desired systemic shape is executable gating, not prose:

```sh
<assert only intended commits are ahead> && git push <own allowed branch>
```

Current RULING-007 / tooling may already have superseded this practice. Recon before raising
anything. If still manual, route a shared mechanism rather than restating “be careful.”

### L7. Artifact fingerprint delivery

SOW-18's most serious self-correction was an invented SHA-256 for a file that did not exist.

The proposed durable mechanism was a delivery wrapper that:

1. creates/receives the actual artifact bytes;
2. computes the digest from those bytes;
3. emits the fingerprint;
4. makes a hand-invented digest impossible.

Verify whether this mechanism exists today. If absent, record the doctrine candidate / route to
the tooling owner.

### L8. `SELF-CORRECTION` + `FINDING` schema ambiguity

The old authoring schema had an awkward interaction between `lifecycle: SELF-CORRECTION` and
verified `FINDING` ledger claims.

This SOW is authored against Rev 17. Check the current linter/skill rather than assuming the July
ambiguity remains. Route only if current schema still cannot express the legitimate case.

### L9. Learnings entries

The chain named at least two diary candidates:

- `sow_repo` / `work_repo` conflation;
- fabricated delivery fingerprint.

Check the current diary before adding anything. If absent and current doctrine still classifies
them as paid lessons, file them under the proper `learnings/<stream>/` mechanism in the correct
scope — not as ducktyper code changes.

### L10. Historical schema migration

SOW-15 noted old LLMaLS-HUD records predating the then-current frontmatter schema.

Current tooling has explicit corpus migration/promotion verbs owned by Master.

Do not hand-edit old filed SOWs. Check whether promotion/backfill already resolved the chain; if
not, report the migration need to Master.

---

## M. Explicit non-work — do not reopen these without contradictory live bytes

These historical problems are **not completion tasks** merely because old SOWs mention them:

- whether the HUD vocabulary was frozen enough to start;
- one-call vs two-call as an abstract design debate;
- bounded composition vs pure verbatim as an abstract debate;
- zod→JSON-schema dependency search;
- cc→narrative-author dependency direction;
- the old `@sa/lint-moments` missing-test baseline failure;
- the duplicate lint-fix branch/race saga;
- the `531b2896` merge-drift episode;
- whether `hudSuggestionProvider` exists/merged;
- initial dual-mirror compatibility;
- absence of any rendered HUD;
- the TweetSpotlight Inter font timeout;
- TweetSpotlight's old pre-E2 scene composition;
- restoration of the accidentally overwritten SOW-13 rev;
- old `work_repo` identity in SOW-16.

Live recon may find **new** regressions in these areas. That would be new evidence and new work.
The old incidents themselves are closed.

---

## N. Delivery order / critical path

The default order is:

### Phase 0 — live recon
Current tree, current rulings, current provider, current schema vocabulary, current cover architecture.

### Phase 1 — operator seed act
Populate/bless the HUD gold seed corpus.

### Phase 2 — eval infrastructure
Build the repeatable gold harness and its falsification tests.

### Phase 3 — real authoring surface
Build/complete the production composition root around the existing provider.

### Phase 4 — measured quality loop
Run baseline eval, classify actual failures, make evidence-driven provider changes only if required.

### Phase 5 — real usage
Author a batch of real HUDs with the production path.

### Phase 6 — north-star verdict
Operator rules whether it is actually faster and sustainable.

### Phase 7 — visible integration follow-on
Cover-bake after its live architectural prerequisite/routing is confirmed.

### Phase 8 — deferred product scope
Resolve whole-post `date`/`social` v2 as BUILD or NOT-WANTED.

### Parallel routing
Resolve the source-linter JOIN and the governance/tooling findings in their proper streams/repositories.

---

## O. What constitutes completion

There are three levels; do not collapse them.

### O1. Provider completion — ALREADY SHIPPED

The HUD instance exists and works through the established seam.

Do not re-earn this milestone.

### O2. Engineering completion — this SOW's runnable `done_when`

At minimum:

```sh
make verify-full
make llmals-hud-eval
make llmals-hud-author-smoke
```

all return green on the live completion branch, with the eval harness exercising the real merged
provider and the author smoke exercising the production composition root through an injected
deterministic client.

If the project uses different canonical targets after recon, use those; do not create aliases
solely to satisfy this exact spelling.

### O3. Stream completion — operator verdict

Engineering green is still not the original DoD.

The stream can close only after:

- human gold corpus exists;
- provider has been measured against it;
- real-model authoring path exists;
- operator has authored a meaningful batch through that path;
- the operator judges the workflow materially faster/sustainable versus manual YAML authoring;
- any critical defects found by that trial are either fixed or explicitly ruled as non-blocking.

The closeout must record the operator verdict and its ground.

---

## P. Restaufwand

`restaufwand: 7` counts the remaining first-class deliverables, not percent complete:

1. gold seed corpus;
2. eval harness;
3. real-model authoring entrypoint;
4. measured provider quality loop;
5. sustainable-authoring batch + verdict;
6. cover-bake;
7. `date`/`social` v2 disposition.

The source-layer linter JOIN and governance/tooling findings are **routed successor work**, not
counted as implementation owned by this SOW.

If recon proves one of the seven already landed, decrement restaufwand in the next rev with the
evidence. If recon discovers additional owned work, increase it and declare
`abweichung: DISCOVERED-WORK`. Rising restaufwand is discovery, not failure.

---

## Q. Scope fences

- Build against the existing provider; do not casually rebuild `SuggestionProvider`.
- Emit/review frozen authored source; never make the model write render IR as the authoring contract.
- One work repo: `ducktyper`.
- Do not edit `org` governance/tooling from this SOW.
- Do not self-authorize a cross-stream source-linter build.
- Do not hand-edit old SOW history to make it conform to current schema.
- Do not use provider-generated July proof posts as gold.
- Do not use unblessed machine output as seed gold.
- Do not hardcode the HUD format vocabulary.
- Do not hardcode brand values into the cover path.
- Do not call one real-model success “sustainable.”
- Do not self-grade cover/render quality.
- Do not introduce two-call provider complexity without measured evidence.
- Do not store operator credentials or secrets in source, fixtures, logs, or SOWs.

---

## R. First execution acts for the implementing seat

Before treating this plan as current truth:

1. **Locate + inbox + BOOT.**
   Resolve the actual SOW path/next identity, current main SHA, worktree and current rulings from
   disk.

2. **Recon the completion surface.**
   Prove which of D–L remain open on the August trunk. In particular inspect whether an eval
   directory/harness, authoring CLI, cover integration, source-linter charter, or current tooling
   fixes landed after SOW-18.

3. **File the recon delta before large build divergence.**
   If the live repo materially differs from this plan, do not silently follow stale assumptions.
   Record `abweichung: DISCOVERED-WORK` or the applicable current enum in the next revision and
   update restaufwand.

Then execute the critical path beginning with the operator gold-seed act.

---

## S. Resume pointer

The stream should be understood as:

**provider/render foundation SHIPPED; completion productization OPEN.**

The first substantive question is no longer:

> “Can LLMaLS emit a valid HUD?”

That has been answered.

The questions now are:

> **Can a human brief it through a real model, can we measure the result against human editorial
> truth, does it remain correct across formats, and does that workflow actually reduce authoring
> cost enough to sustain publishing?**

The black-opening cover gap is the remaining known visible render integration after that core
authoring loop, subject to live architecture recon.

The source-layer linter JOIN and system-governance lessons remain tracked but are not silently
absorbed into this one-work-repo SOW.

## T. Channel audit

All decisions/ruling-requests represented by this SOW are filed in this SOW chain: **yes**.

No new Master ruling is presumed by this document. Where an earlier decision was explicitly
deferred or assigned to another stream, SOW-19 requires live inbox/ruling recon before acting.

---

**Proposed filename:** `LLMALS-HUD-SOW-19-completion.md`

**Pre-file gate:** run `sow-lint --locate llmals-hud`, reconcile any disk-derived identity/path
difference, run `sow-lint --inbox llmals-hud`, then self-lint this file. Do not file if the
linter reports red.