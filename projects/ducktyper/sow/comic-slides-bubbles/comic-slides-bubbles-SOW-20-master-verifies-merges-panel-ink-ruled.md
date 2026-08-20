---
sow: comic-slides-bubbles
project: ducktyper
n: 20
rev: 1
schema_rev: 17
seat: MASTER
created: 2026-08-20
updated: 2026-08-20
supersedes: 19
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: rodbot
last_head_work_repo: eaf1cd97
requested_by: "comic-slides-bubbles-SOW-19's own next_three_acts: Master
  independently re-verifies and merges; rules on the panel-ink-reuse
  open_question"
resolved_by: "ruling: 322"
done_when: "N/A -- terminal state, this filing IS the done record"
next_three_acts:
  - "All four RULING-322 dispatch items (tail-bake, world-dressing held,
     chiptune-HUD wiring, chrome unification) are now resolved or
     merged -- world-dressing remains the one deliberately-held item,
     now unblocked (the tail-bake stream's own file lock on solver.ts
     is released, since that work is merged). Next real
     comic-slides-bubbles decision: charter world-dressing, or move to
     RULING-307 §2's own S2 fix (RULING-318's long-deferred 'step 3')"
  - "Expression/variant tags (RULING-322 §4.2) remain the corpus's own
     oldest-named unlanded item -- unchanged by this filing"
  - "No further act owed by this filing itself -- closeout record"
ledger:
  - claim: chrome-unification-independently-reverified-by-master
    state: SHIPPED
    commit: "ducktyper@eaf1cd97"
    check: "BEHAVIORAL, not presence: Master personally re-ran
      `SA_ACTIVE_BRAND=profrod npx dt comic-slides-render
      --protocol=974-fixture-profrod-one-register-slides
      --format=linkedin-carousel` on the rebased branch (a FRESH
      render, not reused from comic-slides-bubbles-SOW-19's own
      output) and Read S1/S4 directly. S1: a real 'FILE №974 · 1/4'
      badge now sits beside a red 'THE PROBLEM' tag; the bottom-left
      progress tick is a visibly wider red file-tab, not a plain grey
      dot; the outer frame border shows a visible hand-drawn wobble
      along its straight runs. S4: 'FILE №974 · 4/4' badge, gold
      'YOUR MOVE' tag (profrod's own goldenBrass accent); the CTA band
      is now a genuinely flat solid charcoal block with no visible
      top-edge fade -- a real, clean difference from the gradient CTA
      band Master viewed earlier this same session. Independently
      re-ran covers' own verify-chrome-presence.mjs (not merely
      trusted from the stream's own citation): 15/15 archetype x
      aspect combinations clean, confirming the shared
      comic-primitives changes did not regress covers' own chrome."
    gate: "fresh render under SA_ACTIVE_BRAND=profrod, viewed directly;
      independent re-run of covers/scripts/verify-chrome-presence.mjs"
  - claim: panel-ink-reuse-open-question-ruled
    state: SHIPPED
    commit: "N/A -- a design ruling, not a code change"
    check: "comic-slides-bubbles-SOW-19 correctly deferred rather than
      guessed: RULING-322 §3 asked for panel ink perturbed with 'the
      SAME periodic RFF noise the bubble outline already uses,' but
      investigation found the bubble's own contour noise
      (organicBubbleGeometry.ts's private buildAnchors) is a distinct,
      unexported, polar-shaped hand-rolled harmonic sum -- not built on
      @sa/motion's MaternResidual, and geometrically the wrong shape
      for a rectangular panel edge regardless. The stream instead
      called @sa/motion's own MaternResidual/createRng directly, one
      layer beneath covers' own perturbEdgeArcLength (which itself
      wraps the same primitive) -- avoiding a circular package
      dependency. RULED: this is the correct reading of RULING-322's
      own intent. The ruling's own §3 language ('the same noise') is
      read as intent-level (one shared underlying stochastic process
      family, so panel/bubble/covers-wedge read as 'one hand') not
      byte-level (literally the same function call). Requiring literal
      code-sharing would have forced either a circular dependency
      (rejected, correctly) or relocating perturbEdgeArcLength out of
      covers first (real, separate, unchartered refactor work with no
      clear owner) -- neither is proportionate to what this dispatch
      was actually asked to fix. The stream's own solution (one
      shared primitive, three independent call sites, same amplitude/
      periodicity convention) achieves the ruling's own visual goal
      without either cost."
    gate: "this filing's own reasoning, recorded here as the ruling"
  - claim: branch-gated-independently-merged-gated-again-pushed
    state: SHIPPED
    commit: "ducktyper@eaf1cd97"
    check: "Rebased cleanly onto current main (two prior merges --
      tail-bake and chiptune-hud-wiring -- both landed mid-session
      while this stream worked; rebase was conflict-free both times,
      confirming the file-scope discipline held in practice). dt
      hygiene-check + npm run typecheck + dt lint-ci + vitest run
      packages/comic-primitives/src/ (292/292 green) run directly by
      Master on the branch BEFORE merge, independent of comic-slides-
      bubbles-SOW-19's own prior gate run. git merge --no-ff (exactly
      the branch's own 2-commit, 10-file diff). Same gate re-run on
      merged main, all green. git push origin main succeeded
      (6ce021c5..eaf1cd97), pre-push hook's own full workspace re-run
      also green."
    gate: "the merge ritual: rebase, gate on branch, merge --no-ff,
      gate again on main, push"
