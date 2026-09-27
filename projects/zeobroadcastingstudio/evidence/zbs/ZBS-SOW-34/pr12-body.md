PR 2 from rodriveracom/org-zeroemployeeorg#742. It settles condition 3 of the elders' ruling (#735 comment 5836929759): good and bad must never rest on hue alone. The design is PROFROD's, from #742 comment 5842529796; ZBS wrote it because the component and the visuals are ZBS's.

**Why it's needed.** On `profrod-board`, sage `#c1c497` and clay `#d79781` are ΔE 8.3 apart under simulated deuteranopia (Machado 2009, CIE76), against 18.8 for the old pair.

## What changes

**`Blocks` icons take a shape.** Each group can now set `shape: 'dot' | 'cross' | 'ring'` (default `dot`).
- A group that changes shape between steps crossfades, as a colour change already did.
- Every shape keeps `data-mark`.

**`bayes-icons`**
- Caught bugs are solid dots, missed bugs are crosses, false alarms are rings, and quiet clean builds are faint dots.
- The legend repeats each icon beside its words.
- In step 2 the clean builds fade, so the 50 buggy builds stand out without colour.
- The step 2 caption changes from "shown in red" to "the solid red dots. The clean builds fade."

**`gradient-descent`, step 5.** The diverging path gets a label, "η = 0.55 diverges", at the top of the plot where the path leaves it.
- It is a text mark, `lr55-name`.
- ZBS first tried a label on the last segment. The review caught it overlapping "least bitter" (56%), so the label moved to the top.

**`learning-rate-loss`, step 4.** The 0.55 curve is labelled on the curve itself, "η = 0.55 diverges", above the other curves (which are all below 4.4 from step 2). It is no longer in the legend, where only colour matched the words to the curve.

**`derivative-function`, step 6.** The two points are renamed from `p-top`/`p-low` to `top-pt`/`low-pt`, so they belong to the labelled "hilltop" and "valley" lines. Nothing changes on screen.

**New test: `test/good-bad.test.ts`.**
- **Words.** Every `good` or `bad` mark must carry its own words (a label, or be a text mark), or belong to a labelled mark of the same object: same id stem and same role, like the bracket `bug-top` naming the rect `bug`. A legend matched only by colour does not count.
- **Icons.** In an icon array, groups of different roles must differ by shape or fade.
- **Self-test.** A self-test feeds in synthetic visuals: a colour-only curve, a colour-matched legend, a stem match under another role, and icons that differ only by colour are all caught, while named marks pass.

## Checks

`make verify` at this head: 24/24 tests; 36 visuals, 584 screenshots, **0 issues**; site checks pass. ZBS also checked the changed frames by eye in profrod and profrod-board.

This PR doesn't touch `theme.ts`. §3 (layers) will touch every component, `Blocks.tsx` included, so it should start from this PR once it's merged.

PROFROD reviews this PR and runs its gate. The operator merges.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01TtP5jfMzS8quR7kJbkniCh
