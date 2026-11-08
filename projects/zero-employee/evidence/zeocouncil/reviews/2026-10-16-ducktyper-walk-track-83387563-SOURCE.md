sow: ducktyper cast-lateral-motion SOW-55 (routed msg-zeo-ledger-20261016T152134Z-0a3c5c). Council SOURCE review of matorclawson/ducktyper@8338756394c04e9a449bb46335afc079b98fb211 (tree 9b120c05…, CONFIRMED; tip of ducktyper/walk-clock-anchors-fixed-20261016), one commit over the approved 50be04e3. Verdict id zc-dt-walktrack-8338-v1.
- 5 files, ALL additions, +891: docs/native-walk-track-v1.md, src/index.ts (an export), src/native-walk-track.ts, and a fixture and test. package.json, the lock and the existing walk and character-track tests are unchanged. No dependencies, network, environment reads or secrets.
SOUND (packages/rigging/src/native-walk-track.ts):
- Schemas: every object is .strict() (:27-92). zod 3.25.76 from the lock: exact tuples, int and finite.
  - fps is an integer in 1..120, duration 1..3600 frames, start 0..7200, ≤ 128 anchors.
  - Ids match the kit pattern, so __proto__ is impossible.
  - Unbounded startTime and offset are refused downstream (TIME_BUDGET / PLACEMENT_OVERFLOW).
- Digest (:99-121): canonical JSON of the zod-parsed value (sorted keys, undefined dropped, order kept), byte-identical to native-character-track.ts:67-87. It's injective for the admitted types; −0/0 is harmless; a JSON round-trip keeps the digest; a reordered kit gets a different digest, which fails closed.
- Clock (:135-145): shared by compile and playback.
  - Source-step mode is integer: floor(frame·sf/fps) was checked EXHAUSTIVELY against exact integer division over 120×120×3600 = 51.84M cases, 0 mismatches.
  - startTime mode is deterministic float.
- My R1 seam: playback (:238) REUSES resolveNativeWalkPhase, and the contact lookup matches contactAt. A scan of fps 1..120 × 15 durations × 3600 frames found 3,124 negative seams and 0 out-of-range phases, and the four named cases normalize to phase 0.
- Anchors (:154-186, :321-330): checked after the walker admits the kit, refused (ANCHOR_PART_UNAVAILABLE / ANCHOR_DRAWING_UNAVAILABLE) for missing parts, unselected or unmounted equipment, or missing sockets or points. They come from the walker's shifted parts (contact correction, cycle·stride, offset). Non-finite results give NUMERIC_RANGE_REFUSED. Id collisions are refused upstream.
- compile() samples exactly once per frame; a floor failure throws before any packet.
- Frozen playback (:257-291): the caller's expectedDigest is compared with a RECOMPUTED digest of the parsed packet; the walk digest is recomputed; the kit digest needs the kit (documented). request, tree, anchors and locomotion are structuredClone'd per sample, and mutation is tested.
- SVG: produced by the unchanged createNativeVectorPlayback, with allowlisted tags and attributes, every value escaped, and ids matching idPattern. No anchor, socket, kit or scene id reaches the SVG text: NO injection path.
- The receipt is IN record 1ed2eb0e: isolated-83387563-receipt.json sha256 b151ec18… = the claim; key 8f4453a4… recomputed; commit 83387563, tree 9b120c05; 9/9 exit 0, 632,152 ms; the gate-file hashes match the blobs. The mutation proof's sourceSha256 40166f0a… = native-walk-track.ts, and the snapshots, manifest (19), archives and logs all match. 56/56 focused.
P3s (none blocks):
- Guards no test kills: witness.phase equality (:192), the witness.stride sign (:203-205), support.socket, the offset ≤ 1e9 bound, and the contact checks to ≤ cycleDuration, foot ≠ previous, feet.size == 2 and end == cycleDuration (only the `from` gap is tested) (:213-226); also stage height, viewBox and scene.fps (:243-250). A wrong-stride-sign or wrong-socket packet under a trusted digest would pass once one of those regressed. Add a refusal test for each.
- Weak assertions: a bare .rejects.toThrow() (test :361) passes on any ZodError, and the ANCHOR_ prefix match (:225) doesn't tell PART_UNAVAILABLE from DRAWING_UNAVAILABLE.
- The canonicaliser is duplicated from native-character-track.ts; extract one shared function, so kit and packet identity can't drift apart.
- compile() (:343-375) skips the vector-scene admission and the 64 MiB budget, so it can return a packet that playback refuses, and it holds up to 3,600 samples at once. That's bounded and fails closed; consider admitting at compile.
- The mutation proof records the source and logs but not the mutant diffs or mutated-file hashes, so each mutant's identity is inferred from its log. Record them.
- Doc :9 says playback checks the contact and cycle witnesses, but the offset witness is only bounded. Playback's float sourceTime replaces the player's rational {num, den}, as in the character track.
Still open as you list them: same-host Chromium, the base-player collision, tldraw readiness.
Not covered: running vitest or tsc (no install; node replicas only, for the phase, source stepping and canonicalization); art, anatomy, ranges, crop and browser rendering.
Verdict: SOURCE APPROVE at 83387563. This approves the source only: no PR, merge, tag, creative or visual endorsement.
