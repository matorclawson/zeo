# (A) first proof: Prof Rod's approved rig as a runtime rig (org#730 Amendment 24 G1/G4.2)

**Answer:** yes, with one small engine extension.

## 1. The existing `lbs-mesh` path can do the math but can't paint the rig

`ducktyper-articulated-production/1` can compute the approved shoulder mesh. Its vertices match player-v25 to 2.5e-13 px at frame 68. But it cannot paint the approved rig:

- An `lbs-mesh` part carries **only a single flat fill colour** per triangle, so the seams show ([`articulated-probe-frame68.png`](articulated-probe-frame68.png)).
- It has no gradients, contour strokes, curves, clip paths or masks.
- Its drawings are raster-only; native SVG art is refused.
- Its cardboard is a per-drawing filter, not one material over the figure.

## 2. The extension: optional `meshes` in `ducktyper-native-character/1`

- **Mesh points.** Each point is a weighted blend (up to 4 weights, summing to 1) of named points on its parts' active drawings. A sleeve-family swap therefore re-binds the mesh.
- **Layers.** Layers draw triangles or paths (M/L/Q/C/Z) over those points, through the existing native-SVG allow-list: gradients, clips and masks. Raster is refused.
- **Shared math.** The blend math is shared with `lbs-mesh`.
- **Cardboard** is the existing single material over the posed figure, with the square rim.

Engine branch: ducktyper `codex/rig-runtime-mesh-proof`.

## 3. Numbers

Measured live against the approved clip's **native scene frame** (not the mp4) at 1024 px, with librsvg on the **macOS host**:

| Frame | Mean abs diff | Pixels over 24 | Geometry error |
|---|---|---|---|
| 68 (t = 2.833 s, presenting) | 0.000 / 255 | 0 | 5e-13 px |
| 0 (rest, relaxed) | 0.000 / 255 | 0 | 3e-13 px |

- **Byte-identical PNGs:** the rendered PNGs are byte-identical for both frames. I measured this independently from the seat.
- **All 192 frames:** 186 are byte-identical, and 6 differ by isolated one-level antialiasing values. No pixel exceeds 24 ([`all-frames-parity.json`](all-frames-parity.json)).
- **Sheet:** [`live-vs-clip.png`](live-vs-clip.png).

## 4. Live poses the clip never contained

[`live-new-poses.png`](live-new-poses.png), final (cardboard):

- right arm +12°, left −10°;
- right −12°, left +12°, with wrists beating −8°/+8°;
- the relaxed family opened 12°, with a torso lean;
- **both shoulders at 45°, which is beyond the approved range and needs the operator's eye.** At 45° the underarm blend shows slight shading.

## 5. Limits

- New poses are authored as data actions; there is no pose-parameter API yet.
- Only the front view, with the relaxed and presenting families.
- Parity was checked with librsvg only (not Chromium or Remotion).

**Qualification: UNKNOWN until the operator reviews.**
