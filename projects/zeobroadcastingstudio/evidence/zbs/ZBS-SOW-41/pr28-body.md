Every Rasa surface in the studio, Office Hours and Agent Concepts alike, now follows Rasa's September 2026 brand. The source is `rasahq/brand@ec1763a`: its README, `docs/colors.md`, `docs/fonts.md`, `docs/community-migration.md` and `design-system/src/tokens.json`. The operator supplied it on 2026-09-29.

## What changes

**Surfaces.** The teaching stage is warm cream (`#FAF6F0`), and panels and cards are bright cream (`#FFFBF5`) with thin taupe rules. Covers, chapters and breaks are the brand's "selective dark section": flat ink `#181210`. The navy walls, the refracted-glass image, the fractal and every purple gradient are gone.

**Pink, used selectively:**
- `#E85A91` for rules, marks, focus and selection;
- `#AA1E54` for accent text on cream;
- pink fills carry ink text;
- a subtitle sentence is ink, not pink.

**Type: the licensed STK Bureau faces,** served locally from `public/assets/fonts/stk-bureau/` (WOFF2 only):

| Role | Face |
|---|---|
| Headlines | Serif Book 350 |
| Reading and controls | Sans Book, Regular, Medium and SemiBold |
| Technical labels | Sans Mono Regular |

- **Licence and sign-off.** The folder's README records the EULA and the operator's and Rasa's sign-off (2026-09-29). This repository stays private.
- **Fallbacks** stay in every stack, and nothing is synthesized.
- **The brand review** now checks that all three STK families load.

**Logo.** The brand's black horizontal master goes on light surfaces, and the white one on dark; the purple variant is legacy. The files are unchanged originals.

**Simulations.** The Rasa simulations get a cream panel and ink text, with the brand's illustration colours for series: pink, blue, teal, orange ink and sage ink, each at least 3:1 on cream.

**Library.** It is vendored at `3701c61`, the head of rodriveracom/ducktyper-visuals#13 (the `rasa` figure theme on the new brand). **Merge #13 first.** ZBS then moves `VENDOR.lock` to its merge commit before this PR merges; the files are identical.

**Agent Concepts** no longer overrides the accent with Prof Rod's red. It is the same Rasa brand, told apart by its own name and badge.

**Docs.** `src/brand/RASA.md` is rewritten for the new brand.

## Checks

- **`make verify`** at `c22b2ba` in a fresh worktree: exit 0 (the R-41 record follows as a comment).
- **`review-brand` for Rasa:** 0 errors, 0 overflows; STK Bureau Serif, Sans and Sans Mono all loaded.
- **`review-simulations`:** 312 states, 0 issues.
- **All six Agent Concepts videos**, every card and step: 239 frames, 0 overflows. ZBS looked at the contact sheets and fixed a whole sentence set in pink.

The look itself is for the operator and Rasa to judge by eye.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01HN7wmuLNyWdZxUnQWymr35
