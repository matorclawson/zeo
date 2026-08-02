---
sow: llmals-hud
project: ducktyper
rev: a
created: 2026-07-11
updated: 2026-07-11
supersedes: none          # new numbered doc; chains FROM SOW-01 (gate-recon, gate ruled Option A). SOW-01 stands (append-don't-revert)
status: RULING-REQUESTED  # the gate fork is ruled (A); the CONCRETE design (§D/§E forks) is the next ruling. Build holds on it
lifecycle: DESIGN-MEMO    # genre: the design. two forks for Master in §D/§E
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sovereignagents-platform
work_worktree: "TO BE PROVISIONED as sovereignagents-llmals-hud on the SOW-02 design ruling (branch feat/llmals-hud off platform main @ 36187fe0). Recon done against the platform main worktree; no stream worktree cut yet"
branch: feat/llmals-hud   # RULED by Master: use the charter name, NOT HUD's anticipated feat/hud-ls (which stays as a superseded anticipation)
last_host: riverar
last_head_sow_repo: b779f89a21177f523c3b75c452c98ae9be3a8c2d   # = SOW-01's commit (SEAM-07 §5); this rev authored against it. Backfills SOW-01's PENDING tripwire (append-don't-revert — SOW-01 unedited)
last_head_work_repo: 36187fe0345415b80a9a56a711a811b0024a7bbd   # platform main; the VERIFIED fork base (seam present at HEAD)
issue_first: true
# Nothing built. DESIGN entries carry the concrete plan + the future checks. Two
# design forks (§D one-vs-two-call, §E verbatim-vs-composition) are RULING items —
# the gate fork is ruled (A), the concrete design is the next ruling. EVAL is split
# out as blocked-on-HUD-gold-pairs (Master's mandate) so a built-but-uneval'd
# classifier never reads as done.
ledger:
  - claim: "hudSuggestionProvider — hudSuggestionProvider(opts): SuggestionProvider<string, VideoFrontmatter> mirroring episodeSuggestionProvider (suggest.ts:403). buildRequest reads the format vocab from cc DailyVideoSchema._def.options at RUNTIME (bound guardrail — never hardcoded, lint.mjs:49 precedent), emits StructuredRequest{ system(classify+extract instruction, vocab enumerated), user(prose draft, adapter-fenced), jsonSchema, validate=DailyVideoSchema.parse (throws on invalid — never a silent bad write) }"
    state: DESIGN
    commit: none
    check: "none yet — WILL BE: a unit test mirroring suggestion-provider.test.ts (buildRequest is pure; the vocab enum equals DailyVideoSchema._def.options, NOT a literal; runSuggestion REJECTS an out-of-vocab / schema-violating model suggestion); make verify green on platform"
  - claim: "frozen-video-frontmatter-emission — the validated result is serialized as `video:` YAML frontmatter (frozen source a human accepts, emit.ts/write-episode.ts doctrine), NEVER IR/JSON. The author reviews+accepts the emitted frontmatter before it is frozen/rendered"
    state: DESIGN
    commit: none
    check: "none yet — WILL BE: emitted video: satisfies BOTH mirrors AND renders — DailyVideoSchema.parse(emitted) passes (cc gate) AND VideoPropsSchema.parse(emitted) passes (render mirror, §F) AND the sample post renders (make hud-sm-shorts-render)"
  - claim: "eval-corpus — the mechanical DoD (byte-faithful eval over gold prose→frontmatter pairs) is BLOCKED on HUD producing the gold corpus (none exist, SOW-01 §B-6). BUILD proceeds without it; the VERDICT holds on it"
    state: DESIGN
    commit: none
    check: "none yet — WILL BE: eval over HUD's gold pairs, byte-faithful on both mirrors"
    gate: "BLOCKED-on-HUD-gold-pairs (Master coordination item; does NOT block the build, DOES gate the verdict)"
  - claim: "north-star-DoD — the operator authors HUDs by briefing LLMaLS instead of hand-writing yaml, repeatably and SUSTAINABLY"
    state: DESIGN
    commit: none
    check: "none yet — WILL BE: operator authors N real HUDs via brief→LLMaLS→frozen frontmatter→render and reports it faster + sustainable vs hand-authoring (operator perceptual verdict — meaningful only once the eval corpus exists)"
