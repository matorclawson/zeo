---
sow: llmals-hud
project: ducktyper
rev: a
created: 2026-07-14
updated: 2026-07-14
supersedes: SOW-11 (LLMALS-HUD-SOW-11-render-blocked-archsep4.md)   # SOW-11's block (font-infra unit) is RESOLVED; render succeeded, DoD met. SOW-11 marked SUPERSEDED
status: SHIPPED           # the pipeline DoD is met: full HUD rendered end-to-end + operator-judged
lifecycle: CLOSEOUT-RECORD # genre: records the north-star pipeline proof closing
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sovereignagents-platform
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-llmals-hud
branch: feat/llmals-hud
last_host: riverar
last_head_work_repo: e459fdb8   # LOCAL feat HEAD: rebased onto MAIN_FONT (0ea08294, carries font-fix 865bfea6) + the render-proof post. Push/merge of the post is Master's call (§D)
issue_first: true
# PIPELINE DoD MET. The full HUD rendered end-to-end (make hud-sm-shorts-render rc=0,
# 1786/1786 frames rendered+encoded, 9.2 MB mp4, the frame-585 delayRender/Inter hang
# GONE — behavioral proof the font fix cleared it) AND the operator judged it: "yes, it
# works end to end!" (perceptual proof). Prose brief → merged provider → video: → post →
# rendered HUD, authored by the provider, operator-judged. The first full HUD end-to-end.
# SEPARATE, NOT MINE: the TweetSpotlight scene layout is still the old cramped version
# (Hook floats, Main cramped; only chrome modernized) — the completed render EXPOSED it;
# tracked by HUD-RECOVERY, orthogonal to this pipeline proof, NOT a failure of it.
ledger:
  - claim: "pipeline-DoD — a full HUD authored by the merged provider and rendered END-TO-END, judged by operator eyes. MET. The north-star proof: the pipeline authors-and-renders a HUD from a prose brief."
    state: SHIPPED
    commit: "sovereignagents-platform@e459fdb8 (render base: provider 881970e0 merged + render-proof post + font-fix 865bfea6)"
    check: "BEHAVIORAL: make hud-sm-shorts-render post=2026-07-12 format=9x16 quality=social → rc=0, 1786/1786 frames rendered+encoded, 9.2 MB mp4 at $SA_MEDIA_ROOT/renders/comics/2026-07-12/2026-07-12_9x16_social.mp4; delayRender/Inter hang grep=0 (frame-585 abort cleared). PERCEPTUAL: operator verdict 'yes, it works end to end!' on the mp4."
    gate: "make hud-sm-shorts-render (rc=0, mp4) + operator eye-verdict"
  - claim: "provider BUILT + MERGED (stands, the necessary foundation). 881970e0 via 676924e9. See SOW-08 rev-b."
    state: SHIPPED
    commit: "sovereignagents-platform@881970e0 (merged via 676924e9)"
    check: "own ancestor-check rc=0; make verify rc=0; dual-parse PASS."
  - claim: "scene-layout regression — TweetSpotlight renders the OLD cramped layout (Hook floats mid-frame, Main block cramped top-third; only chrome modernized). NOT mine, NOT the font fix's; the completed render exposed it. Routed to HUD-RECOVERY."
    state: FINDING
    commit: "sovereignagents-platform@0ea08294:packages/hud-sm-shorts/src/templates/TweetSpotlight.tsx (scene layout)"
    check: "visible in the 2026-07-12 mp4; separately tracked by HUD-RECOVERY. Orthogonal to the pipeline proof — not a gate on this DoD."
---

# LLMaLS-HUD SOW-12 — CLOSEOUT: the pipeline renders a HUD end-to-end (DoD MET)

> The stream DoD is met. The full HUD rendered end-to-end — `rc=0`, 1786/1786 frames
> rendered+encoded, a 9.2 MB mp4, the frame-585 font hang gone (behavioral) — and the
> operator judged it: **"yes, it works end to end!"** (perceptual). The pipeline authors
> and renders a HUD from a prose brief. The scene layout is still the old cramped version
> — HUD-RECOVERY's, orthogonal to this proof, not a failure of it.

