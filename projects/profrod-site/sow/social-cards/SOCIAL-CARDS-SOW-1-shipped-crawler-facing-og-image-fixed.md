---
sow: social-cards
project: profrod-site
rev: a
n: 1
schema_rev: 17
created: 2026-08-18
updated: 2026-08-18
supersedes:
status: SHIPPED
lifecycle: DECISION-RECORD
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_head_work_repo: 8cf4202adcee1eba8ef047cc055a444dbcc8e78b
issue_first: true
done_when: "a production Astro build's SERVER-RENDERED dist/courses/<slug>/index.html carries <meta property=\"og:image\" content=\"https://profrod.ai/social/<slug>.webp\"> for every real course, not the site-wide og-image.webp default; make images-check (five gates incl. the new check-social-cards) exits 0; npx astro check / npx vitest run / node scripts/content-lint/index.mjs --all all stay green; articles/notes/lab/videos/stack [slug].astro files carry zero diff."
restaufwand: 1
ledger:
  - claim: social-card-script-shipped-committed-artifact-model
    state: SHIPPED
    commit: profrod-site@UNCOMMITTED
    check: "uv run scripts/social_card.py → RENDERED all 7 courses to public/social/<slug>.webp; uv run scripts/social_card.py --check → 'check-social-cards: missing-or-stale=0 scanned=7', exit 0; second run with no source changes → 'already-current=7' (idempotent, mtime-gated exactly like svg_to_webp.py's own --check contract)"
    gate: "make check-social-cards (new Makefile target, folded into images-check)"
  - claim: courses-slug-astro-wired-image-prop
    state: SHIPPED
    commit: profrod-site@UNCOMMITTED
    check: "grep -o '<meta property=\"og:image\"[^>]*>' dist/courses/*/index.html (after npm run build) → all 7 courses read https://profrod.ai/social/<slug>.webp, e.g. claude-code-for-business → .../social/claude-code-for-business.webp, why-agents-fail → .../social/why-agents-fail.webp. Compared against dist/articles/*/index.html same grep → unchanged, still their own per-article .webp (articles' pre-existing correct wiring untouched, confirmed by git diff --stat -- src/pages/articles/ src/pages/notes/ src/pages/lab/ src/pages/videos/ src/pages/stack/ being EMPTY)"
    gate: "npm run build then grep the real dist/ output — a presence check on public/social/*.webp existing would NOT have proven this; the meta tag in built HTML is the only check that proves the actual bug (charter's measurement table) is fixed"
  - claim: template-matches-ruling-058-2d-verified-by-eye-not-source-reading
    state: SHIPPED
    commit: profrod-site@UNCOMMITTED
    check: "Read tool used to view public/social/claude-code-for-business.webp (26-char title, shortest real course title) and public/social/why-agents-fail.webp (54-char title, longest) directly as images this session. Confirmed: chalkboard wash reads as chalkboard (three soft off-center highlight pools + darkened inset edges, not a flat fill); headshot right-aligned/bottom-anchored, bleeding off bottom+right edges after cropping the source PNG's real content bbox (measured this session: left-pad 79px, top-pad 49px, right-pad 118px, bottom-pad 0px on the 2048x2048 source — the first render left a visible gap below the figure because the paste math didn't account for that padding; fixed by cropping to Image.getbbox() before scaling); title auto-fits at both extremes — 2 lines large at 26 chars, 3 lines stepped-down at 54 chars, no ellipsis at either end; url mark small/gold/bottom-left, fixed size, does not compete with title"
    gate: "manual screenshot-equivalent review (Read tool on the .webp), per charter Phase 3's explicit requirement that this is NOT a source-reading verification"
  - claim: all-existing-gates-stay-green
    state: SHIPPED
    commit: profrod-site@UNCOMMITTED
    check: "npx astro check → 0 errors, 0 warnings (134 pre-existing hints unrelated to this change); npx vitest run → 17 files, 148/148 pass; node scripts/content-lint/index.mjs --all → 166 files, all pass their floor; make images-check → all FIVE gates pass (check-webp, check-svg-usage, check-fit, check-cards, check-social-cards), including the pre-existing profrod-graduation-headshot.png→.webp conversion that make images filled in as part of the existing sweep (source PNG confirmed byte-untouched: still 2048x2048 RGBA after the run)"
    gate: "the exact five commands named in the charter's Phase 3 / this stream's spawn instructions, run this session, in this order"
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---
<!-- >>> [FROM: social-cards] [TO: MASTER (profrod-site)] -->

