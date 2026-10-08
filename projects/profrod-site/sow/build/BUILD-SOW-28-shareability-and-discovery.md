---
sow: build
project: profrod-site
rev: ab
n: 28
schema_rev: 17
created: "2026-08-09"
updated: "2026-08-09"
supersedes: aa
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
done_when: "cd /Users/rodbot/code/profrodai/profrod-site && node scripts/prerender.mjs && make verify -> exit 0; generated route heads, sitemap and llms.txt are per-route/current"
next_three_acts:
  - "fix scripts/prerender.mjs so og:image sibling tags match each route asset, then prove emitted bytes on representative article and static routes"
  - "wire prerender into the build path and complete the social metadata/navigation pass required by the RULING-033 queue"
  - "generate sitemap and llms.txt from source content, then run make verify and zeo on this SOW"
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# BUILD SOW-28 - shareability and discovery completion

## 0 - WHY THIS CATEGORY EXISTS

The migration handover parked the pre-render intentionally unwired. Its known defect is precise:
`buildHead` replaces `og:image` but leaves the sibling `og:image:type`, `:width`, `:height`,
and `:alt` describing the 1200x630 default.

The same handover leaves the remaining discovery queue: social tags, navigation as one pass,
generated sitemap, and generated `llms.txt`.

## 1 - IN SCOPE

1. Repair per-route Open Graph image metadata, including sibling tags.
2. Wire `scripts/prerender.mjs` into the actual build path only after representative output
   bytes pass.
3. Complete the social-tag set and navigation pass.
4. Generate sitemap and `llms.txt` from source content.
5. Put behavioral checks inside `make verify`.

## 2 - EXPLICITLY NOT OPEN

- `/school` structure or CTA routing: already shipped and operator-passed.
- Sovereign Agents copy sweep: already shipped.
- Surface taxonomy: historical experiment, explicitly disposable.
- Media conversion itself: separate category.

## 3 - VERIFICATION

Inspect emitted HTML for at least one static route and one article route and assert the
coherent metadata tuple: title, description, canonical, og:url, og:image and its sibling
metadata, plus Twitter image.

A URL probe must assert HTTP status before its body counts as evidence.