---

# SOW — Phase LLMaLS-HUD · Rev A (SOW-02: the concrete design — ruling requested)

> Chains from SOW-01 (gate ruled **Option A**, guardrails bound). SOW-02 is the
> concrete design of the thin HUD instance, written from the seam internals
> (SEAM-08). It carries **two design forks** (§D, §E) plus the two-mirror DoD
> (§F, Master-elevated) and the build/eval split (§G, Master-mandated) for
> ruling. **Build holds on this ruling.** No code written; provisioning is the
> step after the ruling.

## A. The ruling I build under (Option A + four bound guardrails — restated as binding)
1. **Vocabulary read from cc `DailyVideoSchema._def.options` at runtime — NEVER hardcoded** (the load-bearing guardrail; `lint.mjs:49` precedent). A hardcoded list is the moving-target trap; a dynamic read absorbs 8b/8c as data.
2. **Emitter targets cc `DailyVideoSchema`** (`content-collections.ts:388`) — the verified `video:` frontmatter gate, not hud `VideoPropsSchema`.
3. **Bounded extractors only for the 8 landed formats.** No 8b/8c code until those formats land (building an extractor for a nonexistent format IS building against a moving schema).
4. **Eval asserts BOTH mirrors + render** (§F).

## B. What SEAM-08 settled (the design ground)
- `StructuredRequest<T>` = `{ system (trusted, unfenced), user (untrusted, adapter-fences with a per-call nonce), schemaName, jsonSchema (RAW JSON Schema — port is schema-lib-agnostic), validate (throwing → T), temperature? (0.1) }` (`types.ts:22-40`).
- Template = `episodeSuggestionProvider.buildRequest` (`suggest.ts:403-420`): parse input → `system` (vocab enumerated in-prompt) + `user` + `jsonSchema` (built from vocab) + `validate` (throwing per-field). `jsonSchema` (what we ASK) and `validate` (what we CHECK) are separate.
- The seam already carries my shape: the "sketch" classifier (`suggestion-provider.test.ts:74-110`) is `SuggestionProvider<string, Classification>`, prose → one format literal, throwing on out-of-vocab — my classify-1-of-N, pre-exercised. It hardcodes `ALLOWED`; guardrail-1 replaces that with `_def.options`.
- Frozen-source contract in bytes (`emit.ts:4-6`, `write-episode.ts:21`): the provider SUGGESTS a validated value; the CALLER freezes it by writing the yaml; regeneration over hand-edited frozen source is clobber-protected. My frozen source = `video:` frontmatter, exactly analogous to episode's `moments:` block.

## C. The design — `hudSuggestionProvider` (mirrors episode)
```
hudSuggestionProvider(opts): SuggestionProvider<string, VideoFrontmatter>
  buildRequest(proseDraft):
    formats = DailyVideoSchema._def.options            // guardrail-1: dynamic vocab
    return {
      system:     <classify-1-of-<formats> + extract that format's fields; vocab enumerated from `formats`>
      user:       proseDraft                           // untrusted → adapter fences it
      schemaName: "hud-format-frontmatter"
      jsonSchema: <projection of the format union → raw JSON Schema>   // see §I build-recon
      validate:   (raw) => DailyVideoSchema.parse(raw) // guardrail-2: validator IS the gate; throws → no silent bad write
    }
emitVideoFrontmatter(result) → `video:` YAML block   // frozen source; author accepts before render
```
Thin public wrapper mirrors `suggestLabels`: `runSuggestion(hudSuggestionProvider(opts), proseDraft, llm)`. The `format` discriminant is the classification; the arm's fields are the bounded extraction; `DailyVideoSchema.parse` enforces "exactly one format, exactly its fields."

