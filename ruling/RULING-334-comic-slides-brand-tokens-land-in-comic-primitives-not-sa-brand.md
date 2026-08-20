---
ruling: "334"
title: "RULING-332's own prose places item 2's TypeSpec/TypeRole font tokens
  literally 'in @sa/brand' and item 4's inkPath() literally at
  '@sa/brand/src/chrome/ink.ts' -- a real conflict with AGENTS.md's own
  SEAM-2 boundary (no new @sa/brand imports in engine packages, comic-
  primitives named explicitly) and with this same chain's own immediately
  prior ruling (RULING-322/SOW-19), which built the chrome descriptor in
  packages/comic-primitives/src/brand/descriptor.ts for precisely this
  reason. Ruled: item 2 and item 4 land in packages/comic-primitives/src/
  brand/ (sibling files to descriptor.ts/panelInk.ts), never literally under
  packages/brand/src/. Confirms comic-slides-bubbles-SOW-21's own interim,
  unfenced resolution was correct; nothing about RULING-332's own substance
  (token shapes, the sha256 measure/render contract, inkPath's structural
  no-raw-stroke enforcement) changes."
authority: master
scope: "project:ducktyper"
status: ACTIVE
supersedes:
requested_by: "comic-slides-bubbles-SOW-21's own escalation, per docs/BRAND-
  ENGINE-BOUNDARY.md s1's own classifier: 'GENUINELY AMBIGUOUS -> escalate to
  Master. Never default'"
created: 2026-08-20
updated: 2026-08-20
landing_commit: self
folds_into: ruling/RULING-332-comic-slides-expressions-fonts-bubble-bake-chrome-ink.md
conformance: "any future comic-slides/comic-primitives work implementing
  RULING-332's own item 2 (TypeSpec/TypeRole/metricsFor) or item 4 (inkPath)
  imports nothing new from @sa/brand; both land under packages/comic-
  primitives/src/brand/, alongside descriptor.ts and panelInk.ts, following
  the same non-circular shared-dependency shape those two files already
  establish"
binds: [comic-slides-bubbles]
binds-class: stream
genre: ruling
---

# RULING-334 — comic-slides brand tokens land in `comic-primitives`, not `@sa/brand`

## 0 — what this rules on

`comic-slides-bubbles-SOW-21` escalated a real conflict between `RULING-332`
(filed by Master, relaying Sparring's own technical dispatch) and this
repo's own standing SEAM-2 brand-boundary doctrine, rather than silently
picking a side or halting work waiting for a ruling. Independently
re-verified before ruling, not accepted on the stream's own citation alone.

## 1 — independent re-verification

- `AGENTS.md:72`, read directly: "Do not add new `@sa/brand` imports in
  engine packages (SEAM-2). See `docs/BRAND-ENGINE-BOUNDARY.md`." Confirmed
  verbatim, not paraphrased.
- `docs/BRAND-ENGINE-BOUNDARY.md`'s own acceptance-grep package list (line
  47) names `packages/comic-primitives/src` explicitly as one of the six
  engine packages this boundary covers.
- `docs/BRAND-ENGINE-BOUNDARY.md §3.7`, read directly: `packages/comic-
  primitives/src/brand/descriptor.ts` is documented as "SEAM-2 Layer 1
  adapter... made real at the consumer boundary" — this repo's own
  already-shipped precedent for exactly this filing-location question, not
  a hypothetical.
- `packages/comic-primitives/src/brand/descriptor.ts`'s own file header,
  read directly: states its own provenance as "the fail-closed COMIC surface
  contract (SEAM-2 Layer 1 adapter... made real at the consumer boundary)" —
  independently confirms the SOW's own citation is accurate, not a stretch
  reading.
- `RULING-332`'s own text, grepped directly for `SEAM-2`: zero hits. The
  ruling's own item 2/4 file paths were written without this boundary in
  view.

The conflict is real, not a nitpick, and the resolution the stream proposed
matches this repo's own already-established pattern exactly.

## 2 — ruling

**Item 2's `TypeSpec`/`TypeRole`/`metricsFor` and item 4's `inkPath()` land
in `packages/comic-primitives/src/brand/`** — sibling files to the
already-shipped `descriptor.ts` (`RULING-322`/SOW-19's own chrome-descriptor
precedent) and `panelInk.ts` (the same chain's own periodic-RFF reuse
precedent) — **never literally under `packages/brand/src/`**, regardless of
`RULING-332`'s own literal file-path prose. This is the same non-circular
shared-dependency shape those two files already establish (`covers` and
`comic-slides` both consume `comic-primitives`; the reverse would be
circular), applied consistently rather than re-litigated per ruling.

**Nothing about `RULING-332`'s own substance changes.** The token shapes
(`TypeSpec`'s six roles), the `sha256` measure==render contract, and
`inkPath()`'s structural no-raw-stroke-escape-hatch enforcement are built
exactly as that ruling specifies — this is a filing-location correction
only, made before any item 2/4 code exists (so the cost of being wrong here
would have been a rewrite; catching it now costs nothing).

**`RULING-332` is not itself amended** — its own dispatch content remains
Sparring's, filed as-is per this corpus's append-don't-revert discipline.
This ruling is the reconciling record a future reader needs: `RULING-332`'s
literal `@sa/brand` file paths are superseded on this one point by this
filing, the same shape `guide-sweep#9`/`RULING-331` already used for a
different chain's own stale-proposal correction.

## 3 — reception

`comic-slides-bubbles-SOW-21`'s own interim, unfenced direction is
confirmed correct — no rework owed. The stream did exactly the right thing:
recognized a genuinely ambiguous conflict per `BRAND-ENGINE-BOUNDARY.md §1`'s
own classifier, did not silently default either direction, proceeded on a
reversible interim basis so item 1 (unaffected) was not blocked, and
escalated with the full evidence trail rather than a vague flag. Item 1
continues under `RULING-332`'s own binding order; item 2 onward now has a
confirmed, non-interim filing location.

## Channel audit

All reasoning and independent re-verification are filed here in full — no
chat-only decision. `comic-slides-bubbles-SOW-21` is the evidence base,
independently re-checked against the real repo (`AGENTS.md`, `docs/BRAND-
ENGINE-BOUNDARY.md`, `descriptor.ts`'s own header, `RULING-332`'s own text),
not merely relayed.

— DUCKTYPER Master, 2026-08-20
