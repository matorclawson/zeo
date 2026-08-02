---
sow: doctrine-recon
project: ducktyper
rev: a
n: 1
schema_rev: 12
created: 2026-07-14
updated: 2026-07-14
supersedes: none
status: FINDING
lifecycle: RECON
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
branch: main
last_host: riverar
last_head_sow_repo: 6757acda19eef421012a351cfc75336543cf8888
last_head_work_repo: 6757acda19eef421012a351cfc75336543cf8888
issue_first: true
ledger:
  - claim: "prior-art-documented — Loopy Louie / Narration Engine / worldprops as the SOW corpus specifies them (DECIDED vs PROPOSED vs STUCK), with divergences + convergences against Directive 2, each byte-cited; Directive-2-side cites are charter-paraphrase because Directive 2/2a have no bytes in the corpus (finding 0)"
    state: FINDING
    commit: "self — the commit landing this file; content-address it via: git log -1 -- sow/doctrine-recon/DOCTRINE-RECON-SOW-01-prior-art-finding.md"
    check: "every corpus-side claim carries a <file>:<section|line> citation a reader can grep and find; the citation set IS the falsifiable proof; Directive-2-side claims are explicitly marked charter-paraphrase (sow/doctrine-recon/Charter-DOCTRINE-RECON-prior-art-recon.md) pending the directive bytes"
    gate: "none — read-only doctrine recon; the citations are the ground"
---

# DOCTRINE-RECON SOW-01 — prior-art FINDING: Loopy Louie, the Narration Engine, worldprops

**Created:** 2026-07-14 · **Last-updated:** 2026-07-14 · **Status:** FINDING (read-only recon; Master then Sparring adjudicate)

Method: content-grep of the whole corpus (concept names + Directive-2 alias sweep), then targeted section reads. Chat history was used only as a lead-generator; nothing below is cited from chat except where the ABSENCE from the corpus is itself the finding.

## FINDING 0 — the adjudication target has no bytes (blocking caveat on every DIVERGENCE row)

Directive 2 and Directive 2a exist NOWHERE in this repo as files: `grep -ril "directive 2" sow docs` hits only this stream's charter; a filename find for `*directive*` returns nothing. Every "Directive 2 says" below therefore cites the charter's paraphrase (Charter-DOCTRINE-RECON-prior-art-recon.md), not the directive. Per §CHANNEL-DISCIPLINE this is itself a finding: the document the fleet is about to adjudicate against is not in the durable record. RECOMMENDATION (surfaced, not ruled): land Directive 2/2a as files before or with the adjudication, and re-check this finding's DIVERGENCE rows against the real bytes.

## CONCEPT 1 — Loopy Louie

**What the corpus says it IS (all prior art lives in sow/master/; zero hits in any stream chain):**

DECIDED:
- D1. Definition + the freeze line. "Loops of models proposing and judging until a loop closes, then advancing. The instant a decision is made and aligned, it freezes into the IR." — SOW-Rev-38-Master-Document.md:84 (§2); carried verbatim at SOW-Rev-39-Master-Document-Rev4-editorial-adoption.md:53. Louie is the decision layer ABOVE the freeze; downstream is a compiler.
- D2. The track's minting + seed. SOW-Rev-31-Master-State-Kanban.md:96 and :130 (§4.8): LL grows @sa/narrative-author's suggest->stage->emit->freeze seed into a multi-model propose/critique/iterate writers' room that converges then freezes; held OFF the render path by the purity boundary; arc-fit judging depends on CA.
- D3. THE SPECTRUM RULING (the governance that must survive any reframing). SOW-Rev-38-Master-Document.md:293 (§13.8): thin end = brief->moments->freeze [CADENCE]; deep end = the living-cast writers' room [LONG, buffer-gated], "the most dangerous item on the board — its grandeur reads as urgency"; the first question for any proposed Louie work is WHICH END. Ratified through DuckTyper-Floor-vs-LongRoad-Task-Sort.md:76-83 (§3) into the three-bucket preemption order (:104-105), which the doc's footer feeds into Rev 33.
- D4. Constraints binding Louie agents: the Margin Rule as encodable constraint ("a Loopy Louie agent must be unable to drop a character onto a receipt") — SOW-Rev-38:116 (§4.4), SOW-Rev-31:148 (invariant X). Freeze-is-sacred invariant #11 — SOW-Rev-38:226.
- D5. The resolver layer is "Loopy Louie's spatial arm" — SOW-Rev-38:521 (§27.6): LLM intent -> Kiwi placements -> GP trajectories -> verifier -> frozen fingerprinted coordinates; renderer never calls a solver.
- D6. Script synthesis by Louie sits at the PHASE-5 ONE-SHOT HORIZON — SOW-Rev-38:466 (§25) + :311 (§14 Phase 5): research, buffer-gated, blocks no revenue, the §25 collision experiment must run first.
- D7. Currency: the Rev-39 chain compresses Louie to one line BUT states "Phases 2–5 ... carry forward unchanged, all behind §7/§7.1" — SOW-Rev-39-...-Rev4-editorial-adoption.md:141. The Rev-38 detail is live by pointer, not dropped.

