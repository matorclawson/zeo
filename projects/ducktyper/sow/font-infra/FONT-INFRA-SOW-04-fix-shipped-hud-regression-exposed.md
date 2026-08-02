---
sow: font-infra
project: ducktyper
rev: d
n: 4
schema_rev: 12
created: 2026-07-13
updated: 2026-07-13
supersedes: c
status: RULING-REQUESTED
lifecycle: ESCALATION
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sovereignagents-platform
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-font-infra
branch: fix/tweetspotlight-inter-fonts
last_host: riverar
last_head_sow_repo: bda5d34b492fd1284d243375f9dbe685b11d3517
last_head_work_repo: 676924e902fe4b44ee008954a2fbca3e9be41180
issue_first: true
# TWO FACTS, kept distinct. (1) The font fix SHIPPED behaviorally: the module-scope->in-
# component loader (matching BrandFont) clears the frame-530 delayRender hang; the render
# completes (rc=0, mp4), catch never fired (Inter loaded, not serif fallback), operator eyes
# confirm Inter renders. (2) That completed render EXPOSED a pre-existing HUD LAYOUT
# REGRESSION the abort was masking: a mixed-version HUD — newer wordmark + upper-right text
# (larger fonts) + newer bottom social banner, but the "What it means for you" Main block is
# the OLDER version (text cramped at top, smaller fonts, poor vertical-space use). NOT caused
# by the font fix (which touched only the font-LOAD mechanism, not layout — see the diff). The
# HUD-modernization effort (positioning, vertical space, larger fonts) appears partially lost
# on this base. RULING-REQUESTED: Master holds the context on where that work lives (branch /
# merged / reverted); this stream cannot recover it without that context (circle-of-control).
ledger:
  - claim: "tweetspotlight-inter-hang-cleared — the in-component loader clears the frame-530 delayRender timeout; render completes and Inter loads (not serif fallback)"
    state: SHIPPED
    commit: PENDING-COMMIT
    check: "make hud-sm-shorts-render post=2026-07-04 format=9x16 quality=social -> rc=0, all 1558 frames rendered+encoded, mp4 9036573 B (was: abort at frame 530). 'was called but not cleared' count=0 (was: present). serif-fallback warn count=0 (catch never fired -> Inter loaded). BEHAVIOR: render clears the frame it died on. Operator eyes confirm Inter renders on the card (perceptual half)."
    gate: "make hud-sm-shorts-render past frame 530 + operator eye-verdict on the mp4"
  - claim: "hud-layout-regression-exposed — the completed render reveals a mixed-version HUD (newer wordmark/banner, older cramped 'What it means for you' Main block); pre-existed the fix, masked by the abort"
    state: FINDING
    commit: PENDING-COMMIT
    check: "operator eye-verdict on the full mp4 + stills (frames 150/900/1200): wordmark + upper-right text + bottom social banner are the NEWER larger-font version; the 'What it means for you' Main block is the OLDER version (top-anchored, cramped, smaller fonts). The font-fix diff (TweetSpotlight.tsx loader only) cannot move layout -> regression is pre-existing, exposed not caused. Second-instance exposure: the hang masked it (render never completed to be judged)."
    gate: "none — perceptual verdict (operator eyes on the render); a layout regression is an eye-judgment, no automated gate"
---

# FONT-INFRA SOW-04 — font fix SHIPPED + URGENT: HUD layout regression exposed — RULING-REQUESTED

> **Supersedes SOW-03 (the DESIGN).** The component fix built per SOW-03 works — the hang is
> cleared, the render completes, Inter loads, operator eyes confirm. BUT the first-ever
> complete render of this card (the hang previously aborted it at frame 530, so no one had
> seen it finish) EXPOSED a pre-existing HUD layout regression. Two distinct facts: the fix
> shipped; a latent regression surfaced. This SOW records the ship AND escalates the
> regression to Master, whose context is needed to recover it.

## A. The font fix SHIPPED (behavioral + perceptual, both halves)
Built exactly per SOW-03: `TweetSpotlight.tsx`'s module-scope `delayRender`+`FontFace` block
converted to an in-component invisible loader (`InterCardFont`) matching
`comic-episodes/BrandFont.tsx` — `useState(() => delayRender())` on mount, `useEffect`,
`done`-guarded `finish()`, cleanup, same local pinned Inter TTFs (byte-identity preserved).

- `make verify` green on the attributable-clean base (FI-VERIFY-34, exit 0).
- **Render gate (FI-GATE-35):** `make hud-sm-shorts-render post=2026-07-04 format=9x16
  quality=social` → rc=0, all 1558 frames rendered+encoded, mp4 9036573 B. The exact frame
  that aborted before (530) now clears; 1029 frames rendered past it.
- **Hang gone (behavioral proof):** `delayRender "not cleared"` timeout count = 0 (was
  present at frame 530 before the fix).
- **Inter loaded, not fallback (FI-GATE-36):** serif-fallback warn count = 0 → the `.catch`
  never fired → the `FontFace.load()` promise SETTLED (the same discriminator that proved the
  bug in SOW-02, now pointing the other way).
- **Operator eyes (perceptual half):** confirm Inter renders on the card.

The fix is correct and complete for what it scoped: the hang is dead. This half is SHIPPED
(commit pending — see §E).

