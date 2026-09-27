This PR re-materializes the vendored library at `1f8d560` (ducktyper-visuals main, after #9). Only files under `src/vendor/ducktyper-visuals/` change.

**What it brings from the library** (`65420a9..1f8d560`):
- **#9, calculus:** six new figure ids: `derivative-slope`, `derivative-function`, `chain-rule`, `gradient-descent`, `learning-rate-loss` and `gradient-check`. The catalog goes from 30 to 36.
- **#7, profrod's typecheck:** the state tuples declare their output types, so the library typechecks under consumers' looser settings.
- **#8, the trust test:** tests only, so it adds no vendored files. The studio's own `katex-trust.test.ts` keeps covering the vendored copy.

No episode uses the new ids yet.

**Gate at this head:**
- `make verify` exit 0:
  - `check-vendor`: 20 files match `1f8d560`;
  - `astro check`: 0 errors;
  - 98/98 tests;
  - the market check passes;
  - the build has 811 pages.
- `scripts/review-simulations.mjs` against this build: 312 states, 78 of them under a stalled clock, 7 checks, 0 issues.
  - This covers the studio's existing figures.
  - The six calculus visuals were reviewed in the library (#9: 584 screenshots in four themes, 0 issues).

These checks are ZBS's own, not independent. How the figures teach and look is for the operator to judge by eye.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01TtP5jfMzS8quR7kJbkniCh
