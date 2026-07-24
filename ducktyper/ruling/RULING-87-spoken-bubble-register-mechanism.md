---
ruling: 87
title: "The spoken-bubble register mechanism — recon-gated scope, A+C composite, materialize-time-error fallback"
authority: master
scope: stream:spoken-bubble
status: ACTIVE
supersedes:
requested_by: ducktyper/sow/spoken-bubble/SPOKEN-BUBBLE-SOW-07-scope-refinement-sourcing-not-join.md
created: 2026-07-24
updated: 2026-07-24  # requested_by corrected from chimera SOW-6 name to real SOW-07 file, same session, pre-citation
landing_commit: self
binds: [spoken-bubble]
genre: ruling
---

# RULING-87 — The spoken-bubble register mechanism

## The fork as posed
Spoken-bubble SOW Rev F (n:6) escalated jointly to Master and Sparring: the bubble must show the
spoken register ("the summation from n equals two to five"), the frame the symbol. The spoken
string ALREADY EXISTS at `audioTimeline[].text`, notation-free, keyed by `momentId`, joining every
bubble 54/54 across the corpus. The remaining work is ROUTING that existing string. Three options
were posed — A (schema field), B (renderer/caller join), C (join + declared invariant). Sparring
answered the SCOPE half; this ruling answers the MECHANISM half and binds scope to Sparring's rule.

## The bytes it is ruled against
- `audioTimeline[].text` carries the verbalized sentence notation-free, 54/54 speech entries across
  7 tracked IRs; the `momentId` bubble->speech join is total, zero orphans (SOW-6 ledger, SPKB-RECON-16/17/24).
- `BubbleEventSchema` is `.strict()`; a `narrate` additive-optional precedent already exists in schema.ts.
- `comic-primitives` is an ENGINE package under RULING-053 §2's separation.
- The 05.55 no-raw-notation-in-rime guard is the existing sibling of the guard this ruling mandates.

## The ruling (imperative)

### 1 — Recon first, and scope binds to its result (adopting Sparring's decision rule)
The stream runs its §D recon block — a read-only, already-licensed orientation read — BEFORE building:
does a non-notation visual beat (diagram, chart, code block) carry its natural-language account at
`audioTimeline[].text` on the same `momentId` join?
- **CONFIRM → the mechanism is ruled at GENERAL scope.** Generality is free: same string, same total
  join, same field. The field is named `spoken` (not `spokenNotation`) — the only "general" thing is
  the name, and refusing free generality would defer a re-litigated fork to the first diagram beat
  under a principle (RULING-081 §1) already ruled general.
- **DISCONFIRM → the mechanism is ruled NOTATION-SCOPED now**, and the general mechanism WAITS for a
  real second instance. A disconfirm means "generalize" would mean AUTHORING a per-beat spoken account
  — a different cost class — and designing that against a hypothetical beat is abstraction-against-an-
  undefined-target, which the doctrine bans.
The notation DoD does not wait beyond that one block either way (issue_first; bubbles reading raw
`$\sum...$` at the viewer is a live differentiation-floor defect).

### 2 — The mechanism is the A+C composite (regardless of scope)
Build **Option A's self-describing field PLUS Option C's declared invariant, enforced at MATERIALIZE
time** (the guard living where the 05.55 guard lives):
- The materializer writes the existing `audioTimeline` string into the bubble node's `spoken` field —
  the bubble node carries its own spoken form and is self-describing.
- The `momentId` bubble<->speech relationship is declared in the contract with a fail-closed guard at
  materialize time.
- **Options B and renderer-side C are REJECTED** on the engine boundary: a renderer resolving a sibling
  timeline is a renderer that knows too much (RULING-053 §2). `comic-primitives` must not learn IR
  timeline structure. The renderer stays dumb; it reads `spoken` when present.

### 3 — The fallback is a materialize-time ERROR, never a silent fall-back to raw `text`
A bubble that SHOULD speak but cannot find its spoken source is a **materialize-time ERROR**, not a
quiet degraded render. Falling back to raw `text` re-ships the exact defect being fixed ($\sum$ at the
viewer) as the silent failure mode. The must-NOT: never ship a silent regression to the pre-fix state.
This is the general-case enforcement — "every bubble that should speak HAS a spoken source" — true for
notation, diagram, or chart beats alike.

## WHY (so this is not re-litigated)
The single-source discipline: the bubble speaks the SAME string the voice speaks, never a second
transform. A self-describing field keeps the source's provenance in the node; a materialize-time guard
makes an orphan fail closed before any pixel exists; an error-not-fallback fallback makes the pre-fix
bug unshippable rather than silently latent. The A-schema re-materialize cost is not a con to minimize —
it is the freeze doctrine working as designed (frozen IRs stay on fallback until recompiled;
append-don't-revert at the IR layer).

## What this ruling explicitly does NOT rule
- The guard's exact home (schema refinement vs a distinct materialize-time check) is a small design
  choice left to the stream, provided it is at materialize time and fails closed.
- The general-scope FACT (does a diagram beat carry its account) is decided by the §1 recon, not asserted here.

## Execution order this clears
Recon block (§1) → chosen-scope build as ONE gated part (schema+materializer+guard land together;
`.strict()` forbids a partial) → re-materialize + re-render 925 → the three stills return with bubbles
reading the spoken sentences — that render is the DoD's perceptual half, the operator's verdict.

## Routed elsewhere, not ruled here
- **RULING-081 §4d mis-citation** (cites RULING-062 §3, should be §2(b)) — amended in place on RULING-081
  by a dated append (filed alongside this ruling), not edited.
- **The quoted-`n:` gate** (sow-lint rejects a quoted `n:`) — routed to the GOVERNANCE Master as measured
  gate evidence (three actors, one the schema owner, one day). Not a DuckTyper-Master act.
- **Two foreign findings** noted for their owners: the music-bed rotation cursor + `generatedAt` IR-sha
  noise (materializer owner; load-bearing for reading the §D6-class regen diff as signal), and the
  quoted-`n:` recurrence above.
