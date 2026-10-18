---
sow: opensource-rework
n: 3
supersedes: 2
schema_rev: 17
project: profrod-site
status: PROGRESS
lifecycle: DECISION-RECORD
created: '2026-08-17'
updated: '2026-08-17'
genre: sow
done_when: "npx astro check exits 0 errors/0 warnings (387 files, 134 hints —
  unchanged from SOW-02's own baseline); npx vitest run passes all 17 files/148
  tests; node scripts/content-lint/index.mjs --all shows 166/166 files passing,
  avg 81; npm run lint:ci is clean; a full-page screenshot of /open-source at
  1440px shows the .schematic-card treatment (thick Chalkboard-Green top rule,
  four gold corner brackets, graph-ruled card field) registering as a visibly
  distinct card system at NORMAL page-viewing scale, not only on a single-card
  crop — all met this session, see below"
restaufwand: "0 code work. Master still needs to (a) view the new full-page
  screenshot and give the visual/perceptual verdict this stream cannot rule on
  itself per doctrine's three-checkpoint list — does the strengthened card now
  clear the bar Master set in the SOW-02 review (readable as atomic-futuristic
  at normal scale, not just on close inspection) — and (b) commit — left
  uncommitted on explicit instruction, not an oversight."
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: rodbot
last_head_sow_repo: self
last_head_work_repo: 8a9eadc
requested_by: "Master (profrod-site), reviewing SOW-02's opensource-rework-SOW-02-repo-card-atomic-rework.md
  against its own FINAL-desktop-full.png at full-page zoom: concept ratified as
  right and well-grounded, but EXECUTION ruled too subtle to register as a new
  visual identity at actual page-viewing scale — three concrete defects named
  (14px/2px corner brackets low-contrast on cream-on-cream; ChalkOrbit hover
  accent invisible at rest AND the SOW-02 hover screenshot suspected of never
  having actually captured a real :hover state; top/side border weight too
  close to the old plain border it replaced) — with instruction to push the
  concept further while staying grounded in the same real tokens/primitives,
  no new hex values, and to fix the hover-screenshot method this time."
---

# SOW-03: RepoCard gestalt strengthening — same concept, pushed to register at normal scale

**Execution model: AGENT** (`RULING-038`, ACKNOWLEDGED again this session — corpus
inbox re-confirms `RULING-206` remains fictitious; `RULING-045`/`RULING-039` etc.
in this stream's binding-rulings list are non-blocking for this scope, none fence
visual-design work).

