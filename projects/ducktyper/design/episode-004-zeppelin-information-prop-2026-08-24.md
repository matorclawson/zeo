# Episode 004 Zeppelin Information Prop — Phase Design

**Created:** 2026-08-24 · **Last-updated:** 2026-08-24 · **Status:** DRAFT

## Purpose

Episode 004 already places its scene labels through bounded, collision-aware
InfoProps. Operator review found meaningful unused lower-frame space beneath
those labels. This design uses that space for one plain-language takeaway that
tracks the spoken beat: a diegetic hovering screen now, then the operator's
supplied zeppelin screen once its exact PNG is available and accepted.

The prop is a comprehension aid, not a second script. It must make the episode
read on mute without competing with dialogue, bubbles, or the characters.

## Grounded constraints

* The output canvas is 1080×1920 (`episodeRoot.tsx`), while the safe label
  placer already reserves 5% horizontal and 6% vertical margins
  (`protectedInfoLayout.ts`).
* `CaptionsDispatcher` protects InfoProps against both settled character boxes
  and baked bubble occupancy (`CaptionsDispatcher.tsx`). It must remain the
  source of truth for label placement; the new prop is not a fourth label kind.
* Existing InfoProp chrome is ProfRod schematic chrome: graph paper, chalk line,
  and Routed Gothic / Classroom Faces (`InfoPropChrome.tsx`). The placeholder
  screen adopts that treatment.
* Real assets use the existing prop contract: `PropId` + registry entry,
  `role: data-surface`, fractional `dataRegion`, and the exact art SHA against
  which that region was frozen (`PropTypes.ts`, `PropRenderer.tsx`).
* `SPARRING-RULING-PROPS-LIFE-MODEL-01` requires an anchor, a bounded seeded
  idle, declared occupancy envelope, and a blank screen while a suspended prop
  enters or leaves.

## Phase 1 — No-art placeholder

### Scope

Build a code-native, in-universe placeholder only: a hand-drawn schematic
screen silhouette, clearly labelled `KEY TAKEAWAY`, with one line of beat data.
It is not a zeppelin approximation, an image generation prompt, or live art.
Its job is to prove the placement, data, timing, clipping, and hover contract
before the operator provides the actual PNG.

### Placement and occupancy

The placeholder has a nominal render rect of `x: 156, y: 525, w: 768, h: 256`
on 1080×1920. This is the lower-middle band directly below an upper InfoProp
label, but above the typical floor character band. The actual implementation
must not hardcode this as an unconditional CSS rectangle:

1. Derive an occupancy envelope from that rect plus the maximum motion:
   `x: 140, y: 505, w: 800, h: 296` (16px lateral, 20px vertical allowance).
2. Test it at every active key-takeaway frame against the same three sources the
   caption placer uses: settled character rectangles, baked speech bubble
   occupancy rectangles, and resolved InfoProp rectangles.
3. If the preferred lower-middle anchor intersects, try the documented
   lower-left / lower-right slots of the same dimensions. If none is clear,
   suppress the prop for that beat and emit a named diagnostic; never cover a
   character or bubble.
4. Keep the prop below bubbles (`z-index < 80`) and above the environment,
   preserving dialogue priority.

This deliberately does not overload `placeInfoProps`: a scene label describes
time/place; a zeppelin screen is a world object with an addressable data region
and a life cycle.

### Screen data contract

The compiler-facing data is beat-owned, not a free-standing timed overlay:

```ts
type TakeawayKind = "tool-boundary" | "memory-boundary" | "recap";

interface EpisodeTakeaway {
  momentId: string;             // exact moments id, e.g. "explain-03"
  kind: TakeawayKind;
  text: string;                 // one readable line, max 42 characters
  display: "after-settle";     // never visible during arrival/exit
  anchor: "lower-middle" | "lower-left" | "lower-right";
}
```

`momentId` resolves to the authored moment timing, so the line cannot drift
from the voice. A moment may own zero or one takeaway. Text is editorially
derived from that same moment's spoken idea; it must not introduce an extra
claim, URL, CTA, or a duplicate full sentence.

Initial Episode 004 candidates for operator/author approval:

| Moment | Spoken concept | Candidate screen line |
|---|---|---|
| `explain-01` | One-skill tools remain local | `ONE SKILL → KEEP ITS TOOL LOCAL` |
| `explain-03` | Shared tools belong at root and import explicitly | `SHARED NEED → ROOT + EXPLICIT IMPORT` |
| `explain-09` | No shared memory causes repeat verification | `NO SHARED MEMORY = ASK AGAIN` |
| `explain-11` | Project facts travel across the session | `PROJECT MEMORY → FACTS THAT TRAVEL` |
| `explain-13` | Skill memory is public/private | `SKILL MEMORY → PUBLIC / PRIVATE` |
| `realise-02` | Recap of travel versus containment | `LET FACTS TRAVEL ONLY WHEN THEY SHOULD` |

