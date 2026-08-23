---
sow: quackster-variant-ingress
n: 2
schema_rev: 17
project: ducktyper
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
created: '2026-08-23'
updated: '2026-08-23'
genre: sow
supersedes: 1
requested_by: quackster-variant-ingress#1
done_when: 'npx tsx packages/cast-art-pipeline/src/scripts/verifyQuacksterVariantIngress.ts
  --source-dir /Users/rodbot/Documents/SA_Media/quackster_variants --output-dir
  packages/assets/src/assets/quackster/imported --manifest packages/assets/src/assets/quackster/imported/manifest.json
  → PASS: 37 transparent Quackster imports validate one-to-one against their sources'
restaufwand: 0
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-quackster-variant-ingress
work_repo: zeroemployeeorg/ducktyper
work_worktree: /private/tmp/ducktyper-quackster-variant-ingress
branch: stream/quackster-variant-ingress-20260823
last_head_sow_repo: e6fdf3a
last_head_work_repo: 946f0873341d3d03afe26178de24f8d39f322ca8
issue_first: true
ledger:
  - claim: deterministic-transparent-quackster-catalog
    state: SHIPPED
    commit: ducktyper@946f0873341d3d03afe26178de24f8d39f322ca8
    gate: 'package lint/typecheck/test plus source replay verifier'
    check: 'npm run lint:ci -w @sa/cast-art-pipeline && npm run typecheck -w @sa/cast-art-pipeline
      && npm test -w @sa/cast-art-pipeline && npx tsx packages/cast-art-pipeline/src/scripts/verifyQuacksterVariantIngress.ts
      --source-dir /Users/rodbot/Documents/SA_Media/quackster_variants --output-dir
      packages/assets/src/assets/quackster/imported --manifest packages/assets/src/assets/quackster/imported/manifest.json
      → lint/typecheck; 46 tests; 37-source provenance and pixel validation PASS'
---

# SOW-02: Transparent Quackster catalog shipped

## Shipped design

packages/cast-art-pipeline now owns a deterministic ingress command. It decodes each
source PNG as raw RGBA, flood-fills only pixels that are both purple/magenta and
4-connected to a canvas edge, and changes only those pixels' alpha channel to zero.
Every non-removed RGBA byte is copied unchanged. This is explicitly not an
image-generation or recolouring process.

The catalog contains 37 2048×2048 transparent PNGs in
packages/assets/src/assets/quackster/imported/, plus manifest.json with each opaque
source filename, SHA-256, output name, dimensions, and removed-pixel count.
Two source names have identical bytes, so output names combine the source-content hash
with a deterministic source-filename hash suffix; that preserves the required one-to-one
provenance mapping rather than silently collapsing them.

Temporary masks, corner-profile log, source and transparent review sheets, and ingress
log were emitted only under
/Users/rodbot/Documents/SA_Media/tmp/quackster-variant-ingress/.

## Verification

- removeConnectedMagentaBackground.test.ts proves that an enclosed purple foreground
  detail and non-purple foreground bytes survive while only the edge-connected matte is
  made transparent.
- The ingress verifier reads all source and catalog files and proves exactly 37
  source/manifest/output entries, dimensions and alpha, content hash provenance,
  collision-free names, and byte-for-byte equality to the independently replayed
  connected-background mask. It passed for the supplied source directory.
- npm run lint:ci -w @sa/cast-art-pipeline, typecheck, and the 46-test suite passed.

## Explicitly unchanged

QuacksterTypes.ts and QuacksterRegistry.ts are unchanged. The 37 source filenames
are opaque and cannot safely map to the 14 existing semantic slots. This filing adopts
RULING-360's session-branch cadence: the DuckTyper landing is committed and pushed on
the dedicated stream branch, never on main.

## Operator checkpoint

Please inspect
/Users/rodbot/Documents/SA_Media/tmp/quackster-variant-ingress/review/quackster-import-contact-sheet.png
for matte edge acceptance and provide/approve semantic roles before any registry mapping
is proposed. The catalog itself is shipped and does not need semantic assignment.