## D. DESIGN FORK 1 (ruling requested) — one-call vs two-call
> **Does `hudSuggestionProvider` make ONE model call (prose → whole `video:` object) or TWO (classify → then extract the chosen format's fields)?**
> - **One-call:** jsonSchema = the format union; validate = `DailyVideoSchema.parse`. Tightest mirror of episode (one call); cheapest (1× cost/latency — matters at 4/day × 365, the sustainability metric); validator = the exact gate (zero drift). Con: a harder single structured-output task (fill the right union arm).
> - **Two-call:** call-1 classifies (trivial `{choice: enum}` jsonSchema, the test's shape); call-2 extracts with a jsonSchema narrowed to JUST the chosen format's fields. Each call simpler/bounded. Con: 2× cost/latency; a coherence seam between the calls.
>
> **My lean: one-call.** Tightest mirror, cheapest (sustainability), validator = the exact emission gate. Two-call is the **grounded fallback IF eval (once gold pairs land) shows one-call extraction quality is insufficient** — split then, not speculatively (the same "prove at adoption, don't speculate" the seam itself uses). One-call still satisfies the charter's "classify-1-of-N + extract bounded fields" — it fuses the two logical ops into one structured call, with the discriminated union enforcing the boundary.

## E. DESIGN FORK 2 (ruling requested) — pure-verbatim vs bounded-composition
> **Are the extracted fields VERBATIM spans of the prose (episode-strict: "the model selects, authors nothing"), or may the model lightly COMPOSE to fit field caps (a headline, a ≤120-char tagline)?**
> - **Pure-verbatim:** maximally auditable/safe; but HUD fields (hero headline, tagline, bullet caps) rarely exist as clean verbatim spans → poor fills.
> - **Bounded-composition:** the model shapes the author's prose content into the fields (fits caps, phrases a headline). More useful — and it IS the operator's win (else the author still hand-writes every field). Reconciled with "never authors prose": the frontmatter is a **SUGGESTION the author reviews and accepts** before freezing — the doctrine seam's exact words are "LLM → frozen source *a human accepts*." The human-accept step is what keeps composition suggestion, not autonomous authoring.
>
> **My lean: bounded-composition, gated by (a) the throwing validator (schema min/max/format), (b) the human-accept step (author reviews the emitted `video:` before freeze/render), and (c) a hard must-NOT: the model must NOT invent facts not present in the prose.** The un-catchable failure — a plausible-but-false field the validator can't detect (a hallucinated stat in a `body` bullet) — routes to human-accept; that dimension's check is honestly `none — human-accept verdict`, not an automated gate.

## F. The two-mirror DoD (Master-elevated — first-class, not a footnote)
cc `DailyVideoSchema` (my gate) and hud `VideoPropsSchema` (the render target) are **two hand-synced parallel definitions** (SOW-01 §B-4), four vocab sources total. A mirror-drift could ship an emit that passes cc but **fails render** — a presence-pass masking a behavior-fail (the SEAM class). So the behavioral check is **NOT "the emit satisfies my gate" — it is "the emit satisfies BOTH mirrors AND renders."** If the two mirrors have drifted such that no single emit can satisfy both, that is a **HUD mirror-drift bug (their schemas, not mine) — escalate, do not paper over by targeting one mirror.** My stream is the second consumer that makes the drift visible (second-instance exposure at the schema layer).

## G. The build/eval split (Master-mandated — state it honestly)
- **BUILD proceeds on Option A** (now, on the SOW-02 ruling) — the classifier + extractors for the 8 landed formats are buildable today.
- **EVAL holds on HUD gold pairs** (none exist; Master carries the coordination item to HUD). The mechanical DoD can't be met without a gold corpus.
- **A built-but-uneval'd classifier is NOT done.** The operator's perceptual sustainable-authoring verdict is the real DoD, meaningful only once the eval corpus exists. Build ≠ verdict; do not let the missing corpus block the build, and do not let a green build read as the DoD.

## H. Must-NOT probe (values/security edges — explicit checks, not vibes)
Never emit IR/JSON (only frozen `video:` yaml). Never hardcode the vocab (guardrail-1). Never silently accept an out-of-vocab / schema-violating suggestion (throwing validator; the test proves rejection). Never place prose content in `system` (untrusted prose → `user`, adapter-fenced against injection). Never invent facts not in the prose (human-accept gate; the one dimension with no automated check).

## I. Build-phase recon items (bounded — resolve at BUILD, post-ruling, post-provision)
1. **jsonSchema production from the zod union.** Read how episode's `labelsSchema` builds its raw JSON Schema (hand-built object vs a helper). Mirror it. **If a zod→JSON-Schema converter dep (`zod-to-json-schema`) is warranted → §8 DEPENDENCY CHECKPOINT to Master before any install** (models hallucinate ~20% of package names; not a self-grant).
2. **Validator composition.** Read `makeModelValidator` (`suggest.ts:418`) — confirm the per-field-throwing pattern; my validator is `DailyVideoSchema.parse` plus any prose-grounding checks (fork-2 dependent).
3. **cc `*Video` field bytes.** I have hud `schemas/index.ts` in full (RECON-03); confirm the cc `*Video` arms are field-identical (the sync contract) so the emit satisfies both mirrors (§F).
4. **Placement / import direction (a scope sub-question).** `DailyVideoSchema` lives in root `content-collections.ts` (an app file); episode's provider lives in `packages/narrative-author`. How does the HUD instance reference cc `DailyVideoSchema` without a bad dependency arrow? `lint-moments` loads it from the compiled cc (`lint-moments.mjs:31`) — precedent. Resolve the clean import path / package placement at build recon; if it forces a shared-surface change, escalate (scope fence).

## J. Scope fences (unchanged, affirmed)
Build the INSTANCE, not the seam — if adoption reveals the seam needs widening, that is an escalation to LS (`suggestion-provider.ts:17-21` anticipates a "small grounded change at adoption time" — still LS's ruling, not my self-grant). Emit frozen source, never IR. Do NOT freeze/edit `DailyVideoSchema` (HUD's). Record-and-escalate anything outside the circle.

## K. Resume pointer (for a fresh Claude)
Gate ruled **Option A** (SOW-01 §C, Master-ruled). This rev (SOW-02) requests the ruling on **Fork 1 (one/two-call, lean one-call)** and **Fork 2 (verbatim/composition, lean bounded-composition + human-accept + no-invention)**. On the ruling: **provision** `feat/llmals-hud` off platform `main @ 36187fe0` (§10 ritual, one step/block, incl. type-producers — D1 paid failure), do the four §I build-recon reads, then build `hudSuggestionProvider` mirroring `episodeSuggestionProvider` (`suggest.ts:403`). Validator = `DailyVideoSchema.parse`; vocab = `_def.options`; emit = `video:` yaml. EVAL holds on HUD gold pairs (Master carries). DoD = both-mirrors-plus-render + operator sustainable-authoring verdict.

## L. Carry-forward
- **Gold pairs** — Master carries to HUD (eval corpus; gates the verdict, not the build).
- **Two-mirror drift** — Master tracks as an architectural concern; my eval exposes it.
- **Branch name** — RULED `feat/llmals-hud` (supersedes HUD SOWs' anticipated `feat/hud-ls`; their refs stay, pointer added here).
- **Push** — Master cleared pushing the sows repo; SOW-01 + SOW-02 pushed together (this rev's commit block) so the chain is durable.

LLMALS-HUD-SOW-02
