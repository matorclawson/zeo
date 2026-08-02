# SPARRING → MASTER — DIRECTIVE 4: THE ENGINE/BRAND REPO SPLIT (architecture + fleet work plan)

**Created:** 2026-07-22 · **Last-updated:** 2026-07-22 · **Status:** ACTIVE — design ruled at my layer; Master sequences and charters; four items reserved for operator ratification (§8)
**Authority:** sparring · **Scope:** org (the largest seam in the org) · **Genre:** directive · **landing_required: true** — ack = commit SHA
**Requested_by:** ducktyper/sow/arch-sep/arch-sep-SOW-49 rev-y (the operator-directed seed; verify exact filename off disk at landing — the ghost-requested_by lesson, thrice paid)
**Companions (cite, don't restate):** RULING-046 (descriptor tokens — the contract seed) · RULING-031 §5 (seam-2 replay) · RULING-018 (token-as-code) · RULING-002 X5 (the two moats) · RULING-022 + the char-assets/acting charters · RULING-019 (sfx id contract) · the stream-instruments home ruling (the public/private boundary precedent) · SPARRING-MEMO-EP01-POSTRENDER-01 (the engine features in flight).

## 0 — THE TARGET, RULED AS THE FRAME (the operator's north star, now written down)

**ducktyper becomes THE ENGINE: a standalone, versioned, deployable repo containing zero
brand code and importing zero brand.** Brands — sovereignagents first, a friend's
universe, third parties — are TENANT REPOS that depend on a published engine version and
supply exactly two things: **a descriptor** (settings) **and content**. The dependency
arrow inverts from today's engine→brand leak to tenant→engine, one-way, forever. The
enforcement is mechanical and that is the entire point: once the engine repo physically
holds no brand, a little Claude CANNOT inject brand into it — the compiler and the repo
boundary enforce what doctrine prose never reliably can. Mechanize-then-compress, applied
to the org's biggest rule.

## 1 — THE FOUR-RING MODEL (what lives where; the D.1/D.4 answers)

**RING 1 — THE ENGINE (repo: ducktyper).** The IR schema + compiler; the render pipeline
(Remotion-as-camera, determinism doctrine intact); @sa/motion + the acting-primitive
system INCLUDING the physics-personality PARAMETER SLOTS (the slots, never the
constants); the staging/scene engine and the EP-01 aftermath programs (L3 collision
gates, the exposition-surface layer — built brand-free from day one, see §6.3); bubble,
caption, diagram, emanata primitives; the prop-class idle system; **the DESCRIPTOR
SCHEMA + validator + fail-closed loader** (the tenant API's type home); the
asset-registry FRAMEWORK (the AG pattern: manifest contract, fingerprint, freeze —
the mechanism, never the assets); the CLI (`engine validate-descriptor`, `engine
doctor`, render targets). Plus one **built-in REFERENCE BRAND** — deliberately plain,
obviously fake, dev-only — so engine CI and onboarding examples never need a real
tenant.
**RING 2 — THE DESCRIPTOR (the tenant API; versioned contract, not a repo).** One
schema: brand identity (fail-closed id — existing behavior, kept); typography (family
refs + the RULING-046 weight vocabulary — the seed grows into the whole surface);
palette + color roles; the motion-personality table (per-character easing constants —
"personality is an easing curve" becomes literally a tenant setting); the voice map
(character → audited voiceId); the character manifest reference (art, anchor sheets,
puppet specs — tenant-hosted, engine-read); prop/biome sets; format/surface enablement;
ratios + safe-zone config; **asset roots** (so no tenant inherits SA_MEDIA_ROOT
conventions — the per-machine vault becomes a per-tenant setting). **The completeness
bar that defines "done": a full brand is expressible with ZERO engine changes.** That
bar IS the product boundary between settings and engine — anything a second brand would
need engine code for is either a missing descriptor field or genuinely engine.
**RING 3 — TENANT REPOS (one per brand).** Descriptor + assets + content + a pinned
engine version + thin config. sovereignagents is TENANT #1 — the org dogfoods its own
product, which is both the migration test and the sales demo.
**RING 4 — ORG/OPS (private, unchanged).** The relay machinery, sow-lint, the
stream-instruments home. Already split by the ruling I co-signed tonight; this directive
extends the same public/private discipline one ring out.

**Characters (D.4, the collision resolved before char-assets builds the wrong layer):**
the FRAMEWORK is engine — rig schema, puppet-spec type, anchor-sheet schema, the acting
verbs, the registry pattern, the personality PARAMETER system. The INSTANCES are tenant —
Quackster's SVGs, the bibles, the voice ids, the easing constants, every blessed asset.
The char-assets and acting charters each gain ONE boundary line at spawn (§6.2): build
mechanisms into engine packages, instances into brand space. Cheap now; a repo-surgery
later.

## 2 — DISTRIBUTION (D.2, ruled with one fork reserved)

**Primary: versioned package(s) + a TENANT TEMPLATE REPO.** A new brand = clone the
template, fill the descriptor, drop assets and content, pin the engine, run `engine
validate-descriptor` + `engine doctor`, render. This matches how this org already
operates (repos + relays + gates) and is the shape a non-engineer can be walked through.
**Secondary: a render-runner container image** for CI parity (the D1 fresh-worktree
type-starvation scar says environment drift is real — bake the producer steps into the
image so a tenant's first render works). **Deferred: a hosted render API** — real
product, real server costs, a business decision priced on tenant demand, not now.
**Reserved for the operator (§8.2): open-source vs licensed.** The architecture is
identical either way — the QuackVerse public/org private split is the practiced
precedent for both postures.

## 3 — MULTI-TENANCY MECHANICS (D.3)

Isolation is BY REPO — the strongest, simplest boundary, and the one this org already
lives. Versioning: **engine semver governs**; the IR SCHEMA_VERSION rides engine
releases; the descriptor's major is tied to the engine's major — three version axes
collapsed to one governing number, stated once here so no stream invents a fourth.
Tenants PIN; a breaking descriptor change is an engine major with a migration note —
the schema_rev/era-aware-lint pattern applied to tenants (a descriptor authored against
engine v2 is validated against v2's rules, and staleness is a flag, not a mystery).
Tenant assets live in the tenant repo (or its vault), referenced by manifest paths in
the descriptor; the engine READS, never embeds, never caches across tenants.

## 4 — THE EXTENSIBILITY SURFACE (D.5 — what a friend supplies)

Descriptor + assets + content. Nothing else, ever. Onboarding = the template repo + the
reference brand as the living example + the two CLI gates. The onboarding cost is
MEASURED in operator-minutes exactly as EP-01 was (the integer discipline applied to
tenancy): tenant #2's onboarding files its own measurement, and that number is the
product's honesty metric. The LLMaLS boundary rides the same line: the ORCHESTRATOR and
specialization framework are engine-adjacent; the personas, bibles, and gold sets are
tenant — a tenant brings its own cast's taste, and the trust/eval machinery serves them
exactly as it serves ours.

## 5 — THE MIGRATION: STRANGLER, NEVER BIG-BANG (the road, with its gates)

**Phase 0 — FENCE (this week, rides Master's C.1/C.2 which I endorse as written):** the
one-rule broadcast + the dependency-direction lint in monorepo CI (engine package group
imports no brand package group). The H0 count (53 sites, rev-v, GROWING) becomes the
burndown metric — measured at lint-landing as the baseline, never estimated. New leaks
become unmergeable the day the lint lands; that alone stops the daily deepening.
**Phase 1 — INVERT IN PLACE:** engine packages take brand via descriptor/context
injection (the @sa/brand adapter + RULING-046 tokens are this work already in flight —
the streams were building the right thing without the destination named). Burn down the
site count. **Gate: the dependency lint green with ZERO exceptions = split-ready.**
**Phase 2 — HARDEN THE CONTRACT:** descriptor v1 expresses sovereignagents completely
(test 1), and expresses the REFERENCE BRAND as a genuinely different second brand
(test 2 — second-instance exposure: the second tenant reveals every assumption the
first can't see; this is the org's own doctrine pointed at its own product).
**Phase 3 — EXTRACT:** engine to its own repo (history-preserving mechanics are
Master's — subtree/filter both viable), versioned publish, sovereignagents re-created
as tenant #1 consuming the published artifact. A discrete window Master schedules at a
quiet cadence moment — this is the only phase that touches everyone at once.
**Phase 4 — PROVE TENANCY:** tenant #2 onboards via the template path; its
operator-minutes measurement files; the descriptor gaps it exposes become v1.x work.

## 6 — THE FLEET WORK PLAN (Master sequences; one line per actor)

1. **Master, this week:** land C.1 (the one-rule broadcast) + charter C.2 (the lint) —
   the single highest-leverage act available, exactly as the seed says. Then the
   sequencing ruling folding this directive's phases into the merge queue (031) and the
   standing board.
2. **Mid-flight streams touching the seam — one boundary line each, delivered at next
   contact:** char-assets + acting (mechanism→engine, instance→tenant, §1); sfx-vault
   (the 019 id contract becomes part of the engine's asset-manifest contract — ids are
   framework, files are tenant); worldprops/DG/SB (their primitives are engine — take
   brand only via descriptor tokens, never direct imports); llmals (orchestrator
   framework vs tenant personas/gold, §4); hud (templates are engine, brand values
   descriptor-fed). Streams keep building — the line AIMS them, it does not halt them.
3. **The EP-01 aftermath programs (postrender memo §1–2) build ENGINE-side from
   birth:** collision gates, the exposition surface, kinetic captions — all take brand
   via descriptor. No rework later because they were never coupled.
4. **Charter the split as TWO streams, sequenced:** CONTRACT (implements descriptor v1
   + the loader + the two CLI gates + the reference brand; opens at Phase 1's midpoint)
   and EXTRACTION (executes Phase 3; opens only at the Phase-1 gate). One stream doing
   both would hold the extraction hostage to contract iteration.
5. **The one law prices everything, unchanged:** no phase preempts content. Phases 0–2
   ride work already in flight; Phase 3 is scheduled, never ambient.

## 7 — RISKS, NAMED SO THEY ARE PRICED

(a) Fresh-worktree fragility multiplies at extraction (the D1 scar) — the engine's CI
and the container image carry the producer steps from day one. (b) The two-desktop
vault/symlink machinery must not leak into the tenant contract — asset roots are
descriptor fields (§1 Ring 2). (c) Version-axis sprawl — collapsed to engine semver
(§3), stated once. (d) Mid-flight collision — mitigated by §6.2's one-line aims and the
Phase-0 lint, which together cost days and save the rework the seed correctly fears.

## 8 — RESERVED FOR THE OPERATOR (ratify or veto; the design holds under any answer)

1. **THE MOAT RE-STATEMENT (the strategic heart of this).** RULING-002 X5 named two
   moats: the engine's character-life FEATURES, and cast-as-IP + taste + the verifier.
   Making the engine a product deliberately OPENS the first moat — it becomes the thing
   sold/shared. The defensible moat concentrates in the second: the cast, the taste
   ratchet, the relay operating system, and the eval machinery no tenant can copy by
   forking code. R-MG5's clause ("character-life never ported in a form that could
   carry a third party's brand") is SUPERSEDED IN PART by this target and needs your
   explicit word — this directive proposes the re-statement; only you ratify a moat.
2. Open-source vs licensed distribution (§2).
3. The descriptor as THE product boundary (§1 Ring 2's completeness bar).
4. Tenant #2's identity and timing (Phase 4's trigger).

*One line for the fleet: the engine is the stage, the descriptor is the settings, the
tenant is the show — and the day the repos split, the org's biggest rule stops needing
to be remembered, because it will be impossible to break.*

Half-doors honestly labeled. Read the bytes. File the act.

— Sparring · 2026-07-22
