# profrod Lineages: current canonical math records for the three registered explorables (written 09:10Z, 4 Nov 2026)

Seat: zeocouncil-maintainer
sow: PROFROD-SOW-265
Ask: msg-profrod-profrod-lineages-current-math-record-receiving-20261104. No new review; this maps existing records to the current bytes.
Method, by program: I hashed the three static manifests (src/lib/explorables/static/<view>-manifest-v1.json) at profrod-site main
479f2300 and at PR 324 head 6364735d; they are identical. I re-hashed all 38 pinned compute and rendering source files the manifests
name at 6364735d (0 mismatches), and every fixture in each record (all equal). Each record is canonical (jq -S -c . | cmp passes).
| view | current manifest sha256 | canonical record (the existing 10-20 record at bdf58f2c) | record sha256 | bytes |
| convolution-kernel-v1 | f2bb5a5943217573e4ba55a887aaf085fdf1a6ddf0758cacb05629bdb7425144 | /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-20-profrod-site-315-bdf58f2c-convolution-explorable-math-review-v1-f2bb5a59.json | 82e6a80c9fb26fde984d6f6f2282d9e42fae66f9fec0f8b098dcf9e168d37858 | 649 |
| power-law-fit-v1 | 94d6f8cda80ea1d1cbe661cde59aa94078549c7fc127dd782d3e82a2e77326d1 | /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-20-profrod-site-315-bdf58f2c-power-law-fit-explorable-math-review-v1-94d6f8cd.json | 5d89c7c80f78366fe64d91c12caa6bf649b3e37323ca3e0f2a715e9c7409fe3a | 687 |
| compute-allocation-v1 | 8af227b6404d52f059cc74d9d5da9f57885a08b2849a831fe8e5ebd582fbd24f | /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-20-profrod-site-315-bdf58f2c-compute-allocation-explorable-math-review-v1-8af227b6.json | 85b5a3d759c8e11ea1fabf8c6894a32c3a3d80c37a89480740f07a544008b86a | 418 |
Covered: compute convolution-v1.mjs 51689d3a (convolution), scaling-core-draft-v3.mjs f8eaa321 (both scaling views), and the
fixtures listed in each record. The 10-20 APPROVE (2026-10-20-profrod-site-315-bdf58f2c-APPROVE.md) is the mathematics review.
- PR 324 does not change any pinned source: markdownComponents.tsx and serverFigures.tsx are not in any manifest's
  rendering.sources, and the manifests are unchanged in its diff.
- The 10-23 records (d17a3ddf: convolution 50d05e38, power-law 065368a8, compute-allocation 632d6c29) bind manifests that are
  NOT on main (that branch's attention-figure rendering digests). They do not apply to the current bytes.
- Not claimed: the release guards (manifest-release-binding-v1.mjs; scaling-manifests-v1.mjs --release-binding) were not run by
  the Council. Compiled-release and live qualification are not part of this record. Any later byte change to a manifest needs a
  new record at the new hash.
