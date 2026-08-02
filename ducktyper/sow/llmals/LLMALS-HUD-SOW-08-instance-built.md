---
sow: llmals-hud
project: ducktyper
rev: b
created: 2026-07-11
updated: 2026-07-11
supersedes: SOW-07 (LLMALS-HUD-SOW-07-merge-drift.md)   # SOW-06 chain; rev-a handed the branch off, rev-b records the merge landed
status: HELD              # build merged + done; stream HELD for the eval phase (gated on HUD gold pairs). Not BLOCKED — a chosen wait on the corpus
lifecycle: CLOSEOUT-RECORD # genre (rev-b): records the build phase closing — instance merged, durable on main
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sovereignagents-platform
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-llmals-hud
branch: feat/llmals-hud   # merged to main at 676924e9; branch may be deleted as Master's merge housekeeping
last_host: riverar
last_head_sow_repo: 8db6575   # sows HEAD after SOW-08 rev-a; reconfirm at this rev's commit
last_head_work_repo: 676924e902fe4b44ee008954a2fbca3e9be41180   # origin/main — the merge commit carrying 881970e0 (verified ancestor, rc=0, my own read)
issue_first: true
# MERGED + VERIFIED. hudSuggestionProvider (881970e0) is on origin/main via merge
# commit 676924e9 — confirmed by MY OWN independent ancestor-check (rc=0) + file-present,
# not by the merge output or a confirmation (the SOW-07 discipline, applied to a good
# merge this time). The seam has its SECOND instance in the trunk. BUILD phase closed.
# EVAL holds on HUD gold pairs (Master's carried hard dependency) — the stream is HELD,
# not done: the sustainable-authoring verdict waits on the corpus.
ledger:
  - claim: "hudSuggestionProvider MERGED — the HUD instance of the SuggestionProvider seam is durable on origin/main. Injection-pure (no cc/zod arrow), one-call, jsonSchema via zod-4 z.toJSONSchema, validate = videoSchema.parse (enforces never-emit-avatarDataUri for free), both-mirrors-verified."
    state: SHIPPED
    commit: "sovereignagents-platform@881970e0 (merged to origin/main via 676924e9)"
    check: "MY OWN ancestor-check: git merge-base --is-ancestor 881970e0b65b5de3ce17c346ea94884474e28472 origin/main → rc=0 (BUILD-62); hud-suggest.ts + test present on origin/main; make verify rc=0 pre-merge (881970e0); both-mirrors dual-parse PASS/PASS. Merge commit 676924e9."
    gate: "make verify + own ancestor-check on origin"
  - claim: "north-star-DoD — the operator authors HUDs sustainably by briefing LLMaLS. HELD on the eval corpus (HUD gold pairs) + the composition-root cli (real-model authoring)."
    state: DESIGN
    commit: none
    check: "none yet — operator authors N real HUDs via brief→LLMaLS→frozen frontmatter→render and reports it sustainable (perceptual verdict); needs the eval corpus."
    gate: "BLOCKED-on-HUD-gold-pairs + cli (eval-enablement phase)"
---

# SOW — Phase LLMaLS-HUD · Rev B (SOW-08: instance MERGED to main — build phase closed)

> **rev-b:** the built instance is merged and verified durable on `origin/main`. My
> OWN ancestor-check (BUILD-62) returns rc=0 — `881970e0` is an ancestor of
> `origin/main @ 676924e9`, `hud-suggest.ts` + its test present on main. Confirmed
> from the bytes, not the merge output or a confirmation. The seam has its second
> instance in the trunk. The BUILD phase is closed; the stream is HELD for the eval.

## A. Merged + verified (BUILD-62, my own read)
Master merged `881970e0` to `main` (merge commit `676924e9`, `--no-ff`, push clean). Per the SOW-07 discipline — trust the ancestor check, not the merge output or any confirmation (his included) — I verified independently from my worktree: `git merge-base --is-ancestor 881970e0…472 origin/main → rc=0`, both files present on `origin/main`, merge commit named. The instance is durable on the trunk. (Note: an earlier verify block errored on a typo'd SHA `881970e0f`; the corrected block + my own read both pass. Same content-address-precisely lesson — I used the full SHA.)

## B. What the trunk now carries
`hudSuggestionProvider` — the HUD instance the seam was designed for (LS Rev AG §0.c: "not a HUD reimplementation"). Injection-pure (narrative-author imports neither content-collections nor zod), one-call, vocab + JSON Schema derived from the schema via zod-4 `z.toJSONSchema` (the SOW-03 walker collapsed to a built-in), `validate = videoSchema.parse` (the exact emission gate; enforces never-emit-`avatarDataUri` via cc's `.strict()` tweet), compose-from-prose-only. Gate-green, both-mirrors-verified. The SEAM class of failure is structurally impossible in the SHIPPED claim (commit + behavior-proving check).

## C. The stream is HELD for the eval — not done
The BUILD is complete and merged; the north-star DoD (operator authors sustainably) is **not** met — it waits on the eval, which needs HUD gold pairs. Honest state: the `hudSuggestionProvider` claim is SHIPPED; the `north-star-DoD` claim is DESIGN/HELD. A merged-but-uneval'd provider is a verified foundation, not the verdict.

## D. Eval phase (next — gated on gold pairs; do NOT start early)
When HUD's prose→`video:` gold pairs land (Master's carried hard dependency): (1) build the composition-root cli off merged `main` — a tsx entry loading `cc.DailyVideoSchema` (lint-moments dynamic-import pattern) + injecting `z.toJSONSchema`, so the operator authors for real; (2) eval byte-faithful over the gold pairs (both-mirrors, per the standing dual-parse check); (3) operator briefs real HUDs → the sustainable-authoring verdict + sample render (operator eyes). The cli is deferred until the corpus exists — it enables the eval the corpus makes meaningful (don't build the thing before the thing that justifies it).

## E. Chain & carried items
SOW-01 (gate→A) → 02 (design→ruled) → 03 (blocker+build-recon) → 04/05/06 (lint-moments fix saga → clean `531b2896`) → 07 (merge-drift, SUPERSEDED) → **08 rev-a (built, handover) → rev-b (MERGED `676924e9`, build phase closed, HELD for eval)**. Master carries: HUD **gold pairs** (the one dependency between the built provider and the verdict) and the **two-mirror drift-map** (empirically confirmed navigable; the dual-parse is the standing check that keeps it honest).

LLMALS-HUD-SOW-08
