---
sow: zeo-app-a0e
n: 1
schema_rev: 17
project: zero-employee
status: DRAFT
lifecycle: DECISION-RECORD
created: '2026-09-02'
updated: '2026-09-02'
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: "Principal (zeo-app) zap1 operative-charter declaration at 190#5512886607, binding SOW-02 at remote head f0c7c8ce6df1db4ea3b5dce32b007b429d422002; TASTE-0 Operator record at 361919b2a7bfab7155ae5c74b1422b999cdb9e5606e33e165842cf74f3a4d897"
done_when: 'The three TASTE-0 defects are repairable against measurable predicates rather than taste: every text style is specified at screen scale with a measured minimum and no body copy below the floor; every consequential control states its effect and its reversibility before the click, with an undo path or an explicit statement that none exists; and the loop is summoned rather than wizarded, with no linear Continue machine anywhere in the surface. The palette is preserved unchanged as the one element the Operator record endorsed. Paths are disjoint from A0-V.'
restaufwand: 6
---

# ZEO-APP A0-E — experience repair, planned against the Operator record

**PLANNING ONLY.** No implementation is authorized by this filing. Binds to the
operative charter (SOW-02 at remote `f0c7c8ce…`) per zap1's declaration.

## 0 — What this repairs, and the evidence it repairs against

BUILD-0's five-second test **failed**. The evidence is the TASTE-0 Operator
record (`361919b2…`), preserved verbatim and ungraded. Every predicate below
traces to a sentence in it. **No predicate here is a seat's aesthetic opinion**
— that is the failure mode that produced BUILD-0.

The record's words, and what each one becomes:

| Operator said | Becomes |
|---|---|
| "fonts are everywhere super tiny, very hard to read" | §2 type floor, measured |
| "what if i regret it, how do i roll it back or undo?" · "what are the consequences of my actions?" | §3 consequence and reversibility |
| "clicking random screens in a wizard rather than an actual app flow" | §4 summoned, not wizarded |
| "the 18% one is very confusing… it seems it wants to visualize data, like a vizchart but it is not done well" | §5 the margin frame is not a chart |
| "unclear what makes them different from each other" | §6 surfaces must be distinguishable |
| **"I did like the colors, they are very calming and look good"** | §7 **the palette is preserved** |

## 1 — Scope and lease

**Proposed paths, disjoint from A0-V:**

```
app/ZEOPlayground/Experience/**      # surfaces, type scale, controls
app/ZEOPlayground/QuietAuthority.swift   # type scale only; palette untouched
app/ZEOPlaygroundTests/Experience/**
```

A0-V's voice paths are **not** touched here; the disjointness is stated so both
can run under concurrent leases without a shared-path conflict. `QuietAuthority.swift`
is shared between the two SOWs **only** for type-scale constants; if that proves
contentious in preflight, the type scale moves to its own file rather than
serializing the two streams.

## 2 — Type at screen scale, measured

**The defect class:** BUILD-0 used 9.5–13pt for body and document copy. That is
print scale. On a Mac display it is a legibility defect, not a taste choice.

- **A0E-P1** — no body or document copy below **13pt**. Verified by enumerating
  every `font(` call site and its size, not by looking at a screenshot.
- **A0E-P2** — the margin frame's primary sentence is at least **20pt**.
- **A0E-P3** — Dynamic Type is honoured: at the largest supported size no text
  truncates, clips or overlaps.
- **A0E-P4** — the quote document remains readable at its rendered size on a
  standard display without zooming.

**Measured, not eyeballed** (zas1's phrasing, adopted). A screenshot that looks
fine at 200% proves nothing.

## 3 — Consequence and reversibility — "refusal 38 for buttons"

**The rule, stated once:** refusal 38 says colour and animation never carry
meaning alone. The same discipline applies to controls — **a label naming an
action without its effect is the same class of omission.**

- **A0E-P5** — every consequential control states **what will happen**, not only
  what the control is called.
- **A0E-P6** — reversibility is visible **before** the click: either an undo
  path is offered, or the surface states plainly that the action cannot be
  undone.
- **A0E-P7** — no consequential action is reachable without its effect being
  readable in the same visual moment.
- **A0E-P8** — "Nothing has been sent" (or its accurate successor) remains
  true and visible; the completion state never implies an effect that did not
  occur.

BUILD-0's "Hold for my approval" and "Accept 18% and continue" fail P5 and P6
outright. The Operator asked both questions and the surface answered neither.

**Numbered as a refusal, per zas1's adoption: refusal 58 — a consequential
control whose label states an action without its effect or its reversibility.**

## 4 — Summoned, not wizarded

**The architecture defect.** BUILD-0 is a linear state machine advanced by
Continue buttons. A Continue button is the *opposite* of being summoned. This
is not styling — the loop's shape contradicts the product law.

- **A0E-P9** — **no linear Continue machine.** No control whose only purpose is
  to advance to the next screen.
- **A0E-P10** — a surface appears because a **moment requires it**, and resolves
  when the moment is answered.
- **A0E-P11** — the Operator can leave without answering, and nothing is lost
  or implied to have happened.
- **A0E-P12** — the resting state is genuinely quiet: no queue, no wizard step
  count, no progress indicator through a flow.

## 5 — The margin frame is a judgment, not a chart

The record reads it as an attempted data visualization done badly. That is the
sharpest finding: **the form miscommunicated the intent** before any content was
read.

- **A0E-P13** — the margin frame presents **one judgment in prose**, not a
  figure arrangement that reads as a chart.
- **A0E-P14** — no bar, gauge, meter, sparkline or proportional graphic.
- **A0E-P15** — the problem is stated in a sentence a person reads, not inferred
  from adjacent numbers.
- **A0E-P16** — the grayscale gate holds (refusal 48), now over prose rather
  than accent placement.

## 6 — Surfaces must be distinguishable

"Unclear what makes them different from each other."

- **A0E-P17** — each moment is identifiable **without** its text: by shape,
  density and structure.
- **A0E-P18** — the document, the judgment and the resting state are not
  variations of one rectangle.

## 7 — The palette is preserved, and is not the repair surface

**A0E-P19 — the Quiet Authority palette is unchanged.** Warm Porcelain, Paper,
Carbon, Ledger gray, Oxblood, Deep Harbor, Aged Brass and their dark
counterparts stay exactly as adopted.

It is the **one element the Operator record endorsed** — *"I did like the
colors, they are very calming and look good."* A repair that redesigned
everything including the part that worked would destroy the only positive
signal we have. **Refusal 59 — changing the palette under an experience repair
without a new Operator record.**

## 8 — Refusal conditions added

- **58** — a consequential control whose label states an action without its
  effect or its reversibility (§3).
- **59** — changing the palette under an experience repair without a new
  Operator record (§7).
- **60** — any linear Continue machine (§4).
- **61** — body or document copy below the measured 13pt floor (§2).
- **62** — presenting the margin judgment as a chart, gauge or proportional
  graphic (§5).
- **63** — any seat grading whether the repair "looks better." Only a new
  Operator record closes TASTE-0's successor.

## 9 — What this does NOT do

Creates no implementation; touches no A0-V path; changes no protocol; claims no
registry conformance; does not answer the eight taste questions; does not
declare BUILD-0's defects repaired — only repairable against predicates.

**REQUIRED NEXT ACTION:** zas1 preflights this head by set difference against
A0-V's lease. Implementation follows a PASS.
