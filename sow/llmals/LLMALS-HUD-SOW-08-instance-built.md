---
sow: llmals-hud
rev: a
created: 2026-07-11
updated: 2026-07-11
supersedes: SOW-07 (LLMALS-HUD-SOW-07-merge-drift.md)   # SOW-07's blocker (531b2896 not on origin/main) is RESOLVED; build proceeded. SOW-07 stays, marked SUPERSEDED
status: SHIPPED           # the provider is built, gate-verified, and both-mirrors verified
lifecycle: HANDOVER       # genre: hands the built branch to Master (merge decision) + states the eval split
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sovereignagents-platform
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-llmals-hud
branch: feat/llmals-hud
last_host: riverar
last_head_sow_repo: 0da7fe6   # last mine; reconfirm at this rev's commit (trunk is busy with foreign commits)
last_head_work_repo: 881970e0f...   # the build commit — LOCAL on feat/llmals-hud, NOT pushed (feature-branch push is Master's clearance, §4)
issue_first: true
# BUILD COMPLETE. hudSuggestionProvider (the HUD instance of the SuggestionProvider
# seam) is built on the rebased clean base (6fe31955), committed 881970e0, make verify
# rc=0 (8 hud-suggest tests + 207 total), and the both-mirrors dual-parse verified (a
# single emit satisfies cc DailyVideoSchema AND hud VideoPropsSchema). The merge-drift
# of SOW-07 is resolved. EVAL (operator sustainable authoring + the cli that enables it)
# holds on HUD gold pairs — the honest build/eval split. Branch handed to Master.
ledger:
  - claim: "hudSuggestionProvider — the HUD instance of the SuggestionProvider seam (episode is the first). Injection design ({videoSchema, toJsonSchema}) keeps narrative-author free of BOTH content-collections and zod. One-call; vocab + JSON Schema derived from the schema via zod-4 z.toJSONSchema (the SOW-03 walker collapsed to a built-in, no custom code, absorbs 8b/8c as data); validate = videoSchema.parse (throws; enforces never-emit-avatarDataUri via cc's strict tweet); emit = video: yaml wrapped like episode wraps labels. Mirrors episodeSuggestionProvider."
    state: SHIPPED
    commit: "sovereignagents-platform@881970e0 (LOCAL on feat/llmals-hud; push pending Master's merge clearance)"
    check: "make verify rc=0 on feat/llmals-hud @ 881970e0 (rebased onto clean base 6fe31955) — 8 hud-suggest tests + 207 narrative-author tests green, ✓ verify complete. PLUS both-mirrors dual-parse (hud-dual-parse-v1, one-time): the REAL provider on a brief via FakeLlmClient emits a video that BOTH cc DailyVideoSchema.parse AND hud VideoPropsSchema.parse accept (§F two-mirror property proven; cc adds bgm default, hud ignores non-strict)."
    gate: "make verify"
  - claim: "north-star-DoD — the operator authors HUDs sustainably by briefing LLMaLS. BLOCKED on the eval corpus (HUD gold pairs) + the composition-root cli (real-model authoring). Build proceeds; the VERDICT holds."
    state: DESIGN
    commit: none
    check: "none yet — operator authors N real HUDs via brief→LLMaLS→frozen frontmatter→render and reports it sustainable (perceptual verdict). Needs the eval corpus to be meaningful."
    gate: "BLOCKED-on-HUD-gold-pairs + cli (eval-enablement phase)"
---

# SOW — Phase LLMaLS-HUD · Rev A (SOW-08: the instance is BUILT — handover to Master)

> The HUD instance the seam was written to receive is built. `hudSuggestionProvider`
> (commit `881970e0`) is gate-green and both-mirrors-verified on the clean rebased
> base. SOW-07's merge-drift is resolved. The eval (operator sustainable authoring
> + the cli) holds on HUD gold pairs — the honest build/eval split. Branch handed up.

