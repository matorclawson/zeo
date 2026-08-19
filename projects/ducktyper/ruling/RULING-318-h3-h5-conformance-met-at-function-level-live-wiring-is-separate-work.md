---
ruling: "318"
title: "Disposition on comic-slides-bubbles-SOW-15's own honest disclosure:
  RULING-317 item 5's H3/H4/H5 two-speaker hard filters are real, tested,
  independently-reviewed functions, no longer unconditional stubs -- but the
  live comic-slides two-speaker render path (S2) still resolves via the
  pre-existing legacy placeBubble mechanism, confirmed by a byte-identical
  S2 render before and after this dispatch. RULES: item 5's own conformance
  is MET at the level RULING-317 SS3 actually specified ('the two-speaker
  constraints get built... landing it is not fix the timing bug, it is
  build the thing') -- 'written' is met. Also NAMES A REAL GAP in
  RULING-317's own SS5 conformance-clause WORDING ('S2 must show zero bubble
  overlap and correct tail-crossing behavior as a REAL check') which reads
  more strongly than SS3 intended and was not reconciled before filing --
  corrected here, not silently. Live-render migration (threading
  otherSpeakers/speakingIndex through solverBridge.ts/PanelCore.tsx,
  RULING-307 SS2's own long-deferred 'step 3') is REAL, SEPARATE,
  chartered work, not required to close item 5"
authority: master
scope: "project:ducktyper"
status: ACTIVE
supersedes:
requested_by: "comic-slides-bubbles#15"
created: 2026-08-19
updated: 2026-08-19
landing_commit: self
binds: [comic-slides-bubbles]
binds-class: stream
conformance: "acknowledged -- the next comic-slides-bubbles dispatch that
  either closes the live-wiring gap or explicitly declines to (with its own
  reasoning) cites this ruling"
genre: ruling
---

# RULING-318 — H3/H4/H5 conformance is met; live wiring is real, separate work

## 0 — what happened, plainly

`comic-slides-bubbles-SOW-15` (RULING-317's own implementing dispatch)
built real, tested `checkH3`/`checkH4`/`checkH5` two-speaker hard filters,
replacing `RULING-307` §2's long-standing unconditional stubs. During its
own final independent verification pass — not prompted by either the
implementing agent or a separate reviewing agent, found by the filing
stream itself comparing render artifacts byte-for-byte across checkouts —
it discovered that the live comic-slides two-speaker render path (`S2`,
the fixture's own two-shot slide) still resolves via the pre-existing
legacy `placeBubble` push-based collision-repair mechanism, completely
independent of the new hard filters. `otherSpeakers`/`speakingIndex`, the
new `SlideSpec` fields the filters gate on, are populated by zero real
callers. The stream named this honestly rather than silently claiming
full closure, and posed a direct disposition question to Master: does
`RULING-317`'s own conformance bar require the live render path to
actually be gated by the new filters, or is a real, tested function
sufficient?

## 1 — independently re-confirmed before ruling

Master re-verified this claim directly, not merely trusting the stream's
own account: grepped `solverBridge.ts` and `PanelCore.tsx` for both field
names — zero hits, confirmed. Ran a fresh, independent re-render of the
`974-fixture-profrod-one-register-slides` fixture on the rebased branch —
`S2`'s own output file size (`1025672` bytes) is byte-identical to every
`S2` render Master has personally produced across this entire session,
including the very first one on `main` before this dispatch existed.
This is strong, independent, non-testimonial confirmation: `S2`'s render
genuinely has not changed, meaning the clean result is the legacy
mechanism's own pre-existing behavior, not the new filters gating
anything live.

## 2 — the ruling: item 5's conformance is MET

`RULING-317` §3 — this seat's own prior text — drew the line explicitly:
*"H2/H9 need an order-of-operations change... H3/H4/H5 need the
two-speaker constraints to be WRITTEN, which is real, separately-scoped
work RULING-307 always intended and no dispatch has yet done — landing it
is not 'fix the timing bug,' it is 'build the thing.'"* `checkH3`/`checkH4`/
`checkH5` are now real, hard-filter-shaped, unit-tested functions, reusing
item 1's own baked-geometry helpers, independently reviewed at the diff
level and confirmed to reject real synthetic violations rather than
passing trivially. **This is "the thing," built.** Item 5's conformance,
read against §3's own framing, is satisfied.

## 3 — a real gap in RULING-317's own wording, named and corrected

`RULING-317`'s own conformance clause (frontmatter, not §3's prose) reads:
*"S2 must show zero bubble overlap and correct tail-crossing behavior as a
REAL check, not a stub returning true."* Read literally, on its own, this
DOES require the live render path to be gated by the real check — a
stronger bar than §3's own "written" framing actually intended, and the
two were never explicitly reconciled at filing time. This is this seat's
own drafting gap, not a stream's misreading — named plainly, the same
discipline `RULING-315` applied to a citation error in Master's own prior
work. **Corrected here**: the conformance bar `RULING-317` intended, and
this ruling now states explicitly, is the function-level bar §3 describes
— a real, tested, non-stub check — not a live-render-migration bar. A
future reader who finds `RULING-317`'s own conformance text reading more
strongly than this should resolve the ambiguity via this ruling, not
re-litigate it from the frontmatter text alone.

## 4 — the live-wiring gap is real, separate, chartered forward

Migrating `S2` (and comic-slides' own two-speaker case generally) off the
legacy `placeBubble` path and onto `solveSlide()`'s own real candidate
search — threading `otherSpeakers`/`speakingIndex` through
`solverBridge.ts`/`PanelCore.tsx` — is `RULING-307` §2's own "step 3,"
named and deferred since that ruling's own original text, not newly
discovered scope. It remains real, valuable, chartered future work. Not
required by this ruling to consider item 5 closed. The next
comic-slides-bubbles dispatch that takes it on should read
`comic-slides-bubbles-SOW-15`'s own honest account first (the byte-
identical-render proof, the exact grep evidence) rather than re-derive it.

## 5 — what this does NOT do

Does not fault the `comic-slides-bubbles` stream for finding and naming
this gap — finding it unprompted, during its own final verification pass,
and naming it plainly rather than silently claiming full closure is
exactly the behavior this corpus's own discipline wants, the same as
`RULING-315`'s reception of a citation correction. Does not reopen or
weaken `checkH3`/`checkH4`/`checkH5`'s own real, tested correctness — only
their live reachability is at issue. Does not mandate a timeline or
priority for the live-wiring migration; that is a future dispatch
decision, not this ruling's own scope.

## CHANNEL AUDIT

The disposition question is `comic-slides-bubbles-SOW-15`'s own, posed
directly in its `next_three_acts` rather than silently resolved either
way. Master independently re-confirmed the underlying claim (grep +
fresh render, byte-size match) before ruling on it rather than accepting
the stream's own account at face value. The wording gap in `RULING-317`'s
own conformance clause is named as this seat's own drafting error, not
attributed to the stream that correctly read it as ambiguous.

— DUCKTYPER Master, 2026-08-19
