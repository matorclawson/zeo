---
sow: llmals-hud
project: ducktyper
rev: a
created: 2026-07-11
updated: 2026-07-11
supersedes: none          # new numbered doc SOW-03; chains from SOW-02 (design ruled: one-call + bounded-composition). SOW-01/02 stand
status: RULING-REQUESTED  # §A the baseline blocker is Master's to route/clear. Build holds on a green baseline
lifecycle: ESCALATION     # genre: escalation. build-recon resolutions recorded in prose (§B/§C), byte-grounded
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sovereignagents-platform
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-llmals-hud   # PROVISIONED (steps 1-5 green); at feat/llmals-hud @ 36187fe0
branch: feat/llmals-hud
last_host: riverar
last_head_sow_repo: f850ed4   # sows HEAD observed at PROV-12; reconfirm at this rev's commit (block LLMALS-HUD-FILE-20)
last_head_work_repo: 36187fe0345415b80a9a56a711a811b0024a7bbd   # my branch tip = fork base (no commits yet — build is blocked)
issue_first: true
# Provisioned but the baseline make verify REDS on the UNTOUCHED fork — NOT my code
# (§A). Build cannot start until the baseline is green (a change can't be attributed
# against a red). §A is the ruling request. §B/§C record the resolved build-recon so
# the design is durable + ready the moment the baseline clears.
ledger:
  - claim: "hudSuggestionProvider (INJECTION design) — hudSuggestionProvider({ videoSchema }): SuggestionProvider<string, VideoProps> mirroring episode's injected-registersOf PURITY pattern. buildRequest reads vocab from the INJECTED videoSchema._def.options (guardrail-1, never hardcoded), derives jsonSchema by walking the injected schema (dep-free — §I.1: episode hand-builds, no converter dep exists), validate = videoSchema.parse (the exact gate). Composition root = a tsx entry that loads cc DailyVideoSchema via `await import(content-collections.ts)` (lint-moments precedent) and INJECTS it — narrative-author never imports cc, so NO dependency-arrow change (§I.4 resolved, no escalation)"
    state: DESIGN
    commit: none
    check: "none yet — WILL BE: unit test (buildRequest pure with an injected FAKE schema; vocab enum == injected _def.options; runSuggestion REJECTS an out-of-vocab suggestion); make verify green"
  - claim: "frozen-video-frontmatter + both-mirrors — emit the `video:` block as frozen yaml (never IR). MVP scope = the video object (top-level date/social are the author's / a v2). Must-NOT emit avatarDataUri (cc tweet is .strict(), rejects it; it is render-time-injected, never authored)"
    state: DESIGN
    commit: none
    check: "none yet — WILL BE: DUAL-PARSE — DailyVideoSchema.parse(emit) AND VideoPropsSchema.parse(emit) both pass (§C two-mirror) AND the sample post renders"
  - claim: "eval-corpus — mechanical DoD blocked on HUD gold pairs (none exist); build proceeds, verdict holds"
    state: DESIGN
    commit: none
    check: "none yet — eval over HUD gold pairs, byte-faithful on both mirrors"
    gate: "BLOCKED-on-HUD-gold-pairs (Master coordination item)"
  - claim: "north-star-DoD — operator authors HUDs by briefing LLMaLS, repeatably + sustainably"
    state: DESIGN
    commit: none
    check: "none yet — operator perceptual verdict; meaningful once the eval corpus exists"
---

# SOW — Phase LLMaLS-HUD · Rev A (SOW-03: baseline blocker — ruling requested; build-recon resolved)

> Provisioning (worktree → .env dedup → npm ci → link-fonts → type-producers) is
> green. The **baseline `make verify` reds on the untouched fork — not my code** —
> and blocks the build (§A, the ruling). The §I build-recon is **resolved** (§B/§C):
> injection design, no dependency, the two-mirror drift navigable. Build starts the
> moment the baseline is green. Nothing built yet.

## A. THE BASELINE BLOCKER (ruling requested — Master routes/clears)
`make verify` on the untouched fork `36187fe0` exits 2. **Cause-split clears my code:** TypeScript `error TS` count = 0, lint `no-unsafe-*` count = 0, lint explicitly green (`✔ No ESLint warnings or errors`), every test that ran passed. **Sole cause (verify log L812-818):** `@sa/lint-moments` has **`Missing script: "test"`** — its `package.json` (BRECON-19) has `lint`/`lint:ci`/`typecheck` but no `test`. The gate `make verify` → `test:` → `@$(NPM) test` (Makefile:919-920) runs `npm test` across ALL workspaces and dies on the one missing the script.

This is **not** the D1 lint-infra tell (that's `no-unsafe-*` flooding; here lint is green). It is a real defect **on `origin/main` itself** (lint-moments = D1's `a7f1cb4d`), so it **blocks every stream's attributable baseline**, not just mine — and it is a concrete instance of the OPEN repo-wide-vs-change-scoped lint-gate question (§10).

