---
sow: llmals-hud
rev: a
created: 2026-07-12
updated: 2026-07-12
supersedes: SOW-10 (LLMALS-HUD-SOW-10-not-finished-render-endtoend.md)
status: BLOCKED           # external obstruction: a foreign render-pipeline font-load bug blocks the full HUD render
lifecycle: ESCALATION     # genre: byte-grounded render finding routed to ARCH-SEP4 (per operator ruling)
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sovereignagents-platform
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-llmals-hud
branch: feat/llmals-hud
last_host: riverar
last_head_work_repo: 676924e902fe4b44ee008954a2fbca3e9be41180
issue_first: true
# RENDER ATTEMPTED (SOW-10 DoD). The provider authored a real post; the STILL rendered
# (provider→visual path proven, provider content visible in the frame). The FULL render
# FAILED at frame 585/1786 on a foreign tweet-card Inter font-load: TweetSpotlight.tsx
# requests staticFile("fonts/Inter-Regular.ttf")/Inter-Bold.ttf, which the linked vault
# does NOT have (vault has Inter_18pt/24pt/28pt-*.ttf, not the plain names) → FontFace
# never settles → module-level delayRender 28s timeout → render abort. NOT my provider/
# content (module-level, foreign component, hardcoded filenames). Routed to ARCH-SEP4.
# Stream DoD (operator-judged full HUD) stays OPEN. Not finished; not scope-reduced.
ledger:
  - claim: "provider BUILT + MERGED (stands, necessary-not-sufficient). 881970e0 via 676924e9. See SOW-08 rev-b."
    state: SHIPPED
    commit: "sovereignagents-platform@881970e0 (merged via 676924e9)"
    check: "own ancestor-check rc=0; make verify rc=0; dual-parse PASS. NECESSARY, not sufficient for the render DoD."
  - claim: "still-render — the provider authored a valid post (author-render-proof-v1: FakeLlmClient emit, cc DailyPostFrontmatterSchema.parse PASS), and make hud-sm-shorts-still frame=45 produced a REAL 2.2 MB frame with the provider's announcement content visible. The provider→post→render VISUAL path is proven wired. This is a PARTIAL — a still, not the full HUD; not the DoD."
    state: FINDING
    commit: "render-artifact: /Users/riverar/Documents/SA_Media/renders/comics/2026-07-12/2026-07-12_9x16_poster.png (2.2 MB)"
    check: "make hud-sm-shorts-still post=2026-07-12 format=9x16 frame=45 → rc=0, nonzero PNG, provider content in pixels. Operator has the frame; NO full-HUD verdict yet (mp4 blocked)."
  - claim: "stream-DoD — a full HUD rendered END-TO-END and judged by operator eyes. NOT DONE — BLOCKED on the tweet-card font bug below. No proxy substitutes for the mp4 + operator verdict."
    state: DESIGN
    commit: none
    check: "none yet — REQUIRED: make hud-sm-shorts-render succeeds → operator judges the mp4. Blocked until ARCH-SEP4 resolves the font load."
    gate: "BLOCKED-on-arch-sep4-font-fix, then operator-eye-verdict"
  - claim: "FINDING (routed to ARCH-SEP4) — TweetSpotlight.tsx font load requests filenames absent from the linked vault, hanging the render."
    state: FINDING
    commit: "sovereignagents-platform@676924e9:packages/hud-sm-shorts/src/templates/TweetSpotlight.tsx:50-69"
    check: "grep TweetSpotlight.tsx → staticFile('fonts/Inter-Regular.ttf') + Inter-Bold.ttf; vault (find $SA_MEDIA_ROOT/fonts) has Inter_18pt/24pt/28pt-*.ttf, NOT the plain names → FontFace.load() never settles → delayRender 28s timeout → render abort frame 585/1786."
---

# LLMaLS-HUD SOW-11 — render attempted; full render BLOCKED on a tweet-card font bug (→ ARCH-SEP4)

