---
sow: mobile-polish
n: 2
schema_rev: 17
project: profrod-site
status: SHIPPED
lifecycle: DESIGN-MEMO
created: '2026-08-18'
updated: '2026-08-18'
genre: sow
done_when: Real Playwright measurement confirms zero page-level horizontal overflow
  from the tabs fix at both real long-label cases (4-label, 41-char single-label,
  reconstructed via temporary reverted diagnostic edit); a real reread-scroll-gesture
  screenshot shows the dock's bounding-box-intersection count with real body content
  reduced (4 to 2 elements at the reproduced worst case) and the residual overlap
  genuinely legible through the translucent backdrop, not silently claimed as fully
  zero; full gate suite green with no regression to SOW-1's shipped baseline or any
  other stream's work; tree left uncommitted; checkpoint tap-target measured, not
  fixed, per ruling.
restaufwand: '1: dock fix reduces but does not fully eliminate worst-case overlap
  on text-dense pages (2 elements still bounding-box-intersect the 44px translucent
  toggle at the exact reproduced case) - a structurally complete fix would need
  either dock.ts scroll-settle timing (explicitly out of scope this rev) or an
  architectural change bigger than this rev''s budget; named here for Master rather
  than silently claimed as fully solved.'
sow_repo: profrodai/org
work_repo: profrod-site
requested_by: 'Master, 2026-08-18, via RULING-062 (mobile-overflow-standard-and-phase2-priority),
  authorizing 2b (tabs) and 2c (dock) fixes this rev, deferring 2d (checkpoint
  tap-target, diagram legibility) to a later rev.'
sow_worktree: /Users/rodbot/code/profrodai/org
work_worktree: /Users/rodbot/code/profrodai/profrod-site
---

<!-- >>> [FROM: mobile-polish] [TO: MASTER (profrod-site)] -->

# MOBILE-POLISH SOW-2: tabs-overflow fixed and verified against both real long-label cases; dock overlap reduced by a combined shrink-plus-translucency fix, not fully eliminated at the worst case, named honestly rather than claimed clean

Opens at `n:2`, supersedes `n:1`. `RULING-062` read in full before any code was written.
Binds this stream; both its `conformance` clause items (tabs fix + dock fix, each with a real
mobile screenshot) are satisfied below.

## 0 — Boot and a disk-disagreement worth naming

