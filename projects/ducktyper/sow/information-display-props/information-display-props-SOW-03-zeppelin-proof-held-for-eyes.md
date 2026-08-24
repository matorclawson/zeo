---
sow: information-display-props
project: ducktyper
n: 3
rev: c
schema_rev: 17
incarnation: d5719930
created: 2026-08-24
updated: 2026-08-24
supersedes: 2
requested_by: "operator directive 2026-08-24"
status: HELD
lifecycle: HANDOVER
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-information-display-props-20260824
work_repo: same-as-sow_repo
work_worktree: /private/tmp/org-information-display-props-20260824
branch: stream/information-display-props-20260824
last_host: matormini-01
last_head_sow_repo: self
last_head_work_repo: self
issue_first: true
standdown_cause: GATE-CLOSED
standdown_ground: "two-call ingress ceiling reached and RULING-375 holds registry/dataRegion/Episode 004 integration until operator eyes accept the candidate"
done_when: "operator accepts or rejects the six-view review and alpha evidence; only acceptance can authorize a successor for frozen surface/dataRegion design, never automatic promotion"
restaufwand: 3
next_three_acts:
  - "operator reviews the six-view source/WebP/cleaned/raw/final/difference sheet and checker alpha proof"
  - "if accepted, file a separate frozen-screen-region and data-surface integration SOW citing RULING-375"
  - "if rejected, file the named visual defect with zero retry or promotion"
ledger:
  - claim: "zeppelin-source-provenance-and-measured-webp-retained"
    state: SHIPPED
    commit: self
    check: "preflight.json records original wrapper SHA-256 44f79b52c68b70d91c26edd7682b5a3daf0be8836809711215397b270f247888, extracted PNG SHA-256 2cb2b30a8cc9dda2fd06f594ef8196cb3faa85eb0129f743dbbc97e44afdc0a9 at 2816x1536, and measured 246266-byte WebP SHA-256 54110240512646e9384400994431ed73e3e72f98b0d2e7e40c819d5537f86781"
    gate: "provenance record"
  - claim: "bounded-recraft-background-and-vector-calls-completed"
    state: SHIPPED
    commit: self
    check: "provider-calls.json records exactly calls=2/2: removeBackground image 946b2f4c-5a37-4a8c-9ad6-2eb32c01e708 credits=10 and vectorize image aadf0363-e476-4884-9a27-96dbc2c216aa credits=10; total=20 credits/$0.02"
    gate: "fixed provider-call ceiling"
  - claim: "zeppelin-genuine-svg-and-alpha-gates-pass"
    state: SHIPPED
    commit: self
    check: "proof.json records final.svg SHA-256 360d95d48441bfec72fa42e7c38c00c214c9653f19fb24afc64908b1a064481c, 87 path elements, and false for image_tag/data_uri/foreign_object/script_tag/remote_reference; raster probe reports transparent pixels and final alpha bbox x=223,y=74,w=2369,h=1352"
    gate: "no-raster and alpha proof"
---

# SOW — Information display props · zeppelin proof held for operator eyes

## 1. Result

The screened zeppelin wrapper remains untouched at
`SA_Media/information_displayers_props/zeppelin-1x1.svg`. Its largest embedded
PNG was extracted into a timestamped review item; a measured 246,266-byte WebP
was retained as transport evidence. Recraft's background-removal endpoint
accepts the original PNG directly and it was already below its 5 MB cap, so the
actual clean call correctly used the lossless extracted PNG rather than adding a
lossy WebP decode/re-encode hop.

Exactly two provider calls completed, at the declared ceiling: 10 credits for
background removal and 10 credits for vectorization, **20 credits / $0.02
total**. There was no retry, target-artifact mask, source overwrite, registry
mapping, or Episode 004 change.

The final 45,736-byte SVG has 87 `<path>` elements and no `<image>`, data URI,
`<foreignObject>`, script, or remote reference. It retains transparent exterior
pixels; the rendered final alpha bbox is no longer a full opaque wrapper canvas.
The 512px alpha-inclusive cleaned-vs-final MAE is 1.5610. This number is evidence,
not an after-the-fact promotion threshold; the visual review is decisive.

## 2. Exact operator review packet

* Six-view proof: source extracted PNG → measured WebP → cleaned PNG → raw SVG →
  final SVG → amplified cleaned/final difference:
  `/Users/rodbot/Documents/SA_Media/tmp/information-display-props-20260824/zeppelin-1x1/zeppelin-ingress-six-view-review.png`
* Alpha on checkerboard:
  `/Users/rodbot/Documents/SA_Media/tmp/information-display-props-20260824/zeppelin-1x1/final-on-checker.png`
* Structural/provenance/economics proof:
  `/Users/rodbot/Documents/SA_Media/tmp/information-display-props-20260824/zeppelin-1x1/proof.json`
* Provider call ledger:
  `/Users/rodbot/Documents/SA_Media/tmp/information-display-props-20260824/zeppelin-1x1/provider-calls.json`
* Review-only genuine SVG candidate:
  `/Users/rodbot/Documents/SA_Media/tmp/information-display-props-20260824/zeppelin-1x1/final.svg`

Please answer separately: (1) does the candidate preserve the source zeppelin's
identity/line quality and readable screen, and (2) does it read cleanly on
transparent backgrounds? Acceptance is an art verdict only; it does **not**
promote the asset or authorize Episode 004 use.

## 3. RULING-375 boundary retained

RULING-375 still holds the next facts: a separate real `dataRegion` debug render
frozen against this exact SVG SHA, a production data compositor, world-prop
occupancy/motion proof, registry promotion, and a production Episode 004 render.
The current final SVG has no opaque live registry name and is not resolved by
DuckTyper. This is deliberate: genuine SVG existence is not integration.

## 4. Discipline ledger

* The user-requested `information_display_props` directory name did not exist;
  all evidence names the actual `information_displayers_props` source path rather
  than silently creating or moving a sibling directory.
* The source wrapper contained two embedded raster images. The selected source was
  the largest PNG by decoded byte count, explicitly measured and hashed.
* Provider records were written after each call, before downstream structural or
  perceptual gates. A later gate could not erase the spend record.
* The raw vector was already structurally valid. `final.svg` is byte-identical to
  it because there was no measured approved artifact to remove; inventing a mask
  would risk art damage.

All decisions, ruling-requests, and findings from this session are filed in the
SOW chain: yes.
