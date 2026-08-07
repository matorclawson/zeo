# Materializer cut-boundary inventory

Named cut boundaries and the function each owns, for the split's four-cut plan.

- Cut 1 — `partitionMoments()` — boundary between authoring input and the internal
  moment array
- Cut 2 — `resolveDurations()` — boundary between content-computed and audio-driven
  timing
- Cut 3 — `alignAudioBeds()` — boundary between the synth-or-cache stage and the
  music-bed stage
- Cut 4 — `dispatchByKind()` — boundary between the moment array and the per-kind
  render dispatcher

Each cut's function sits on exactly one side of its named boundary; no function
listed above appears in two cuts.

The four boundaries compose in the order listed — Cut 2 cannot run before Cut 1 has
produced its array, and Cut 4 is the terminal boundary before render.
