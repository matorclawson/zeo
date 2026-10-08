# The fallback ends: rung-4 panels go back to the planner (org#730 Amendment 13 T2)

Branch `codex/comic-rung4-to-planner`: run at `b6672f91` (stacked on #210 `43105294`), then rebased onto main `6624582e` after #208–#210 merged, as `e27485ed` (same three commits; `dt verify` passes there).

## What changed

- **A render runs the C3 ladder through `applyC3LadderForRender`.** A panel that reaches rung 4 is a `C3LayoutError`, thrown before anything renders. It names each panel's reason and why rungs 2 and 3 failed, so the planner re-authors the panel or reports it.
- **Fixture decks keep regression coverage with `--legacy-layout`** (`dt comic-slides-render` and `sa-image generate-comic-carousel`).
  - The C1 solver draws those panels, each labelled `legacyLayout: true` in the manifest's `c3Repairs`.
  - The receipt reader binds them from the digest-bound manifest.
  - `decideAutonomousEpisode` holds any deck that carries one: `legacy-layout-never-publishes`, a configuration hold.
- **`dt ship` has no such flag,** so a ship render is always a pipeline render.
- The rule is documented in `docs/autonomy/COMIC_SLIDE_ADMISSION.md`.

## Evidence: 973, end to end

1. **Pipeline run:** `dt comic-slides-render --protocol=973-fixture-backpressure-slides`.
   - **Exit 1.** The run folder is created but stays empty: no PNGs, no receipt.
   - The error is in `pipeline-error.txt`: *"LayoutError: 3 panel(s) reached rung 4 of the C3 ladder, back to the script: …"*
2. **Legacy run:** the same command with `--legacy-layout`.
   - **Exit 0.** `legacy-c3Repairs.json`: slides 1, 2 and 4, panel 0, each `unrepaired`, `legacyLayout: true`.
3. **Observe, then decide** on that receipt.
   - Decide **exits 1, HOLD**. The findings include `legacy-layout-never-publishes`, and `run.legacyLayout` lists the three panels.
   - The decision is in `legacy-decision.json`, with an excerpt in `legacy-decision-excerpt.json`.
   - The other findings are the policy's standing holds for a packet without qualified checker evidence.

## Tests

- **`c3Ladder.test.ts`:** a publishing render throws `C3LayoutError` for the deck's-first-panel exchange; a legacy one returns it labelled.
- **`comicSlideReceipt.test.ts`:** the binding's `legacyLayout` is read from the manifest's `c3Repairs`, and is empty without them.
- **`autonomous.test.ts`:** a comic-slides binding with a legacy-layout panel is HOLD, a configuration class.
- **`dt verify` passes.**

The C5 evidence harness is now `c5-run3.sh`, which renders every (fixture) deck with `--legacy-layout`.
