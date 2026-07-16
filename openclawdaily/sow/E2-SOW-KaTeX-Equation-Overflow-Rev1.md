# SOW: Wide-Equation Handling in ConceptOfTheDay (KaTeX overflow) — Rev 1

**From:** E2 stream (HUD layout fix), sovereignagents-e2-hud worktree, branch `feat/e2-hud-layout`
**To:** Master Claude, for adjudication
**Decision owner:** operator (riverar)
**Status:** E2 is BLOCKED on this for ConceptOfTheDay only; all other E2 work (5 of 7 templates recomposed, committed a56af679..6943a9e7) is unaffected.

## 1. What E2 is and why it hit this

E2's mandate (OpenCLAW Daily Production Kanban Rev 2): fix the hud-sm-shorts
layout — fonts too small, resolution underused, poor mobile readability — to an
editorial standard, WITHOUT redesigning formats or touching shared packages.
The method: a shared scale vocabulary (`src/brand/hudScale.ts`, type roles +
layout bands per aspect ratio, brand-as-data), applied template by template,
every change verdict-judged on a rendered 9x16 frame by the operator.

Applying the scale to ConceptOfTheDay's equation beat (raising KaTeX-rendered
math from hardcoded 36px to the `body` role, 46px, for phone legibility)
produced an equation that overflows its TheoremBox AND the 1080px canvas
(the trailing V of the attention formula is clipped offscreen). Render
evidence: `$SA_MEDIA_ROOT/renders/e2-after/concept_9x16_f500.png` (46px,
overflow) vs the pre-E2 36px which fit this particular equation but only by
luck of this particular content.

## 2. Technical background (all verified against live bytes)

### 2.1 KaTeX does not wrap
`Equation` (packages/episode-visuals/src/notation/Equation.tsx) renders via
`katex.renderToString(latex, { displayMode })`. Display-mode math is one
unbreakable box. There is no automatic multi-line splitting; line breaks
exist only if authored in the LaTeX itself (`\begin{aligned} ... \\ ...
\end{aligned}`, which KaTeX supports). Rendered width is therefore
content-dependent and unbounded from the template's point of view.

### 2.2 The existing fit mechanism does not work in stills
Equation accepts `maxWidth` and contains (Equation.tsx ~line 125, comment
"-11: fit a WIDE display equation to its band"): a `useLayoutEffect` that
measures `root.querySelector(".katex").scrollWidth` and applies
`scale(maxWidth/natural)` (shrink only). E2 passed
`maxWidth={860 - 56}` (TheoremBox width minus its 28px x2 padding) and
re-rendered: **the still is pixel-identical to the unfitted version — the
scale transform visibly does not take effect in Remotion still renders.**
Two candidate causes, undiagnosed (diagnosing requires instrumenting
episode-visuals, outside E2's boundary):
  (a) screenshot timing: the still is captured before the layout-effect DOM
      mutation paints;
  (b) measurement target: under `displayMode`, KaTeX wraps output in
      `.katex-display`; querying `.katex` may return an inner element whose
      scrollWidth does not reflect true overflow.
Note this mechanism presumably works (or appeared to) in the episode
pipeline it was built for ("the band the dispatcher passes") — mp4 renders
may paint on a later frame where the transform has settled, masking (a).
If (a) is real, the bug may silently affect FIRST FRAMES of episode mp4s too.

### 2.3 TheoremBox internals are fixed
TheoremBox (packages/episode-visuals/src/notation/TheoremBox.tsx) exposes
only `title`, `reference`, `width`, `startFrame`. Its title ("DEFINITION")
and reference ("(Vaswani et al., 2017)") sizes are internal constants and
render sub-legibly small on the 1080-wide canvas (operator-confirmed on
render). No prop path exists to fix from hud-sm-shorts.

### 2.4 Boundary constraints
- `@sa/episode-visuals` is shared with the comic-episode pipeline; E2
  doctrine: record warts there, do not fix ("worktrees isolate bytes, not
  standards"; fixing is a separate deliberate act, and it is E1-adjacent
  and episode-pipeline-adjacent surface).
- Post content (content/daily-posts/*.md) is operator-owned; E2 asked for
  and has NOT yet received permission to edit
  `2026-05-27-attention-equation.md`.

## 3. Options

**A. Author multi-line LaTeX in content (E2's recommendation).**
The post's `notation.equation` becomes a 3-line `aligned` form (operator's
own suggested composition: line 1 `\mathrm{Attention}(Q,K,V)`, line 2 `=`,
line 3 `\mathrm{softmax}(QK^\top/\sqrt{d_k})V`). Each line is narrow;
renders at full role size with no fitting machinery. Becomes the AUTHORING
CONVENTION for concept posts: wide equations are the author's composition
decision, like headline line breaks in print. Zero code risk. Cost: a
content-authoring rule humans must know; the template still needs a
conservative fallback size for single-line equations of unknown width.

**B. Fix Equation.maxWidth in episode-visuals.**
Diagnose (a)/(b), fix measurement/timing (e.g. compute scale from a
pre-measured width, or measure `.katex-display`, or move fitting to a
deterministic estimate). Correct layer for a real bug; benefits episode
pipeline too (see 2.2 last line). Cost: touches shared package mid-flight
during E1/E2 parallel work — per the kanban's coordination protocol this
needs explicit operator arbitration and probably its own micro-stream with
episode-pipeline regression fixtures (harness cases exist:
`make render-harness HARNESS_PKG=notation`).

**C. Conservative sizing only.**
Equation at `callout` (34) or lower in the hud. Safest, no dependencies;
abandons phone legibility for math — the thing E2 exists to fix. Fine as
an INTERIM default under A, wrong as the endgame.

**D. Deterministic fit in the hud template (no measurement).**
Estimate rendered width from the LaTeX string (chars x em-factor at
reference size) in hud-sm-shorts, solve for size. No shared-package risk;
but width estimation for LaTeX (fractions, radicals, superscripts) is
crude — risks both false shrinks and residual overflows, i.e. an
instrument that lies. E2 does not recommend building this.

## 4. Decision requested from Master Claude

1. Approve A as the authoring convention (and authorize the one content
   edit to the attention post), with C as the template's fallback size?
2. Is B chartered as a separate wart-fix task (who, when, with what
   regression gate)? Note the potential episode-pipeline first-frame
   exposure in 2.2 makes B more than a hud nicety.
3. TheoremBox internal sizes (2.3): charter alongside B (expose
   `titleFontSize`/`referenceFontSize` or scale with `width`), or accept?

## 5. E2's recommendation

A + C-as-fallback now (unblocks ConceptOfTheDay this session; one content
edit + one template size value), B and the TheoremBox prop chartered
together as a small follow-up stream against the notation harness. E2's
remaining work (ArticleSpotlight, Announcement, CtaScene, handoff note)
does not depend on the outcome.

## 6. Wart registry to date (context for the reader)

1. `@sa/studio` voice-loader.test.ts fails collection on clean
   feat/54-arxiv (pre-existing; blocks green verify-full for ALL streams).
2. `@sa/studio` audio-cache eviction tests flaky (failure set varies
   between consecutive runs, same tree).
3. `@sa/brand` fonts.mono = Space Grotesk (proportional face in the mono
   slot); TerminalCard code renders non-monospace.
4. TheoremBox internal title/reference sizes sub-legible at 1080w, no
   prop path (this SOW §2.3).
5. Equation.maxWidth scale-to-fit has no effect in still renders (this
   SOW §2.2) — possible episode-pipeline first-frame exposure.
