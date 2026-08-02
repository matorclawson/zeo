---
sow: llmals-hud
project: ducktyper
rev: b
created: 2026-07-12
updated: 2026-07-12
supersedes: SOW-10 (LLMALS-HUD-SOW-10-not-finished-render-endtoend.md)   # SOW-11 supersedes SOW-10; rev-b corrects routing per Master's ruling. rev-a (→ARCH-SEP-4) preserved in git
status: SUPERSEDED           # still blocked on the full render — now on the Master-chartered FONT-INFRA UNIT (not ARCH-SEP-4)
lifecycle: ESCALATION     # genre: byte-grounded render finding, routing CORRECTED to the font-infra unit
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sovereignagents-platform
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-llmals-hud
branch: feat/llmals-hud
last_host: riverar
last_head_work_repo: 676924e902fe4b44ee008954a2fbca3e9be41180
issue_first: true
# rev-b ROUTING CORRECTION (Master's ruling). The TweetSpotlight Inter font bug is NOT
# ARCH-SEP-4's (they own the COLOR descriptor model, not font resolution). Master re-routes
# it to a FONT-INFRA UNIT he charters (same class as the link-fonts vault-manifest discipline).
# Master AFFIRMED: BLOCKED correct, still-is-not-finished held, no scope-reduction. The byte
# finding (§B) stands. LLMaLS-HUD stays BLOCKED on the font-infra unit; worktree + provider-
# authored post retained. On the fix: re-render → operator eye-verdict → SOW-12.
ledger:
  - claim: "provider BUILT + MERGED (stands, necessary-not-sufficient). 881970e0 via 676924e9. See SOW-08 rev-b."
    state: SHIPPED
    commit: "sovereignagents-platform@881970e0 (merged via 676924e9)"
    check: "own ancestor-check rc=0; make verify rc=0; dual-parse PASS. NECESSARY, not sufficient for the render DoD."
  - claim: "still-render — provider authored a valid post (FakeLlmClient emit; cc DailyPostFrontmatterSchema.parse PASS), and make hud-sm-shorts-still frame=45 produced a REAL 2.2 MB frame with the provider's announcement content visible; 584/1786 frames rendered clean in the full run. The provider→post→render VISUAL path is proven wired. PARTIAL — a still, not the full HUD; not the DoD."
    state: FINDING
    commit: "render-artifact: /Users/riverar/Documents/SA_Media/renders/comics/2026-07-12/2026-07-12_9x16_poster.png (2.2 MB)"
    check: "make hud-sm-shorts-still post=2026-07-12 format=9x16 frame=45 → rc=0, nonzero PNG, provider content in pixels. Operator has the frame; NO full-HUD verdict yet (mp4 blocked)."
  - claim: "stream-DoD — a full HUD rendered END-TO-END and judged by operator eyes. NOT DONE — BLOCKED on the font-infra font bug. No proxy substitutes for the mp4 + operator verdict."
    state: DESIGN
    commit: none
    check: "none yet — REQUIRED: make hud-sm-shorts-render succeeds → operator judges the mp4. Blocked until the font-infra unit resolves the load."
    gate: "BLOCKED-on-font-infra-unit-fix, then operator-eye-verdict"
  - claim: "FINDING (routed to the Master-chartered FONT-INFRA UNIT, NOT ARCH-SEP-4) — TweetSpotlight.tsx font load requests filenames absent from the linked vault, hanging the render."
    state: FINDING
    commit: "sovereignagents-platform@676924e9:packages/hud-sm-shorts/src/templates/TweetSpotlight.tsx:50-69"
    check: "TweetSpotlight.tsx → staticFile('fonts/Inter-Regular.ttf') + Inter-Bold.ttf; vault ($SA_MEDIA_ROOT/fonts) has Inter_18pt/24pt/28pt-*.ttf, NOT the plain names → FontFace.load() never settles → module-level delayRender 28s timeout → render abort frame 585/1786."
---

# LLMaLS-HUD SOW-11 rev-b — render attempted; full render BLOCKED on a font bug (→ FONT-INFRA UNIT)

