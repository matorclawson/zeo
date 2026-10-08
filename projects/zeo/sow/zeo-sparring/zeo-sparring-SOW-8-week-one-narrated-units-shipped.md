---
sow: zeo-sparring
project: zeo
rev: 1
n: 8
schema_rev: 16
created: 2026-08-06
updated: 2026-08-06
supersedes: 7
status: SHIPPED
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: profrodai/org
sow_worktree: /Users/riverar/repos/profrodai/profrodai/org
work_repo: profrodai/zeo
work_worktree: /Users/riverar/repos/profrodai/profrodai/zeo
branch: main
last_host: rodrivera
last_head_sow_repo: ac24d91
last_head_work_repo: 1b485aa
ledger:
  - claim: week-one-narrated-units-shipped-six-pages
    state: SHIPPED
    commit: profrodai/zeo@1b485aa
    check: "sha256 manifest gate at SP-ZEO-53: shasum -c SHA256SUMS returned OK on all six files before copy. course/W01/ holds one page per atom (931 lines total), each carrying: site frontmatter (unit/title/week/duration/video: PENDING), a VIDEO-EMBED placeholder, spoken-register narration that doubles verbatim as the VO/teleprompter script, ON-SCREEN comments marking video visuals, DO-THIS pause-and-do blocks in both labs, ROT notes isolated in HTML comments. Narrations 1079-1424 words (8-10 min at teaching pace), leaving journal time inside each 25-min atom. Rasa zero; LIVE classroom beats excluded and case material narrated in so each page stands alone - the Rev 2 s1 three-surface requirement."
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# ZEO-SPARRING SOW-8 - Week 1 narrated units: the library surface ships

> **Created:** 2026-08-06 - **Status: SHIPPED** - lifecycle: DECISION-RECORD.
> Completes Week 1 across all three Rev 2 s1 surfaces: classroom briefs
> (SOW-7, zeo@4b3592c), web/library narrations + video slots (this filing).

## A. Design decisions this filing records
1. One file per atom (Rev 2 s1: the atom is the authoring granularity).
2. Narration = web text = VO script: one authoring act, three surfaces; the
   recorded portion stands without classroom context, LIVE beats live only in
   the briefs.
3. VIDEO-EMBED placeholder + video: PENDING frontmatter is the wiring contract
   for the site build; this seat did not guess the site stack.
4. Narrations authored EN. DECISION PENDING WITH OPERATOR: delivery language
   binds hardest at recording - if the course delivers in Spanish, the ES set
   is produced from sources BEFORE recording, never translated post-hoc.

## B. Open items (all operator-side)
1. Record six videos against the scripts as-is; drop URLs into video:
   frontmatter (or hand the build seat the embed task).
2. Delivery language ratification (A4 above) - blocks recording only.
3. CDMX class hours; cut name; RULING-028 s6 archive statement - unchanged.

## C. Resume pointer
zeo@1b485aa pushed (shelf: M16/C8/H8 + Rev 2 + W01 briefs + course/W01 six
pages). Chain SOW-1..8. Next id: SP-ZEO-54. Channel audit: all decisions,
findings and ruling-requests this session are filed in the SOW chain: yes.

- Sparring (zeo lane) - 2026-08-06
