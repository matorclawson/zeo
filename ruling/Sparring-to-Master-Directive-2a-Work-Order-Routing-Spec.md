# SPARRING → MASTER — DIRECTIVE 2a: THE WORK-ORDER ROUTING SPEC (+ asset-rule amendment)
**Created:** 2026-07-14 · **Last-updated:** 2026-07-14 · **Status:** ACTIVE — amends Directive 2 §5; extends §7/§9
*Answers the operator's routing question ("how does LLMaLS know what it's producing?") and corrects the asset-manifest rule per operator ruling. The ASCII diagrams are the canonical visual — paste-safe through the relay.*

---

## 0. AMENDMENT to Directive 2 §5 — the asset manifest is a checkpoint, not a ceiling (operator-ruled)

My prior rule over-constrained: "the staging engine composes ONLY against the manifest" would mean no story ever demands an asset that doesn't exist — and unconstrained stories are the ONLY mechanism that discovers the library's gaps. Corrected rule, two modes:

- **L2 (script): DREAM FREELY.** Scripts may demand anything — Super Mator with a cape, a new biome, a new pose. No manifest constraint at the writing layer.
- **L3 (staging): RECONCILE.** Every asset reference validates against the manifest. A miss produces a structured **ASSET REQUEST** routed to the operator's art-director batch (weekly default), with exactly two outcomes: **APPROVE** → asset is generated (nano-banana frames, curated, loaded) and enters the library permanently; **REJECT** ("this isn't gonna work") → the piece re-stages within the manifest. Never a silent substitution, never a mid-pipeline stall — the piece either re-stages now or waits for the batch.
- **Render lint unchanged and absolute:** nothing renders with an unresolved asset reference.
- Reframe for all streams: **the asset request is the library's growth mechanism, not an error.** A healthy pipeline generates a steady trickle of them early, decaying as the library compounds. Zero asset requests over many pieces is itself a smell (scripts converging on the safe and same).

Also operator-ratified: the five-question spine carries the comic-episode lane for roughly the first 50 episodes; extending the narration library beyond it is a FIRST-OF-KIND event with full gating when it comes. And confirmed ground: moments-markdown linters already have work behind them — the lint pack builds on that, not from zero.

## 1. The routing principle (one sentence)

**LLMaLS never infers the format from the text — the format is DECLARED in a work order at L1; for bare inputs, LLMaLS's first act is to PROPOSE a work order, and that proposal is what the operator's L1 gate approves.** Classification exists as a proposal to a human, never as a silent decision. No manuscript is ever "just text" inside the pipeline.

## 2. The work order (small, mandatory, machine-checkable)

```yaml
work_order:
  format: hud | comic-episode | comic-slides     # WHICH LANE
  tier: 1 | 3                                    # HUDs only (the production ladder)
  registry_key: product-update | clip-commentary | interview-learnings |
                monologue | community-update | question-episode | ...
  novelty: template-run | first-of-kind          # decides the gate depth (Directive 2 §4)
  inputs: [facts | script | recording | external-artifact | topic | producer-note | receipt-ref]
  producer_note: "history not literature; lighthearted"   # optional, operator voice
```
Lintable: a piece without a work order cannot enter L2. `novelty` is proposed by the router (registry lookup: seen this format+registry combination before?) and confirmed at L1.

## 3. Input signatures (how the router forms its PROPOSAL)

| What arrives | Signature logic | Proposed lane |
|---|---|---|
| Structured facts + registry key (release notes, bullets) | Facts, no recording, no research need | **HUD Tier 1** (changelog) |
| Rod's script + Rod's recording (± external artifact: tweet, clip) | A recording attached = Rod is IN it; nobody attaches their voice to a changelog | **HUD Tier 3** (talking) |
| Bare topic + producer note ("Why do we need meetings? — history angle, jokey") | No substance yet → research module runs first | **Comic episode** |
| A story/receipt pair or standalone short story + registry | Panel-scale narrative, social target | **Comic slides** |

The signature only PROPOSES; the work order DECIDES. Ambiguous input → the proposal names its ambiguity and L1 resolves it (never guess-and-run).

## 4. The master diagram (canonical ASCII — mirror of the rendered version)

```
  INPUT SIGNATURES (never routed raw — they only shape the proposal)
  ┌────────────┐  ┌────────────────┐  ┌──────────────┐  ┌──────────────┐
  │ FACTS      │  │ SCRIPT + TAKE  │  │ TOPIC + NOTE │  │ STORY / PAIR │
  │ release    │  │ Rod recorded   │  │ needs        │  │ episode      │
  │ notes etc. │  │ himself        │  │ research     │  │ receipt      │
  └─────┬──────┘  └───────┬────────┘  └──────┬───────┘  └──────┬───────┘
        └────────────┬────┴───────────┬──────┴────────────┬────┘
                     ▼                                     
        ╔═══════════════════════════════════════════╗
        ║  WORK ORDER — THE L1 GATE (Rod, batchable) ║   ← LLMaLS PROPOSES it
        ║  format · tier · registry · novelty        ║     for bare inputs;
        ╚═════╤══════════╤═══════════╤═════════╤═════╝     Rod APPROVES, always
              ▼          ▼           ▼         ▼
        ┌──────────┐ ┌──────────┐ ┌─────────┐ ┌──────────┐
        │HUD TIER 1│ │HUD TIER 3│ │ COMIC   │ │ COMIC    │
        │changelog │ │ talking  │ │ EPISODE │ │ SLIDES   │
        └────┬─────┘ └────┬─────┘ └────┬────┘ └────┬─────┘
        yaml (sugar)   moments      research →   slide-yaml
        → template     directly     moments      (convergence
        → moments                                 priced later)
              └──────────┴───────┬───┴──────────────┘
                                 ▼
                    ┌─────────────────────────┐
                    │   IR.json — ONE substrate│  ← Louie iterates HERE
                    └────────────┬────────────┘     (moments + IR level)
                                 ▼
                    Louie loops → gates → render → L5
```