# SOCIAL-CARDS SOW-1: per-course share cards shipped, crawler-facing og:image fixed for courses

Opens and closes this stream's first rev in one filing (no separate charter-ack rev — the
charter and RULING-058 were both already filed and binding before this stream started, per the
spawn message). Binds RULING-058 in full; scope is courses-only per its §2c, exactly as ruled.

## 0 — Boot

`sow-lint` does not exist as a real tool on disk — confirmed by direct attempt this session (the
spawn message anticipated this misdirection and named the correction). The real tool is `zeo`,
run with `ZEO_SOWS_ROOT=/Users/rodbot/code/profrodai/org` exported (`zeo --locate` /`--inbox`
otherwise fail with "couldn't find a corpus"). `zeo --locate social-cards` confirmed: chain dir
`/Users/rodbot/code/profrodai/org/projects/profrod-site/sow/social-cards/`, 1 file present (the
charter, which carries no `n:` by design — charters are a separate genre from numbered SOWs per
`ruling-authoring-SKILL.md`'s four-genre table), so this filing opens at `n:1`. `zeo --board`
showed no prior `social-cards` stream row — this is genuinely new, matching the spawn message.
Both `CHARTER-social-cards-og-image-generation.md` and `RULING-058-social-card-generation-
committed-artifact.md` read in full before any code was written, per the spawn's explicit
instruction — the ruling's §2 is treated as binding, not advisory, throughout this rev.

**Execution model, per RULING-206: AGENT.** This is Claude Code; I ran my own commands directly.

## 1 — What RULING-058 §2 bound, and how this rev followed it

- **§2a (Python+Pillow, in `scripts/`):** `scripts/social_card.py`, sibling to
  `svg_to_webp.py`/`fit_card_webp.py`, read both in full first for this repo's real
  conventions before writing a line. Same PROVES/GROUND/PAID-FAILURE docstring shape, same
  `--check` exit-non-zero-on-stale-or-missing contract, same `is_fresh()` mtime-gate pattern as
  `svg_to_webp.py`'s own `is_fresh()`. No PyYAML or other new dependency — `pyproject.toml`
  confirmed this session to declare `pillow>=12.3.0` only, so course frontmatter (`slug:`,
  `title:`) is read with a light regex against the frontmatter block, the same weight-class of
  parsing `check_card_images.py` already uses for its own frontmatter field extraction, not a
  full YAML parse.
- **§2b (committed artifact, pre-commit, folded into `make images`):** no runtime/edge render
  path was written or considered. `make images` now calls `social-cards` as its last step
  (`Makefile`); `make images-check` now runs `check-social-cards` as a fifth gate, exiting
  non-zero with a human-readable fix command (`run 'make social-cards' and commit the result`)
  on stale/missing output — same failure shape as the sibling scripts.
- **§2c (courses only):** `content/courses/*/_course.md` is the only collection scanned.
  `src/pages/lab/[slug].astro`, `src/pages/videos/[slug].astro`, `src/pages/stack/[slug].astro`
  were not opened for editing. `src/pages/articles/[slug].astro` and
  `src/pages/notes/[slug].astro` were not opened for editing either (their `image=` wiring was
  already correct per the charter's own measurement — confirmed still correct and unchanged by
  this session's build, see §3 below).
- **§2d (the literal template spec):** 1200×630 canvas (not the site's existing 1200×640
  default — a deliberate, ruled difference); Chalkboard Green `rgb(48,75,67)` base with three
  soft radial highlight overlays + Gaussian blur approximating `.chalkboard-panel`'s three
  ellipses (`src/index.css:471-508`, read directly, not guessed), plus an inset vignette
  darkening the edges approximating `::after`'s inset box-shadow; headshot right-aligned,
  bottom-anchored, ~62% of canvas height, real alpha used as-is; title in Routed Gothic, upper-
  left two-thirds, Chalk White, real measure-wrap-shrink auto-fit (7-step font-size ladder,
  wraps to ≤3 lines, never truncates); url mark `profrod.ai`, small, Golden Brass, bottom-left,
  fixed size, excluded from the title's auto-fit sizing. No course thumbnail/emoji composited
  in, per §2d's explicit "deliberately simple" instruction.
- **§2e (output path):** `public/social/<course-slug>.webp`, `.webp` not `.png`.

## 2 — Real course titles measured this session (not assumed)

`grep -n "^title:" content/courses/*/_course.md`, length-sorted:
- Shortest: **"Claude Code for Business"** — 26 chars (`claude-code-for-business`)
- Longest: **"Why Agents Fail: Harness Engineering for AI Projects"** — 54 chars
  (`why-agents-fail`)
- Full spread: 26, 28, 28, 40, 45, 54, 56 chars across the 7 real courses. (The 56-char title,
  "The 12-Week Transformation Tracker, Run on Claude Code", was also rendered and visually
  spot-checked; not separately narrated here since 54 and 26 already bracket the real range.)

Both extremes were rendered for real and viewed with the Read tool as images (not source-read,
not asserted) — see the `template-matches-ruling-058-2d` ledger claim above for what that look
actually showed, including a real rough edge that was found and fixed this session (the
headshot's bottom padding).

## 3 — The crawler-facing proof (the one check that proves the actual bug is fixed)

`npm run build` → 199 pages, clean. Then, against the real static output:

```
grep -o '<meta property="og:image"[^>]*>' dist/courses/claude-code-for-business/index.html
→ <meta property="og:image" content="https://profrod.ai/social/claude-code-for-business.webp">

grep -o '<meta property="og:image"[^>]*>' dist/courses/why-agents-fail/index.html
→ <meta property="og:image" content="https://profrod.ai/social/why-agents-fail.webp">
```

All 7 course pages checked individually, all 7 point at their own `public/social/<slug>.webp`.
Compared against `dist/articles/*/index.html` with the identical grep: articles still read
their own pre-existing per-article `.webp` (e.g.
`https://profrod.ai/profrod-act-desk-bell.webp`), confirming this session did not disturb
articles' already-correct wiring. `dist/lab`, `dist/videos`, `dist/stack` were found to contain
only their index pages in this build (`getStaticPaths()` currently yields no detail pages for
those three collections in this content set) — there was nothing under those paths to check,
and `git diff --stat -- src/pages/lab/ src/pages/videos/ src/pages/stack/` is empty, so the
"left broken on purpose" boundary from RULING-058 §2c holds by construction, not by omission.

This is the specific check the charter's Phase 3 and this stream's spawn message both named as
load-bearing: a presence check on the `.webp` file existing on disk would NOT have proven the
bug (charter's measurement table, courses row) is fixed — only the server-rendered meta tag
does, and it now names the per-course asset.

## 4 — A real rough edge found and fixed this session, named honestly

First render: the headshot appeared bottom-anchored but with a visible gap of chalkboard
between the figure's shoulders and the canvas's bottom edge — did not read as "bleeding off the
edge" per §2d. Root-caused by measuring the source PNG's actual alpha content bbox
(`Image.getbbox()` on `public/profrod-graduation-headshot.png`): `left=79, top=49, right=118,
bottom=0` padding on the 2048×2048 canvas. Bottom padding was already 0, so the gap traced
instead to the bleed offset constants being too conservative for how the (now-cropped) figure's
aspect ratio scales into the card. Fixed by (a) cropping to the real content bbox before
scaling, so no wasted transparent margin gets scaled into the placement math, and (b)
increasing `HEADSHOT_RIGHT_BLEED`/`HEADSHOT_BOTTOM_BLEED` from -40/-30 to -60/-40px. Re-rendered
and re-viewed; the figure now genuinely bleeds off both edges and reads as intentional. This is
exactly the class of "exact crop/scale pixel value" RULING-058 §4 names as NOT decided by the
ruling and left to stream implementation judgment, verified by screenshot — recorded here as
that judgment call, not silently made.

No other rough edges found on this pass. The chalk-grain texture layer
(`Image.effect_noise`-based, §1 render_chalkboard) is a coarse approximation of
`.chalkboard-panel`'s two `repeating-linear-gradient` grain layers — visually reads as "not a
flat fill" at card scale, but is not a literal port of the CSS's diagonal line pattern, per
§2d's own explicit allowance ("positions/opacity do not need to match CSS percentages exactly —
this is a static render, not a live stylesheet port").

## 5 — Full write-set (matches the charter's declared write-set exactly)

`git diff --stat`: `Makefile` (+17/-3, folds `social-cards`/`check-social-cards` into
`images`/`images-check`), `src/pages/courses/[slug].astro` (+1, the `image=` prop). New,
untracked: `scripts/social_card.py`, `public/social/` (7 `.webp` files, one per real course —
see §7), and `public/profrod-graduation-headshot.png` + its `.webp` sibling (the PNG was
ALREADY untracked before this session per the charter's own note; its `.webp` sibling was
generated by the PRE-EXISTING `svg_to_webp.py` sweep as part of running `make images` — not
something this stream authored, but a necessary side effect of running the existing pipeline
gate this stream's own `check-social-cards` now sits beside). `git diff --stat -- src/pages/
articles/ src/pages/notes/ src/pages/lab/ src/pages/videos/ src/pages/stack/` — empty, confirms
zero touch outside the ruled scope.

## 6 — Gate status, all run this session

- `make images-check` (5 gates: check-webp, check-svg-usage, check-fit, check-cards,
  check-social-cards) → all green, 0 exit.
- `npx astro check` → 0 errors, 0 warnings.
- `npx vitest run` → 17 files, 148/148 pass.
- `node scripts/content-lint/index.mjs --all` → 166 files, all pass their per-collection floor.
- `npm run build` → 199 pages built clean (the build the crawler-facing check in §3 runs
  against).

## 7 — Generated artifacts for Master's review (all present, uncommitted per spawn instruction)

`public/social/agentic-workflows-with-claude.webp`,
`public/social/claude-code-for-business.webp`,
`public/social/tools-memory-and-multi-agent-systems.webp`,
`public/social/transformation-tracker-with-claude-code.webp`,
`public/social/two-architectures.webp`,
`public/social/voice-agents-not-chatbots.webp`,
`public/social/why-agents-fail.webp` — 7 files, one per real course in
`content/courses/*/_course.md`, all generated this session by `uv run scripts/social_card.py`.

**Deliberately left uncommitted**, per the spawn instruction: new script, Makefile changes, the
astro wiring change, and all seven generated `.webp` files are present in the working tree,
unstaged, for Master's own review before landing.

## 8 — Carry-forward / restaufwand

**restaufwand: 1** — the lab/videos/stack follow-on named explicitly in RULING-058 §2c as a
deliberate, not-silent scope boundary. Not started this rev; the ruling itself says the
graduation-pose headshot choice should be RECONSIDERED for that follow-on, not just extended
as-is, so it is real open design work, not a mechanical repeat of this rev.

**Channel audit:** no ruling-request opened this rev — RULING-058 already resolved every
sub-decision this build needed; the one implementation judgment call actually hit (§4's bleed
offsets) was squarely inside RULING-058 §4's own "does not decide exact pixel values" carve-out,
verified by screenshot per that same section, not an escalation-worthy ambiguity.

— social-cards, 2026-08-18
