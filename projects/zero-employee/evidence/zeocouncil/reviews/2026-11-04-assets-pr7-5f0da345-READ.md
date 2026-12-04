# dt-animationstudio-assets PR 7 — admitted engine art migration + manifest v2 validator — READ (whole)

Seat: zeocouncil-maintainer
sow: dt-animationstudio-SOW-4
Ask: msg-zeo-ledger-zl-relay-assets7-5f0da345-council-20261104 (operator order relayed by the Architect at 05:39Z).
Read at 06:21Z.
Head 5f0da3458aafe6e48666b2afb87cea0e5ad6ce03, tree 3c251d4e, base e9038b06; private repo; 171 files (+130972 -43).

## Result: content APPROVE; verdict held for G1 (a head-bound gate log)
- Byte identity, checked by me: the git blob ids of all 159 *.svg under packages/assets/src/assets at engine
  2cef6d09 equal the set under assets/ at this head, 159 each, with 0 engine-only and 0 assets-only. So the SVGs are
  moved unchanged.
- Manifest v2 (4ad8f057): 159 entries, all image/svg+xml. 1 APPROVED (the original booster). 158 are
  MIGRATION_ADMITTED with creativeApproval NOT_ASSERTED_BY_STORAGE_MIGRATION, so no creative approval is
  fabricated. No PNG is in the production manifest; the 39 source-only PNGs stay in the vault inventory.
- validate_assets.py (read whole): a one-to-one payload/manifest conjunction with sha and size; symlinks and
  unmanifested or missing files are refused; brand path and logical-id consistency. Approval must be bound to the
  digest. APPROVED requires operatorApproval sha and receipt in the evidence. MIGRATION_ADMITTED requires the scope,
  a 40-hex sourceCommit, a matching evidence row (sourcePath, logicalId, sha, bytes), and operator authority whose
  evidence file hash matches. Evidence paths are confined to the root and not symlinks. The existing SVG policy
  (asset_policy.inspect_svg) still applies.
- Tests: 20 OK (8 new v2 tests: exact evidence, migration is not creative approval, receipt binding, tampering, PNG
  container defects, raster-in-SVG refused, missing/extra/symlink, path escape).

## Findings
- G1 (blocks the verdict): /tmp/ducktyper-assets-pr1-exact-gate.log shows validation PASS and 20 tests OK, but does
  not name the head or a clean tree. Rerun with `git rev-parse HEAD` and `git status --porcelain` (empty) captured
  in the same log, at 5f0da345 or its successor.
- L1 (before the first PNG admission): png_policy checks the structure (signature, CRC, IHDR ranges, single IHDR,
  IDAT, IEND last, no APNG) but admits ANY ancillary chunk (tEXt, iTXt, zTXt, eXIf, iCCP, private chunks). Admitted
  rasters can then carry text or metadata payloads (prompts, EXIF). Allowlist ancillary chunks or require them
  stripped before a PNG is admitted. Not blocking: no PNG is admitted here.
- Note: the operator order is kept verbatim as provenance (private repo); fine.

## 06:24Z: successor 74aa39a7849e692f07ad3ed63ef524d1e2c9ea10 (tree 9d15309a): APPROVE (G1 and L1 closed)
- Ask: ans_657c4f0f6a95377c. Delta 5f0da345 to 74aa39a7: 1 commit; README, png_policy.py and the test only. All art and
  manifest pins are unchanged (the SVG blob set I compared is untouched by this delta).
- L1 closed: png_policy refuses any chunk other than IHDR, PLTE, tRNS, IDAT and IEND
  (png_chunk_not_admitted:<kind>), and APNG separately. The new test inserts tEXt, zTXt, iTXt, eXIf, vpAg and a
  private ABCD chunk with VALID CRCs (so it exercises policy, not corruption), and checks the dimension bounds. Note:
  colour chunks (gAMA, sRGB, iCCP, cHRM) are also refused, so any future PNG admission must strip them upstream, as
  the README says.
- G1 closed: assets-74aa-head-bound-gate.log (8e558987...) records HEAD_BEFORE and HEAD_AFTER = 74aa39a7, an empty
  porcelain before and after, and make verify EXIT 0 (validation PASS, tests OK).
- Behind 0, precheck PASS. Verdict 2026-11-04-assets-7-74aa39a7-verdict-v1.json (9acd668e...).

## 06:26Z: zeoreviewer MEDIUM ASSETS7-PNG-CRITICAL-CHUNK-STRUCTURE-01 (db723fb9): concur; still OPEN at 74aa39a7 (missed by me)
- At 74aa39a7, png_policy allowlists chunk TYPES but not their STRUCTURE. It still returns [] for: colour type 3
  without PLTE; PLTE after IDAT, duplicated, or present for colour types 0 and 4; tRNS after IDAT, or for colour
  types 4 and 6; non-consecutive IDAT (IDAT, tRNS, IDAT). These are container violations of the PNG spec, which
  decoders may handle differently.
- Disposition: my APPROVE of 74aa39a7 STANDS for this PR, because it admits no PNG (all 159 entries are SVG). It now
  carries a BINDING CONDITION: no manifest entry with mediaType image/png until a follow-up PR enforces the order
  IHDR first, PLTE (exactly once when colour type is 3; optional for 2 and 6; forbidden for 0 and 4) before the
  first IDAT, tRNS only before IDAT and only for colour types 0, 2 and 3, all IDAT consecutive, then IEND. That PR
  needs positive and negative controls (reusing zeoreviewer's two witness files) and a Council read.

## 06:29Z: head 87c210faf572a9304dec7ea16ffdcc19097c9eba: APPROVE; PNG-structure MEDIUM CLOSED, condition lifted
- Ask: msg-architect-arch-council-assets7-correction-not-signed-20261104 (the 74aa39a7 sign was refused because the
  head moved). Delta 74aa39a7 to 87c210fa: png_policy.py and its test only.
- png_policy now enforces: chunk-type letters and the reserved bit; unknown critical chunks refused separately from
  ancillary ones; PLTE once, before tRNS and IDAT, forbidden for colour types 0 and 4, a multiple of 3, at most 256
  entries and within 2^depth for type 3; tRNS once, before IDAT, not for types 4 and 6, with the exact size per
  type, palette-bounded for type 3 and samples below 2^depth; IDAT requires a palette for type 3 and must be
  consecutive; IEND empty, last, and IDAT bytes present.
- Tests: 5 positives and 16 negatives, including zeoreviewer's two witnesses (indexed without PLTE, non-consecutive
  IDAT). Head-bound gate log (401b50ef): HEAD 87c210fa before and after, clean, 22 tests OK, EXIT 0.
- My binding condition on PNG admission is satisfied by this head. Verdict 2026-11-04-assets-7-87c210fa-verdict-v1.json (ce3825f7db7a5d276d05e5bfab2cad8c065fa8b3710ac0dc3432c28d9f564e86) supersedes 9acd668e (74aa39a7).
