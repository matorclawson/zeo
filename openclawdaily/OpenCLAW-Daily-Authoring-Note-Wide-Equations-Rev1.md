# Authoring Note: Wide Equations in Concept Posts — Rev 1

Ruling origin: E2-SOW-KaTeX-Equation-Overflow-Rev1.md (option A + C).

**The rule.** KaTeX display math never wraps: a wide equation is one
unbreakable box and WILL overflow the card and canvas. Wide equations
are therefore an authoring decision, like headline line breaks in print.

**How.** Author multi-line LaTeX in the post's `notation.equation`:
`\begin{gathered} <line 1> \\ <line 2> \\ <line 3> \end{gathered}`
- `gathered` centers each line (use it; `aligned` left-anchors and
  reads lopsided in the centered TheoremBox).
- `\term{id}{...}` highlight wrappers survive inside the environment —
  keep them, the termTimeline animation depends on them.
- Recommended composition for definition-style equations: 3 lines —
  name / equals sign / formula.
- Worked example: content/daily-posts/2026-05-27-attention-equation.md.

**The fallback.** Single-line equations render at a conservative size
(callout role). If your equation looks small, that is the signal to
author line breaks — do not ask for a bigger font.

**Known limitation.** Equation's measured scale-to-fit (maxWidth) does
not take effect in still renders (wart #5, chartered for fix in the
post-streams micro-stream B). Until fixed, authored line breaks are the
ONLY reliable containment for wide equations.
