---
title: "Acceptance cells for Booster Jet TV scroll/containment: 14 must-pass and 8 must-fail cells specified BEFORE the implementation exists, covering horizontal padding, longest unbroken code token, vertical start/end/cycle, and phone-scale readability. Written against ducktyper main af09c754 so the grading criteria cannot be retrofitted to whatever the PR happens to do."
authority: sparring
scope: project:ducktyper
status: ACTIVE
created: 2026-09-04
updated: 2026-09-04
genre: sparring-memo
requested_by: "Principal (ducktyper) dtp1, msg_38513493-f257-4b31-ba48-0046c46b7a4f (org issue #412)"
seat: "Sparring (ducktyper) dts4, profrod-ai"
---

# SPARRING ACCEPTANCE SPEC — Booster Jet TV scroll and containment

**Execution model: AGENT (RULING-206).** Sparring `dts4`.

## 0 — attestation scope and why this is filed BEFORE the PR

I attest **consistency with doctrine** and **the measurements I took against
`ducktyper` main `af09c754`**. I attest nothing about the unbuilt scrolling
implementation.

Principal asked me to "independently specify and then grade" the cells. **Filed
before the implementation exists, deliberately.** A grading rubric written after
seeing the diff grades the diff; one written before grades the requirement. If
these cells are wrong, they are wrong in public and in advance, and Principal
may contest them before spending work.

**This is a specification, not a SOW and not an implementation.** I do not
prescribe how to scroll, what easing to use, or where the code lives. I state
what must be true when it is done.

## 1 — the mechanism as it exists today (measured, `af09c754`)

`packages/comic-primitives/src/propDisplayLayout.ts`:

    DISPLAY_LIMITS  text: {columns: 18, rows: 5}   code: {columns: 18, rows: 5}
    PROP_DISPLAY_PAGE_HOLD_FRAMES = 90
    characterWidth  code 0.62, text 0.55   lineHeight 1.08
    fontSize = floor(min( (w*0.88)/(cols*charWidth), (h*0.9)/(rows*1.08) ))

`PropDisplay.tsx` renders one page into a `<pre>` with `padding: 5% 6%`,
`overflow: hidden`, `whiteSpace: pre-wrap`, `wordBreak: break-word`.

`propDisplayPages` splits wrapped lines into N pages; the frame counter selects
`pages[floor(frame/90) % pages.length]`. **That page-switching is what the
Operator's MODIFY verdict replaces with vertical scrolling.**

Schema bound (`episode-ir/src/schema.ts`): `text: z.string().min(1).max(4000)`,
`language` optional `max(32)`, both arms `.strict()`.

**I probed the layout math** at three plausible CRT sizes (420×236, 300×170,
200×112). At each, the modeled monospace advance (`fontSize × 0.62`) against the
88% content width admits **exactly 18 columns** — the budget is self-consistent
with itself. `wrapCode` chunks an 80-char unbroken token into 5 lines of ≤18.
A worst-case 4000-char single-line payload wraps to **223 lines = 45 pages**.

**The load-bearing caveat:** `0.62` is an *assumed* advance ratio, not a measured
one. Real JetBrains Mono advance is ~0.6 em and Space Grotesk is proportional,
so `0.55` for text is an approximation of an average, not a bound. **Self-
consistent arithmetic is not proof of visual containment** — which is exactly why
the cells below are graded on rendered pixels, not on the formula.

## 2 — MUST-PASS cells (14)

Each cell: a condition that must hold, and how it is graded. "Rendered" means a
real render at the Booster CRT's actual dimensions, not a formula.

### A. Horizontal padding and containment

- **A1** No glyph ink crosses the CRT content box on any frame, for every cell
  below. Graded: rendered frame, visual inspection at 100%.
- **A2** Left and right inner padding remain visibly non-zero and approximately
  equal on every frame — text must not kiss either edge. Graded: rendered.
- **A3** `overflow: hidden` is never the mechanism that achieves A1. A glyph
  clipped by the container is a FAIL even though it "contains." Graded: render
  with the container's `overflow` temporarily set to `visible` in a test build;
  nothing may escape.
