# Ruling request: separable cast head/body animation fork

**Created:** 2026-08-25 · **Last-updated:** 2026-08-25 · **Status:** REQUESTED

## Question

May DuckTyper open a later, isolated one-character canonical-default pilot for
semantic head/body SVG fragments, while keeping RULING-376's present atomic
whole-SVG face-family and action-lock constraints binding?

## Proposed guardrails

- One canonical default only; no action pose, atlas, path morphing, or
  procedural face overlay.
- Canonical full SVG remains the provenance root; all fragments retain source
  hashes and must composite within an explicit pixel-difference budget.
- Face cels are still atomic to the one head pose and only run silent-default
  blink or default speech mouth precedence.
- First structural or visual seam/alpha/palette/SAME-HAND failure stops the
  pilot; no batch or registry promotion follows automatically.

## Decision requested

Choose one: `AUTHORIZE-DESIGN-ONLY-PILOT`, `HOLD-WHOLE-SVG-ONLY`, or require a
different boundary. The current vector-only blink correction must not wait for,
or implement, this decision.
