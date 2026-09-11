---
sow: articulated-production
n: 89
schema_rev: 17
project: ducktyper
status: DESIGN
lifecycle: DESIGN-MEMO
created: '2026-09-10'
updated: '2026-09-10'
genre: sow
done_when: Genuine SVG ProfRod parts preserve the approved rig and render through
  HUD and comic production surfaces
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/ducktyper
requested_by: operator move approved ProfRod into native SVG production 2026-09-10
---

# SOW-89: Move approved ProfRod into native SVG production


**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** DESIGN

## Authorized scope and location

Operator explicitly requests moving the SOW88-approved ProfRod into native SVG production. Approved source is player25 at bc6b6ff7 and the SOW87 ZIP SHA256835bccaa3f5da9c55eb0b245914aed7ca57ff5fc502294dab08114eb82c08c69. Preserve it as the comparison reference. Org reporting remains in principal/dtp4-authored-kits-20260909. Product code gets a new provisioned worktree /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/principal-profrod-native-svg-20260910, branch principal/profrod-native-svg-20260910, fresh origin/main77c33d406d41c08457dfac52d5f1313bcc1b0781. Existing dependency checkout and all reviewed branches remain intact. dt worktree-provision completed with the main .env symlink, existing-lockfile install and media/font links.

## Grounded integration design

The existing vectorizeWithCache and Recraft adapter produce genuine SVG. The explicit native-conversion request authorizes this ProfRod-only batch of26 paint/backing sources; it does not authorize unrelated cast batches. Run the representative head, torso and backing before remaining sources, use the existing cache, bound calls to requested names and retain receipts. The head pilot yields31 paths with no raster; its flattened shading is a visible format-change consideration, not automatic visual approval.

@sa/rigging currently represents rigid-polygon, rigid-raster and lbs-mesh art; render.ts emits raster images or polygons. It cannot carry the approved SVG paths, clipped sleeves, neckline or garment masks faithfully. The shared ArticulatedSceneComposition already feeds both HUD and comic-slides via dt rigging-surface. Add a first-class native vector scene format to that shared path: deduplicated validated native assets plus deterministic resolved frame command trees. The approved skeletal authoring/resolver remains the source of those commands; paints remain independent vector assets. No raster frame sequence, SVG image wrapper or private runtime import is permitted in the product renderer.

The transport admits only explicit safe SVG node/attribute types and local references, verifies pinned asset digests, bounds resources and frame counts, snapshots caller input and fails on malformed geometry or absent references. It is a compiled vector display list, not a new inference/animation model. Preserve original skeleton matrices, visual order and motion sampling. The new format joins the existing articulated surface dispatcher; legacy production admission stays intact. This is a deliberate first-class native-vector format, not an untyped optional SVG string added to raster assets.

## Verification and completion

Use source/path/difference inspection, alpha silhouette agreement and existing compareVectorFidelity on every part; compare both approved pose families and full motion, especially shoulder, neck and4.21-second waist. Raster appearance is not exactly reproducible after color/texture simplification, so report measured differences and retain operator visual acceptance as a separate verdict. Do not loosen a failed boundary gate to bless gaps or identity changes. Native SVG structural rejection and negative controls are mandatory.

Render an actual HUD video and comic slide through dt rigging-surface using the same native scene input; verify decoded frames against the shared sampler, all links and original hashes. Gate the changed product packages, then full make verify in both repos. Deliver portable native sources, current/approved comparisons and downloadable movies. Keep native generated files staged until the concrete final conversion is reviewable; no main merge, forced push or unrelated canonical replacement is authorized by this work. RULING-007 governs own-branch durability; RULING-049 keeps proof scripts in private org.
