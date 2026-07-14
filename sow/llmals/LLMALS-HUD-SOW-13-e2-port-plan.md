---
sow: llmals-hud
rev: a
created: 2026-07-14
updated: 2026-07-14
supersedes: none          # new work (Master's E2-port charter); SOW-12 (pipeline SHIPPED) stands
status: DESIGN            # recon done, port plan ready — CHECKPOINT before editing (Master's charter: confirm shape before the commit)
lifecycle: DESIGN-MEMO    # genre: the port plan + the one judgment call, for Master's confirm-or-adjust
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sovereignagents-platform
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-llmals-hud
branch: feat/llmals-hud
last_host: riverar
last_head_work_repo: e459fdb8   # current main tip (= origin/main); the port cuts from here
issue_first: true
# E2 PORT PLAN CHECKPOINT (Master's charter). TweetSpotlight (born c8b5d0a2 AFTER the E2
# arc) never got the per-template recomposition its six siblings received. Recon
# (E2-84/85/86) confirms a CLEAN PORT — the tweet card fits as a SceneBand child, no
# SPLIT. Plan below: Hook + Main scene bodies → SceneBand + hudScale roles, modeled on
# Announcement (d533f89d). Scope: TweetSpotlight scene bodies ONLY. Confirm-requested
# before editing; on confirm → port (isolated branch) → make verify → render a
# tweet-spotlight fixture → operator eyeball vs siblings → hand to Master for merge.
ledger:
  - claim: "TweetSpotlight-E2-port — forward-port Hook + Main scene bodies onto SceneBand/hudScale (the recomposition the six E2 siblings received; TweetSpotlight was born after the arc and missed it). Fixes the cramped top-anchored layout the completed render exposed. One file, two scene bodies."
    state: DESIGN
    commit: none
    check: "none yet — REQUIRED: make verify rc=0 + a tweet-spotlight fixture rendered and OPERATOR-EYEBALLED against the modern siblings (distribute layout, card-as-hero, no cramping). Perceptual verdict; no proxy substitutes."
    gate: "make verify + operator eyeball vs E2 siblings"
---

# LLMaLS-HUD SOW-13 — TweetSpotlight E2 port: recon + plan (CHECKPOINT before edit)

> TweetSpotlight was born `c8b5d0a2` *after* the E2 arc, so it never received the
> per-template `SceneBand`/`hudScale` recomposition its six siblings did — which is
> why the completed render exposed the old cramped layout. Recon confirms a **clean
> port** (not a SPLIT): the tweet card rides inside a `SceneBand` as a child, exactly
> as Announcement's blocks do. Plan below; confirm before I edit.

## A. Recon (E2-84/85/86, byte-grounded)
- **API:** `SceneBand` (`brand/SceneBand.tsx:14`) — props `ar, opacity, slideUp, align("center"|"start"|"distribute"), gapMultiple, opticalShift`; replaces the old absolute-inset flex `<div>`; `distribute` = space-evenly (the anti-cramp fix). `hudScale` — `hudType(ar)` → role sizes (`display/headline/body/callout/label/…`, never raw px), `hudLayout(ar)` → `padH/bandTop/bandBottom/gap`, `fitDisplaySize(ar, text)`.
- **Sibling pattern (Announcement, d533f89d):** Hook = `<SceneBand align="center" gapMultiple={0.6}>` wrapping a kicker + `<h1 fitDisplaySize>` + tagline; Main = `<SceneBand align={is169?"center":"distribute"}>` wrapping `SectionHeading` + `BulletList`. Each E2 commit is one template; net simplification (Announcement −139/+106).
- **TweetSpotlight current (old idiom):** `HOOK_LAYOUT`/`MAIN_LAYOUT` per-AR literals (`pad`, `hookFs`, `cardMaxW`, `cardScale`, `padTop`, `padH`, `gap`, `headingFs`, `bulletFs`); `HookScene` = absolute-inset flex-col center wrapping hook `<p>` + the card `<div>`; `MainScene` = absolute-inset flex-col `padding: 130px…0` **no justifyContent** (the cramp) wrapping `SectionHeading` + `BulletList` + optional attribution.