At most one is present at a time; every line is one line at the rendered
screen's approved type size. The implementing author may cut candidates after
operator eyes; they may not turn them into a continuous subtitle track.

### Idle motion

Phase 1 proves only `hover`:

* 10–14px vertical bob, 6–10px horizontal drift, and 1.0–1.5° tilt;
* deterministic seed from `episodeId + momentId + propId`;
* 90–150 frame period; no linear motion and no abrupt side shift;
* no entrance/exit traversal in Phase 1. It fades/settles at a cut only after
  the collision probe says the envelope is clear.

The screen text appears after a 9–12 frame settle and clears 8–12 frames before
the placeholder leaves. That preserves the blank-screens law and readability.

### Phase 1 storyboard

| Beat state | Screen state | Required proof |
|---|---|---|
| Moment begins | placeholder is present/settles blank | envelope is collision-free |
| Settle complete | one takeaway line appears | line fits the screen region and remains high contrast |
| Speaker/bubble changes | line stays only if its owning moment remains active | shared timeline resolution is exact |
| Beat ends | line clears, placeholder fades at cut | no text travels or collides |

## Phase 2 — Operator PNG to true SVG, then animated zeppelin

**Hard gate:** no Phase 2 implementation begins until the operator supplies the
exact PNG under `SA_Media`, names it as the source, and approves its role.
Nothing in Phase 1 fabricates a zeppelin or assumes its silhouette.

1. Copy/hash the supplied original into retained provenance; record the source
   path, SHA-256, dimensions, and review destination. Temporary masks,
   diagnostics, contact sheets, and conversion products stay in `SA_Media/tmp`.
2. Convert/recraft/trace to a genuine SVG. Gate it for no `<image>`, no data
   URI raster, and no embedded raster; render SVG-vs-PNG difference evidence.
3. Operator reviews source/SVG/difference/contact sheet. Only then add the
   approved true SVG to the prop registry and map `role: data-surface`.
4. Freeze `dataRegion` as normalized fractions only after a debug-region render
   on that exact art. Bind it to the final SVG SHA. A re-export invalidates the
   region until re-eyed.
5. Replace the Phase 1 placeholder without changing the `EpisodeTakeaway`
   timing contract. The screen stays blank through arrival, receives text after
   settle, clears before departure.
6. Add the Phase 2 `suspended` traversal: enter from an off-frame side along a
   declared curve → settle to the same collision-solved anchor → hover/tilt →
   clear screen → exit. The full swept envelope, not merely its settled box,
   must be clear of characters, bubbles, labels, safe margins, and other props.

### Phase 2 storyboard

| Phase | World action | Screen action |
|---|---|---|
| Arrival | zeppelin enters from a frame edge along declared path | blank |
| Settle | decelerates into chosen lower slot | blank |
| Explain | slow bob/tilt; one signature micro-motion at most | one takeaway line |
| Departure | text clears before the body moves | blank |
| Exit | zeppelin leaves along reverse/approved path | absent |

## Render and approval gates

Before any production render:

1. Type/lint tests prove one takeaway per moment, textual length bound,
   deterministic timing, no pre-settle/post-clear text, and collision-free
   declared envelopes for all candidate slots.
2. A frame sweep samples arrival, settle, line reveal, hover extrema, clear,
   and exit, plus every bubble and caption boundary. It fails on any overlap or
   out-of-safe-area envelope.
3. Full 004 MP4 is rendered into `SA_Media/renders/episodes/004-skill-tool-boundaries/<timestamp>/`.
   All contact sheets, masks, difference renders, and diagnostics live in
   `SA_Media/tmp`.
4. Operator eyes answer separately: (a) does it read as in-world, (b) do the
   one-liners aid comprehension without competing with speech, (c) does the
   arrival/hover/exit feel physical, and (d) is any frame crowded?

## Open Sparring questions

1. Is the lower-middle-first, collision-solved data-surface prop the correct
   narrative placement, or should the prop be limited to selected explanation
   beats only?
2. Is the proposed one-line, ≤42-character, maximum-one-per-moment contract
   sufficiently sparse for the "for dummies" goal without becoming subtitles?
3. Does Phase 1 correctly stop at hover/tilt and reserve traversal until the
   exact source PNG has been converted and its data region frozen?
4. Should Phase 2 use a side-entry/side-exit traversal with blank screen during
   movement as specified, or does Sparring require another ruled motion verb?
