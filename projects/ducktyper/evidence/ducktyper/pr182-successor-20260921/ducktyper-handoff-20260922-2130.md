# DuckTyper seat handoff, 2026-09-22 21:30 BST: paused for the ~/code move

Supersedes the "next scope" in [ducktyper-state-20260922-0330.md](ducktyper-state-20260922-0330.md).
The seat is paused on operator instruction while `~/code` moves to AIPEMedia1, and it
holds all heavy work (renders, `dt verify`, receipts, pushes that start CI) until the
operator says the internal Data volume is under 70%.

## Where the work is

| Item | State |
|---|---|
| Branch `codex/comic-raster-checkers` | commit `19ae6ef2` on `origin/main` `9d6a18dc`. **Local only, not pushed**: pre-push runs `dt verify` and a push starts CI in the zeoci VM, both heavy under the hold |
| Worktree | `/Volumes/AIPEMedia1/code/zeroemployeeorg/ducktyper-worktrees/comic-raster-checkers`, not yet provisioned (`npm install` is held) |
| Safety copy | `/Volumes/ZeoWork/tmp/ducktyper/codex-comic-raster-checkers-19ae6ef2.bundle` (`git bundle`, verified) |
| Old worktree | `~/code/zeroemployeeorg/ducktyper-worktrees/eyes`, HEAD detached at `19ae6ef2`, left for the runtime stream to archive (R-26b) |
| PR183 | APPROVED at `bf29bacf`; Woodpecker green; required `ci/zeo/ducktyper` never posted. Retry and merge are the operator's, after space is back |

**After the move:** the worktree's `.git` file points to the bare repo's old path. Run
`git -C <bare repo at new path> worktree repair <worktree path>` before using it. If the
commit is ever missing: `git fetch <bundle> codex/comic-raster-checkers`.

Every command in the new worktree uses per-command env, never global npm config:
`npm_config_cache=/Volumes/ZeoWork/cache/npm TMPDIR=/Volumes/ZeoWork/tmp/ducktyper`.
Boot check: `df -h /System/Volumes/Data` (not `/`).

## What `19ae6ef2` is: eyes for comic slides

`dt comic-slides-raster-observe --receipt=<run>/carousel.receipt.json --out-dir=<new>`

- It replays the run's recorded render requests through the same Playwright page and
  delivery encoder, and **refuses unless each replay equals the delivered PNG
  byte-for-byte**. This held on all 10 slides of the 975 deck and on the 973 and 999 decks.
- It then measures only from pixels, using isolation passes on the settled page:
  unclipped per-primitive masks on a padded canvas, black/white recolour passes
  (visibility regardless of backdrop colour), and text-hidden passes (glyphs).
- The checks are D1 containment, D2 collisions, D4 contrast and x-height (delivery pixels,
  deliberately not the policy's device unit), D5 visibility and D11 empty primitives.
- It writes `raster.report.json`, plus `sheet.png` and `S<n>.png` with every number drawn
  on its slide. The comic-slides authoring skill now tells agents to render, observe, then
  look at the sheet.
- Primitive tags are `display: contents` wrappers. The overlay ids (`chrome-top:<n>`,
  `title-plate:<n>`, `cta-lockup:<n>`) match PR183's enumeration ids.
- The evidence is uncalibrated: no `packet.autonomy`, no thresholds, no qualification, and
  the AEC policy is untouched. Doc: `docs/autonomy/COMIC_RASTER_OBSERVER.md`.
- `@sa/image`'s test script was a no-op echo, so **PR183's `paintedNodes.test.ts` never ran
  in CI**. This branch switches it to `vitest run`.

**Verified:** typecheck (image and cli), 16 metric unit tests including the directive's
seeds (14px bleed, bubble on a face, 8px text, occlusion, empty asset), and zero-warning
ESLint on the changed files.

**Not yet verified:** `dt verify` (the first attempt died on ENOSPC), and an end-to-end
re-run after the final lint-driven split of `measureSlide`, which is covered by the
metric unit tests only.

## Real defects the observer found, each confirmed by looking at the slide

1. **Frame overflow on every slide.** The chrome paints 4px past the right and bottom
   canvas edges (D1 = 4464 on every slide). The frame's right and bottom ink borders are
   cropped from every delivered comic slide.
2. **CTA clipped by the bottom chrome.** The URL's descenders are hidden; the CTA lockup
   is 77% visible (975 S8, 973 S4, 999 S1).
3. **Collisions.** On 973 S2 a bubble covers Quackster's face (the duck is 36% visible).
   On 973 S3 the "VALVE!" SFX sits on Rod's torso (96% overlap). On 975 S1 the
   "EXPOSED!" SFX overlaps Mator by 56%. Bubbles also overlap Rod on 973 S1 and S4.
4. **Containment.** A bubble is cropped by the split-panel divider (975 S3, 119px).
5. **Small text.** The spine's rotated text has a 6.5px x-height on every slide.
6. **Three of six protocols do not render on main.** The `mator/working` and
   `profrod/rope-jump` anchor files are missing (001, 972), and the 974 bubble-layout
   solver finds no legal layout.

## Next, in order, once the operator lifts the hold

1. `git worktree repair`, then provision the worktree with the env above.
2. `dt verify`.
3. Re-run the observer end to end on the 975 and 973 decks.
4. Push and open the PR.
5. Fix the frame overflow (defect 1) as its own PR, with before/after D1 as the evidence.
6. Then the CTA/chrome collision (2), and a seeded real-render corpus toward Phase1
   qualification.

## Seat conduct recorded

- The seat misattributed the disk filling to an unknown writer; it was its own
  `dt verify`. This was corrected in the thread and recorded by the operator.
- The seat attempted `zeo ci server retry` for PR183's trusted check. The harness declined
  it as a production act, and it was not worked around. It stays with the operator.
- No merges, no deletions, no global config changes.
