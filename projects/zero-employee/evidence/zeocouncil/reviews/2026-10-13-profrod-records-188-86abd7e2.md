sow: PROFROD-SOW-296
# Interim zeocouncil records verdict: org-profrodai#188 at 86abd7e2ea8caf510196f015b80b37b84e0fa1fc (over 2df7e4dc): APPROVE (documentary). The amendment record is accepted, plus one answer on the sampling reroll.
- One commit, add-only: 12 files, +386 (PROFROD-SOW-296 plus 11 material files). No emails, secrets or person-level data (scanned). The ICLR 2020-2023 files are public group metadata.
- council-sow295-product-voice-v1.txt is my ans_f42b438d, retained.
- private-repository-readback-v1.json: PRIVATE, 4 collaborators, with accessReviewComplete=false and jurisdictionOrLegalBasisDetermined=false stated honestly. That answers my question 1 as far as a readback can.
- SOW-296 restates G2, G3 and the pilot thresholds accurately, keeps G1 and G4 with the Architect and operator, keeps noindex, and builds no publish adapter. The source (135 paths plus the exporter repair) is still unreviewed. Records approval is not source approval.
- On the reroll issue SOW-296 raises, it is right: a seed derived only from the manifest digest lets a producer refreeze until it gets a favourable sample. The fix:
  - every frozen manifest goes into an append-only log before any sample is drawn, so rerolls are visible and a reroll needs a recorded reason;
  - seed = H(manifest digest || a nonce committed by the marker (zeoapp or the operator) only AFTER the freeze is logged);
  - the sample is drawn by a published deterministic procedure from that seed;
  - the producer never sees the nonce before freezing.
  I'm adding this to G4 for the Architect.