## A. What shipped (`881970e0`, make verify green)
`packages/narrative-author/src/hud-suggest.ts` + its test (8 tests). `hudSuggestionProvider({ videoSchema, toJsonSchema })`: a prose draft → classify-1-of-N over the HUD formats + extract that format's bounded fields → one validated video object → frozen `video:` frontmatter. Design as-refined from SOW-03 §D:
- **Injection** (episode's `registersOf`-purity pattern): the schema AND `z.toJSONSchema` are injected, so narrative-author imports **neither** content-collections (§I.4 no bad arrow) **nor** zod (no new package dep) — maximally pure/testable.
- **One-call** (ruled): the `format` discriminant is the classification, the arm's fields the extraction, `videoSchema.parse` enforces the boundary.
- **The SOW-03 §I.1 "walker" collapsed to `z.toJSONSchema`** — zod 4.3.6 ships it as a core built-in producing clean draft-2020-12 output (no `$ref`/`$defs`/`discriminator`, confirmed by the schema smoke test). Vocab + JSON Schema both derive from it → new formats absorbed as data, zero hand-mirror.
- **`validate = videoSchema.parse`** — the exact emission gate (zero drift), throws on invalid (rejected promise, no silent bad write), and enforces the never-emit-`avatarDataUri` must-NOT for free via cc's `.strict()` tweet.
- **Bounded-composition** (ruled): the system prompt instructs compose-from-prose-only, introduce-no-facts (Master's no-invention sharpening — belt); validator + human-accept are the suspenders.

## B. Both-mirrors verified (Master's elevated §F check, green)
`hud-dual-parse-v1` (one-time): the REAL provider, built on the REAL cc `DailyVideoSchema`, run on a brief via `FakeLlmClient`, emits a `video:` object that **both** `cc DailyVideoSchema.parse` **and** `hud VideoPropsSchema.parse` accept. The two-mirror property holds empirically — the emit carries `bgm: ambient_data` (cc default) which hud ignores (non-strict), exactly the §C drift, and no single emit is unsatisfiable across the two parallel schemas. (Model-independent: this proves the schemas agree on a valid instance; model extraction QUALITY is the eval.)

## C. The build/eval split (Master-mandated, honest)
- **BUILD: done** — the provider is built, `make verify` green, both-mirrors verified. A falsifiable, gate-verified deliverable.
- **EVAL: holds on HUD gold pairs** (Master's carried item). The mechanical eval (byte-faithful over gold prose→frontmatter pairs) needs the corpus; the perceptual DoD (operator briefs → sustainable authoring, + the `sample render` operator-eyes verdict) needs it too. **A built-but-uneval'd provider is NOT the full DoD** — the sustainable-authoring verdict is the real bar, meaningful only once the corpus exists.
- **Eval-enablement (next phase, gated):** the composition-root cli — a tsx entry that loads `cc.DailyVideoSchema` (the lint-moments dynamic-import pattern) + injects `z.toJSONSchema`, so the operator authors for real (brief → `video:` yaml). Deferred deliberately: it enables the eval, which is gold-pairs-gated, and real-model authoring needs operator creds (§8). Building it now, ahead of the eval it serves, would be premature.

## D. Handover (Master's decision)
The provider (`881970e0`) is a coherent, gate-verified, both-mirrors-verified, self-contained addition (additive, tested, green — not hollow). **Recommend: merge it now as the verified foundation** the eval-phase cli builds against (keeping the branch open through the eval risks the drift this session kept paying for). Or hold — Master's merge call. The branch is **local** at `881970e0`; on merge clearance I push `feat/llmals-hud` for merge (§4, same as the lint-moments fix). Requesting: clearance to push + merge, or a hold with a reason.

## E. SOW-07 resolution
SOW-07's blocker (`531b2896` not on `origin/main`) is **resolved**: Master's `MASTER-MERGE-01` landed it (`origin/main` `d62f4a06 → 6fe31955`), I verified the ancestor check myself (BUILD-45, rc=0), rebased `feat/llmals-hud` onto it (BUILD-46), re-baselined green (BUILD-47), and built on the attributable-clean base. SOW-07 marked SUPERSEDED-BY this rev.

## F. Chain & carried items
SOW-01 (gate→A) → 02 (design→ruled) → 03 (blocker+build-recon) → 04/05/06 (lint-moments fix saga, resolved via EDITORIAL-DESIGN-then-my-clean-recut `531b2896`) → 07 (merge-drift, SUPERSEDED) → **08 (instance BUILT, handover)**. Master carries: HUD **gold pairs** (eval corpus — the one dependency between the built provider and the sustainable-authoring verdict) and the **two-mirror drift-map** (now empirically confirmed navigable by the dual-parse).

LLMALS-HUD-SOW-08