> **rev-b:** routing corrected per Master's ruling. The TweetSpotlight Inter font bug is
> NOT ARCH-SEP-4's (they own the color descriptor model, not font resolution) — Master
> re-routes it to a font-infra unit he charters. Master affirmed: BLOCKED correct,
> still-is-not-finished held, no scope-reduction. The byte finding stands. rev-a (which
> routed to ARCH-SEP-4, following the operator's earlier steer) is preserved in git.

## A. What rendered (the partial — real, but not the verdict)
The provider authored `content/daily-posts/2026-07-12-llmals-render-proof.md` (FakeLlmClient emit, no creds; `cc DailyPostFrontmatterSchema.parse` PASS before write). `make hud-sm-shorts-still … frame=45` produced a real **2.2 MB** PNG with the announcement (badge, headline, tagline, series/social footer) visibly correct. **584 of 1786 frames rendered clean.** So prose brief → merged provider → `video:` → post → render is **wired end-to-end for the visual path.** But a still is not the full HUD; there is no operator-judged mp4, so the DoD is not met.

## B. The blocker (byte-grounded — unchanged from rev-a)
`packages/hud-sm-shorts/src/templates/TweetSpotlight.tsx:50-69` (at `676924e9`), at **module scope** (`if (typeof document !== "undefined")` — fires on import, for any render whose bundle includes this shared template):
```
const handle = delayRender("loading Inter for tweet card");
new FontFace("Inter", `url('${staticFile("fonts/Inter-Regular.ttf")}')`, { weight: "400" })
new FontFace("Inter", `url('${staticFile("fonts/Inter-Bold.ttf")}')`,    { weight: "bold" })
```
The linked vault (`$SA_MEDIA_ROOT/fonts`, via `make link-fonts`) has Inter **only** as optical-size-split faces — `Inter_18pt-Regular.ttf`, `Inter_24pt-Bold.ttf`, `Inter_28pt-*.ttf`, … — and **no** plain `Inter-Regular.ttf`/`Inter-Bold.ttf`. So `staticFile()` points at nonexistent files, `FontFace.load()` never settles, and the module-level `delayRender` holds until the **28s timeout → render abort at frame 585/1786.** The line-43 comment ("SAME pinned TTFs @sa/image feeds Resvg") is stale — `@sa/image/assets/fonts` is itself symlinked to the same vault, which lacks the plain names.

## C. Scope — why this is NOT LLMaLS (Master affirmed)
The requested filenames are **hardcoded in a foreign component** and independent of my post's content; the load is **module-level**, firing for every render importing `TweetSpotlight` (a shared template), regardless of `format`. The untouched `2026-06-22-announcement-sample.md` would fail identically — I can render it as the ground-truth falsification on request; Master affirmed the code is already dispositive on scope.

## D. Ownership — the FONT-INFRA UNIT (Master-chartered; NOT ARCH-SEP-4)
Master's routing correction: this is **render-pipeline font resolution**, the same class as the `link-fonts` vault-manifest discipline — not ARCH-SEP-4's color-descriptor surface. Master charters it as its own font-infra unit. The fix candidates (their call, not mine): place pinned `Inter-Regular.ttf`/`Inter-Bold.ttf` in the vault + `fonts.manifest`; OR point `TweetSpotlight` (and any sibling using the plain names) at the optical-split faces that exist; OR a shared font-registry resolution. I do NOT apply it (circle of control, §7). This SOW is the report, now correctly routed.

## E. My status + resume
BLOCKED on the full render (font-infra unit); stream DoD OPEN. I will not declare finished on the still (a still is not the verdict — the SOW-10 lesson), and I will not strip `social`/the tweet card to force a pass (scope-reduction, §7). On the font-infra fix: re-run `make hud-sm-shorts-render post=2026-07-12 format=9x16 quality=social` → present the mp4 → **operator eye-verdict** → record in SOW-12. The worktree + the provider-authored post STAY until the operator judges a rendered HUD.

## F. Cross-cutting pattern (Master banked for Rev 13 / DOCS-SORT — context, not my action)
Master flagged this font bug and ARCH-SEP-4's AIPE re-palette finding as two instances of one root class: **the render pipeline's SA-first infrastructure (fonts, colors) silently doesn't generalize to a second brand / a full render until something forces the untraveled path.** Both are "green on the path you ran (SA / still) is not green on the path you must support (a second brand / a full render)" — presence-vs-behavior at the infrastructure boundary. The font bug is the argument that the resolve-matrix exhaustiveness idea should generalize beyond color to *every* render-time resource resolution (does every `staticFile("fonts/...")` a bundle requests exist in vault+manifest?). This end-to-end render mandate is what surfaced it — the schemas were green while the pipeline couldn't produce the video.

## G. Chain
SOW-08 rev-b (provider MERGED) → 09 (session close, REVERSED) → 10 (Master correction: NOT FINISHED) → **11 rev-a (render attempted, still OK, full render BLOCKED → ARCH-SEP-4) → rev-b (routing CORRECTED → font-infra unit; Master affirmed BLOCKED/DoD-open)**. Next: SOW-12 records the post-fix render result + operator verdict.

LLMALS-HUD-SOW-11