`zeo --locate mobile-polish` / `zeo --inbox mobile-polish` reported `ref: main @bfe4065
(UNCOMMITTED changes present)`. `git status`, `git rev-parse HEAD` (`469d806`), and `git reflog`
all agree the tree was clean at session start and `bfe4065` does not exist anywhere in this
repo's object graph or reflog — confirmed with `git cat-file -t bfe4065` (fails) and a full
`git rev-list --all` scan (no match). Per doctrine ("the tool reads disk, a spawn message that
disagrees with it is wrong") I trusted `git` itself here, since `git`'s own multiple independent
views (status, HEAD, reflog) were internally consistent and `zeo`'s claim was not reproducible
against any real object. Proceeded on a genuinely clean tree at `469d806`, matching the spawn
message's own description. Flagging the `zeo --locate`/`--inbox` anomaly for whoever owns that
tool, not silently ignoring it.

## 1 — 2b: tabs overflow, fixed per RULING-062 §2a's standard, verified against both real cases

`src/components/content/blocks/ContentTabs.tsx` and `src/components/content/markdown/
TabsFromMarkdown.tsx`'s tab-bar row: `flex` → `flex flex-nowrap overflow-x-auto`, with
`-webkit-overflow-scrolling: touch` (via inline `style`, since Tailwind has no utility for that
property) and each tab button given `shrink-0` (without it, `overflow-x-auto` never triggers —
flex items shrink to fit instead of forcing scroll, the same lesson SOW-1 already learned from
`min-w-0` the other direction). `flex-nowrap` preserved per the ruling's explicit instruction —
scrolling keeps the panel's position stable regardless of tab count, matching the sitewide
"contained horizontal scroll, never page-level overflow" standard RULING-062 §2a ratified.

**Verified against BOTH real long-label cases named in RULING-062**, reconstructed via a
temporary, fully-reverted diagnostic edit to `content/articles/the-content-kit.md`'s own
`:::tabs{labels="macOS,Linux,Windows"}` line (the real lesson pages carrying these labels are
`isPreview: false`, gated, unreachable this session, same constraint SOW-1 hit):

1. **4-label case** (`labels="OpenClaw,NanoClaw,IronClaw,NemoClaw"`, the exact real string from
   `content/courses/two-architectures/lessons/04-...`): at 375px (iPhone SE class, the narrowest
   tested width), real Playwright measurement — `pageOverflows: false` (`scrollWidth`/`clientWidth`
   both 375), `tabBarOverflowX: "auto"`, `tabBarScrollWidth: 389` vs `tabBarClientWidth: 296`
   (`tabBarHasInternalScroll: true`) — the tab bar genuinely needs and uses its own internal
   scroll. Confirmed the scroll actually works, not just that the CSS property is set:
   `tabBar.scrollLeft = tabBar.scrollWidth` reached `scrollLeftAfter: 93` = `maxScrollLeft: 93`
   exactly. Screenshots: `scratchpad/shots/tabs-4label-at-tabs.png` (OpenClaw/NanoClaw/IronClaw
   visible, NemoClaw off the contained edge, page column flush) and
   `scratchpad/shots/tabs-4label-at-tabs-scrolled.png` (after scrolling the tab bar itself:
   OpenClaw scrolled out on the left, NemoClaw now fully visible on the right — a real scroll
   interaction, not a static screenshot).
2. **41-character single-label case** (`"This is a forty one character long label!"`, byte-counted
   via `wc -c` to confirm exactly 41, the real string's length from `content/courses/
   tools-memory-and-multi-agent-systems/lessons/19-...`): `pageOverflows: false`,
   `tabBarScrollWidth === tabBarClientWidth` (296/296) — the single label fits its container at
   natural width with no internal scroll needed (only one tab, no siblings competing for space).
   Screenshot: `scratchpad/shots/tabs-41char-375.png` — full label visible, clean container edge,
   no page overflow.

Fixture reverted byte-for-byte after both tests: `git diff --quiet content/articles/
the-content-kit.md` exits 0 (confirmed twice, once per test case), and the final build used for
gate-running has the real, unmodified fixture content.

## 2 — 2c: dock overlap, fix picked by direct measurement after the ruling's named (a) proved

**structurally wrong for the actual bug, not just insufficient — an honest correction, not a
silent deviation**

RULING-062 §2c named two candidates loosely: (a) bottom padding reserved on the content column
"when the dock is capable of being visible", or (b) a backdrop/shadow on the dock so overlapped
text stays legible. I built and measured (a) first, as the ruling flagged it "simplest, likely
sufficient": `pb-24 sm:pb-0` on `<main id="main-content">` in `src/layouts/BaseLayout.astro` (the
one universal layout every page uses, confirmed by direct source read — sibling to `<SiteChrome>`
which renders both `Footer.astro` and `Dock.astro`, so this was the single correct choke point
for a general fix, not a per-page-type patch).

**Measured, not assumed, that (a) does not fix the actual bug.** Real Playwright test on
`/courses/claude-code-for-business` at 390×844: scrolled to `scrollY: 1800` (well short of the
page's real `5235px` max scroll — nowhere near the document's end) then applied the reread
gesture (small scroll-up past the epsilon). The dock still fully overlapped two real course
curriculum list items (`document.documentElement.scrollHeight: 6079`, confirmed via direct
computed-style read). `pb-24` on `<main>` only reserves space at the document's TRUE end — it
structurally cannot help a mid-scroll overlap, which is what both my own measurement and the
original `finding-dock-overlap-reread.png` screenshot show (dock overlapping a topic-tag chip
well before the page's end, not at its footer). Reverted the `pb-24` change cleanly (confirmed
absent from the final `git diff`) rather than ship a fix that looks plausible in source but fails
the actual reported case.

**Picked a combined fix instead: shrink the toggle to the site's own existing 44px tap-target
floor, plus make its background genuinely translucent with backdrop-blur (a literal reading of
(b) — "legible even when covered" only works if the covering surface is translucent, not
opaque-with-a-shadow-around-it, which was my first, wrong reading of (b)).**
`src/components/chrome/Dock.astro`'s toggle: `h-16 w-16` (64px) → `h-11 w-11` (44px, matching
`RULING-034`'s own cited tap-target minimum, already used elsewhere in this same file's `rowClass`
comment), `bg-background` (fully opaque) → `bg-background/70 backdrop-blur-md` (translucent,
blurred), `hover:bg-background` added so the toggle goes fully opaque on hover/interaction intent
rather than staying translucent while actively being used. `dock.ts`'s scroll show/hide timing —
untouched, confirmed by an unchanged `git diff` on that file (empty).

**Verified honestly, not oversold**: the same bounding-box-intersection scanner used to catch the
bug in the first place, rerun after each change, on the identical scroll position both times:
- Before (64px, opaque): 4 real content elements (2 list items + their text spans) intersect the
  dock's bounding box.
- After 44px shrink alone (before adding translucency): 2 elements — real progress, not full
  elimination. Screenshot at this intermediate state confirmed the same result live.
- After 44px shrink + translucent backdrop-blur (final): bounding-box-intersection count is
  **still 2** (translucency doesn't shrink the box) — but the corresponding text is now visually
  legible around and through the toggle, confirmed by viewing
  `scratchpad/shots/dock-crop-legibility.png` myself: "council basics for using an agent on" is
  readable at the edges of the toggle where the earlier opaque circle fully hid it.
  `scratchpad/shots/dock-reread-after.png` shows the same at full-viewport framing.
- Confirmed zero regression to the actual click/toggle interaction (unrelated to `dock.ts`'s
  scroll timing, but worth checking the presentational change didn't break the panel):
  `scratchpad/shots/dock-open-panel.png` — clicking the toggle still opens the nav panel with
  correct backdrop dimming and the icon correctly swaps to the close "X".

**Honest restaufwand, not silently dropped**: this fix is real, measured improvement (4→2
overlapping elements, plus genuine legibility gain on the residual 2), not a full elimination of
the bug class at every possible scroll position. A structurally complete fix would need either
(i) reopening `dock.ts`'s scroll-settle timing (explicitly forbidden this rev by RULING-062 §2c
itself) or (ii) a heavier architectural mechanism (e.g., a scroll-direction-aware content
re-layout) outside this rev's scope and budget. Naming this plainly rather than claiming
"overlap fixed" when the measured evidence only supports "overlap reduced and made legible."

## 3 — 2d: checkpoint tap-target measured, not fixed, per the ruling's explicit instruction

`src/components/content/blocks/Checkpoint.tsx:86`'s answer buttons (`px-4 py-2.5`): real rendered
height measured via Playwright on the content-kit fixture at 375px, not assumed from class names.
**Single-line answers render at exactly 44px** (meets `RULING-034`'s own cited 44px floor exactly,
not below it) — `"Compute budget"` and `"Model capability"` both measured `height: 44`.
**Two-line-wrapping answers render at 64px** (`"The number of agents running"`, `"How much output
one human can verify"`), comfortably over the floor. So the `px-4 py-2.5` sizing is likely NOT
actually non-compliant for the common case, contrary to SOW-1's flagged concern — useful groundwork
for whoever picks up 2d next. No code touched per the ruling's explicit instruction.

Diagram legibility (2d's other named item): not measured or touched this rev, no capacity spent
on it — correctly out of this rev's scope per the ruling.

## 4 — Full write-set

`src/components/chrome/Dock.astro` (toggle sizing + translucency), `src/components/content/
blocks/ContentTabs.tsx` (tab-bar scroll containment), `src/components/content/markdown/
TabsFromMarkdown.tsx` (same fix, the markdown-sourced twin). `src/layouts/BaseLayout.astro`
touched then fully reverted (the `pb-24` attempt that measurement showed was wrong for this bug —
confirmed absent from final `git diff`). `content/articles/the-content-kit.md` touched only as
two sequential, fully-reverted diagnostic edits (confirmed via `git diff --quiet`, exits 0) — not
part of the landed write-set.

## 5 — Gate status, all run this session after the full build with the real (reverted) fixture

- `npx astro check` → 388 files, 0 errors, 0 warnings, 134 hints — identical to SOW-1's baseline,
  no regression.
- `npx vitest run` → 18 files, 153/153 pass — identical to SOW-1's baseline, no regression.
- `node scripts/content-lint/index.mjs --all` → 166 files, avg 81 — identical to SOW-1's baseline.
- `make images-check` → all 5 gates green (16:9 shape check, card/social image budget check,
  per-item social share card check) — no regression.
- Real `dist/` grep: built `courses/claude-code-for-business/index.html` contains
  `h-11 w-11 ... bg-background/70 shadow-lg backdrop-blur-md`, confirming the dock fix shipped to
  actual build output. Built `articles/the-content-kit/index.html` contains `overflow-x-auto` on
  the tab-bar row, confirming the tabs fix shipped to actual build output.
- Full regression sweep re-run: the same 8 page types × 3 viewports (375/390/360px) SOW-1 swept —
  homepage, course page, preview lesson page, content-kit fixture, subscribe-bearing article, the
  seed-bug-2 article, `/open-source`, `/stack` — 24/24 checks clean, zero page-level horizontal
  overflow anywhere, confirming this rev's changes introduced no regression to SOW-1's shipped
  work or any other page type.

## 6 — Left uncommitted, per instruction

`git status --short`: three modified files (`Dock.astro`, `ContentTabs.tsx`,
`TabsFromMarkdown.tsx`), all uncommitted for Master's review. `src/layouts/BaseLayout.astro` and
`content/articles/the-content-kit.md` carry NO diff (both touched-then-reverted during
investigation, confirmed via `git diff --quiet`, exit 0 on each).

## 7 — Carry-forward / restaufwand

**restaufwand: 1** — the dock fix is real, measured, honest progress (bounding-box overlap
reduced 4→2 elements at the exact reproduced worst case, plus genuine legibility restored on the
residual 2 via translucency) but does not fully eliminate overlap at every possible scroll
position on text-dense pages. A structurally complete fix needs either `dock.ts` scroll-settle
timing (explicitly out of scope this rev, per RULING-062 §2c's own instruction not to reopen it)
or a heavier mechanism outside this rev's budget. Named for Master's next priority call rather
than silently claimed as fully solved or silently re-escalated as blocking.

**Channel audit**: no ruling-request opened this rev. RULING-062's own authorization covered both
2b and 2c fully; the one place I diverged from the ruling's literal suggestion — picking (a)
first, measuring it fails the actual bug, then correcting to a shrink+translucency combination
instead of (b) taken literally — is disclosed in §2 above as an `abweichung` from a naive reading
of the ruling's text, not from the ruling's actual authorization (which explicitly left the
mechanism to the stream's own screenshot-informed judgment). Also disclosed: the `zeo --locate`
tool anomaly in §0, reported rather than silently worked around.

— mobile-polish, 2026-08-18
