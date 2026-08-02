---
sow: font-infra
project: ducktyper
rev: e
n: 5
schema_rev: 12
created: 2026-07-13
updated: 2026-07-13
supersedes: d
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sovereignagents-platform
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-font-infra
branch: fix/tweetspotlight-inter-fonts
last_host: riverar
last_head_sow_repo: 12a41f05bc31a3abfeac275e5ea81313f3397f14
last_head_work_repo: 865bfea6539e3d3d3e7c17fcec1b351c0b53add0
issue_first: true
# CLOSEOUT. The font fix is COMMITTED + PUSHED (real SHA, no longer PENDING): the SHIPPED
# claim now binds to sovereignagents-platform@865bfea6 on origin/fix/tweetspotlight-inter-fonts,
# merge-ready for Master's MASTER-MERGE (ruling (c): land independently). Master merges ->
# defines MAIN_FONT -> unblocks the rebase sequence. TWO carry-forwards to the recovery owner:
# (1) SHARPENED regression diagnosis — the layout regression is NOT confined to the Main block
# (SOW-04's framing); the Hook scene's card placement is ALSO old-layout (card floats mid-frame,
# huge empty margins), so it is SCENE-LEVEL vertical layout across the whole TweetSpotlight
# template that is old, with ONLY the chrome overlay (wordmark, TWEET SPOTLIGHT pill, social
# banner) modernized. (2) Q1 (where the modernization lives) still pending operator memory +
# Master's git-archaeology. Font-infra does NOT recover the layout (circle-of-control).
ledger:
  - claim: "tweetspotlight-inter-hang-fix-committed — the in-component loader clears the frame-530 delayRender hang; committed single-concern and pushed, merge-ready"
    state: SHIPPED
    commit: sovereignagents-platform@865bfea6539e3d3d3e7c17fcec1b351c0b53add0
    check: "make hud-sm-shorts-render post=2026-07-04 format=9x16 quality=social -> rc=0, all 1558 frames rendered+encoded, mp4 9036573 B (was: abort at frame 530). 'was called but not cleared' count=0 (was: present at 530). serif-fallback warn count=0 (catch never fired -> Inter SETTLED). make verify green on the attributable-clean base. Operator eyes + dedicated card stills (Hook frames 80/180/260) confirm Inter renders on the card, not serif. BEHAVIOR: the render clears the frame it died on AND the perceptual verdict passes. git push -u origin durability-confirmed: 865bfea6 is on origin/fix/tweetspotlight-inter-fonts."
    gate: "make hud-sm-shorts-render past frame 530 + make verify + operator eye-verdict"
  - claim: "hud-layout-regression-sharpened — the regression is scene-level (Hook card placement AND Main block both old-layout), not Main-block-only as SOW-04 framed; only the chrome overlay is modernized; pre-existing on main, exposed not caused"
    state: FINDING
    commit: 12a41f05bc31a3abfeac275e5ea81313f3397f14
    check: "operator eye-verdict on the mp4 + dedicated stills. Hook frames (80/180/260): the tweet card floats mid-frame with large empty margins above and below — same cramped/dead-space signature as the Main 'What it means for you' block (frame 500). The chrome overlay (SOVEREIGN AGENTS wordmark, TWEET SPOTLIGHT pill, bottom social banner) IS the modernized larger-font version. So the OLD layout is the scene content (Hook card placement + Main block), the NEW is only the chrome overlay. Sharpens SOW-04's 'Hook modernized / Main old' to 'chrome-overlay modernized / scene-content old across both scenes'. Font-fix diff is loader-only (FI-DIFF-33) -> exposed not caused."
    gate: "none — perceptual verdict (operator eyes on render + stills); scene-level layout is an eye-judgment, no automated gate"
---

# FONT-INFRA SOW-05 — font fix committed + merge-ready; regression diagnosis SHARPENED — CLOSEOUT

> **Supersedes SOW-04 (the RULING-REQUESTED escalation).** Master ruled (c): land the font fix
> now, independently; track the layout regression as its own routed finding. This closeout
> records the fix COMMITTED with its real SHA (the SHIPPED claim now binds to a real commit,
> not PENDING), and carries forward a SHARPENED regression diagnosis that SOW-04 under-scoped.
> Font-infra's active work is DONE at the merge handoff; the layout recovery is another owner's
> (circle-of-control).

## A. The font fix — SHIPPED, committed, merge-ready (real SHA)
Master's ruling (c) cleared the fix to land independently of the layout regression (orthogonal:
load mechanism vs. layout; the fix is the critical-path unblock that defines MAIN_FONT).

- **Commit:** `sovereignagents-platform@865bfea6539e3d3d3e7c17fcec1b351c0b53add0`
- **Branch:** `origin/fix/tweetspotlight-inter-fonts` (pushed `-u`, durability-confirmed — 865bfea6
  is on origin, FI-COMMIT-41 [6]).
- **Base:** fresh worktree off `origin/main` 676924e9; single-concern (only `TweetSpotlight.tsx`,
  50+/27−, the loader swap).
- **Behavioral proof:** render clears frame 530 (rc=0, 1558 frames, mp4 9036573 B); `delayRender
  "not cleared"` count=0; serif-fallback count=0 (catch never fired -> Inter settled). `make
  verify` green.
- **Perceptual proof:** operator eyes + dedicated Hook card stills (frames 80/180/260) show the
  card renders in Inter (Karpathy card, "The hottest new programming language is English.", clean
  bold sans-serif hook heading) — NOT serif fallback.

