---
sow: social-cards
project: profrod-site
rev: a
n: 3
schema_rev: 17
created: 2026-08-18
updated: 2026-08-18
supersedes: 2
status: SHIPPED
lifecycle: DECISION-RECORD
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_head_work_repo: 974e78bb06522e6cea1c928c7dd211ab79542031
issue_first: true
done_when: "the real 54-char title (transformation-tracker-with-claude-code) and a synthetic 59-char reference title, both downscaled to 200px wide and viewed directly, read as genuinely comfortable — not just non-overlapping — and are judged close in legibility to the shortest real title (11-char claude-code) at the same 200px width; the courses crawler-facing og:image check still passes; full gate suite green; tree left uncommitted."
restaufwand: 1
ledger:
  - claim: root-cause-found-title-box-not-font-size-was-the-limit
    state: SHIPPED
    commit: profrod-site@UNCOMMITTED
    check: "Measured the headshot's REAL pasted bounding box directly (not assumed) at RULING-059's shipped constants: x in [992,1200], y in [415,630] on the 1200x630 canvas, computed from HEADSHOT_HEIGHT_FRACTION=0.32 and the cropped source's real 1851x1999 dimensions. Everything above y=415 has ZERO headshot overlap all the way to the canvas's right edge (x=1200). The shipped TITLE_BOX_W was still CANVAS_W*0.66-64=728px — sized as if the OLD 55-65%-of-height headshot still occupied that whole right column top to bottom, which it has not since RULING-059. ~360px of genuinely free width was going unused for every title line, which is why the largest-fit algorithm fix (SOW-2) still couldn't get a 54-char title comfortably large: it was correctly finding the largest size THAT FIT AN UNDERSIZED BOX, not the largest size the real canvas geometry could support."
    gate: "python3 arithmetic against the real paste_headshot() constants, run and shown in this session's transcript before any code was changed — the fix targets a measured geometry gap, not a guessed one"
  - claim: title-box-widened-and-reheighted-per-ruling-060-2d
    state: SHIPPED
    commit: profrod-site@UNCOMMITTED
    check: "scripts/social_card.py: TITLE_BOX_W changed from CANVAS_W*0.66-64=728px to CANVAS_W-64-48=1088px (a fixed generous right margin, not computed against the headshot's position, since the headshot's WIDTH footprint at x>=992 only matters for the bottom band, not the box's nominal width). TITLE_BOX_H reduced from 420 to 347 — capped so the box's bottom edge (TITLE_MARGIN_TOP + TITLE_BOX_H = 56+347=403) sits above the headshot's measured top edge (415) with a small buffer, so no title line ever shares a row with the headshot. TITLE_FONT_SIZE_MAX raised from 116 to 132 (a wider box supports a larger ceiling before 3-line wrapping kicks in for a 60-char title). TITLE_DESIGN_TARGET_CHARS=60 added as a named, checkable constant per RULING-060 §2d's explicit instruction to name the target rather than let it stay implicit."
    gate: "uv run scripts/social_card.py -> generated=12 (all 12 cards regenerated under the new box, none skipped as already-current)"
  - claim: downscale-200px-verified-against-real-54char-and-synthetic-59char-target
    state: SHIPPED
    commit: profrod-site@UNCOMMITTED
    check: "downscale_preview()'s default target_w changed 300->200 per RULING-060's lowered benchmark. Rendered and viewed at 200px: (a) claude-code.webp (11 chars, true shortest across all 4 collections) - trivially legible, as expected; (b) transformation-tracker-with-claude-code.webp (54 chars, the exact title the operator re-flagged) - every word distinguishable at a normal look, a real improvement over the pre-fix render, though 'Transformation'/'Tracker,' remain the tightest words on the card, an honest observation not rounded up to 'perfect'; (c) a synthetic 59-char reference title ('Building Reliable Multi-Agent Systems That Ship with Claude', composed to sit at RULING-060's ~60-char PRIMARY design target rather than only this repo's current 54-char max, per the ruling's explicit instruction not to design against 'whatever the longest title happens to be right now' a third time) - rendered via a direct call to render_card()/save_webp()/downscale_preview(), viewed at both full resolution and 200px: reads as GENUINELY comfortable at both sizes, closer to (a)'s ease than (b)'s, despite being 5 characters longer than the real title - evidence the box widening (not just a font bump) actually fixed the underlying constraint. Test artifact deleted after viewing, not part of the shipped deliverable."
    gate: "uv run scripts/social_card.py --downscale-preview claude-code; --downscale-preview transformation-tracker-with-claude-code; a one-off uv run python3 invocation importing scripts/social_card.py directly to render the synthetic 59-char string (not added as permanent content) — all three viewed with the Read tool at 200px"
  - claim: all-12-cards-regenerated-courses-crawler-check-still-passes
    state: SHIPPED
    commit: profrod-site@UNCOMMITTED
    check: "All 12 public/social/*.webp regenerated under the new box (a shared-template change affects every card, per RULING-060 §5's explicit instruction, not just the one flagged). npm run build -> 199 pages; grep -o '<meta property=\"og:image\"[^>]*>' dist/courses/*/index.html -> all 7 courses still point at their own /social/<slug>.webp, re-confirmed unaffected by the box/font change (the wiring mechanism from SOW-1/SOW-2 is untouched this rev). dist/lab, dist/videos, dist/stack still contain zero detail-page subdirectories - unchanged, pre-existing RULING-034 placeholder-content gating (SOW-2's finding), not re-litigated or re-broken this rev."
    gate: "npm run build; the exact grep from SOW-1/SOW-2, re-run"
  - claim: full-gate-suite-green
    state: SHIPPED
    commit: profrod-site@UNCOMMITTED
    check: "make images-check -> all 5 gates pass, check-social-cards scans 12; npx astro check -> 0 errors, 0 warnings; npx vitest run -> 17 files, 148/148 pass; node scripts/content-lint/index.mjs --all -> 166 files, all pass their floor."
    gate: "the same four commands named in every round this stream has run, re-run after this rev's box/font change specifically"
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---
<!-- >>> [FROM: social-cards] [TO: MASTER (profrod-site)] -->

