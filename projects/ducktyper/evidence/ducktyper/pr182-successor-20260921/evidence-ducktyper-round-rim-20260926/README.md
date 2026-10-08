# Cardboard rim: today vs rounder (operator request 2026-09-26)

[`roundrim-compare.png`](roundrim-compare.png): kit v2 poses in final (cardboard), three ways, full figure and zoomed:

- **A, today:** a square dilate kernel, rim 5.
- **B, round:** a round 16-gon kernel, rim 5. Nearly identical to A at display size; the difference shows only at fingertips.
- **C, round and thicker:** a round kernel, rim 8. A visibly fuller and softer cardboard edge.

More sheets: [`roundrim-zoom.png`](roundrim-zoom.png) (A and B up close), [`roundrim-poses.png`](roundrim-poses.png) (A and B across five poses).

**Implementation:** a new optional `rimRound` in the shared cardboard material (0 = today, exactly). It unions rectangular dilates whose corners sit on the rim circle, so it uses only primitives the native format admits. The native-vector validator now accepts a `radius` of \"rx ry\", as SVG allows. Branch `codex/cardboard-round-rim`, not merged. The rim width is the existing `rim` setting.
