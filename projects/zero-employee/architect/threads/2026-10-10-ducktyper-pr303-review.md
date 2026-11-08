# ducktyper PR 303 at 086c037a: Architect first source review

**Created:** 2026-10-10 · **Status:** APPROVED, held as draft · **Author:** the Architect, with a read-only review agent

**Scope:** one commit on base 592debf6, 4 files, +901/−0:
- `packages/rigging/src/native-character-track.ts`;
- its test file;
- `docs/native-character-track-v1.md`;
- one export line in `src/index.ts`.

No adapter, art, range, kit or lock data is touched.

**Correctness:**
- `sourceTimeAtFrame` uses integer steps, `floor(frame*srcFps/fps)`: an 8 Hz source holds each pose for 3 frames at 24 Hz.
- The action-end check is on the last frame, which is enough because time only moves forward.
- The playback pin is the canonical digest of the parsed packet, compared with `expectedDigest`. A tampered packet fails.

**Ran:** vitest on native-character-track plus native-character, 39 of 39 passed. This was outside the repo's toolchain: Node 26.7, against `engines` <26.
**Not run:** the full `dt verify` and the Chrome runs.

**Non-blocking findings:**
- **N1:** the pin proves only identity. The pairing checks do not tie the scene frames or anchors to `request.kitDigest`. A consumer that gets its pin by calling the exported `nativeCharacterTrackCompilationDigest` on the same packet proves nothing; a probe with frames reversed and an anchor at −5000 was accepted. The trusted materializer must derive the pin from its own compile, never from the packet it is checking.
- **N2:** the live `sample()` path, the source of the 68 Node/Chrome byte differences, is exported from @sa/rigging with no guard against browser use.
- **N3:** `compile()` re-implements `sceneFrom` instead of reusing it, so a field added there never reaches tracks.
- **N4:** `verification.json` (18:32Z) predates the commit (18:42Z) and records no commit sha. The probe harness is not in the PR.

**Circular tests:** the positive pin test computes its pin from the packet under test, and the live/frozen parity tests compare the sampler with itself. They prove consistency, not correctness.