The SHIPPED claim now binds to a real commit (SOW-04's `PENDING-COMMIT` is resolved — the fix was
held for the sequencing ruling, ruled (c), then committed). No fake SHA was ever written.

## B. MASTER-MERGE handoff (the request to Master)
Requesting the MASTER-MERGE block (verified ancestor-check on origin) that lands
`865bfea6` on `main`, defines `MAIN_FONT`, and unblocks the serialized rebase (EDITORIAL-DESIGN +
LLMaLS-HUD fast-forward, SEAM-2 rebases at its pause). The layout regression (§C) does NOT gate
this merge — Master ruled them orthogonal.

## C. SHARPENED regression diagnosis (carry-forward for the recovery owner)
SOW-04 framed the regression as "Hook/chrome modernized, Main block old." The dedicated Hook card
stills (frames 80/180/260 — which SOW-04 did not yet have, because the earlier stills all
overwrote to one filename, FI-STILL-38's bug, fixed at FI-STILL-40) show that framing was
UNDER-SCOPED. Corrected, byte-grounded:

- **The chrome OVERLAY is modernized:** SOVEREIGN AGENTS wordmark, TWEET SPOTLIGHT pill (upper
  right), bottom social banner — all the larger-font newer treatment.
- **The scene CONTENT is old-layout, in BOTH scenes:**
  - *Hook:* the tweet card floats in the vertical center with large empty margins above and below
    — not the modernized vertical-space-filling placement.
  - *Main:* the "What it means for you" block is crammed into the top third (heading + 3 bullets),
    serif, with ~two-thirds of the frame empty below.
- **Therefore:** the lost modernization is **scene-level vertical layout across the whole
  TweetSpotlight template** (Hook card placement + Main block distribution/sizing), with ONLY the
  chrome overlay carrying the new treatment. The recovery is not one block — it is the scene
  layout of both Hook and Main.

This is still **exposed-not-caused** (the font-fix diff is loader-only, FI-DIFF-33; it cannot move
layout; the state is a property of main @ 676924e9, surfaced because the fix let the render
complete for the first time — §6 second-instance exposure). Recorded append-forward (SOW-04's
less-precise version stays as the record of what was first seen; this sharpens it — the correction
is more instructive than an overwrite).

## D. Handoffs (what is whose, per Master's routing)
- **Merge (Master):** land `865bfea6`, define MAIN_FONT, unblock rebases. §B.
- **Q1 — where the HUD-modernization work lives (Master + operator):** pending the operator's
  memory of the effort (stream / branch / timeframe), then a git-archaeology recon Master routes.
  The sharpened diagnosis (§C) narrows the target: the archaeology looks for the commit(s) that
  modernized the TweetSpotlight SCENE layout (Hook card placement + Main distribution), which
  either never merged, merged-then-reverted, or are mid-flight — while the chrome-overlay
  modernization DID land on main.
- **Q2 — layout recovery owner (Master):** LLMaLS-HUD (surface-adjacent) or a dedicated HUD-layout
  unit, chartered once Q1 locates the work. **NOT font-infra** (circle-of-control — font-infra
  scoped to the Inter load; it surfaced and proved-exposed-not-caused the regression and hands it
  off with a sharpened diagnosis; it does not recover it).

## E. Font-infra stream status — DONE at the merge handoff
Font-infra's chartered work (the TweetSpotlight Inter load) is complete: diagnosed (SOW-02:
falsified the charter's missing-file cause; hang-not-reject), designed (SOW-03: match BrandFont's
in-component loader), built + gated (SOW-04/05: render clears 530, Inter loads, committed +
pushed). At MASTER-MERGE the stream closes. The layout regression it surfaced is tracked here and
routed to another owner; font-infra does not carry it further.

## F. Discipline ledger (gaps the process caught this stream)
- **Charter cause falsified before build** (SOW-02) — the missing-file premise was stale; recon
  caught it. Banked as the Rev-13 candidate ("a charter's stated cause is an instrument").
- **zsh pipe-status block bug self-caught** (FI-RENDER-16) — `${PIPESTATUS[0]}` (bash) in zsh
  printed a false EXIT 0; the make log was ground truth. Fixed to `${pipestatus[1]}` / redirect.
- **Still-overwrite bug caught by the operator** (FI-STILL-38) — three `frame=` stills all wrote
  one `_poster.png`; I never had a distinct card frame until FI-STILL-40 renamed each. This is why
  SOW-04's regression scope was under-precise; §C corrects it.
- **Channel-discipline slip self-corrected** — the sharpened diagnosis + merge handoff were first
  put in chat prose; the operator held the line (§CHANNEL-DISCIPLINE: a finding/decision goes in a
  SOW, never chat). This SOW is that correction. Banked: the closeout is a SOW, not a chat summary.

## G. Resume pointer
Cursor **FONT-INFRA-SOW-05** (SHIPPED / CLOSEOUT, at the merge handoff). State:
- Font fix committed + pushed: `sovereignagents-platform@865bfea6` on
  `origin/fix/tweetspotlight-inter-fonts`, verify-green, render-proven, Inter-confirmed. Awaiting
  Master's MASTER-MERGE -> MAIN_FONT -> rebases unblock.
- Layout regression: scene-level (Hook card placement + Main block both old-layout; chrome overlay
  only modernized), exposed-not-caused, routed to Master (Q1 archaeology pending operator memory)
  + a recovery owner (Q2: LLMaLS-HUD-adjacent). NOT font-infra's.
- On merge confirmation: font-infra closes. No further font-infra action beyond the merge.

FONT-INFRA-SOW-05