PROPOSED (raised, not ruled — and mostly living in CHAT, not the corpus: a channel-discipline flag):
- P1. Converge-or-surrender (bounded iterations; on non-convergence escalate with diagnostics, never commit the least-bad try), the hard-reject (deterministic diagnostics) vs soft-critique (judge) split, and episodic-memory-as-loss-signal ("the gold set is a byproduct the loop deposits") were developed in Master/LLMaLS chat threads. Corpus grep for "writers' room|round budget|dissent" outside sow/master/ is EMPTY. The nearest SOW landing is sow/llmals/ls-10b-trust-query-spec.md (present; filename + the rev-z carry-forward line "trust accumulation / emphasis-flip" at SOW-phase-ls-llm-language-server-rev-z.md:57 are the citations; not deep-read this recon).

STUCK: nothing recorded as BLOCKED or open RULING-REQUESTED on Louie. Its deep end is a CHOSEN wait ([LONG], buffer-gated) — HELD-shaped, healthy, by ruling D3.

**Against Directive 2 §8 (charter-paraphrase: three nested loops script/staging/render; halt = gates-green + no-veto + budget; "best possible" banned; dissent ledger; taste ratchet):**
- CONVERGENCE C1: an iterating propose/judge loop that halts and freezes = D1 exactly. "Best possible banned" converges with SOW-Rev-38:90 (the freeze disciplines the operator's perfectionism).
- CONVERGENCE C2: the taste ratchet (operator spot-check disagreeing with green gates -> a new countable check) is the corpus's instrument-vs-ground meta-lesson (SOW-Rev-38:321, §15) mechanized; same shape as EDITORIAL-DESIGN's numeric-gate/perceptual-budget split (EDITORIAL-RECON-SOW-01-findings-rev-k.md:83-89).
- EXTENSION E1 (no prior art, not a contradiction): the three-loop decomposition (script/staging/render), the explicit halt triple, the dissent ledger. The corpus never decomposed Louie's loops or specified a round budget/dissent mechanics.
- DIVERGENCE X1 (the one to adjudicate): the SPECTRUM + BUFFER GOVERNANCE (D3) is a Master/operator RULING. The charter's Directive-2 summary carries no [CADENCE]-vs-[LONG] split and no buffer gate. If Directive 2 charters near-term build of the full three-loop system, it re-opens a ruled fork and contradicts "the most dangerous item on the board" (SOW-Rev-38:293) + the preemption order (Floor-vs-LongRoad:104-105). If it preserves the split, X1 dissolves into E1. Cannot be resolved without Directive 2's bytes (finding 0).
- DIVERGENCE X2 (definitional, small): corpus-Louie iterates over decisions into the IR at ONE freeze line (D1); a render loop (Directive 2's third loop) iterates over something the corpus calls the verdict, not a decision — whether "render loop" means pre-freeze staging iteration against stills (compatible: the per-stage locks idea) or post-freeze re-render churn (contradicts invariant #11) is ambiguous IN THE PARAPHRASE; quoted as ambiguous, not resolved.

## CONCEPT 2 — the Narration Engine

**Prior art under this name or any alias: NONE.** `grep -ril "narration engine"` -> only this stream's charter. Alias sweep (five-beat, structure library, hero's journey, five-question, script writer, narrative/story structure) -> only the charter. The "spine" hits are false positives: EDITORIAL's density-lint walker spine (EDITORIAL-RECON-SOW-01-findings-rev-k.md:76-81) and the master chain's "meta-lesson (the spine)" (SOW-Rev-38:321). The five-question spine the charter attributes to prior discussion HAS NO CORPUS HOME under any probe run — if it was specified, it was specified in chat (channel-discipline flag) or under a name not probed; listed as NOT-FOUND, not as absent-with-certainty.

**Adjacent DECIDED machinery a Narration Engine must reconcile with:**
- A1. The LS selection contract, SHIPPED + ruled: "the model selects verbatim-verified spans and labels intent; it never authors prose" — SOW-phase-ls-llm-language-server-rev-z.md:3 (§F.2(a) as-built; 923 reproduces byte-for-byte in-gate). Governs the brief->moments seam: closed per-brief enums, verbatim-substring selection, the model points.
- A2. Pipeline position: STAGE A (authoring, brief->moments) is "MANUAL/SEED (T15 agent unbuilt)" — SOW-Rev-38:172 (§8 map). Upstream script ACQUISITION is deliberately open — SOW-Rev-38:96 (§3).
- A3. Script SYNTHESIS is parked at Phase 5 (D6 above). IR-authoring rules that would bind any structure-library design: canonical-single-form, named semantic primitives, reasoning-channel-then-freeze, few-shot exemplars — SOW-Rev-38:348 (§16 IR-design rules).
- A4. Name-collision watch: a real package `@sa/narrative-engine` exists in the platform repo history and `@sa/narrative-author` is the live suggester package (rev-z passim). A doc-level "Narration Engine" naming a THIRD thing invites the same-name-different-design failure this stream exists to catch. Flagged for the adjudication to name explicitly.

**Against Directive 2 §6/§7 (charter-paraphrase: orchestrator selecting narrative structures from a library keyed to content type; Script Writer specialization):**
- CONVERGENCE C3: structure-selection-from-a-closed-library is the LS selection doctrine applied one level up — constrained vocabulary, model selects, validation against the closed set (A1, A3). The SHAPE is on-doctrine.
- DIVERGENCE X3 (governance): a near-term Script Writer that AUTHORS scripts moves Phase-5 work (D6) into the present without a recorded buffer-earned ruling, and sits in tension with A1's ruled posture at the adjacent seam ("it never authors prose" — ruled for the suggester; authoring UPSTREAM of the brief is not literally covered, but the doctrine's direction is uniform). Needs an explicit ruling: is Directive 2 re-phasing D6, or adding a pre-brief authoring stage outside LS's seam? Both sides cannot be cited until finding 0 resolves.
- NOVELTY N1: the structure library itself (five-beat, problem/solution, etc.) and content-type-keyed selection logic have zero ancestry — green-field, nothing silently overwritten.

