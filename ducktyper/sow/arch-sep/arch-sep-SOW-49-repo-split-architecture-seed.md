---
sow: arch-sep
project: ducktyper
rev: y
n: 49
schema_rev: 14
created: 2026-07-22
updated: 2026-07-22
supersedes: x
status: RULING-REQUESTED
lifecycle: ESCALATION
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
branch: main
last_host: riverar
last_head_sow_repo: 148bfc3
last_head_work_repo: 148bfc3
issue_first: true
ledger:
  - claim: the-repo-split-goal-is-UNWRITTEN-in-the-corpus
    state: FINDING
    commit: sows@148bfc3
    check: "Read this session to EOF: RULING-018, 031, 033, 038, 046 + the three boot docs. EVERY one frames 'separation' as intra-monorepo decoupling (token seam, @sa/brand adapter, descriptor tokens). NONE names repo EXTRACTION, dependency INVERSION (brands import engine), a deployable standalone engine, or multi-tenant/third-party consumers. The operator's actual north star (2026-07-22, this chat) has no charter, ruling, or SOW behind it - the org has been grinding the intermediate step with the destination unmapped."
  - claim: the-dependency-direction-is-currently-WRONG-engine-imports-brand
    state: FINDING
    commit: ducktyper@5cfe8ea4
    check: "rev-w trace: engine packages (comic-primitives, episode-visuals, comic-episodes) import brand values (fonts.display etc.) - the arrow points engine -> brand. The target INVERTS it (brand -> engine, one way). The H0 finding (rev-v: 53 >700 sites across 7 packages) is one instance of the leak class, and it is GROWING as mid-flight streams add code - the tell that the coupling deepens daily while unfenced."
---

# SOW - arch-sep rev y - RULING-REQUESTED: seed the engine/brand REPO-SPLIT architecture round (Sparring designs, Master sequences)

**Created:** 2026-07-22 - **Last-updated:** 2026-07-22 - **Status:** RULING-REQUESTED

> OPERATOR-DIRECTED escalation (2026-07-22). The operator named the real north star: **ducktyper
> becomes its own engine repo; brands (sovereignagents, and others) are SEPARATE consumer repos
> that IMPORT the engine and supply settings + content; the engine is deployable so external users
> - a friend's universe, third-party social - build their own stories on it.** This is above my
> auditor grant (RULING-038: read-only, brand-seam, sunsets at R-G4) and above a little Claude's
> layer entirely. It is authored ONLY as the SEED for the architecture round: it proposes nothing
> binding, adjudicates nothing, and self-charters nothing. Sparring designs; Master sequences and
> charters; the operator ratifies. Two work orders below, each self-contained.