> Per SOW-10 I authored a real post via the merged provider and rendered. The STILL
> rendered — provider content visibly in the pixels, the visual path proven. The FULL
> render FAILED at frame 585/1786 on a foreign font-load bug in TweetSpotlight.tsx.
> It is NOT my provider or content (byte-grounded below); it is ARCH-SEP4's domain, so
> I report it and do not touch the component. The stream DoD (operator-judged full HUD)
> stays OPEN — not finished, not forced green by scope-reduction.

## A. What rendered (the partial — real, but not the verdict)
The provider authored `content/daily-posts/2026-07-12-llmals-render-proof.md` (FakeLlmClient emit, no creds; `cc DailyPostFrontmatterSchema.parse` PASS before write). `make hud-sm-shorts-still … frame=45` produced a real **2.2 MB** PNG with the announcement (badge, headline, tagline, series/social footer) visibly correct. **584 of 1786 frames rendered clean** in the full run. So prose brief → merged provider → `video:` → post → render is **wired end-to-end for the visual path.** But a still is not the full HUD; there is no operator-judged mp4, so the DoD is not met.

## B. The blocker (byte-grounded → ARCH-SEP4)
`packages/hud-sm-shorts/src/templates/TweetSpotlight.tsx:50-69` (at `676924e9`), at **module scope** (`if (typeof document !== "undefined")` — fires on import, for any render whose bundle includes this shared template):
```
const handle = delayRender("loading Inter for tweet card");
new FontFace("Inter", `url('${staticFile("fonts/Inter-Regular.ttf")}')`, { weight: "400" })
new FontFace("Inter", `url('${staticFile("fonts/Inter-Bold.ttf")}')`,    { weight: "bold" })
```
The linked vault (`$SA_MEDIA_ROOT/fonts`, via `make link-fonts`) has Inter **only** as optical-size-split faces — `Inter_18pt-Regular.ttf`, `Inter_24pt-Bold.ttf`, `Inter_28pt-*.ttf`, … — and **no** plain `Inter-Regular.ttf`/`Inter-Bold.ttf`. So `staticFile()` points at nonexistent files, `FontFace.load()` never settles, the `.catch` never fires fast enough, and the module-level `delayRender` holds until the **28s timeout → render abort at frame 585/1786.** The comment at line 43 says these are "the SAME pinned TTFs @sa/image feeds Resvg (copied from packages/image/assets/fonts)" — but `@sa/image/assets/fonts` is itself symlinked to the same vault (link-fonts), which lacks the plain names, so the assumption is stale.

## C. Scope — why this is NOT LLMaLS
The requested filenames are **hardcoded in a foreign component** and are independent of my post's content; the load is **module-level**, so it fires for every render importing `TweetSpotlight` (a shared template), regardless of `format`. The untouched `2026-06-22-announcement-sample.md` would fail identically. The code is dispositive on scope; I can run that confirming render on request, but the mechanism is content-independent by construction.

## D. What ARCH-SEP4 owns (their architectural call, not mine)
The font-resolution fix — e.g. place pinned `Inter-Regular.ttf`/`Inter-Bold.ttf` in the vault + `fonts.manifest`, OR point `TweetSpotlight` (and any sibling using the plain names) at the optical-split faces that exist, OR a shared font-registry resolution. I do NOT choose or apply it (circle of control; foreign render component, ARCH-SEP4 charter). This SOW is the report.

## E. My status + resume
BLOCKED on the full render; stream DoD OPEN. I will not declare finished on the still (a still is not the verdict — the exact SOW-10 lesson), and I will not strip `social`/the tweet card to force a pass (scope-reduction, §7). On ARCH-SEP4's fix: re-run `make hud-sm-shorts-render post=2026-07-12 format=9x16 quality=social` → present the mp4 → **operator eye-verdict** → record in SOW-12. The worktree + the provider-authored post STAY until the operator judges a rendered HUD.

## F. Chain
SOW-08 rev-b (provider MERGED) → 09 (session close, REVERSED by 10) → 10 (Master correction: NOT FINISHED, render owed) → **11 (render attempted; still rendered; full render BLOCKED on TweetSpotlight font bug → ARCH-SEP4; DoD OPEN)**.

LLMALS-HUD-SOW-11