# SOCIAL-CARDS SOW-3: the title BOX was the real constraint, not the font ceiling — widened per RULING-060

Supersedes SOW-2's title sizing per RULING-060, which supersedes RULING-059 in full but keeps
its §2a/2b/2c/2e (technical approach, commit-time generation, four-collection scope, output
path) and its headshot/url-mark sizes unchanged and confirmed correct. Read RULING-060 in full
before touching any code, per the coordinator's instruction.

## 0 — Boot

`zeo --locate social-cards`: chain dir confirmed, next rev n:3, supersedes:2. Work-repo HEAD at
session start: `974e78b` (matches the coordinator's cited landed sha for the SOW-2 fix).
Execution model per RULING-206: AGENT, commands run directly.

## 1 — What RULING-060 actually asked for, and why this is not "make the font bigger a third time"

The coordinator's message was explicit that this is not a magnitude bump: this repo's own
content is not the design ceiling — SEO-optimized titles (this site's own articles already run
to 75 characters) are the NORMAL case a card must render well, and verifying only against
"whatever the current longest title happens to be" is the same mistake shape that produced both
the RULING-058 miss and the RULING-059 near-miss. RULING-060 names a concrete design target
(~60 chars, PRIMARY case, not tail case) and a lower verification bar (200px downscale, not
300px) and explicitly reopens `TITLE_BOX_W`/`TITLE_BOX_H` as in-scope if font-size tuning alone
cannot get there.

## 2 — Root cause: the box was still sized for the OLD headshot footprint

Before changing any constant, measured the headshot's actual pasted position under RULING-059's
shipped values (`HEADSHOT_HEIGHT_FRACTION=0.32`), rather than guessing. The cropped source is
1851×1999; at 32% of 630px canvas height that's a ~201px-tall, ~186px-wide paste, placed at
`x=992, y=415` (bottom-right bleed offsets included). So the headshot's real bounding box is
`x∈[992,1200], y∈[415,630]` — it occupies roughly the bottom third of the canvas, on the right.
**Everything above `y=415` has zero headshot overlap, clear to the canvas's right edge.**

The shipped title box was still `TITLE_BOX_W = CANVAS_W*0.66 - 64 = 728px` — a width computed
once, under RULING-058's ORIGINAL 55-65%-of-height headshot, which genuinely did occupy a tall
right-hand column the box needed to avoid for its full height. RULING-059 shrank the headshot
to a small bottom corner but nobody re-derived the box's width against the headshot's NEW,
much smaller footprint — the box kept avoiding a column of space the headshot no longer
occupies for roughly two-thirds of the canvas's height. This is why SOW-2's largest-fit
algorithm fix, while a real and correct fix in itself, still couldn't get a 54-char title
comfortably large: it was finding the true maximum size that fit an UNDERSIZED box, not the
maximum the real canvas geometry actually supports.

## 3 — The fix: widen the box using the real freed geometry, cap height at the headshot's true top edge

In `scripts/social_card.py`:
- `TITLE_BOX_W`: `728px → 1088px` (`CANVAS_W - 64 - 48`, a fixed generous right margin — not
  computed against the headshot's x-position, since the headshot's width footprint only
  matters within its own y-band, not for the box's nominal width claim).
- `TITLE_BOX_H`: `420px → 347px`, capped so the box's bottom edge
  (`TITLE_MARGIN_TOP + TITLE_BOX_H = 56 + 347 = 403`) sits safely above the headshot's measured
  top edge (`415`) — no title line can ever land in the same row as the headshot. This is a
  side effect of respecting the headshot's real position, not the goal; width was the actual
  lever for the 54-60 char case, since width is what forces line-wrapping, which is what forces
  the size down for a long title in the first place.
- `TITLE_FONT_SIZE_MAX`: `116 → 132` — re-baselined upward now that a wider box supports more
  characters per line before hitting the 3-line wrap ceiling at a given size.
- Added `TITLE_DESIGN_TARGET_CHARS = 60` as a named constant, per RULING-060's explicit
  instruction to name the design target rather than let "roughly how long a title might be"
  stay an implicit, undocumented assumption a future rev could silently narrow again.
- `downscale_preview()`'s default width: `300 → 200`, matching RULING-060's lowered
  verification benchmark.

## 4 — Verification against BOTH the real 54-char title AND a synthetic 59-char target

Re-measured this session: the real flagged title
("The 12-Week Transformation Tracker, Run on Claude Code") is **54 characters**, not 56 — the
earlier count included frontmatter quote marks. Per RULING-060's explicit instruction not to
verify only against this repo's current content, also composed a synthetic 59-character
reference title ("Building Reliable Multi-Agent Systems That Ship with Claude") sitting right
at the ~60-char PRIMARY design target, rendered via a direct one-off call into
`scripts/social_card.py`'s own `render_card()`/`save_webp()`/`downscale_preview()` functions
(not added as permanent content — deleted after viewing).

All three viewed at the new 200px downscale benchmark:

- **`claude-code.webp`** (11 chars, true shortest across all 4 collections): trivially legible,
  as expected — the baseline for "easy."
- **`transformation-tracker-with-claude-code.webp`** (54 chars, the exact card the operator
  re-flagged): every word distinguishable at a normal look — a real, visible improvement over
  the pre-fix render at both full resolution and 200px. Honest observation, not rounded up to
  "perfect": "Transformation" and "Tracker," are the tightest words on the card at 200px — still
  legible, not straining, but the least comfortable words present.
- **The synthetic 59-char reference**: reads as GENUINELY comfortable at both full resolution
  and 200px — closer to the short title's ease than to the 54-char title's "improved but still
  the tightest spot" read, despite being 5 characters longer. This is the strongest evidence
  that the box widening (not merely a font-size bump) is what actually fixed the constraint:
  a longer string than the real flagged title renders MORE comfortably once it has the box's
  real available width to work with.

## 5 — All 12 cards regenerated; courses crawler-facing check re-confirmed

Per RULING-060 §5 ("a change to the shared template affects every card, not just the one the
operator flagged"): deleted all 12 existing `public/social/*.webp` and re-ran
`uv run scripts/social_card.py` clean — `generated=12 already-current=0`. `npm run build` → 199
pages; the same `grep -o '<meta property="og:image"[^>]*>' dist/courses/*/index.html` from
SOW-1/SOW-2 re-run: all 7 courses still point at their own `/social/<slug>.webp`, confirming
this rev's box/font change didn't disturb the wiring mechanism (which this rev did not touch —
only `scripts/social_card.py`'s render constants changed). `dist/lab`, `dist/videos`,
`dist/stack` still show zero detail-page subdirectories — unchanged from SOW-2's finding,
still the pre-existing RULING-034 placeholder-content gate, not this stream's scope, not
re-litigated this rev.

## 6 — Gate status

- `make images-check` (5 gates) → all green, `check-social-cards` scans 12.
- `npx astro check` → 0 errors, 0 warnings.
- `npx vitest run` → 17 files, 148/148 pass.
- `node scripts/content-lint/index.mjs --all` → 166 files, all pass their floor.

## 7 — Scope discipline: the concurrent font-vendoring stream, still untouched

`content/config/profrod.brand.yaml` and `scripts/check-fonts.sh` remain modified in this shared
working tree, plus untracked `vendor/fonts/Fraunces-*` files — the SAME concurrent
`fonts-fraunces-routed-gothic` stream's work flagged in SOW-2 §5, unchanged, not opened, not
touched, not reverted this round either. `git diff --stat` on those two files this session is
byte-identical to SOW-2's own citation of them.

## 8 — Generated artifacts for Master's review (uncommitted, per instruction)

All 12 `public/social/*.webp`, regenerated under the widened box:
`agentic-workflows-with-claude.webp`, `claude-code-for-business.webp`,
`tools-memory-and-multi-agent-systems.webp`, `transformation-tracker-with-claude-code.webp`,
`two-architectures.webp`, `voice-agents-not-chatbots.webp`, `why-agents-fail.webp` (courses, 7)
· `design-to-code-handoff.webp` (lab, 1) · `cowork-first-session.webp` (videos, 1) ·
`anthropic-models.webp`, `claude-code.webp`, `claude-cowork.webp` (stack, 3).

Diagnostic preview PNGs and the synthetic 59-char test render were generated during
verification and deleted before finishing — not part of the deliverable.

**Left uncommitted**, per instruction: `scripts/social_card.py` and all 12
`public/social/*.webp` are present in the working tree, unstaged, for Master's review.

## 9 — Carry-forward / restaufwand

**restaufwand: 1** — unchanged from SOW-2: lab/videos/stack detail pages remain placeholder-
gated (RULING-034), a different stream's scope; the `image=` wiring and now-widened card
template are both ready the moment content lands there.

**Channel audit:** no ruling-request opened this rev. RULING-060 fully specified the design
target and verification bar; the box-vs-font root cause was a concrete, locally-diagnosable
geometry measurement, not a design ambiguity requiring escalation.

## 10 — A pattern worth naming for whoever reads this chain next

Three rulings in a row (058→059→060) on the same template, and the last two both trace to the
same underlying habit: fixing the SYMPTOM a reviewer names (font too small, url too small)
without re-deriving the GEOMETRY that a prior fix changed. RULING-059 correctly shrank the
headshot but nobody re-checked whether the title box's own dimensions still made sense against
the headshot's new position — an assumption from an earlier ruling silently outlived the ruling
that changed its premise. The concrete habit this suggests for next time: when a sibling
element's size or position changes, measure ITS new actual bounding box before assuming a
dependent region's old boundary still applies, rather than only re-tuning the dependent
region's own internal parameters (font size) in isolation.

— social-cards, 2026-08-18
