---
sow: articulated-production
n: 120
schema_rev: 17
project: ducktyper
status: HANDOVER
lifecycle: HANDOVER
created: '2026-09-11'
updated: '2026-09-11'
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/ducktyper
requested_by: operator requests all work committed documented and protected from loss
---

# SOW-120: Preserve cast sources reviews and recovery map

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** HANDOVER

## Request and code durability

The operator requested that the completed animation work be committed and documented so it cannot be lost. The private worktree and both related product worktrees were clean at audit start. Live `git ls-remote` matched each local head:

- Private authoring, experiments, proof tools and SOWs through 119: `caf90293cdb4cdea8fae5c6c3c9a70f6e31becbb`, branch `principal/dtp4-authored-kits-20260909`, PR675 OPEN.
- Native SVG renderer, continuous three-layer material and canonical views/actions/equipment: `fb4b2b0016d899b5d609c1a5ed6c6414d063d997`, branch `principal/profrod-native-svg-20260910`, product PR153 OPEN.
- Earlier limb implementation: `fbc2086f55cc7efe76b067ad34861c4a75099f07`, branch `principal/dtp4-limb-motion-20260909`, also matched origin.

These are remote durable branches, not a claim of trunk merge. This SOW and recovery instruments append to the existing private branch under RULING-007. No product changes were needed.

## Media finding and correction

Read live release metadata for 27 art releases containing 121 assets. All 31 ZIP source/review packages matched GitHub SHA256 and passed local ZIP CRC checks. Then hash-compared all 146 distinct targets from the current consumer hub against those archives and their contents. Of those, 123 were covered; 23 exact targets were not found in the published ZIPs. Most were amended historical HTML, early render receipts, initial clips/slides or the initial open-pose study. This is an exact-byte finding, not an assertion that no older equivalent was ever uploaded.

Preserved those 23 files plus the hub, a recovery guide and a complete manifest in `cast-recovery-supplement-v1.zip`. The 26-member archive is 58297750 bytes, SHA256 `36d9f15fa1a1f1df170edf8add9e081107c7ab52fe3920069f8a5d0c11c848e0`. It is attached to https://github.com/rodriveracom/ducktyper/releases/tag/quackster-expression-2026-09-11-v1 . All supplemental members passed hash/CRC round-trip. The manifest identifies a release asset and member for every hub destination, preserving paths relative to SA_Media/rigging.

## Recovery entry point

Read `tools/stream-instruments/cast-recovery-v1/RECOVERY-v1.txt` and `recovery-manifest-v1.json`. Both are committed alongside `supplement-receipt-v1.json`, the exact hub snapshot and the audit/package instruments. Media copy: `/Users/rodbot/Documents/SA_Media/rigging/cast-recovery-20260911-v1`.

Current versions: approved Quackster drawing is loose-sleeves release v1; her latest expressive motion is expression release v1. Mator remains the approved wrist-join version and is also retained in the expression archive. ProfRod's approved three-layer material and world/prop examples are in native-cardboard-layers release v1. SOW119 remains the animation construction and verification handover. New Quackster motion still awaits operator visual feedback; the preservation request is not inferred as new perceptual approval.

Download and SHA-verify the chosen package, extract into its own directory, and open its review. The manifest also supports restoring exact historical hub destinations. Some historical HTML needs neighboring files from its original full review package; we do not claim a standalone transitive rebuild of every old page. Renderer caches, every exploratory frame and credentials are outside this delivery/source backup. No environment files were read or published. Existing rejected studies remain clearly distinguished from approved character artwork.