## CONCEPT 3 — worldprops

**What it actually is:** the World Props & Scene System stream — scene STAGING (props, depth, atmosphere, weather, placement) for the comic engine; "the layout-artist crew member, finished" (sow-phase-wp-world-props-rev-a.md:22). It is NOT an asset-manifest system: "manifest" has ZERO hits across the entire 24-file chain.

DECIDED (each a Master ratification or shipped+render-verified state):
- W1. Target architecture: pure core contract PlacedProp[] + SceneSpec; per-backend prop catalogs; z as a pinned exported contract; characters as first-class scene inputs (repulsors + saturation ceiling) — rev-a:56-77 (§4).
- W2. The Paper Mario depth model (operator-supplied governing mental model): depth d in [0..1] drives y-on-plane, scale, stacking; "the spread IS the depth" — rev-e:57-107 (§B). Superseded Rev B's slot-recipe framing by naming what the slots are FOR.
- W3. The scene-director arc, CLOSED: three bricks (atmosphere-per-variant 80aff67e; weather 9c706f18+bf116981; the director dbe743c3+57512ccd+44a45697) unified into the VARIANT_MAP recipe table {anchored, suspended, orbital, atmosphere, weather} — rev-q:186-210 (§E). Option 1 RATIFIED with the layering principle "core owns the recipe (WHAT), the render layer reads and PAINTS it"; Options 2/3 rejected — rev-q:30-54 (§A). A directive re-introducing coordinated per-layer maps would RE-OPEN this ruled fork.
- W4. The `fixed` recipe slot (director owns fixed-element placement), ratified with the corrected slot type (preserved {kind,y,opacity} values; composed RNG-consuming outdoor groups stay named compositions) — rev-t:51-78 (§D); landed per rev-u:216-222 (§F DONE list).
- W5. The two-worlds rule (PHYSICAL vs ETHER vocabularies; category-LEAK not junk; membership by placement+proportion; floorTreatment as the registry; relocation-not-deletion, three banked instances) — rev-u:249-260 (§G).
- W6. Rev R the self-correction exemplar, confirmed on bytes: the office-cityscape overclaim named plainly, render-before-claiming restored — rev-r:29-44 (§A).
- W7. Forward placement roadmap: PlacementSolver interface with hand-rolled + Kiwi adapters, diff as the experiment; buffer-gated; §25 collision experiment FIRST; spike before migration; solved coords baked+fingerprinted above the freeze — rev-u:263-297 (§H).

