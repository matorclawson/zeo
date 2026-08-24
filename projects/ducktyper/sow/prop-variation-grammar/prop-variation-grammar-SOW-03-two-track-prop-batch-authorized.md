---
sow: prop-variation-grammar
project: ducktyper
n: 3
rev: c
schema_rev: 17
incarnation: 20260824-world-prop-variation
created: 2026-08-24
updated: 2026-08-24
supersedes: b
requested_by: "operator approval and directive 2026-08-24"
status: PROGRESS
lifecycle: DESIGN-MEMO
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: matormini-01
last_head_sow_repo: 42921cd
last_head_work_repo: 42921cd
issue_first: true
done_when: "two labelled review-only tracks contain source/result/difference sheets plus per-candidate request, hash, alpha, and cost provenance; no output is promoted or wired"
restaufwand: 2
next_three_acts:
  - "Run the locked eight-candidate batch exactly once per candidate through source-anchored image-to-image and background removal."
  - "Produce track contact sheets and provenance receipts, then file a HELD successor for operator eyes."
  - "Promote/vectorize/wire nothing unless a later explicit review authorizes selected results."
ledger:
  - claim: two-track-batch-and-economics-are-frozen-before-provider-spend
    state: VERIFIED
    check: "this SOW §§1-3 enumerate 2 decorative and 6 display-surface candidates, one generation + one background removal each, cap 360 credits/$0.36 at the established rates, and zero retries"
    gate: "pre-spend ledger review"
  - claim: approved-zeppelin-is-excluded
    state: VERIFIED
    check: "§2 excludes zeppelin-1x1; it is neither sent to Recraft nor modified"
    gate: "batch manifest review"
---

# SOW-03 — Authorized two-track world-prop Recraft batch

**Created:** 2026-08-24 · **Last-updated:** 2026-08-24 · **Status:** PROGRESS

## 1. Operator decision and scope

The operator accepted the first Sputnik result visually and authorized expansion to other props.
This successor makes the required split explicit:

- **Track A — decorative world props:** variation is allowed, but native sticker/atomic identity
  remains strict. The object carries no information surface.
- **Track B — display-surface props:** each generated result must produce a front-facing, large,
  blank, readable plane. A visually attractive angled/display-cluttered result is a rejection,
  because it cannot carry in-world explanatory copy.

Every request has its own current prop source rendered as the single identity anchor. No character
asset is used. `zeppelin-1x1.svg` is excluded completely because its approved genuine-SVG/Phase-2
work is separate; neither it nor its accepted art is altered. All outputs remain temporary raster
review evidence and receive no vectorization, registry, or episode/HUD/comic wiring.

## 2. Frozen batch manifest and economics

The former pilot used `recraftv4_1` at 35 credits/$0.035 per generation and Recraft background
removal at 10 credits/$0.010. This batch has exactly eight candidates, one generation plus one
background-removal call each, **no retries**. The ceiling is 360 credits / **$0.36**. Any provider
price change, failed call, or retry need is a stop-and-file event rather than an implicit spend.

| Track | Candidate | Current identity source | Single permitted delta | Calls / cap |
|---|---|---|---|---:|
| A decorative | `sputnik-orbit-v2` | `sputnik-variant-2-1x1.svg` | ring orientation and a small signal beacon | 2 / $0.045 |
| A decorative | `zeppelin-noscreen-bank-v1` | `zeppelin-noscreen-1x1.svg` | gentle flight bank plus one antenna/fin detail | 2 / $0.045 |
| B display | `roboarm-small-front-v1` | `roboarm-1x1_small_screen.svg` | preserve arm; one large blank front-facing screen | 2 / $0.045 |
| B display | `roboarm-tilted-front-v1` | `roboarm-1x1_tilted_screen.svg` | correct display geometry to front-facing; preserve arm character | 2 / $0.045 |
| B display | `standing-single-front-v1` | `standing-data-display-single-column-1x1.svg` | preserve cabinet; one blank legible portrait display plane | 2 / $0.045 |
| B display | `standing-double-front-v1` | `standing-data-display-double-column-1x1.svg` | preserve cabinet; two large blank readable planes | 2 / $0.045 |
| B display | `tars-front-v1` | `tars-data-display-1x1.svg` | preserve appliance; blank front-facing cream screen | 2 / $0.045 |
| B display | `tars2-front-v1` | `tars2-data-display-1x1.svg` | preserve appliance; blank front-facing cream screen | 2 / $0.045 |

## 3. Request locks

All eight prompts share this style/safety lock: flat 2D vector/sticker cutout; one bold uniform
white outer outline; warm cream `#F4EDDA`, retro teal `#2F7E7A`, atomic orange `#E86A2E`, atomic
yellow `#F2C230`, charcoal `#3B3A36`; atomic-optimistic 1950s retrofuturism; centred isolated
object; transparent or simple neutral background; preserve recognizable source silhouette; no
text, lettering, numbers, logos, UI, gradients, glow, photorealism, 3D, chrome, metallic sheen,
pixel art, dark sci-fi, characters, faces, limbs, scenery, or new objects.

Track B adds: **the screen must be one (or explicitly two) large, blank, unobstructed,
front-facing cream plane(s), framed in teal/orange. No perspective skew, no generated dashboard,
and no busy slots substituting for a display surface.**

## 4. Mechanical and perceptual gates

Per candidate, retain source transport, raw provider output, background-removed result,
source/result amplified difference, hashes, prompt/model/strength/seed, provider response IDs,
credit receipt and alpha statistics. Generate separate labelled Track A and Track B contact sheets.

Track B has one additional non-negotiable gate: candidate display corners are measured on a 1024px
render and recorded as normalized `dataRegion` fractions; a debug one-line large-type render must
fit inside. The region is **provisional** until operator eyes freeze it against the candidate hash.
Failure to expose a suitable plane becomes `REJECT-DISPLAY-SURFACE`, not a CSS/perspective repair.

## 5. Stop conditions

- API error, billing ambiguity, or a request needing retry: stop the whole batch and file the
  ledger state; do not spend through it.
- Any output with text/logo/UI or failed transparency: preserve it as rejected evidence only.
- Any Track B display that is tilted, small, busy, or cannot carry large type: reject it even if
  the surrounding prop is stylistically native.
- Operator eyes decide whether any candidate becomes eligible for the later genuine-SVG process.

