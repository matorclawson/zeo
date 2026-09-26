Prof Rod runtime mesh rig: first proof. org#730 Amendment 24 G1(A), 2026-09-26.
Engine: rodriveracom/ducktyper branch codex/rig-runtime-mesh-proof @ 353b9cd1 (not pushed). It adds optional view `meshes` to ducktyper-native-character/1.

Inputs (read-only):
  kit geometry   SA_Media/rigging/profrod-waist-overlap-20260910-v1/candidate-v2/kit.json (sha256 3cbc9b86..., SOW-88)
  native paint   SA_Media/rigging/native-cardboard-layers-20260910-v1/review-v1/profrod-smooth-scene.json (sha256 57d2d148...)
                 head = asset-dea0a5c2..., native digest sha256:63366545... (approved, post SOW-92/94 chin and hair fix)
  construction   org tools/stream-instruments/shoulder-transition-v1/player-v25.mjs, sha256 a54ddff0... (equal to the approved scene's sourceRigDigest)

Outputs:
  profrod-runtime-kit.json   The native-character/1 kit: 9 parts plus the waist strip, relaxed and present drawing families, 2 shoulder meshes, 1 neck mesh, and the approved cardboard material. Its actions are "approved-gesture" (193 keys from player-v3) and "rest".
  live-vs-clip.png           The approved clip frame, the live frame and their diff, for frames 68 and 0. Final render, cardboard included.
  live-new-poses.png         Three new poses, one pose beyond the approved range, and shoulder close-ups. Final render, cardboard included.
  report.json                Diff metrics and geometric parity against player-v25.
  all-frames-parity.json     Pixel parity for all 192 frames.
  articulated-probe*         The existing-path attempt: lbs-mesh in articulated-production/1.
  new-poses.json             Angles for the new poses. frames/ holds the raw SVG and PNG renders.
  tools/                     build-kit.mts, render.mts, all-frames.mts and articulated-probe.mts. Run them with tsx PRODUCT ORG OUT.

Qualification: UNKNOWN. Drawing and motion acceptance remain the operator's call. In particular, the 45-degree pose is outside the approved range.
