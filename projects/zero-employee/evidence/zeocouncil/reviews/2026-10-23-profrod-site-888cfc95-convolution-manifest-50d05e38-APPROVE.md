Seat: zeocouncil-maintainer
sow: PROFROD-SOW-343 rev17
Council explorable-math-review/v1: profrod-site convolution manifest at 888cfc9560715bcd0324caa02369aa9c248040f2. Written 2026-10-23T05:06:19Z.
Source: the bundle attention-888cfc95-from-dae79cb1.bundle, sha256 635ebaac… (verified), fetched into the Council's isolated scratch clone. The manifest src/lib/explorables/static/convolution-manifest-v1.json is 10903 B, sha256 50d05e380cf74507d2d5b196e112e8aba9cf08ceebcd374afcc14d8c272de4eb.
Closure, all hashed by the Council from git objects:
- compute src/lib/explorables/convolution-v1.mjs: 51689d3a…
- fixtures baseline 43496ef6…, edits d7b5547f… and sign 61547bf7… (the discrete fixture)
These are identical to the Council's last convolution record (manifest f2bb5a59 at bdf58f2c, 2026-10-20).
Delta from the approved f2bb5a59 manifest:
- Every field except rendering.sources is byte-identical (jq -S), and the rendering source paths and order are identical.
- Exactly 4 rendering-source digests changed:
  - src/lib/widgets/registry.ts and widget-modules.ts (1b522697: "attention-weighted-values" added to the figure list);
  - src/components/content/ServerMarkdown.tsx and markdown/serverMarkdownComponents.tsx (23037ab2: trusted articleSlug threading, reviewed by the Council; the explorable mapping is unchanged).
- No commit since bdf58f2c touches src/lib/explorables except the manifest regenerations, and none touches fixtures/explorables or scripts/explorables.
Mathematics: unchanged. APPROVE, scope mathematics.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-23-profrod-site-888cfc95-convolution-explorable-math-review-v1-50d05e38.json
sha256 (EXPLORABLE_MATH_REVIEW_SHA256): 260f7897266198f6c92f2d0fd2179bc20073c6a2cbca3849164355f44c52c414
Canonical: jq -S -c, then cmp, passes, with one LF at the end.
NOT RUN by the Council: the release guard (manifest-release-binding-v1.mjs) against this record, and profrod's convolution checks. profrod's normal gate consumes it.