> **The fork:**
> - **Option 1 — no-op test now.** Add `"test": "echo '@sa/lint-moments: no tests'"` (the established sibling pattern — `@sa/voice`, `@sa/render-remotion` both do exactly this, BRECON-19 §I.3-adjacent). One line, unblocks every stream immediately.
> - **Option 2 — D1 adds real tests.** A schema-derived validator arguably warrants them. More work; delays every blocked stream's baseline until D1 ships.
> - **Routing:** this is shared infra (it blocks all streams), so where the fix lands is a merge decision — **on `main`** (so all streams get the green baseline), not on my feature branch (which should stay one-concern).
>
> **My lean: Option 1 landed on `main` via your routing** (D1 or a one-line infra commit), real tests as a D1 follow-up. It's a zero-risk, convention-matching, one-line unblock of a repo-wide gate blocker — and under the sustainability metric, every stream idling on a red baseline is cost. **I do NOT touch the foreign package without your ruling** (§7 circle-of-control); clear me to apply it (I'd land it as a separate infra commit for you to merge to main ahead of my feature), or route it to D1. Either way I rebase my worktree onto the fixed tip and re-baseline green before building.

## B. Build-recon resolved (§I.1 / §I.4 — byte-grounded, no escalation needed)
- **§I.1 jsonSchema production — no dependency.** `labelsSchema` (`suggest.ts:209`) returns a hand-built `Record<string, unknown>`; no zod→json-schema dep exists (grep empty). Resolution: derive the jsonSchema from the injected schema **dep-free**. Sub-choice (recorded, dep-free either way, Master may veto): a small **walker** over the zod union (so vocab + jsonSchema + validator share ONE source, and 8b/8c are absorbed automatically) vs hand-build-per-arm (mirrors episode literally, but hand-syncs 8b/8c). **Lean: walker** — strongest guardrail-1 expression; the jsonSchema is a model-guide, the validator (`videoSchema.parse`) is the gate, so the walker can be best-effort.
- **§I.4 import-direction — RESOLVED, no bad arrow, no escalation.** narrative-author must not be imported by the render path and depends only on `@sa/intent`/`@sa/llm`/`yaml`. A static import of root `content-collections.ts` would invert the arrow. **Injection sidesteps it** (episode's own `registersOf`-injected purity pattern): `hudSuggestionProvider({ videoSchema })` takes the schema as a param — narrative-author never imports cc. The composition root (a tsx entry) loads `cc.DailyVideoSchema` at runtime exactly as `lint-moments`' bin does (`await import(CC)` under tsx, because plain node can't load the `@sa/*` .ts graph). Provider stays pure/testable (inject a fake schema in tests). Mirrors BOTH proven patterns; no dependency-direction change.

## C. The two-mirror finding (§I.3 — Master's elevated concern; second-instance exposure worked)
Reading cc `DailyVideoSchema` (`content-collections.ts:309-397`) and hud `VideoPropsSchema` (`schemas/index.ts`) side by side: **all 8 content arms are field-identical** (announcement, tool-of-the-day, feature-update, community-digest, article-spotlight, quick-tip, concept-of-the-day, tweet-spotlight — same fields, same caps). Two drifts, both **navigable**, no unsatisfiable divergence:
1. **cc `VideoBase` has `bgm` (default "ambient_data") + `audioMood`; hud base lacks them.** Both video schemas are **non-strict**, so hud ignores these unknown keys and cc defaults/optionals them → a single emit satisfies both.
2. **cc's `tweet` object is `.strict()` and omits `avatarDataUri`; hud's `tweet` has it (optional, render-injected).** → **binding must-NOT: never emit `avatarDataUri`** (cc-strict rejects it; it is render-time-injected by extract-post, never authored — both schemas' comments say so). With that must-NOT, a single emit satisfies both.

**By inspection satisfiable; PROVEN at build by dual-parse** (`DailyVideoSchema.parse` AND `VideoPropsSchema.parse` on a real emit). If a future drift makes no single emit satisfy both → that's a HUD mirror-drift bug → escalate, don't paper over. (This is the value Master predicted: my stream is the second consumer, and reading both surfaced the strict-tweet + audio-base drift neither mirror's own tests catch.)

## D. The design as-refined (buildable on a green baseline)
`hudSuggestionProvider({ videoSchema })` → `SuggestionProvider<string, VideoProps>`, mirroring `episodeSuggestionProvider` (`suggest.ts:403`). ONE call (ruled): `buildRequest(prose)` → `{ system` (classify-1-of-N over `videoSchema._def.options` + extract that format's fields; **instruct: compose from the author's prose only, introduce no facts not in the draft** — Master's no-invention sharpening), `user` (prose, adapter-fenced), `schemaName`, `jsonSchema` (walked from `videoSchema`), `validate` (`videoSchema.parse`) `}`. Emit the validated result as a `video:` yaml block (frozen source the author accepts). Bounded-composition (ruled), gated by validator + human-accept + the no-invention must-NOT (that dimension's check honestly `none — human-accept verdict`). Never emit IR/JSON; never emit `avatarDataUri`; never hardcode the vocab.

## E. Resume pointer
BLOCKED on the §A baseline ruling. On green: rebase onto the fixed tip, re-baseline `make verify` green, then build `hudSuggestionProvider` per §D (injection, one-call, walker jsonSchema, `videoSchema.parse` validator, `video:`-block emit) mirroring `episodeSuggestionProvider`. EVAL holds on HUD gold pairs (Master carries). DoD = both-mirrors-plus-render + operator sustainable-authoring verdict.

## F. Carry-forward
- **Baseline blocker** — this ruling (§A).
- **Gold pairs** — Master carries to HUD (gates the verdict).
- **Two-mirror drift** — Master tracks; my dual-parse eval exposes it.
- **`date`/`social` scope** — MVP emits the `video:` block; top-level `date`/`social` are the author's or a v2 emission extension (noted, not built).

LLMALS-HUD-SOW-03
