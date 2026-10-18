---
sow: build
project: profrod-site
rev: ac
n: 29
schema_rev: 17
created: "2026-08-09"
updated: "2026-08-09"
supersedes: ab
status: DESIGN
lifecycle: DESIGN-MEMO
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: "matormini-01"
last_head_sow_repo: "3d0827950a23bc74926b2d266a9a607ba121941c"
last_head_work_repo: "38d853981b421c171dd3394073e9b69dba48ce39"
issue_first: true
restaufwand: 4
done_when: "cd /Users/rodbot/code/profrodai/profrod-site && make images-check && make verify -> exit 0; no article card image points at a raster-wrapped SVG and enforced image constraints pass"
next_three_acts:
  - "recon which article SVG image references measured by SOW-24 still remain"
  - "repoint Master-owned content image fields to existing WebP assets and finish image aspect-ratio/weight checks"
  - "resolve vendor-manifest disposition before changing raster-wrapped src/assets-local character art"
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# BUILD SOW-29 - media and asset completion

## 0 - ALREADY SHIPPED

The public raster-wrapper conversion already exists: eighteen assets were converted to RGBA
WebP and the alpha gate was A/A-proved against a deliberately flattened artifact.

Do not rebuild the converter.

## 1 - REMAINING WORK

### Article consumption

Reconfirm the live set of article `image:` fields which still point to `.svg` despite
corresponding `.webp` assets existing. Repoint through the Master-owned `content/` lane.

### Image contract

Finish behavioral enforcement of the required card/social image aspect ratio and weight.

### Vendor-gated assets

The raster-wrapped SVGs under `src/assets-local/assets/` are protected by vendor lineage.
Do not convert them until their vendor-manifest disposition is explicitly settled.

### Favicon

Determine from the live main branch whether the current tiny favicon reads adequately.
Only create a simplified mark if the evidence says it is needed.

## 2 - VERIFICATION

Verify resulting artifacts, not converter summaries: dimensions, format, alpha where relevant,
weight and vendor lineage.

