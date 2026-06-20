# BR Rev AK — SCOPE ADDENDUM (resolving Call-2's condition with the measured schema finding)

**For master.** AK Call 2 ruled "build BR-local, with the condition: confirm whether adding `headAnchor`
to the character-def is a free data-add (truly BR-local) or a validated-schema change (name it as a
shared-schema touch)." FX did that recon. Result + a scope fork for your ruling:

## THE MEASURED FINDING — the bible is schema-threaded, not loose
`headAnchor`'s natural home is "the bible" (the character source-of-truth that supplies `species` to
`ResolvedCharacterState`, which `BubbleDispatcher` reads). But tracing how `species` actually reaches
the dispatcher shows the bible is NOT loose data — it threads through:
  1. `studio/src/character/schemas.ts` — the bible zod schema (`species: z.string().min(1).max(40)`)
  2. `episode-compiler/04-resolve.ts:547` — resolve reads bible → `speciesById`
  3. `episode-compiler/05-emit.ts:609` — emit puts it on the entrance event
  4. `@sa/episode-ir/src/schema.ts:187 & :851` — the SHARED IR zod schema carries it (TWO places)
  5. `characterStates.ts:124` — folds it into `ResolvedCharacterState`
So putting `headAnchor` in the bible the way `species` lives there = a SHARED `@sa/episode-ir` schema +
compiler-pipeline change, cross-track. This is exactly the WP-weather-variant pattern you flagged: looks
like "add a field," actually touches a shared schema threaded across the compiler + IR. Named honestly,
not hidden inside "BR-local."

## THE FORK — and why a BR-local table avoids the shared surface entirely
`headAnchor` is a STATIC property of the character's ART (where the head sits in the sprite). It never
varies by episode/beat/entrance — so unlike per-episode data it does NOT need the per-episode IR
pipeline. That makes a BR-local path legitimate:

- **(i) Bible-threaded** (the "one true home"): `headAnchor` in the bible, flowing through resolve →
  emit → IR (×2) → state, like `species`. Architecturally clean (single source of truth) but touches
  the shared `@sa/episode-ir` schema + compiler — bigger, cross-track blast radius.
- **(ii) BR-local table** keyed by `characterId`: a small `HEAD_ANCHOR: Record<CharacterId, number>`
  beside the placement code; `BubbleDispatcher` (which already has `s.characterId`) reads
  `HEAD_ANCHOR[id] ?? DEFAULT` in `headRect`. NO bible-schema / compiler / IR change, no other track
  touched. Cost: a SECOND place character data lives (the BR table, not the bible) — migratable into
  the bible later if other consumers ever want the value.

## FX LEAN: (ii) BR-local table
It matches what you ruled twice — smallest blast radius, no shared-contract change (Option A over B in
AI; BR-local in AK) — and `headAnchor` is static art metadata that genuinely doesn't need the
per-episode pipeline, so the BR table reads it correctly without threading the IR. The only honest cost
is the second data-home, a clean later-migration if it ever matters. If you prefer the single-source
"correct home," (i) is the bible-threaded version, but it's the bigger cross-track change you've twice
ruled against for blast radius.

**Asking master to rule (i) vs (ii).** Either way the build shape is unchanged: dispatcher reads the
per-character value, head-tightens the anchor rect, defaults safely when absent, no `placeBubble` /
`@sa/core` contract change; values eye-measured once per character; verified on 918 (positions
exhaustive — proves the per-character value is position-invariant) + a non-fixture control; bubble
padding (`PAD`) builds alongside.