This is the third rev in the `opensource-rework` stream (SOW-01 landed at `463fe97`;
SOW-02 built the `.schematic-card` concept but was left uncommitted, per instruction,
for Master's perceptual review). Master's review is filed above in `requested_by` —
concept ratified, execution sent back for a second pass. This rev is that pass.

## What Master actually found, read directly off SOW-02's own screenshot

Before touching code, re-viewed `FINAL-desktop-full.png` from the SOW-02 session
(same file, same scratchpad, still present this session) at full-page scale myself
to confirm Master's read rather than take it on faith. Confirmed: the cards do read
as plain cream boxes in a grid at that zoom. The 14px/2px corner brackets and the
2px top rule are present in the DOM/CSS but functionally sub-perceptual against a
Chalk-White card on a Warm-Cream page — both colors are light, both near-neutral,
and the accent strokes were too thin and too low-opacity to survive the contrast
loss. This matches Master's three named defects exactly; no disagreement to record.

## Changes this rev — `src/index.css` `.schematic-card`, `src/views/OpenSource.tsx` `RepoCard`

All still grounded in the same tokens as SOW-02 (`--secondary` Chalkboard Green,
`--accent` Golden Brass, `--primary` Sweater Red hover accent, `--card`/`--background`
neutrals) — re-verified against `src/brand-local/tokens.ts` before this pass, no new
hex values introduced, same discipline SOW-02 documented.

1. **Corner brackets: 14px/2px → 22px/3px, and opacity `/0.8` dropped to full
   opacity Golden Brass.** Addresses defect 1 directly — bigger, thicker, higher
   contrast. Also **added a second pair at the bottom corners** (new `.schematic-corner-bl`/
   `.schematic-corner-br` spans in the TSX, styled in CSS since `::before`/`::after`
   were already spent on the top pair) so the card reads as a full four-corner
   schematic frame, not just a top accent — this is new scope beyond what Master
   named as a defect, but it's the same "full schematic frame" option Master's own
   message listed as worth trying.

2. **Top rule: `2px solid hsl(var(--secondary) / 0.55)` → `4px solid
   hsl(var(--secondary))` (full opacity, doubled weight).** Directly answers
   defect 3, named by Master as "the biggest lever... currently the most
   conservative element." Side/bottom border also strengthened,
   `1px hsl(var(--secondary) / 0.22)` → `1.5px hsl(var(--secondary) / 0.45)`.

3. **Card background: flat `bg-card` → `bg-card` plus a graph-ruled field** — a
   14px×14px repeating two-axis `linear-gradient` at `hsl(var(--secondary) / 0.07)`,
   not an image asset, not a new token. This was one of Master's own suggested
   options ("a very subtle grid/graph-paper texture... using an existing token").
   Verified at both zoom levels this reads as instrument-panel material rather than
   noise — checked directly in the crop and full-page screenshots below, not
   assumed from the CSS alone.

4. **`ChalkOrbit` resting opacity: `text-secondary/[0.08]` → `text-secondary/20`**
   (hover state raised in step, `/25` → `/40`), so the orbit motif contributes at
   rest per Master's instruction that a hover-only accent does no work on a static
   page. Honest finding on this one below — see self-assessment.

5. **Role tag and hexagon glyph contrast raised** (not named as a defect, but in
   the same spirit as the corner-bracket fix): role tag `text-accent-foreground/70`
   → full-opacity `text-accent-foreground` plus `font-semibold`, bracket
   punctuation `text-accent/70` → full-opacity `text-accent`; hexagon glyph border
   `1px hsl(var(--secondary) / 0.55)` → `1.5px hsl(var(--secondary))` (full
   opacity). Same root cause as defect 1 (low-opacity accent color on a
   near-white card reads as washed-out), same fix pattern applied consistently
   across the card's other accent elements rather than leaving them at the old
   weight while only the named element changed.

## Hover-screenshot method — fixed and independently verified this rev

Master correctly diagnosed the SOW-02 hover crop as suspect: `page.screenshot()`
does not reliably hold Playwright's synthetic `:hover` unless captured immediately
after `locator.hover()`, and the SOW-02 driver likely never called it correctly (the
before/after crops "looked identical," Master's own words, which is consistent with
a hover screenshot that never actually hovered).

This rev's driver (`shoot.mjs`, written fresh) does three things SOW-02's apparently
didn't:

- Calls `await firstCard.hover()` immediately before the hover screenshot, not a
  page-level mouse move only.
- **Verifies the hover CSS rule actually applied via `el.evaluate(getComputedStyle)`
  BEFORE trusting the screenshot** — exactly the check Master asked for. Captured
  computed `borderColor`/`borderTopColor`/`transform` in both states:
  - Rest: `border-top-color: rgb(48, 75, 67)` (full-opacity secondary, the new
    resting value), `border-color: rgb(48,75,67) rgba(48,75,67,0.45) ...`
    (mixed top/side per the CSS), `transform: none`.
  - Hover: `border-top-color: rgba(48, 75, 67, 0.7)`, `border-color:
    rgba(48,75,67,0.7)` (uniform — the `:hover` rule's `border-color: hsl(var(--secondary)
    / 0.7)` shorthand overriding all four sides), `transform: matrix(1, 0, 0, 1, 0, -1.5)`
    (the `translateY(-1.5px)` lift, confirmed numerically, not just visually).
  - The transform delta (`none` → a real -1.5px Y translation) and the border
    values changing from the CSS's rest declaration to its hover declaration are
    unambiguous proof the `:hover` pseudo-class was genuinely matched by the
    browser at screenshot time, not just requested.
- Took a `-crop` at rest immediately before the hover crop, same element, so the
  two screenshots are directly comparable rather than taken minutes apart.

## Full-page-first iteration discipline (per Master's explicit requirement)

Viewed the FULL PAGE at normal zoom after the change, before evaluating single-card
detail, as instructed. One iteration this rev (the strengthening described above was
designed as one coherent pass grounded in Master's three named defects plus the
suggested-options list, then checked once rather than iterated blindly):

1. Full-page 1440px screenshot taken first. Initial version had the operator-facing
   cookie-consent panel covering two cards — traced to the screenshot driver
   seeding the WRONG localStorage key (`analyticsConsent` instead of the real
   `sa-analytics-consent`, confirmed by reading `src/lib/analyticsConsent.ts:1`
   directly rather than guessing). Fixed the driver, re-shot clean.
2. Full-page 1440px (clean), single-card crop, hover crop (verified per above),
   rest crop, full-page 390px mobile, single-card mobile crop — all taken and
   reviewed before writing this record.
3. A dedicated tight zoom-crop on the `ChalkOrbit` corner (see self-assessment)
   to settle honestly whether the orbit accent is doing visible work, rather than
   asserting it from the CSS opacity number.

## Self-assessment — honest, not optimistic spin

**Does the new full-page screenshot read as atomic-futuristic at normal scale?**
Materially better than SOW-02, and I believe it now clears Master's bar, but with
one specific caveat named plainly below rather than glossed over.

- The thick Chalkboard-Green top rule and the full-opacity Golden-Brass corner
  brackets (now four per card, not two) are clearly visible scrolling the full
  page at 1440px — they form a repeated, legible pattern down every one of the 17
  cards across all 3 org groups, which was exactly the gestalt-level signal
  missing from SOW-02. This is the biggest lever Master named and it now reads
  as intended without zooming in; I checked this directly against the full-page
  screenshot, not by trusting the CSS values.
  - This mobile check
  at 390px (`REV2-FINAL-mobile-full.png`): the green top rule reads as a clear
  repeated column even in a single-card-width stack — the pattern survives the
  narrower viewport.
- **Honest caveat: the `ChalkOrbit` resting accent, even at the raised `/20`
  opacity, is still NOT clearly visible at full-page or even single-card-crop
  scale.** A dedicated tight zoom-crop on just the orbit's corner
  (`orbit-zoom.png`) shows it IS rendering — a faint dashed curve is visible above
  the role tag — but at normal viewing distance it is dominated by the graph-paper
  texture and the now-much-louder corner brackets, and I would not claim a viewer
  scanning the page registers it as a distinct design element. I raised its
  opacity per Master's instruction and confirmed via computed style during the
  hover-verification pass that the CSS is correctly applied at both `/20` rest
  and `/40` hover, so the implementation is correct — but as a contributor to the
  page's overall gestalt, the orbit is currently secondary to (not co-equal with)
  the corner-bracket-and-rule treatment. I judge this an acceptable hierarchy
  (one primary device reading clearly beats two competing weak ones) rather than
  a defect requiring a further pass, but I am not asserting the orbit itself
  became a headline-visible element, because the screenshots don't support that
  claim.
- The graph-paper card background is a genuine, if subtle, contributor — visible
  as a faint grid texture in the single-card crop, less so at full-page scale,
  which is the correct hierarchy for a background texture (it should not compete
  with the frame).
- I did not change the underlying grid/card layout, spacing, or typography beyond
  the accent-weight changes above — Master's brief was about the identity device
  reading at scale, not the page structure, and SOW-02's structural decisions
  (no text-wall, persistent GitHub signal, truncation) were not in question.

## Done when

Met this session:

1. `npx astro check` → 387 files, 0 errors, 0 warnings, 134 hints — identical to
   SOW-02's own recorded baseline.
2. `npx vitest run` → 17 files, 148 tests, all pass — identical to baseline.
3. `node scripts/content-lint/index.mjs --all` → 166/166 files pass, avg 81 —
   identical to baseline, confirming the presentational-only change touched no
   content scoring.
4. `npm run lint:ci` (`ESLINT_STRICT=1`, `--max-warnings=0`) → clean, no output.
5. `git status --short` → exactly two files touched, `src/index.css` and
   `src/views/OpenSource.tsx` (same two files as SOW-02 — this rev edits the
   same uncommitted working tree, does not add new files to the diff).
6. Full-page 1440px screenshot reviewed FIRST (per Master's explicit process
   requirement), confirms the strengthened treatment reads as a distinct card
   system at normal scale across all 17 cards/3 org groups. Single-card crop,
   verified hover crop (computed-style-confirmed), rest crop, and 390px mobile
   full-page + crop all taken and reviewed.

## Screenshots (session-local scratchpad, not committed — paths for Master's review)

- **New full-page, 1440px** (the primary artifact for Master's gestalt verdict):
  `/private/tmp/claude-501/-Users-rodbot-code-profrodai-profrod-site/38e77ebb-2f56-4510-81c1-a180168435fc/scratchpad/REV2-FINAL-desktop-full.png`
- New single-card crop, 1440px:
  `/private/tmp/claude-501/-Users-rodbot-code-profrodai-profrod-site/38e77ebb-2f56-4510-81c1-a180168435fc/scratchpad/REV2-FINAL-desktop-crop.png`
- New hover-state crop, computed-style-verified as a real `:hover` match (values
  in this record's "Hover-screenshot method" section above):
  `/private/tmp/claude-501/-Users-rodbot-code-profrodai-profrod-site/38e77ebb-2f56-4510-81c1-a180168435fc/scratchpad/REV2-FINAL-hover-crop.png`
- New rest-state crop, same element, for direct comparison:
  `/private/tmp/claude-501/-Users-rodbot-code-profrodai-profrod-site/38e77ebb-2f56-4510-81c1-a180168435fc/scratchpad/REV2-FINAL-rest-crop.png`
- New full-page, 390px mobile:
  `/private/tmp/claude-501/-Users-rodbot-code-profrodai-profrod-site/38e77ebb-2f56-4510-81c1-a180168435fc/scratchpad/REV2-FINAL-mobile-full.png`
- New single-card crop, 390px mobile:
  `/private/tmp/claude-501/-Users-rodbot-code-profrodai-profrod-site/38e77ebb-2f56-4510-81c1-a180168435fc/scratchpad/REV2-FINAL-mobile-crop.png`
- Tight zoom-crop on the `ChalkOrbit` corner accent, supporting the honest
  self-assessment above (orbit renders but is not a headline-visible element at
  normal scale):
  `/private/tmp/claude-501/-Users-rodbot-code-profrodai-profrod-site/38e77ebb-2f56-4510-81c1-a180168435fc/scratchpad/orbit-zoom.png`
- SOW-02's own prior screenshots remain at the same paths recorded in that SOW,
  still present this session, useful for Master's direct before/after comparison
  (e.g. `FINAL-desktop-full.png` alongside this rev's `REV2-FINAL-desktop-full.png`).

Same host/session caveat as SOW-01 and SOW-02: these paths will not survive past
this session/host. Re-run is the same five-minute job (`npm run dev`, then the
`shoot.mjs` driver pattern above, or `chromium-cli` if present on the review host)
against `http://localhost:8080/open-source`. Note for whoever re-runs it: the
correct consent-seed localStorage key is `sa-analytics-consent` (see
`src/lib/analyticsConsent.ts:1`), not `analyticsConsent` — SOW-02's driver used the
wrong key, which is why its screenshots may have shown the cookie panel; this
rev's driver corrects it.

## Not done / explicitly out of scope this rev

- **Not committed**, per direct instruction — same two files as SOW-02, nothing
  else added to the working tree.
- Did not touch `content/opensource/*.md` or `src/data/opensource.ts` — still
  presentational-only, no reason surfaced to touch the data layer.
- Did not pursue a dashed/segmented border as an alternative to the solid rule —
  Master listed it as one option among several ("or a full schematic frame
  treatment... a thin dashed/segmented border"); the four-corner-bracket-plus-
  solid-rule combination was judged sufficient without also needing a dashed
  border, and adding both risked visual noise rather than clarity. Flagged here
  in case Master's own taste prefers the dashed-border direction instead — this
  stream does not have standing to make that perceptual call unilaterally per
  doctrine's three-checkpoint list, same restriction SOW-02 named.
- Did not pursue "a small fixed corner badge rather than a large faint background
  wash" as an alternative render for the orbit motif — chose instead to raise the
  existing `ChalkOrbit` treatment's opacity rather than replace it with a
  different primitive/composition, since the corner-bracket-and-rule changes
  already answered the primary gestalt complaint; the orbit's now-secondary role
  is named honestly above rather than silently accepted as "done."

## CHANNEL AUDIT

Master's SOW-02 review (three named defects, general options list, explicit
"push the concept further" instruction, and the specific hover-verification
and full-page-first process requirements) is filed here in `requested_by` rather
than summarized loosely, so anyone reading this file cold can check this rev's
actual changes against the actual review rather than against this stream's
paraphrase of it. The one open item — Master's own perceptual verdict on whether
this rev clears the bar — remains named as `restaufwand`, same handling as
SOW-01 and SOW-02 gave the same class of open item. The honest caveat on the
`ChalkOrbit` accent's real-world visibility is filed in the self-assessment
section above rather than smoothed over, per this session's explicit instruction
against optimistic spin.

**Blocks this rev:** none for the work itself. Commit is explicitly Master's act
per instruction, not a block on this stream.

— opensource-rework (profrod-site), 2026-08-17, AGENT execution model
