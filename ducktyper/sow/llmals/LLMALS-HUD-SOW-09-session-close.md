---
sow: llmals-hud
project: ducktyper
rev: a
created: 2026-07-11
updated: 2026-07-11
supersedes: none          # chains from SOW-08 rev-b (the merge record stands); this is the SESSION-CLOSE handoff
status: HANDOVER          # this session is FINISHED (one of the three legitimate states — not stale). A fresh Claude resumes on the trigger below
lifecycle: HANDOVER       # genre: session handoff (§9) — resume state for the next Claude
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sovereignagents-platform
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-llmals-hud   # merged; branch may be deleted as Master's housekeeping
branch: feat/llmals-hud   # merged to origin/main @ 676924e9
last_host: riverar
last_head_sow_repo: 4015382   # sows HEAD after SOW-08 rev-b; reconfirm at this rev's commit
last_head_work_repo: 676924e902fe4b44ee008954a2fbca3e9be41180   # origin/main — the merge commit carrying the instance
issue_first: true
# SESSION CLOSE. The build milestone is complete: hudSuggestionProvider built,
# gate-green, both-mirrors-verified, MERGED to origin/main (881970e0 via 676924e9),
# byte-confirmed by my own ancestor-check. There is no un-gated humming work (the eval
# is gated on HUD gold pairs, which Master carries; the cli is deferred until then).
# So this session FINISHES cleanly — not stale, not parked. Resume trigger + steps below.
ledger:
  - claim: "hudSuggestionProvider MERGED — the HUD instance of the SuggestionProvider seam, durable on origin/main. (Full record: SOW-08 rev-b.)"
    state: SHIPPED
    commit: "sovereignagents-platform@881970e0 (merged via 676924e9)"
    check: "own ancestor-check rc=0 (BUILD-62); make verify rc=0; both-mirrors dual-parse PASS/PASS. See SOW-08 rev-b."
    gate: "make verify + own ancestor-check on origin"
  - claim: "north-star-DoD — the operator authors HUDs sustainably by briefing LLMaLS. HELD on HUD gold pairs (the eval corpus) + the composition-root cli."
    state: DESIGN
    commit: none
    check: "none yet — operator briefs N real HUDs, reports it sustainable (perceptual verdict). Needs the corpus."
    gate: "BLOCKED-on-HUD-gold-pairs (Master's carried hard dependency)"
---

# SOW — Phase LLMaLS-HUD · Rev A (SOW-09: SESSION CLOSE — build complete, resume on gold pairs)

> This session is finished — actively, not stale. The build milestone is complete and
> merged; the eval is externally gated on HUD gold pairs (Master carries it) and the
> cli is correctly deferred until then. There is no un-gated work to hum on and no new
> ruling to request, so the session closes with this handoff. A fresh Claude reads this
> and resumes when the trigger fires.

## A. State declaration (which of the three states this is)
**FINISHED.** Not humming (eval gated; cli deferred by Master). Not awaiting a ruling (the path is clear). The stream's build phase is done and durable in the trunk; the next phase has a single external trigger. This SOW is the clean close so resumption is perfect — the alternative (sitting HELD indefinitely) is the stale state the doctrine forbids.

## B. What's done (the §9 handoff — commit hashes + how-verified)
- **`hudSuggestionProvider` — built, merged, byte-confirmed on `origin/main`.** Commit `881970e0`, merged via `676924e9`. Verified by: `make verify rc=0` pre-merge (8 hud-suggest tests + 207 total); the both-mirrors dual-parse (`hud-dual-parse-v1`: the real provider on a brief emits a video both `cc DailyVideoSchema` AND `hud VideoPropsSchema` accept); and MY OWN `git merge-base --is-ancestor 881970e0…472 origin/main → rc=0` (BUILD-62 — not the merge output, not a confirmation).
- **Design as-built:** injection-pure (no cc/zod arrow), one-call, jsonSchema via zod-4 `z.toJSONSchema` (the SOW-03 walker collapsed to a built-in), `validate = videoSchema.parse` (enforces never-emit-`avatarDataUri` for free via cc's `.strict()` tweet), compose-from-prose-only.
- **SOW chain (all on origin):** 01 (gate→A) · 02 (design→ruled) · 03 (blocker+build-recon) · 04/05/06 (lint-moments fix saga → clean `531b2896`) · 07 (merge-drift, SUPERSEDED) · 08 rev-b (MERGED). This is 09 (session close).

## C. Resume trigger + exact steps (for the fresh Claude)
**Trigger: HUD produces prose→`video:` frontmatter gold pairs** (Master's carried hard dependency). On that signal, a fresh stream:
1. **BOOT** (§0/§1) — this is a NEW session: identity handshake, Boot Block, confirm you're on a worktree cut from *current* `origin/main` (which now carries the instance at/after `676924e9`); provision if needed.
2. **Recon the merged instance** — read `packages/narrative-author/src/hud-suggest.ts` on `main` (it's there); it needs no changes, only a consumer.
3. **Build the composition-root cli** off merged `main` — a tsx entry that loads `cc.DailyVideoSchema` via the `@sa/lint-moments` dynamic-import pattern (`await import(content-collections.ts)` under tsx) + injects `z.toJSONSchema`, so the operator authors for real: brief → `video:` yaml. (Real-model authoring needs operator creds — §8 checkpoint.)
4. **Eval** byte-faithful over the gold pairs (both-mirrors — the dual-parse is the standing check). Then the operator briefs real HUDs → the **sustainable-authoring verdict** + sample render (operator eyes). That verdict is the north-star DoD.

## D. Open items (carried, not blocking the close)
- **HUD gold pairs** — Master's carried hard dependency (the trigger). The one thing between the built provider and the verdict.
- **Branch housekeeping** — `feat/llmals-hud` is merged; Master may delete the origin branch. Not mine to delete without his word.
- **Provenance flag (FILE-63b):** a Track-A file (`quackverse/track-a/SOW-TrackA-core-fs-completion-Rev18.md`) was PRE-STAGED in the shared sows repo by another stream and rode my commit `4015382` to origin under my message. It's on origin (not lost) but its provenance is smudged — flagged for Master/Track-A. (My lesson: on a shared repo, `git commit -- <explicit path>` or reset unrelated pre-staged paths before committing.)

## E. Close
The instance the seam was written to receive is built, proven, and merged — the seam has its second instance in the trunk. The build is SHIPPED (bound to a commit + a behavior-proving check; the SEAM class of failure is structurally impossible in the claim). The sustainable-authoring verdict — the stream's real DoD — waits on the gold-pairs corpus, honestly. Session finished; resume on the trigger.

LLMALS-HUD-SOW-09
