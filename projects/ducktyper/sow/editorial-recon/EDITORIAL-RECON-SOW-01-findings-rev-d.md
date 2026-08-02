---
sow: editorial-recon
project: ducktyper
rev: d
created: 2026-07-10
updated: 2026-07-10
supersedes: c
status: SUPERSEDED       # SUPERSEDED-BY rev-e (Master ruled the LLMaLS-unlock fork + reframed north star to sustainable cadence). rev-d kept unedited: its 4 verified FINDINGs are the evidence rev-e rests on.
lifecycle: ESCALATION
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sovereignagents-platform
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-platform
branch: main
last_host: riverar
last_head_sow_repo: f2b8fd9
last_head_work_repo: 6614cb9f
issue_first: true

# rev-d resolves rev-c's 3 verifications with bytes + a peer-Claude cross-SOW trace,
# corrects two facts I had wrong, and escalates the ONE ruling this all reduces to:
# unlock LLMaLS completion (the HUD classifier lane) now, or keep it buffer-gated?
# That ruling is bigger than EDITORIAL-DESIGN's scope — it is a buffer-rule call.
# ledger = VERIFIED FACTS (state: FINDING) + the escalation (state: OPEN).
ledger:
  - claim: "V1 — LLMaLS-generates-HUD is PLANNED, SEAM-PINNED, NOT BUILT. Doctrine LLM->frozen-source-never-IR; HUD gets video: frontmatter as the designed 'easy-mode lane' (Decision I); unbuilt by the buffer rule (comics ship first)"
    state: FINDING
    commit: sovereignagents-platform@6614cb9f
    check: "hud-rev-e:58 'Phase LS … planned, not yet built'; llmals-rev-b:12 / hud-rev-e:70 LLM->frozen source contract; llmals-rev-c:113 easy-mode lane; llmals-rev-i:292 buffer rule. Platform: narrative-author emits moments/labels only (V2c), no HUD-frontmatter emitter."
  - claim: "V2 — HUD is a fully separate pipeline: yaml-md -> own discriminated-union schema -> hud-sm-shorts renderer. Zero @sa/episode-ir imports. HUD yaml carries CONTENT only (body/commentary/latex/glossary), NO per-element geometry — layout owned by E1/E2 format templates downstream"
    state: FINDING
    commit: sovereignagents-platform@6614cb9f
    check: "grep @sa/episode-ir in hud-sm-shorts/src → 0; deps are render-remotion(18)/episode-visuals(13)/atmospherics(5). schemas/index.ts BaseVideoSchema content fields only, no x/y/position (V2b)."
  - claim: "V2d — LLMaLS emitters are EPISODE-HARDCODED; HUD emission is a NAMED FUTURE capability of DIFFERENT SHAPE (classify-1-of-N + extract bounded fields -> one frontmatter), not a config flag. Bounded new build, seam pre-pinned"
    state: FINDING
    commit: sovereignagents-platform@6614cb9f
    check: "brief-to-episode.ts hardcodes 'format: moments', deriveMoments(labels), content/episodes/; suggestion-provider.ts:12-13 'a future consumer — a hud format classifier (classify-1-of-N … -> one frontmatter)'."
  - claim: "V3+CORRECTION — comics use SPEECH BUBBLES not captions; per-word bubble reveal from wordTimings is ALREADY SHIPPED (comic-slides/helpers/wordTimings.ts). 'Kinetic captions' is a HUD-ONLY, UNBUILT item (HUD is the caption surface; HUD pipeline separate + unbuilt). comic CaptionsDispatcher renders static blocks, not per-word"
    state: FINDING
    commit: sovereignagents-platform@6614cb9f
    check: "wordTimings.ts:35 per-character bubble reveal (SHIPPED); CaptionsDispatcher.tsx renders activeCaptionsAt() static frame/location/overlay blocks — no per-word. Operator: comics=bubbles, HUDs=captions."
  - claim: "ESCALATION [MASTER] — unlock LLMaLS completion (the HUD classifier lane) NOW, against the buffer rule? It is the shared substrate for BOTH the source-layer linter (one build for both products) AND episode+HUD authoring efficiency — which IS the buffer rule's own goal. Or keep it gated and land linters two-build per pipeline?"
    state: OPEN
    commit: n/a
    check: "RESOLVED-BY: Master rules. Then either (a) charter LLMaLS-HUD-lane completion as the substrate, or (b) scope source+artifact linters per-pipeline without it."
