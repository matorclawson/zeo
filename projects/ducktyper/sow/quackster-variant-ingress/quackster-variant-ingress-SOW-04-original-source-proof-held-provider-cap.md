---
sow: quackster-variant-ingress
n: 4
schema_rev: 17
project: ducktyper
status: HELD
lifecycle: HANDOVER
created: '2026-08-23'
updated: '2026-08-23'
genre: sow
supersedes: 3
requested_by: operator directive 2026-08-23
done_when: 'original source is accepted by Recraft without a resize/re-encode, then one
  removeBackground and vectorize proof passes alpha, residual, and genuine-SVG gates'
restaufwand: 1
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
branch: stream/quackster-variant-ingress-20260823
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: 'the SHA-mapped original is 5,087,378 bytes; Recraft documents a
  5,000,000-byte maximum for removeBackground and vectorize'
next_three_acts:
  - obtain operator direction on an explicit lossless optimization exception or alternate provider
  - if authorized, produce a new source-derived temporary input and record its hash
  - run exactly one paid v2 proof and inspect its review sheet
---

# SOW-04: Original-source Recraft proof held at provider cap

The operator correctly rejected SOW-03's imported-PNG input. The source-hash manifest maps
that representative output to the original source
/Users/rodbot/Documents/SA_Media/quackster_variants/Gemini_Generated_Image_w2ubbpw2ubbpw2ub.png:
SHA-256 3746f1e7ea44265555adad0e17024bde3a9dd3940044bf71a5bb187c49234e37.

The original is 5,087,378 bytes. Recraft's documented limit for both required endpoints is
5,000,000 bytes. The existing fail-closed adapter therefore rejects it before a provider call.
No v2 paid call was made, no temporary v2 output was created, and SOW-03's proof and the
37 imported assets remain unchanged.

The required preservation instruction is prepared for proof metadata: remove only the
magenta/purple canvas backdrop; retain Quackster, outline, lightning effects, and every
foreground pixel. The endpoint accepts multipart image data but no prompt field, so this
constraint must be a named metadata assertion unless the operator authorizes an alternate
provider. An unapproved re-encode or resize would cease to be the requested original source.