## 5. Case walkthroughs (gates, artifacts, and who touches what)

### Case A — Changelog HUD (Tier 1; template-run)
```
facts + registry:"product-update" → work order (L1: slate-approved in batch)
  → compact YAML filled (content only — the operator's existing format survives as sugar)
  → TEMPLATE EXPANSION (template owns camera/timing/structure; deterministic:
     same yaml + template version ⇒ byte-identical moments)
  → moments → IR → single lint pass (no full Louie) → render
Rod's total touch: one line at L1. Seconds-fast preserved by design.
Emitted artifacts: the yaml (authoring record) + expanded moments + IR.
```

### Case B — Talking HUD, the Karpathy case (Tier 3; template-run once the registry entry is proven)
```
Rod writes the script + records himself + attaches the tweet/clip
  → work order proposal: format:hud tier:3 registry:"clip-commentary" → L1 (trivially yes — he authored it)
  → L2 IS PRE-SATISFIED: the human wrote and performed it. THE MACHINE DOES NOT
    REWRITE ROD. Personas do not argue with the human's lines; the Editor may
    propose trims → back to Rod ONLY if material.
  → LLMaLS core competency: align recording ↔ script (spans, timing)
  → staging in moments: Camera Director (cuts, push-ins), Editor (pacing),
    kinetic captions from the timing manifest, quote overlays from the artifact
  → R-MG7 lint: excerpt-ratio (clip seconds ≪ commentary seconds), attribution
  → render Louie (frame review) → L5 (spot-check per sampling)
Emitted: moments directly (no yaml stage) → IR → render.
This is the daily F1 workhorse. Note it consumes the PORTED video-feed component.
```

### Case C — Comic episode, "Why do we need meetings?" (first-of-kind until the lane matures)
```
topic + producer note ("history not literature; lighthearted")
  → work order → L1 (Rod: the producer note IS the L1 act)
  → RESEARCH MODULE → the text piece / article (the substance)
  → Narration Engine: realization WITHIN the five-question spine
    (who opens? Rod-overwhelmed? Quackster's question? tone per note)
  → Script Writer drafts → SCRIPT LOUIE (personas argue their own lines;
    Director arbitrates; dissents logged)
  → L2 GATE (Rod: producer veto on angle/tone; actor veto on his feed segments)
  → staging in moments → ASSET RECONCILIATION FORK (§0: cape → request or re-stage)
  → staging Louie (manifest + pre-render checks) → render Louie (frame review)
  → L5 (Rod render verdict — full eyes while first-of-kind)
Emitted: research artifact + script + moments + IR + dissent ledger.
```

### Case D — Comic slides (usually derived)
```
receipt-pair ref (from an episode) or standalone story + registry
  → work order → L1 → script (five-beat→four-slot mapping table, your F3 entry)
  → CURRENT slide-yaml schema (panels/layouts) → render
  → CONVERGENCE STATUS: HOLD. The panel model may need panel-level primitives
    moments lacks; whether comic slides migrate onto moments is a fork YOU price
    after EDITORIAL-RECON maps both schemas. Do not decree a rewrite of a
    working engine casually; do not let the two schemas drift further apart
    while the fork is open (freeze slide-yaml schema changes to bugfix-only).
```

## 6. DSL convergence status (one table, so no stream misreads the ruling)

| Format | Authoring artifact | Status |
|---|---|---|
| HUD Tier 1 | compact yaml → template-expands to moments | **RULED** (Directive 2 §9) — yaml is sugar, expansion deterministic and lintable |
| HUD Tier 3 | moments directly | **RULED** |
| Comic episode | moments (post-research) | **RULED** (native) |
| Comic slides | slide-yaml (panel schema) | **HOLD** — convergence fork priced by Master after EDITORIAL-RECON; schema frozen to bugfix-only meanwhile |
| All | IR.json | The universal junction; Louie's iteration substrate; one schema to govern |

## 7. New forks this spec creates (yours)

1. **Router ownership:** the work-order proposer/router is part of the LLMaLS-orchestrator charter (§7 of Directive 2) — scope it there, not as a separate service.
2. **Work-order schema governance:** version it like the IR (it's small; keep it small — every field must earn its place at L1-batch reading speed).
3. **Template determinism gate:** same yaml + template version ⇒ byte-identical moments — this is IR-identity discipline applied one layer up; charter the check alongside the expansion work.
4. **Comic-slides convergence pricing** (Case D) — after EDITORIAL-RECON, with the schema freeze in force until ruled.
5. **Asset-request tooling:** the structured request format + the weekly batch queue (small; pairs with the manifest formalization task).

*One line for the streams: nothing enters the pipeline without a work order, nothing renders with an unresolved asset, the human is the router's approver and the library's gardener — and the machine never rewrites Rod.*

— Sparring
