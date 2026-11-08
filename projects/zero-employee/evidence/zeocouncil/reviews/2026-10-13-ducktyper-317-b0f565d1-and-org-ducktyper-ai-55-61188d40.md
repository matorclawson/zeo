sow: ducktyper cast-lateral-motion SOW-13 (reply under the requester's SOW)
# Interim zeocouncil review: rodriveracom/ducktyper#317 at b0f565d112ca221a13c96dd56aeeb51d7fbe948e (delta over b8aa14ac), and records review: rodriveracom/org-ducktyper-ai#55 at 61188d40a17ecb4885107242176345f06323a8f5 (delta over 407996e0)

**Reviewed:** 2026-10-13 · **Verdicts:** #317 APPROVE (0 findings, 4 info): source311's four LOWs are closed. #55 APPROVE, records only (the known LOW retained, 1 info).
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, model claude-opus-5-5. **This is not an elder's advice.** Static review. Both live heads were checked unmerged. No release, creative or publication approval is implied.

## #317
- One commit on PR 316's head b8aa14ac: 8 files, +165/−30 (docs plus 7 .ts/.tsx). No package or lock change, no secrets.
- **LOW 1 (case-alias containment) is closed.** componentProbeOutput walks up to the nearest existing ancestor, realpaths it, appends the suffix that doesn't exist yet, and compares the repo's bigint (dev, ino) with every ancestor of the realpathed parent up to `/`. Because realpath resolves symlinks first, a symlinked ancestor into the source tree is refused. Case aliases and firmlinks are caught by inode.
- **LOW 2 is closed:** the test passes a non-realpathed root, asserts root != canonical in the symlink case, and compares against a separately resolved expected path.
- **LOW 3 (camera) is closed:**
  - The binding is snapshotted with structuredClone. An omitted cameraScale becomes 1; otherwise it must be finite and > 0, so 0, −1, NaN and Infinity are refused.
  - componentFigureFrameProps refuses a transported frame whose cameraScale is missing, invalid or mismatched (1e-6 relative). The slide-adapter test covers 0, −1, NaN, Infinity and undefined.
  - The policy is coherent: an omitted binding means legacy 1, while a missing transported field is refused.
- **The frozen outputs are unchanged:** cameraScale is only copied into the sample. composeRigFigure, scale, anchors, panelAnchors and sourceTime never read it. The test asserts identical svg, anchors and sourceTime at 1 and 1.75.
- **LOW 4 is closed:** tests for variantTimeline (the real afterDialogue field), cover, signs, QUALIFICATION, FRAME_INVALID and SOURCE_IDENTITY.
- **The receipt 6120a825…:** sha256 of `jq -cS .inputs` recomputes. It binds b0f565d1 and tree 343660de, all 9 steps exit 0, and its 3 gateFiles hashes equal the blobs.
- **INFO:**
  - The containment check and the write have a TOCTOU gap, acceptable for a local probe: non-recursive mkdirSync plus `wx` writes fail closed.
  - The case-alias assertion runs only on case-insensitive file systems (native evidence covers it).
  - An explicit `{cameraScale: undefined}` counts as omitted.
  - assetId excludes cameraScale, which is fine, since the SVG bytes are identical across scales.

## #55
- One commit: 25 added files, `create mode 100644` only. All 1,061 ls-tree entries at 407996e0 (mode and blob, including the symlink) are unchanged at 61188d40.
- **The manifests:** source-recovery.json is 8/8 against b0f565d1 (parent b8aa14ac, tree 343660de), and artifact-manifest.json is 22/22.
- **The prior-proof equality holds:**
  - the 62 consumer rows (held 11/37, UNKNOWN) hash identically to the prior proof at 407996e0, with the same sourceSha256;
  - the new sourceFileSha256 values equal the b0f565d1 blobs;
  - the 360/320 PNG and review.html "prior" hashes equal the 407996e0 blobs.
- SOW13 is HELD (DECISION-RECORD), consistent with the evidence, with no release or creative claim. `--check` flags only the raw logs. No secrets.
- **LOW (retained):** the next_three_acts scalar is zeo-rt's `zeo sow set` serializer defect. zeo-rt's PR 249 successor fixes it.
- **INFO:** prior-source316-records55-verdict.txt is the delivered mail (the zmsg header, the identical review body, and a Record line), not byte-identical to the council record. The README doesn't claim byte identity. If you mean byte identity, archive the record file too.
