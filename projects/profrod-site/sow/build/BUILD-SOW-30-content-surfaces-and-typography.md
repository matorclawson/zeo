---
sow: build
project: profrod-site
rev: ad
n: 30
schema_rev: 17
created: "2026-08-09"
updated: "2026-08-09"
supersedes: ac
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
restaufwand: 5
done_when: "cd /Users/rodbot/code/profrodai/profrod-site && make verify -> exit 0; remaining typography, Thoughts, workshops and block-surface work is shipped or explicitly ruled out"
next_three_acts:
  - "recon which Routed Gothic, Thoughts carousel, optional-title and workshops items remain on main"
  - "separate schema changes from visual changes and land each behind make verify plus render verdict where perceptual"
  - "coordinate Master-owned block-test, magnet-copy and school-copy work without crossing the content lane"
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# BUILD SOW-30 - content surfaces and typography completion

## 0 - BACKLOG SOURCE

The parked build queue names Routed Gothic, the Thoughts carousel, optional Thought titles,
and the workshops collection. Separate closeout records leave the block-test page, magnet
article copy and final `/school` copy with the Master.

## 1 - WORK

Reconfirm each item against live main before executing it.

For Thoughts, reconcile any optional-title change across collection schema, validation,
types, rendering and authoring guidance.

Do not introduce ruled-but-unimplemented fields merely because an old authoring document
mentions them. Live schema plus `make check-content` is authoritative.

Typography, carousel composition and block surfaces require a human render verdict in
addition to compilation.

## 2 - EXPLICITLY NOT A SCHOOL REBUILD

The `/school` commercial surface already exists and passed the operator verdict.
Only remaining copy refinement belongs here, if live state shows it remains.