---

# EDITORIAL-DESIGN — Rev D: verifications resolved, the two-layer linter design, and the LLMaLS unlock escalation

> rev-d supersedes rev-c. rev-c reframed to "how do we MAKE the seven happen" but still under-
> specified the pipeline reality. Master + the operator + a peer-Claude cross-SOW trace supplied
> the missing facts; rev-d resolves all three of rev-c's verifications against bytes, corrects two
> facts I had wrong, and escalates the single ruling everything now reduces to.

## Two facts I had WRONG, corrected (owned plainly)

1. **Comics use SPEECH BUBBLES, not captions.** Voice -> a bubble beside the character, with
   per-word reveal ALREADY SHIPPED (`comic-slides/.../wordTimings.ts` resolves per-character word
   timings). **HUDs are the caption surface.** So "kinetic captions" is a HUD-ONLY, UNBUILT
   adoption — not the comic item I graded READY in rev-a. The comic side of captions is done
   (as bubbles) and was never the target.
2. **LLMaLS-generates-HUD: I could not resolve this by grep alone; a peer-Claude cross-SOW trace
   did.** Verdict: PLANNED, SEAM-PINNED, NOT BUILT (hud-rev-e:58 says so in HUD's own words). Not
   an oversight — deliberately sequenced behind the buffer rule (llmals-rev-i:292: "the moat never
   eats the oxygen — comics/episodes ship first … let a real forcing function pull the next lock").

## The pipeline reality (Master's two-pipeline model, now byte-confirmed)

- **Comic:** LLMaLS -> moments-YAML (frozen source) -> `ir.json` (`CompiledMoment[]`, SCHEMA_VERSION=8).
- **HUD:** LLMaLS-*designed*-but-unbuilt -> `video:` frontmatter -> HUD's OWN discriminated-union
  yaml schema -> `hud-sm-shorts` renderer (E1/E2 templates). Zero `@sa/episode-ir` imports.
- **Shared:** `@sa/motion`, `@sa/render-remotion`, `@sa/atmospherics` — both renderers import them.
- **The authoring front-end (LLMaLS) is DESIGNED to feed BOTH** via the pinned seam
  `LLM -> frozen source, never -> IR` — but only the EPISODE lane is built; the HUD classifier
  lane (classify-1-of-N + extract bounded fields -> frontmatter) is named-but-uncut (V2d).

## The two-layer linter design (answering the operator's architecture question)

The operator asked: two linters (source-validity vs artifact-validity), and could we focus linting
at LLMaLS and treat moments-md / HUD-yaml as trusted-once-generated? Answer, grounded in bytes:
**two layers, because they check two truth-classes the bytes prove are distinct — and the operator's
source-consolidation is exactly right for the first layer.**

- **SOURCE-LAYER linter (at LLMaLS).** Validates what is AUTHORED: intent vocabulary, word-count /
  density budgets, micro-moment budgets, format well-formedness. **If LLMaLS is completed +
  HUD-compatible, this is ONE build for BOTH products** — the "one powerful linter behind the frozen
  source" the operator described. The doctrine already pins the seam for it.
- **ARTIFACT-LAYER linter (IR + HUD-JSON).** Validates what ONLY EXISTS AFTER COMPILE/RENDER:
  safe-area geometry (V2b: absent from BOTH authoring layers — it is render-space on both sides),
  mid-animation count, frame-resolved facts. The source layer STRUCTURALLY CANNOT see these
  (geometry does not exist until the templates/dispatchers resolve it). Two builds (no shared
  post-compile structure — V1c), unless a shared abstraction is introduced.

**Why not source-layer only (the operator's "trusted-once-generated" idea, pushed back on
honestly):** the doctrine's own words are `LLM -> frozen source *a human accepted*` — the source is
human-touchable by design (that is the auditable-diff / byte-identical-re-render guarantee). So
"trusted because only LLMaLS wrote it" does not hold; a human edits it. AND compile is a transform
that can manufacture violations the source did not have (slot -> geometry resolution). So the
artifact layer is not redundant — it catches a class the source layer cannot. The operator's
consolidation WINS for the source layer (huge — one build for both) and CANNOT absorb the artifact
layer. Both, with consolidation applied where it is valid.

## THE ESCALATION (Master's ruling — bigger than this stream's scope)

Everything reduces to one fork, and it is a BUFFER-RULE call, not a design call:

> **Unlock LLMaLS completion (the HUD classifier lane) NOW?**
> - **FOR:** it is the shared substrate that makes (a) the source-layer linter ONE build for both
>   products, and (b) episode+HUD AUTHORING dramatically faster. Point (b) is the buffer rule's OWN
>   GOAL — "comics ship first" is about throughput; a completed LLMaLS is throughput. The operator's
>   read: LLMaLS is "half-built, underpowered, not really used" precisely because it is incomplete;
>   completing it is what makes it earn its keep. HUD needing frontmatter output may be the exact
>   "forcing function" llmals-rev-i:292 says should pull the next lock.
> - **AGAINST:** the buffer rule exists to stop engine-building from eating episode-shipping oxygen.
>   Completing LLMaLS is real new work (V2d: the classifier lane is a bounded but genuine build, not
>   a flag). If it is not on the critical path to the next issue, the buffer rule says wait.
> - **The tension is real and I do not resolve it — it is Master's.** My LEAN: this is a strong
>   forcing-function candidate BECAUSE it serves both the linter architecture and authoring
>   throughput, and "half-built and unused" is the worst state for an engine to sit in. But whether
>   NOW clears the buffer rule is Master's call, tied to issue #1 sequencing I do not hold.

## Roadmap consequence (conditional on the ruling)

- **If LLMaLS unlocks:** source-layer linter lands once for both; HUD authoring becomes real; the
  seven's source-expressible half (density, budgets, vocabulary, micro-moment-as-authored) consolidate
  to one build; artifact-layer (safe-area, anim-count) remains two builds. Charter order: LLMaLS-HUD
  lane -> source-layer linter (shared) -> artifact linters (per pipeline) -> content items.
- **If it stays gated:** everything is per-pipeline. Source + artifact linters built twice (comic now,
  HUD whenever HUD pipeline work is chartered). The motion palette (Phase 3) stays the one genuinely
  shared build regardless (source-level grep-ban across both renderers' imports of @sa/motion).

## Per-adoption axis table (A: promote/check · B: product/prereq · C: which pipeline / builds)

| Adoption | A | B | C — pipeline / builds |
|---|---|---|---|
| Aggregate lint (spine) | n/a | both | TWO (comic CompiledMoment[] vs HUD yaml/JSON — no shared walk) unless LLMaLS-source-layer absorbs the authored half |
| Micro-moment | PROMOTE | comics first | comic-IR mount now; HUD = separate mechanism OR LLMaLS-source if unlocked |
| Kinetic captions | render | **HUD-ONLY, unbuilt** | HUD pipeline; gated on HUD voice; comic bubbles already shipped (not this item) |
| Safe-area | render-check | both | artifact-layer BOTH sides (V2b geometry render-space); TWO builds |
| Closed motion palette | source-grep | both | **ONE build** (shared @sa/motion lint-ban, atmospherics-exempt) |
| Words-on-screen density | HYBRID | both | count = source-layer (consolidatable); frame-resolved = artifact, two builds |
| Anim-window count | CHECK-render | both | artifact-layer render-probe, two builds |

## RESUME POINTER

rev-d is RULING-REQUESTED on the LLMaLS-unlock fork. All four verifications resolved (V1 planned-not-
built peer-confirmed; V2 HUD pipeline mapped, geometry render-space; V2d emitters episode-hardcoded,
HUD lane bounded-new-build; V3 comic bubbles shipped / HUD captions unbuilt). On Master's ruling:
(a) if unlock -> charter LLMaLS-HUD-lane as substrate, then source-layer linter; (b) if gated -> scope
per-pipeline linters. rev-a/rev-b/rev-c remain the chain; rev-d is the pipeline-grounded design + the
one escalation everything reduced to.