## B. URGENT — the completed render EXPOSED a HUD layout regression (operator's eye-catch)
The operator, viewing the full mp4, identified a **mixed-version HUD**:
- **NEWER version present:** the Sovereign Agents wordmark + upper-right text render in the
  larger-font modern treatment; the bottom social-media banner is the newer version.
- **OLDER version present:** the **"What it means for you" Main block** is the OLD layout —
  text anchored at the top, cramped, smaller fonts, poor use of vertical space. The
  HUD-modernization effort (element positioning, vertical-space maximization, larger fonts)
  is only partially reflected — the Hook/chrome got it, the Main block did not.

This is a real regression against a large, deliberate modernization effort the operator
describes as significant work.

## C. Why this is EXPOSED, not CAUSED (byte-grounded scoping — critical)
The font fix **cannot** be the cause, and this must be stated plainly so the regression is
diagnosed against the right history, not blamed on the loader:
1. **The diff is loader-only.** FI-DIFF-33 shows the entire change: the import line + the
   module-scope font block → in-component loader + the `<InterCardFont />` mount. It touches
   the font-LOAD mechanism and nothing else — no layout, no font-size, no positioning, no
   Main-block markup. A loader swap cannot move where text sits or how large it is.
2. **The regression was MASKED by the hang.** Before the fix, the render aborted at frame
   530 (the tweet card, in the Hook). It never reached — or never completed to be judged —
   the Main "What it means" block at all. No one had seen a *complete* render of this card,
   so the layout state was invisible. The fix removed the abort; the first complete render
   made the latent state visible. **Second-instance exposure (§6):** the fix is a free audit
   that surfaced what the hang hid.
3. **The base is `origin/main` 676924e9.** This worktree cut fresh from current main
   (FI-PROV-02/03). So whatever layout state is on this render is the state of main —
   independent of the font fix. If the modernized Main block is missing on main, it is
   missing on main for reasons that predate and are unrelated to this stream.

## D. RULING-REQUESTED — what this stream needs from Master
This stream **cannot recover the HUD modernization on its own**, for two doctrine reasons:
(a) **circle-of-control** — the modernization work is not this stream's charter (font-infra
scoped to the Inter load); hunting through branches/reverts for another effort's work and
re-landing it is scope this stream was not granted. (b) **Master holds the context** — where
the HUD-modernization work lives (an unmerged branch? merged then reverted? a stream still in
flight?) is Master's map, not derivable from my provisioned worktree without archaeology I'm
not chartered to do.

**The fork for Master:**
> **Q1 — where is the HUD-modernization work?** Is the modernized "What it means for you"
> Main-block layout (positioning, vertical space, larger fonts) on a branch not yet merged to
> main, merged-then-reverted, or in a stream still in flight? The render off 676924e9 shows
> the Hook/chrome modernized but the Main block old — which points to a partial merge or a
> layout that landed in one component and not the other.
>
> **Q2 — who owns the recovery?** Options: (a) re-scope font-infra to also recover the Main-
> block layout once Master points to the source (I hold a green worktree + the render
> harness); (b) hand the layout recovery to the stream that owns the HUD modernization
> (EDITORIAL-DESIGN? LLMaLS-HUD? — Master knows); (c) land the font fix NOW (it's correct and
> independent) and track the layout regression as a separate SOW so the font fix isn't held
> hostage to the layout recovery.
>
> **My lean: (c) for sequencing + (a) or (b) for the layout.** The font fix is correct,
> complete, and independent — it should not be blocked by the layout regression (they're
> orthogonal: load mechanism vs. layout). Land it (it unblocks the *hang*, which is real
> progress and what LLMaLS-HUD needed to render at all), and open a dedicated layout-recovery
> SOW under whichever owner Master designates, with Master's context on where the work lives.
> But the sequencing and ownership are Master's call, not mine.

## E. Commit status (holding for the ruling)
- The font-fix edit to `TweetSpotlight.tsx` is applied and verify-green in the worktree,
  **NOT yet committed** — I was about to commit + push for MASTER-MERGE when the operator
  caught the regression. Holding the commit until Master rules on sequencing (does the font
  fix land now independently, or wait?). The ledger `commit:` fields read `PENDING-COMMIT`
  and MUST be filled with the real SHA before this SOW is a valid SHIPPED record (the SHIPPED
  claim is not conformant until its commit exists — I will not write a fake SHA).
- Evidence for the regression: full mp4 at
  `$SA_MEDIA_ROOT/renders/comics/2026-07-04/2026-07-04_9x16_social.mp4` + stills at frames
  150/900/1200 (FI-STILL-37) routed to operator eyes.

## F. Resume pointer
Cursor **FONT-INFRA-SOW-04** (RULING-REQUESTED — urgent). State:
- Font fix: applied, verify-green, render clears frame 530, Inter loads, operator-confirmed.
  NOT committed (held for Master's sequencing ruling). Worktree `sovereignagents-font-infra`
  @ 676924e9, branch `fix/tweetspotlight-inter-fonts`.
- Regression: mixed-version HUD exposed by the completed render — newer wordmark/banner, older
  cramped "What it means for you" Main block. Pre-existing on main, masked by the hang,
  exposed by the fix. NOT caused by the font fix (loader-only diff).
- **Blocked on Master (§D):** Q1 where the HUD-modernization work lives, Q2 who recovers it +
  whether the font fix lands now independently.
- On ruling: fill the ledger commit SHAs, commit/push the font fix per the sequencing ruling,
  open the layout-recovery SOW under Master's designated owner.

FONT-INFRA-SOW-04
