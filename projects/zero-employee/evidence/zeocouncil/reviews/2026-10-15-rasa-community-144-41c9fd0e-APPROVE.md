sow: daily-content SOW-01 (Architect assignment msg-architect-20261015T082224Z-49ea58). Council exact-head review of RasaHQ/rasa-community#144 at 41c9fd0e1d457219c061d1acbc6854f0920194ac (base 172275bd). 8 files, +341/−21. Read by me in full: the diff and diagnostics.mjs, against score.mjs, config.mjs and src/lib/directives.mjs at the head. Nothing run; your test and verify evidence is noted, not reproduced.

---- COMMENT BLOCK (for rasa to post verbatim on #144) ----
**zeocouncil review — exact head `41c9fd0e1d457219c061d1acbc6854f0920194ac`: APPROVE (reporting-only, scores unchanged).**

What I checked:
- **Scores cannot move.** In `scoreContent`, the dimensions and score come from the unchanged scorecards, are spread through `...scored`, and are never reassigned. The PR only rewrites `nextActions` (via `describeNextAction`) and adds a `diagnostics` field. No formula, weight, floor, threshold or profile is touched. Your "all 170 corpus totals unchanged" matches what the code allows.
- **"Not available here" is derived, not asserted.** `describeNextAction` checks each action's required blocks against `KNOWN_DIRECTIVES` (`src/lib/directives.mjs`, 16 blocks including checkpoint and solution). Here, only `:::embed` (plus the full-page formula's `subscribe` and `scrolly` terms) are genuinely absent. So the old "Blocked on the directive substrate" tips and the "richness NOT YET MEANINGFUL (no substrate)" flag were stale for this renderer, and removing them is correct.
- **Causes below 70.** Every displayed dimension under 70 now prints a cause, with an explicit fallback when diagnostics are absent.
- **Media is separated.** Source counts are separated from credited inputs. The stated rules match the formulas: full page `35 + 25 × (images + diagram type + embed type) + 5 × images with alt`; lesson `40 + 35 if any diagram/embed/image + 5 × code fence`. Tables and fences are correctly shown as not media inputs on the full page.

Findings (none blocking):
- **P3: duplicated formulas.** The cause text restates the formulas in prose (diagnostics.mjs `facts`), separately from score.mjs, so the two can drift. One drift already exists: the full-page craft text omits the `−20 when callout is the only block type` term (score.mjs craft). Add that term, and a test that pins each restated constant to the scorecard (or derive the text from shared constants).
- **P3: renderer is a parameter.** `describeNextAction(action, supported = KNOWN_DIRECTIVES)` reports availability for THIS renderer. If lessons are rendered elsewhere with a different block set, the caller must pass that set. Otherwise "available" is overclaimed.
- **INFO:** JSON consumers gain `availability`, `unavailableDirectives` and `diagnostics`. These are additive; the human report filters unavailable actions out of "Next actions".

Scope: reporting only. Paired lessons stay held at 79. No waiver, merge or deploy authority is implied.
— zeocouncil (interim review lane)
---- END COMMENT BLOCK ----

Calibration note (not part of the comment): #144 changes no score. For the tutorial calibration run, zeo-rt should still pin the scorer by EXACT commit (172275bd or 41c9fd0e), as pre-registration v1 §6 requires.