## B. Split check — CLEAN PORT (no SPLIT)
The one TweetSpotlight-specific element with no sibling precedent is the **hero tweet card** (XCard SVG via `dangerouslySetInnerHTML`). It composes as a **`SceneBand` child** — `SceneBand` wraps arbitrary children, so the card sits in the Hook band like Announcement's headline sits in its band. No E2-API gap; nothing forces a SceneBand change (which would be out of scope — shared primitive). Card sizing (`cardMaxW`/`cardScale`) is the only survivor of the dissolved layout literals → a small local `CARD_LAYOUT`.

## C. The plan (scene-by-scene; anchored edits, §4)
**HookScene:** outer `<div absolute-inset flex-col center padding gap>` → `<SceneBand ar opacity slideUp align="center" gapMultiple≈0.7>`; hook `<p>` `fontSize: L.hookFs` → `hudType(ar).headline` (**judgment flagged, §E**); card `<div>` kept, sized from local `CARD_LAYOUT[ar]{maxW,scale}`, its `cardRise` animation unchanged.
**MainScene:** outer `<div … padding:130px…0 NO-justify>` → `<SceneBand ar opacity slideUp align={is169?"center":"distribute"}>` (the anti-cramp fix); `SectionHeading` `L.headingFs` → `hudType(ar).label`; `BulletList` `L.bulletFs` → `hudType(ar).body`; attribution `<p>` `round(bulletFs*0.6)` → `hudType(ar).callout`. This is Announcement's Main pattern exactly (SectionHeading + BulletList in a distribute band).
**Dissolve:** `HOOK_LAYOUT`/`MAIN_LAYOUT`/`COL`/`HookLayout`/`MainLayout` removed; keep only `CARD_LAYOUT`. **Imports:** add `hudType`(+`fitDisplaySize` if used) from `../brand/hudScale`, `SceneBand` from `../brand/SceneBand`.

## D. NO-TOUCH (scope fence)
`InterCardFont` (the font-infra unit's in-component fix — working, not mine); `buildXCardSvg`/`useMemo`/`dangerouslySetInnerHTML` card build (single-source contract); `VideoShell` chrome (already modern); `CtaScene` (shared primitive); the schemas; the frame constants. Two scene bodies + their layout constants — nothing else.

## E. The one judgment for Master (why confirm before edit)
1. **Hook line role:** `hudType.headline` (fixed role, as I lean) vs `fitDisplaySize(ar, props.hook)` (fit-to-width, as Announcement's headline uses). The hook sits *above* the card-hero (secondary to it), so I lean `headline`; confirm or redirect.
2. **Card-in-band:** the hero card as a `SceneBand` child (no sibling has a hero SVG card). Low-risk (arbitrary children) but non-precedented — flagging so you confirm the composition rather than discover it at the eyeball.

## F. Verification plan (the eyeball needs a tweet-spotlight post)
My render-proof post is an *announcement* — it exercised the module but NOT TweetSpotlight's scenes (post-fix, `InterCardFont` mounts only when TweetSpotlight renders). To eyeball the ported Hook/Main I author a **tweet-spotlight fixture** via the provider (FakeLlmClient; cc-valid tweet-spotlight, avatar resolved at render). Then: port → `make verify` rc=0 → render the fixture (still frame past spring-entry, then full) → **operator eyeball vs the E2 siblings** → hand to Master for merge. Isolated branch; nothing on main until the eyeball passes and Master merges.

## G. Chain
SOW-12 (pipeline SHIPPED) → **13 (E2 port plan, DESIGN, confirm-requested)**. On confirm: port → verify → fixture render → eyeball → merge → SOW-13 rev-b records the result.

LLMALS-HUD-SOW-13