## A. The target, in one frame (the operator's vision, reflected - not decided here)
Today brand leaks INTO the engine (rev-w: engine packages import `fonts.display`; the H0 53-site clamp is one instance). The target **inverts the dependency and splits the repo**:
- **ducktyper (engine repo):** contains NO brand code, imports NO brand. Exposes a contract - a brand/settings descriptor schema + a render/pipeline API that takes `(descriptor + content) -> output`. Deployable standalone.
- **Brand/tenant repos (sovereignagents, a friend's universe, a third party):** each DEPENDS ON the published engine, supplies its own descriptor (fonts, colours, weights, voices, characters) + content, and never forks the engine.
- **The enforcement is MECHANICAL, which is the whole point:** once the engine repo physically holds no brand and imports none, a little Claude CANNOT inject brand where it does not belong - there is nothing to inject into. A dependency lint (`engine imports no brand`) + the repo boundary IS the doctrine, enforced by the compiler, not by a human remembering a rule. Mechanize-then-compress at the largest seam in the org.

## B. WHY NOW - the mid-flight fleet is the urgency
Many little Claudes are mid-flight. Two live risks compound daily: (1) streams touching engine packages keep ADDING brand coupling (the H0 site count is growing, ledger 2) - deepening exactly what the split must undo; (2) streams build toward the monorepo shape, so work done today may be rework once the direction inverts. The cheapest mitigation does NOT halt anyone (section C.1-2). Every day the target stays unmapped, the fleet grinds intermediate work the split will change.

## C. WORK ORDER - TO MASTER (sequencing + the immediate cheap win; Master rules + charters)
1. **Broadcast the target + the one rule NOW** (a notice/ruling, one line): *engine packages import no brand; brands import the engine.* This aims the mid-flight fleet before the full design lands - cheap, immediate, stops new leaks.
2. **Add the dependency-direction lint as a gate NOW, inside the monorepo** (pre-split, mechanical, survives the extraction unchanged): fail CI if an engine package imports a brand package. This is the single highest-leverage act available today - it fences the leak while the design proceeds. (Advice, not a directive - Master rules.)
3. **Sequence the road against the live fleet:** decouple (in-flight: seam-2 replay RULING-031 s5, the @sa/brand alias, RULING-046 descriptor tokens) -> harden the descriptor contract -> lint the direction -> extract the engine repo + publish a versioned artifact -> generalise to multi-tenant. Order it against the merge queue, the arch-sep revival (R-G4), and the char-assets charter so streams stop colliding.
4. **Charter the architecture stream(s).** This concern outgrows arch-sep; it needs its own stream(s) with a real charter, not a closed auditor's chain (section F).
5. **The coordination guard:** name which mid-flight streams touch the engine/brand seam and hand them the target so they build toward it, not away from it.

## D. WORK ORDER - TO SPARRING (the architecture DESIGN; Sparring's org-scope layer, per BOOT-SPARRING)
The hard questions are design, not sequencing - Sparring owns them (strategy layer), with the operator:
1. **The engine/brand CONTRACT = the descriptor as the tenant API.** RULING-046 already moved weight vocabulary into the descriptor - that is the seed. Design the descriptor to the point where a full brand is expressible WITHOUT engine changes. Its completeness boundary IS the product boundary: what is "settings" (brand-configurable) vs "engine" (fixed).
2. **Distribution model:** is the engine a published package, a container image, a hosted API, or a template repo people clone? This decides how a friend/third party consumes it.
3. **Multi-tenancy:** isolation between tenants, engine versioning/compat (brands pin versions; how do breaking changes propagate?), where a tenant's assets (fonts, voices, characters, content) live so the engine reads them without embedding them.
4. **Character ownership:** is a character an ENGINE framework (shared) with brand-supplied instances, or brand-owned? This collides with the char-assets + acting charter - resolve the boundary before that stream builds the wrong layer.
5. **The extensibility surface** for Helen / third-party social: the minimal thing a non-engineer supplies (descriptor + content) and the onboarding path that never touches engine code.

## E. What this SOW does NOT do
- Adjudicates nothing; proposes no binding decision. Section A is the operator's stated target reflected; C/D are decisions posed to the layers, not resolved.
- Does not self-charter a stream (C.4 asks Master to). Does not design the contract (D is Sparring's).
- Exceeds my auditor grant (RULING-038) - filed only under direct operator direction, the same route rev-u used for the auditor role itself. The binding artifacts are Sparring's directive and Master's ruling + charter.

## F. Scope + home honesty
This is an ORG-scope, cross-fleet concern sitting in a single stream's dir - the OPEN SEAM BOOT-MASTER s4 already names (an org act under `<project>/<category>/` has no proper home). Master re-homes it on charter. And it REOPENS the arch-sep chain with a new, larger question one rev after rev-x's clean closeout (RULING-046 s6's "zero open questions") - that is correct: a genuine new operator-directed question legitimately adds one, and it dwarfs the auditor arc that just closed.

## G. Channel audit (section 9)
The target, the fleet-risk finding, and both work orders are filed HERE, not in chat. The chat exchange that produced this (the operator's north-star statement + the target diagram) has its durable form in this SOW. Both ledger findings reproduce from their checks.

## H. Resume pointer
- **Owed by Master:** a notice/ruling broadcasting the one rule (C.1), a lint-gate ruling (C.2), a sequencing ruling (C.3), and an architecture-stream charter (C.4).
- **Owed by Sparring:** an architecture design directive answering D.1-5 (org-scope, its layer).
- **Citations:** RULING-038 (the grant this exceeds), RULING-046 (the descriptor-token precedent = the contract seed), `ducktyper/RULING-031`/`ducktyper/RULING-033` (the sequencing law the split must respect).
- **Chain, newest-first:** rev-y (this, the repo-split seed) -> rev-x (closeout) -> rev-w (face trace) -> rev-v (H0 grep) -> rev-u (occupation request) -> rev-t ... rev-l.
- **The auditor role stays read-only** (RULING-038) until R-G4; this escalation does not change that - it hands the architecture to the layers that own it.

- ARCH-SEP-7, 2026-07-22
