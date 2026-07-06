# E1 Handoff — Tweet-card Dual Render (Rev 2)

**Rev 2 changes (post master-claude re-gate):** third commit `99be07ed` (totality entries
for E2's wayfindingAccents/emphasisAccents + font-symlink gitignore); font claim corrected
(git's Inter lives in packages/image/assets/fonts — the public/fonts copies were E1's
untracked strays, now vault symlinks, gitignored); NEW DEPENDENCY noted: the HUD card
render requires the media vault (SA_MEDIA_ROOT), as all renders already do; re-verified
in E2's merged shell (Inter-via-symlink certified under the real renderer, card seating
PASS at mobile size; provisional accents pending a Main-scene frame or the retune pass).

**Stream:** E1 · OpenCLAW Daily Production Kanban Rev 2
**Branch:** `feat/e1-tweetcard-dual-render` (worktree `sovereignagents-e1-tweetcard`, forked from `feat/54-arxiv` @ a56af679)
**Status:** DoD met. Awaiting master-claude review; merge order per kanban = E2 first, E1 rebases.

## Definition of done — met
ONE canonical fixture tweet (karpathy, byte-matched to fixture 903) renders correctly BOTH ways
from the SAME source (`buildXCardSvg` / XCardFields), verified by the operator looking at both
renders at mobile size; fixture committed as the regression anchor; `make verify-full` green.

## What changed (2 commits)

**`9c136567` — extract avatar resolver to @sa/image, inject into resolve-overlays**
One shared avatar-name → data-URI resolver (`@sa/image/sourceCards/resolveAvatar`) for all
adapters. `resolve-overlays.ts` receives it by injection per its own no-@sa/image pattern
(third sibling of `capture` / `renderSourceCard`); the orchestrator wires the real
implementation. Behavior byte-identical (same warn text, error message; when-to-resolve
guard stays at the call site). Node-side placement preserves the xCard purity split.

**`a76a0542` — tweet-spotlight: one tweet-card source, two renders**
- **Schema** (`hud-sm-shorts/src/schemas`): `TweetSpotlightSchema` — `tweet` sub-object maps 1:1
  onto XCardFields + asset-name `avatar`; caps mirror xCard.ts truncation constants
  (25/15/240/40) so authoring fails loud at content-gen. `avatarDataUri` render-time injected,
  never authored.
- **Registry**: `FMT_TWEET`, duration model case (HOOK 300 / card ≥240f scaling with text /
  commentary per-line / CTA 420), DEFAULTS entry (the fixture content).
- **Template** (`TweetSpotlight.tsx`): inline SVG per the Equation.tsx build-once/mutate-cheap
  injection idiom; deep import `@sa/image/sourceCards/xCard` (pure, zero imports — keeps the
  Remotion bundle node-free; the barrel is node-side); Inter loaded via FontFace from the SAME
  pinned TTFs @sa/image feeds Resvg, with delayRender; entrance animation on the wrapper only.
- **Router / motionSignatures**: one case; motion "rise" + FORMAT_STATUS line.
- **extract-post.mjs**: tweet-spotlight avatar resolution via the shared resolver (deep import —
  plain-node type-stripping does not remap the barrel's .js specifiers); media root resolved
  env → repo .env → link-media symlink realpath (mirrors the Makefile's include .env);
  missing root degrades to placeholder, never exits.
- **render-card.mjs** (`npm run card -- --post=<date>`): the newsletter adapter — same post
  file → extract-post → `renderXCard` → PNG in $SA_MEDIA_ROOT/renders/comics/<date>/.
  Runs under tsx (its graph needs .js→.ts remapping).
- **content-collections.ts**: `TweetSpotlightVideo` in the duplicate authoring gate;
  `avatarDataUri` deliberately absent there (authoring must reject it).
- **Fixture**: `content/daily-posts/2026-07-04-fixture-tweet-spotlight-karpathy.md`.

## How verified
- **Render verdict (operator eyes, mobile size):** HUD frame vs newsletter PNG — wrap points
  agree on the canonical single-line AND a temporary 5-line multiline probe (probe reverted,
  never committed); avatar circular clip identical; name/handle/timestamp baselines identical.
  Both renders shape text from the same font bytes by construction.
- **Gates:** verify-full green vs the standing four-red baseline
  (retime / 913 / voice-loader / evict-pair-flaky) on both commits;
  compile-002 / compile-920 IR byte-stability snapshots green on the extraction commit.

## Boundary & arbitration record
- E1↔E2 file lists exchanged; zero overlap. `motionSignatures.ts` ceded to E1 by E2.
- Operator arbitration: E1 added mechanical additive `"tweet-spotlight"` entries to
  **formatTokens.ts** (formatAccents — the VideoFormat source — + formatLabels),
  **VideoShell.tsx** (FORMAT_RADAR_RPS 0.06, FORMAT_GRID_OPACITY 0.055 = announcement's),
  **livingBackgrounds.ts** (null) — all E2 files; called out in the commit message;
  any E2 rebase conflict is trivial both-added.
- Accent `#6B7F8E` is **PROVISIONAL** — retune when E2's typography pass is judged.

## Left to do (none blocking P1)
1. Extend root `link-fonts` to also link `Inter-Regular.ttf` / `Inter-Bold.ttf` (mirroring
   JetBrains Mono). The vault copies exist at $SA_MEDIA_ROOT/fonts/; the two local symlinks in
   `hud-sm-shorts/public/fonts` are UNCOMMITTED (absolute paths) and are recreated by link-fonts
   once extended. Root Makefile = shared file, hence proposed not edited.
2. Root-Makefile `card` target wrapping `npm run card` (shape of `hud-sm-shorts-still`).
3. Pre-P1 check: does anything listing daily-posts respect the `fixture-` prefix?
   (`social.published` has no exclusion teeth — sole consumer is extract-post's table.)

## Warts recorded (not fixed — architecture, not stream scope)
- **Two format vocabularies, already drifted:** content-collections.ts hand-duplicates the whole
  video schema union vs hud-sm-shorts/src/schemas; `bgm`/`audioMood` exist only on the
  collections side. One should derive from the other.
- **Two `VideoFormat` types:** registry.ts (from FORMATS) vs formatTokens.ts (from formatAccents).
  Same name, parallel unions.
- Props JSON embeds avatar data URIs (~tens of KB) — fine at card scale; revisit with a
  file-path handoff if cards ever carry large media.
- (CORRECTED in Rev 2) Git's Inter lives in packages/image/assets/fonts; hud-sm-shorts/
  public/fonts strays were E1's own, now vault symlinks + gitignored. Repo-wide font
  centralization is chartered separately.

## P1 usage (the point of all this)
Author one `content/daily-posts/<date>.md` with `format: tweet-spotlight` →
`make content-gen` → HUD video: `make hud-sm-shorts-render post=<date>` (or still) →
newsletter PNG: `npm run card -w @sa/hud-sm-shorts -- --post=<date>`.
Avatars: drop `<name>.png` in $SA_MEDIA_ROOT/avatars/ (`make normalize-avatars`).