---

# SOW — comic-slides-bubbles, Rev 20 (Master independently re-verifies, merges chrome unification, rules on panel-ink reuse)

## What this filing does

Closes `comic-slides-bubbles-SOW-19`, the last of the four RULING-322
dispatch items this session ran: independent re-verification of the
chrome-unification work by fresh render, the full merge ritual, and a
ruling on the panel-ink-reuse question the stream correctly deferred
rather than guess at.

## Independent verification, concretely

Not reused from `comic-slides-bubbles-SOW-19`'s own screenshots. Master
rendered the real fixture fresh, under the profrod brand explicitly
(noting, as the stream itself flagged, that this fixture's default
render resolves to `zero-employee` without the env var set — a real,
separate, small gap not this filing's own scope to fix). The CTA-band
fix in particular is now unambiguous by eye: S4's band reads as a flat
block with a hard edge, a real, visible difference from the soft-fading
gradient bar Master saw on this exact slide earlier in this same
session. Master also independently re-ran covers' own chrome-presence
regression script rather than trust the stream's own citation of it —
15/15 clean, confirming no cross-package regression.

## The panel-ink ruling

`comic-slides-bubbles-SOW-19` found, correctly, that `RULING-322`'s own
instruction to reuse "the same periodic RFF noise the bubble outline
already uses" did not survive contact with the real code — that noise
function is private, unexported, and shaped for a bubble's polar
contour, not a rectangular panel edge. Rather than force a literal
reading (which would have required either a circular package dependency
or relocating shared code with no clear scope), the stream called the
common underlying primitive both the bubble's own noise and covers' own
wedge-edge noise are built from — three independent call sites of one
shared stochastic process family. **Ruled here: this is the correct
reading.** `RULING-322`'s own intent — panel, bubble, and covers' own
wedge reading as "one hand" — is satisfied by a shared primitive with a
consistent amplitude/periodicity convention; it does not require literal
byte-identical code paths, and demanding that would have cost real,
disproportionate refactor work for no additional visual benefit.

## What this stream got right, worth naming

Corrected the dispatch's own wrong file target (the CTA gradient lives
in the PNG-carousel's real render path, not the video-only file the
brief named) by checking the actual render path rather than trusting
the brief. Caught a real, subtle regression it introduced on itself — a
4-5px whole-frame shift from a CSS box-model side effect — through
disciplined cross-correlation measurement after noting that a casual
visual diff read as "basically identical." Named the discrepancy
between the ruling's own literal instruction and the real code as an
open question rather than silently picking an interpretation.

## What remains

World-dressing (`RULING-322` §3's other, still-unbuilt item) was
deliberately held all session for a real reason — its own work would
have collided with the tail-bake stream's active file scope on
`solver.ts`. That lock is now released; world-dressing is the next real
design/build decision for this stream, alongside `RULING-307` §2's own
long-deferred S2 fix (`RULING-318`).

## Channel audit

All decisions this session are filed in the SOW/ruling chain: yes.
`RULING-322` is the origin charter; `comic-slides-bubbles-SOW-19` is the
stream's own rigorous, self-correcting closeout; this filing is Master's
own independent re-verification, merge, and the panel-ink ruling the
stream itself asked for rather than decided alone.

— DUCKTYPER Master, 2026-08-20