PROPOSED: the render-geometry instrument as a shared cross-track tool ("re-surfaced, now PROVEN") — rev-k:108 (§C header; header-level cite, section not deep-read this recon). Charter's Phase-2 synthesis names it the "work we could not continue" class — still unruled as far as this recon found.

STUCK (the recorded blockers — where we will block again if forgotten):
- S1. THE BIG ONE: the WP integration merge is LANDED-BUT-HELD at platform seam cc37df4c, UNPUSHED, pending Master's ruling on the gate finding — the foundation's TRUE red baseline is 19 not 7 because root `npm test` fail-fasts across workspaces and every prior gate run undercounted — rev-u:123-163 (§C), writeup MASTER-WRITEUP-twelve-reds-gate-method.md. Three asks open as-written: confirm baseline 19; assign the office-hours suite-LOAD failure; fix the gate method. STATUS AS-WRITTEN in Rev U — verify against the live platform repo before building on it (this recon did not).
- S2. Held placement-quality work (rng partition + PatchPanel) STASHED on feat/wp-world-props, stash@{0}, backup branch wp-prerebase-backup-2d6cd6bd — rev-u:128-131 (§C).
- S3. Owed/open smaller: office CeilingGrid re-cut (GROW-1); marketplace skyline-depth float (design-note owed); R3 cropped-atom clamp re-judge (no 03c beat ever rendered) — rev-u:223-241 (§F).

**Against Directive 2 §5 / 2a §0 (charter-paraphrase: asset manifest; character-life "moat"; staging engine):**
- DIVERGENCE-OR-RENAME X4 (the central worldprops adjudication): "asset manifest" has no worldprops ancestry. The corpus's manifest-SHAPED prior art is AG, the asset generate-and-freeze loop: genAI proposes -> operator blesses -> fingerprint + register -> frozen -> deterministic; the fingerprint/freeze step is load-bearing; touches @sa/assets, design-first — SOW-Rev-38:295 (§13.9), :226 (invariant #11), :346+:359 (§16). If Directive 2's manifest IS this registry under a new name, say so explicitly so AG's rulings carry; if it is a per-scene asset LISTING, it overlaps the recipe table, which already owns "what the scene contains" (W3/W4) — a fork to adjudicate, not silently duplicate.
- MAPPING NOTE X5 (character-life): worldprops' character-awareness is GEOMETRIC (W1: repulsors, bands). The character-LIFE ancestry is the CA track — canon discipline [FLOOR], autonomous memory-consuming agent [LONG] — SOW-Rev-38:291 (§13.7); the "moat" language in the corpus is cast-as-IP + taste + the verifier (SOW-Rev-38:391, §21; §26). A directive calling character-life "the moat" is compatible but should cite which moat it means.
- CONVERGENCE C4 (staging): a staging engine keyed by scene/content type selecting props/atmosphere/weather IS the shipped scene director (W3) + the ruled forward path (W7). If Directive 2's staging engine is designed fresh, it must land ON these or explicitly supersede them with the reasons carried.

## CORPUS-HYGIENE FLAGS (circle of control: flagged, not fixed)

- H1. Directive 2/2a: no bytes (finding 0).
- H2. DuckTyper-Engine-Doctrine v0.2 — "the full document" that v0.3 amends and depends on — is NOT in the repo (only the v0.3 amendment is). The chain of the canonical vision doc is broken at its root.
- H3. Four Rev-39 Master Document variants all self-declare ACTIVE & AUTHORITATIVE; last-commit dates say Rev4-editorial-adoption (2026-07-11) is newest and Rev3/Rev4 self-declare supersession of the plain draft — but no file carries a SUPERSEDED-BY header (§5/§13). A reader can pick the wrong canon.
- H4. Channel discipline: Louie's richest design thinking (converge-or-surrender, episodic memory, two return paths) and the five-question spine live in chat, not the corpus (P1, Concept-2 note). If they are canon, they need SOW homes.

## RESUME POINTER

This FINDING goes to Master, then Sparring, for adjudication of X1-X5 (and ratification of C1-C4, E1, N1). The single prerequisite to a clean adjudication is resolving finding 0 (land Directive 2/2a as bytes) and re-checking every X row against them. A follow-on rev of this SOW (rev b) should record the adjudication outcomes and mark each X row RULED with the ruling. Nothing here rules anything; every classification is falsifiable by grepping the cited file:line.