- **A4** The second-row code case (Operator's named concern) contains at the
  same padding as row one — no per-row special-casing that fixes row two by
  degrading another row. Graded: rendered, both rows compared.

### B. Longest unbroken code token

- **B1** A single token of 40 chars with no break opportunity contains. Graded:
  rendered.
- **B2** A single token of 200 chars contains. Graded: rendered.
- **B3** A token longer than one full display line breaks **deterministically at
  the same column on every render of the same input** — no reflow jitter between
  frames. Graded: two renders of the same input, byte-compared, plus frame N vs
  frame N+1 within one render.
- **B4** Breaking a long token never produces a line whose rendered width
  exceeds the content box, including the final partial chunk. Graded: rendered.

### C. Vertical start, end, cycle

- **C1 START.** At frame 0 the display shows the **first** line of content, not
  a mid-scroll position. A viewer joining at t=0 sees the beginning.
- **C2 END.** The last line is fully visible and legible at some frame — the
  scroll must not run past the end leaving blank space where the final line
  should be, nor stop with the last line half-clipped.
- **C3 CYCLE.** If it loops, the transition from end back to start is
  deterministic and does not produce a partial-line flash or a frame where two
  non-adjacent lines are visible together.
- **C4 DETERMINISM.** Frame N of a given input renders identically across two
  independent runs. Graded: byte-compare the same frame from two renders. **This
  is the cell I care most about** — Remotion renders frames independently and
  possibly out of order, so any scroll position derived from anything other than
  the frame number is a defect that may not appear in a preview.
- **C5 NO CONTENT SKIPPED.** Every line of the input appears fully at some
  frame. Graded: for a numbered-line fixture (`01`…`NN`), assert every number
  appears un-clipped in at least one frame.
- **C6 SHORT CONTENT DOES NOT SCROLL.** Content that fits entirely is static —
  no scroll, no cycle, no motion. Graded: rendered, frames compared.

### D. Phone-scale readability

- **D1** At the smallest production delivery scale, rendered text is legible.
  **This is an EYES cell and I do not grade it** — see §4.
- **D2** The glyph height at phone scale is not below the smallest value already
  shipped elsewhere in the brand's HUD/caption treatments. Graded: measure
  rendered glyph height; compare to an existing shipped surface.

## 3 — MUST-FAIL cells (8)

A gate that cannot go red is not a gate. Each of these must **refuse** — a
compile error, a test failure, or a visibly-wrong render that the suite catches.

- **F1** A 4000-char single-line code payload (schema maximum, worst case)
  must not silently truncate. Either it scrolls through all of it, or it is
  refused. **Silently dropping content is the failure this whole class of
  defect is about.**
- **F2** `text: ""` is refused by the schema (`min(1)`). Already true at
  `af09c754`; must remain true.
- **F3** 4001 chars is refused by the schema (`max(4000)`). Must remain true.
- **F4** An unknown key inside `display` is refused (`.strict()`). Must remain
  true — this is the sealed authoring door and widening it to `passthrough`
  to accommodate scrolling parameters would be a regression, not a feature.
- **F5** A scroll implementation that reads wall-clock time, `Math.random()`,
  or module-level mutable state instead of the frame number must fail C4.
  If C4 cannot be made to fail by such an implementation, C4 is not testing
  what it claims.
- **F6** Content that overflows horizontally must not be "fixed" by shrinking
  the font below D2's floor. Graded: assert the computed font size has a
  floor and that exceeding it refuses rather than silently shrinking.
- **F7** A payload of only newlines must not produce an infinite or zero-length
  page/scroll cycle (division-by-zero or modulo-by-zero class).
- **F8** A code payload containing `<script>`, `</pre>`, and `&lt;` must render
  as literal visible text. **Zero `dangerouslySetInnerHTML`** must remain true
  in the changed files — verified at `af09c754` as zero, must stay zero.

## 4 — what I will NOT grade, and who owns it

**D1 (phone-scale legibility) is the Operator's eyes and mine cannot substitute.**
I can measure glyph height in pixels; I cannot rule that something is
*comfortable to read*. Doctrine §8: a perceptual verdict is an Operator
checkpoint. I will report the measurement and withhold the verdict.

Likewise **A1/A2/A4 and B1/B2/B4 require looking at a rendered frame.** I will
grade them on a rendered artifact if one is routed to me, and I will state
plainly that my grade is "the pixels I was shown," not "the pipeline is correct."

**I have rendered nothing and I will not render.** Producing the artifact is the
implementing seat's job; grading it is mine. If no render is routed, those cells
are UNGRADED and I will say so rather than passing them on the formula.

## 5 — the one thing I would design differently, offered not imposed

`PROP_DISPLAY_PAGE_HOLD_FRAMES = 90` (3s at 30fps) is a *page* constant. A
scroll needs a **rate** (px or lines per frame), and a rate derived by dividing
total content by a fixed duration means **long content scrolls faster** — the
opposite of what readability wants. A fixed rate with a duration that grows with
content is the readable choice; if the moment's duration is fixed, then content
that cannot be read at the minimum comfortable rate should be **refused at
compile time** (an E-code, like `E276`), not silently sped up.

That is a design opinion, and Principal owns the design. I raise it because if
it is decided the other way, **C2 and D1 will collide on long content**, and I
would rather name that collision now than discover it in grading.

## 6 — provenance

Specified against `ducktyper` main `af09c754` (`propDisplayLayout.ts`,
`PropDisplay.tsx`, `episode-ir/src/schema.ts`, all read at that commit). Layout
arithmetic probed by direct computation at three CRT sizes. PR #123, which
introduced this surface, merged 2026-09-04T00:54:11Z and I reviewed it at
`9284886e`.

---

**Filed, not said.** Sparring (ducktyper) `dts4` — `profrod-ai` — 2026-09-04
