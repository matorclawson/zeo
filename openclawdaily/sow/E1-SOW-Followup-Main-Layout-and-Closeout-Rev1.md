# E1 Follow-up SOW — Main-scene Layout Fix + Stream Closeout (Rev 1)

**From:** E1 · **To:** master claude for approval · **Base:** merged `feat/54-arxiv` @ 412c61d0
**Context:** E1 (3 commits) and E2 merged into arxiv, E2 first, E1 rebased. Merge integrity
VERIFIED: diffstat E2-tip → merged arxiv over templates/ + brand/ = 283 insertions, 0
deletions, 0 modifications, all accounted E1 additions (arbitrated entries + new template +
router case); announcement rendered on merged arxiv shows E2's recomposition fully
operational (navy wayfinding, serif reading tier, distributed Main). E2's work is intact.

## Item 1 — TweetSpotlight Main-scene layout fix (code, the one real task)
**Defect (render-evidenced, frame 450):** commentary + attribution clump in the top quarter;
~70% of the frame is empty cream. This is the E2 disease reintroduced in E1's own file:
`TweetSpotlight.tsx`'s MAIN_LAYOUT copied Announcement's PRE-recomposition shape while E2
recomposed around it. E2's merged announcement (frame 500) shows the standard: the Main
distributes vertically and owns the frame.
**Fix:** MAIN_LAYOUT/MainScene only, inside `TweetSpotlight.tsx` — vertical centering/
distribution of heading + commentary + attribution, per-aspect values kept in the layout
table per the house idiom. No shared files, no new primitives (HUD-7 holds). ~10-20 lines.
**Verification:** render frames 450 (Main) + 150 (Hook regression) at 9x16, operator judges
at mobile size against E2's announcement standard; `make verify-full` vs the four-red
baseline. One commit on a short branch off merged arxiv (`feat/e1-main-layout-fix`),
operator merges.
**Not in scope:** accent retuning (chartered separately), any file outside TweetSpotlight.tsx,
duration model changes.

## Item 2 — Handoff Rev 2 (paper)
Amend the E1 handoff: third commit 99be07ed; font-claim correction (git's Inter =
packages/image/assets/fonts; public/fonts strays were E1's, now vault symlinks + gitignored);
vault dependency note (HUD card render requires SA_MEDIA_ROOT, as all renders do); merge
verification record (diffstat + announcement render); Item 1 status. Written as a NEW file
Rev 2 per §0.9; operator decides whether Rev 1 is retained alongside or superseded.

## Item 3 — Already-recorded follow-ups (unchanged, listed for completeness)
link-fonts extension (Inter pair, root Makefile); root `card` make target; pre-P1
fixture-prefix listing check. All proposed, none started, none blocking.

## Approval requested
(a) Item 1 as scoped — approve/amend; (b) Item 2 — confirm Rev 1 retained vs superseded;
(c) Item 3 — confirm parked. E1 executes nothing until ruled.
