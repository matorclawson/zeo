QUACKSTER RIG PATH — 2026-09-27 (org#730 Amendment 24 G4.4, second half)
Branch codex/quackster-rig-path (ducktyper), from origin/codex/mator-rig-path (PR #232 head add03cfd). Not pushed.

SOURCES (all already in this vault; digests match release quackster-expression-2026-09-11-v1, rodriveracom/ducktyper, private prerelease; nothing downloaded)
  release asset quackster-expression-v1.zip          sha256 b7bcdd92e703d9861cacbbff3625359f092425f9dc4ed83b26ae14b367359d88 = quackster-expression-20260911-v1/review-v1/quackster-expression-v1.zip
  release asset quackster-smooth.mp4 (approved clip)  sha256 cbb9c943122d32d26cd22551e61f6ec036e3c5ac21a030d246c0ff940e4b8fa9 = review-v1/quackster-smooth.mp4 = org evidence-ducktyper-rig-finding-20260926/videos/quackster-approved-smooth.mp4
  release asset quackster-expression-closeups.mp4     sha256 0ae98f7ae3eb11ef53d86610a2d05e2fad602e340fa1c9eef4740abe8aeb1b5c = review-v1/… = org evidence videos/quackster-expression-closeups.mp4
  release asset quackster-paper.mp4                   sha256 5efc24c43355b372c4d8b10d6f1dabe0db0585a0619c4c7e0d8c5f789432786d
  release asset cast-recovery-supplement-v1.zip       sha256 36d9f15fa1a1f1df170edf8add9e081107c7ab52fe3920069f8a5d0c11c848e0 = cast-recovery-20260911-v1/cast-recovery-supplement-v1.zip
  approved scene quackster-v4/smooth-scene.json       sha256 24cfda78255d7b644fc61978983692508ddc2000d9656a14aa396cd909fca64c (= zip member quackster/smooth-scene.json; the clip receipt's inputDigest)
  approved master review-v1/quackster-master.svg      sha256 9fec7c63a0b290566fdcafb6cf2a22f8cc02e5944004c43483cf877b0fea42b8 (the scene's sourceRigDigest)
  approved rest head drawing asset-torso-5-open       sha256:edab184922f9134d4478f0ce588be60b46cc82c532a1eb15eeb52ed7d73b5ecd (native digest)
  construction (org, read from the evidence worktree's files, not changed; git in that worktree is outside this seat's sandbox):
    tools/stream-instruments/quackster-expression-v1/rig-expression-v4.mts sha256 f7c16059…, head-warp-v1.mts sha256 467a69de…
    tools/stream-instruments/quackster-loose-sleeves-v1/sleeve-warp-v2.mts sha256 82c1c20e…, rig-quackster-v2.mts sha256 f716fb68…
  character-design.json (release): Quackster, female, she/her, "authority: operator 2026-09-11".

HEAD SLOT
  Her head is part of her torso drawing (no neck cut): the path warp (rigid above y380, smoothstep to zero at y480, about (600, 443)) is baked into
  11 angles (0.8° steps, -4..+4) × 3 eye states (open, half, closed) = 33 torso-with-head drawings. The head slot is the torso part's drawing: each
  pose body gives it one slot id (asset-torso-head); her heads are those 33 drawings under that id, trees and digests the scene's own. A drawing
  references its tilt's warped master (asset-tilt-<i>), so it composes only onto a body of the same tilt; the composer refuses otherwise.

SHEETS (headless Chromium, macOS / darwin)
  quackster-pose-library-final-cardboard-v1.png   the pose library, final (cardboard): source frame, head drawing, every joint (head tilt included) vs the clip's range and vs the range at that drawing; anchors drawn over each pose
  anchor-overlays/                                 each pose at 1 px/unit with its anchors (head red, face green, bill magenta, hands blue, feet orange, staff purple, shoulder dashed)
  quackster-identity-approved-vs-composed-v1.png/.json   approved clip frame vs composed figure at the same frame, 1024 px; frames in identity-frames/
  quackster-proportion-palette-v1.png/.json       proportions vs the approved master (head units, ±5% flag) and palette vs colors.json (quackster:default)
  quackster-rest-ink-vs-master-diff-v1.png         rest pose ink vs the raw master: red = |Δ| > 24 (the approved loose-sleeve underarm warp and the approved eyelashes)
  cast-scale-v1.json                               the three characters' heights in Prof Rod head units, approved cast world scene (native-cardboard-layers-20260910-v1)
  tools/                                           the sheet instruments (run from a ducktyper checkout, copied to scripts/)

RENDERS (macOS, dt comic-slides-render; one at a time)
  977@profrod renders/comic-slides/977-fixture-emoji-heads-slides/20260927015832 (vs Mator's 20260927003440: every slide byte-identical but S4, the Quackster panel)
  973@profrod --legacy-layout renders/comic-slides/973-fixture-backpressure-slides/20260927015116 (byte-identical to 20260927003700)
  976@profrod renders/comic-slides/976-circuit-breaker/20260927015353 and 20260927015603 (vs 20260927003729: S1-S3 differ by ≤7/255, 0% of pixels > 24; two runs of this same branch differ the same way: Chromium run-to-run noise)
  Not for review: 977 20260927014856 and 976 20260927015145 were rendered with the default brand by mistake (Mator's comparison renders are @profrod).

Qualification: UNKNOWN until the operator reviews. Visual acceptance stays with the operator.

FOLLOW-UP (same day): size dedupe + C3 close-up clear of staged props
  Storage: library.json `storage: "body"`. No pose SVGs are committed; each body references its masters (base, sleeve, its tilt's warped master)
  by the sha256 of their def, stored once in content/rigging/poses/quackster/defs/<sha256>.def.json (tree + native digest, re-verified on load,
  Node and browser). Heads name their tilt master by the same sha256 (`requires`). Composition is byte-identical: the recomposed SVG of every
  pose still has the sha256 the bake recorded of the native player's output.
  Sizes: pose folder 16 MB -> 3.8 MB (defs 3.6 MB for 9 masters, bodies ~7 KB each); heads 236 -> 240 KB;
  cover-bundle.js (incl. inline sourcemap) 18.91 MB without Quackster, 38.93 MB before (+20.0 MB), 29.46 MB now (+10.5 MB).
  C3: the split's lone speaker is centred unless a staged prop stands there; then the nearest slot clear of the props that the camera frames;
  none: the close-up leaves the staged props out of shot (c3Repairs `propsOutOfShot`).
  Renders (macOS, @profrod): 977 renders/comic-slides/977-fixture-emoji-heads-slides/20260927024614 (only S4 changes: the Quackster close-up no
  longer stands her in front of the breaker; the breaker is out of that shot), 976 20260927024828 (≤ run-to-run noise vs 20260927003729),
  973 --legacy-layout 20260927025022 (byte-identical to 20260927003700).
