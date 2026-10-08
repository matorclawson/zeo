MATOR RIG PATH — 2026-09-27 (org#730 Amendment 24 G4.4)
Branch codex/mator-rig-path (ducktyper), from origin/codex/emoji-script-rim (PR #231 head 2f58b45a). Not pushed.

SOURCES (all already in this vault; digests match release mator-wrist-join-2026-09-11-v1, rodriveracom/ducktyper, private prerelease)
  release asset mator-wrist-join-v1.zip        sha256 df2bd0362437c6aa9e9b4e6613c87af8eba9f938ca4846d67574d753c951be2e  = mator-wrist-join-20260911-v1/review-v2/mator-wrist-join-v1.zip
  release asset mator-smooth.mp4 (approved clip) sha256 910629d2dda1dae55782408d125b2fa254a80eab6657d95f8fc218812eb1b6d8  = review-v2/mator-smooth.mp4 = org evidence-ducktyper-rig-finding-20260926/videos/mator-approved-smooth.mp4
  release asset mator-wrists-before-after.mp4    sha256 c418383927dae132fe1c57f1bcdd35f374fee9b512da483905cf17312d5a51ed
  approved scene mator-v3/smooth-scene.json       sha256 4446466bc350aae53615f88ba7ea4eb14b4aed756a5b1fe4dc55859bfaba0eb9  (zip member mator/smooth-scene.json; the clip receipt's inputDigest)
  approved master review-v2/mator-master.svg      sha256 f3833e9fb8582849cd7ca0d84d580f1a41716670af51974cba7d555b5b1d3ea2  (the scene's sourceRigDigest)
  construction: org tools/stream-instruments/mator-wrist-join-v1/rig-mator-v3.mts sha256 44d0dfe2… (PROVEN-v2.md), read from the working tree, not changed.
  The cast world scene (native-cardboard-layers-20260910-v1/review-v1/cast-world-scene.json) predates the wrist join; its material is the same defaults (rim 5, depth 12) the smooth scene and the comic set use.

SHEETS (headless Chromium, macOS / darwin)
  mator-pose-library-final-cardboard-v1.png   the pose library, final (cardboard): source frame and every joint's angle vs the approved clip's range
  mator-identity-approved-vs-composed-v1.png/.json   approved clip frame vs composed figure at the same frame, 1024 px; frames in identity-frames/
  mator-proportion-palette-v1.png/.json       proportions vs the approved master (head units, ±5% flag) and palette vs colors.json
  mator-rest-ink-vs-master-diff-v1.png        rest pose ink vs the raw master: red = |Δ| > 24 (the construction's own joint work)
  tools/                                      the two sheet instruments (run from a ducktyper checkout, copied to scripts/)

Qualification: UNKNOWN until the operator reviews. Visual acceptance stays with the operator.