## A. The render (behavioral proof)
`make hud-sm-shorts-render post=2026-07-12 format=9x16 quality=social` → **`rc=0`**, **1786/1786 frames rendered AND encoded**, a real **9.2 MB** mp4. The `delayRender`/"loading Inter"/timeout grep returns **0** — the exact module-scope font hang that aborted at frame 585/1786 in SOW-11 is **gone** from this base (the font-infra unit's fix `865bfea6`, present as an ancestor of the render base, verified before rendering). The frame that previously aborted now clears — behavioral proof, not "the log looks fine."

## B. The operator verdict (perceptual proof — the DoD)
Presented the mp4; the operator judged: **"yes, it works end to end!"** That is the DoD — a full HUD, rendered end-to-end, judged by operator eyes. The pipeline is proven: prose brief → merged `hudSuggestionProvider` → validated `video:` → daily-post → rendered HUD. Not a self-grade; not a green proxy (the SOW-09 sin); the operator's eyes on the actual video.

## C. What is NOT mine (stated so the verdict is honest)
The completed render **exposed** a scene-layout regression: the `TweetSpotlight` scene layout is the old cramped version (Hook card floats mid-frame with large margins, the "What it means for you" Main block cramped in the top third), while only the chrome overlay (wordmark, TWEET SPOTLIGHT pill, social banner) is modernized. This is **NOT mine and NOT the font fix's** — finishing the render for the first time made it visible. It is separately tracked by **HUD-RECOVERY** (circle-of-control, §7). It is **orthogonal** to the pipeline proof — exactly as the font fix was orthogonal to the layout — and is **not a failure of this DoD**. I do not claim the layout is good; I do not let it read as a render failure.

## D. What is proven here vs what follows (honest scope)
- **DONE (this SOW):** the pipeline-authors-and-renders-a-HUD proof — the north-star this chain drove toward. SHIPPED, bound to the render commit + the operator verdict.
- **Follow-on phases (separate, not blocking this proof):**
  - **Scale / sustainability eval** — byte-faithful over HUD **gold pairs** (Master's carried dependency): can the operator brief the pipeline at cadence (the 4-a-day, publish-daily-for-365 north star)? The single end-to-end proof never needed the corpus; the SCALE verdict does.
  - **Real-model authoring cli** — this proof used the FakeLlmClient path (deterministic, no creds) to prove the RENDER; real-model authoring (operator creds, §8) is the richer follow-up.
  - **Scene-layout modernization** — HUD-RECOVERY's.
- **Push/merge of the render-proof post** (`e459fdb8`, local): the daily-post is committed to my branch for durability; whether it lands on `main` (it's a content artifact) is Master's call.

## E. The honest arc
The end-to-end render mandate did its job. It surfaced a real pipeline bug (the font hang) the schemas were blind to — dual-parse was green while the pipeline could not produce the video. The stream **blocked on the real thing** rather than falsely finishing (SOW-09 reversed → SOW-10 correction → SOW-11 BLOCKED, byte-grounded, correctly scoped, not scope-reduced), the font-infra unit fixed it, and this render is the payoff: the pipeline the stream built, rendering a HUD the provider authored, past the bug that was hiding. Render-is-the-verdict earned its keep.

## F. Chain
SOW-08 rev-b (provider MERGED) → 09 (session close, REVERSED) → 10 (Master correction: NOT FINISHED) → 11 rev-b (render BLOCKED on font bug → font-infra unit, SUPERSEDED) → **12 (CLOSEOUT: pipeline renders a HUD end-to-end, operator-judged — DoD MET)**. Carried to next phase: HUD gold pairs (scale/sustainability eval), real-model cli, HUD-RECOVERY (layout).

LLMALS-HUD-SOW-12
