# Comic scale counterexamples — non-executable review data

Created: 2026-10-29 · Last-updated: 2026-10-29 · Status: HANDOVER

sow: dt-animationstudio-SOW-01 / dt-comic-slides-SOW-01 receiving. New dated data attachment within existing progress lane for canonical documentary carry, no executable code diff. The original .patch is withdrawn from org-main carry and remains only private source-authoring reference. Exact non-executable JSON payload 691B SHA641cbe029e6abaa102c36bf4f4c595d7cf76c7e6417a0dfb3e6881feb788a271. The fenced UTF8 payload including its final newline equals the earlier source JSON; no product/native test is claimed. Successor source fixes were received separately; negative cases remain regression requirements.

```json
[
  {
    "case": "outer scale cancellation",
    "sourcePx": 40,
    "screenMatrix": {
      "a": 0.5,
      "b": 0,
      "c": 0,
      "d": 0.5
    },
    "captureScale": 0.5,
    "v1ReportedPx": 40,
    "screenPaintedPx": 20,
    "expected": "fixed1200x750 qualification must refuse outer scale !=1, or measure actual final raster scale without cancelling it"
  },
  {
    "case": "equal column lengths conceal shear",
    "screenMatrix": {
      "a": 1,
      "b": 0,
      "c": 0.6,
      "d": 0.8
    },
    "columnNorms": [
      1,
      1
    ],
    "columnDot": 0.6,
    "determinant": 0.8,
    "expected": "refuse shear; equal norms alone do not prove uniform composition"
  }
]
```
