**Created:** 2026-10-18 · **Last-updated:** 2026-10-18 · **Status:** FINDING (read-only snapshot)

# Org PR review queue v1, 2026-10-18

Snapshot at 2026-10-18T13:50:16Z, read-only, taken as matorclawson with `gh`. Nothing was commented, approved, merged, pushed or mailed.
Table (one row per PR, 29 columns): `review-queue-v1-2026-10-18.tsv` in this directory.

The queue moved while I read it. Between 13:29 and 13:41Z these merged: org-rasahq#86, org-zeroemployeeorg#887, #888 and #889, and dt-library#2 (merge a59451b4, 13:40:33Z). These opened: org-zeroemployeeorg#893 and #894, dt-ffmpeg#5 and dt-video#3. New council files kept landing too. Read every row as of 13:50Z.

## Counts by state (46 open PRs)

| State | Count |
|---|---|
| APPROVED_AWAITING_INTEGRATION | 11 |
| UNDER_REVIEW | 10 |
| AWAITING_AUTHOR | 9 |
| DRAFT_PARKED | 11 |
| AWAITING_ASSIGNMENT | 6 |

How each state was set:
- Each state comes from the council files whose names match the PR, the verdict/v1 JSON files (matched on repo, PR and head), and the head's council/approve status.
- I set 21 rows' states or notes by hand from evidence, and added 6 note-only remarks. Each one says so in the notes column. They cover:
  - the nine Rasa Heroes PRs: maintainer comments are posted at known heads (`/Volumes/ZeoWork/rasa/reviews/heroes-wave-01-20261015/posted-comments.json`), and authors replied or pushed later;
  - profrod-site#310: the scoped approval waits on a P2;
  - org-zeroemployeeorg#879, #877 and #882;
  - zeocouncil#34, zeomessenger#44, #45 and #46, zeoconnect#158, org-rasahq#82 and org-profrodai#190.
- A hand-set state only applies while the PR head still matches the head I read the evidence at.

Approval signal behind each APPROVED_AWAITING_INTEGRATION:
- **verdict/v1 and council/approve success:** profrodai-resources#60, zeomerger#5, zeointegrations#2, org-zeroemployeeorg#893.
  - profrodai-resources#60 also has all four `verify` check-runs failing on its head.
- **verdict/v1, but no council/approve status:** zeoconnect#161, org-zeroemployeeorg#894, dt-broadcastingstudio-assets#20.
  - dt-broadcastingstudio-assets#20 is now a draft.
- **Markdown approval only (no verdict/v1, no status):** profrod-site#301 (10-15) and #305 (10-16), rasa-community-resources#110 (needs the operator's hand merge), org-zeroemployeeorg#882.
  - org-zeroemployeeorg#882 has a records verdict, and the PR is now a draft.

## The 10 oldest waits (age since the PR opened)

| PR | Age | State |
|---|---|---|
| RasaHQ/rasa-community-resources#36 | 32 d | UNDER_REVIEW: author said fixed 10-14; re-check owed |
| RasaHQ/rasa-community-resources#37 | 32 d | UNDER_REVIEW: pushed 2d17c6fe after the maintainer comment |
| RasaHQ/rasa-community-resources#38 | 31 d | UNDER_REVIEW: pushed 3c0a422f after the comment |
| RasaHQ/rasa-community-resources#40 | 30 d | UNDER_REVIEW: pushed 10-16 after the follow-ups |
| RasaHQ/rasa-community-resources#42 | 28 d | AWAITING_AUTHOR |
| RasaHQ/rasa-community-resources#43 | 28 d | AWAITING_AUTHOR |
| RasaHQ/rasa-community-resources#44 | 27 d | AWAITING_AUTHOR |
| RasaHQ/rasa-community-resources#45 | 27 d | UNDER_REVIEW: pushed b1e65b9d on 10-18 |
| RasaHQ/rasa-community-resources#49 | 20 d | AWAITING_AUTHOR |
| profrodai/profrodai-resources#60 | 2 d | APPROVED_AWAITING_INTEGRATION, but CI verify is failing |

Outside RasaHQ, the oldest are the 2-day drafts: profrod-site#307, org-profrodai#189, pomar#136, zeomessenger#44 and #45, and org-rasahq#82. profrod-site#301 and #305 are 2 days old, with approvals that never got a verdict/v1.

## PRs that unblock the Gmail download path

There are no open PRs in zeofetch or zeocore. dt-library#2 (refuse hidden markup and ambiguous MIME bodies) merged at 13:40Z during this read.

| PR | State | What is pending |
|---|---|---|
| rodriveracom/zeoconnect#161 (google-client owner on the client file) | APPROVED_AWAITING_INTEGRATION | verdict/v1 approve at 0cb7cf76; no council/approve status on the head |
| rodriveracom/zeoconnect#162 (public /about and /privacy pages for Google's consent screen) | DRAFT_PARKED | council CHANGES at bf593a7e; head moved to 9e6294aa; new head not reviewed |
| rodriveracom/zeoconnect#158 (owners ask in WEB to move a connection) | DRAFT_PARKED | council CHANGES at a3bae873; head moved to 580ba41a; new head not reviewed |
| rodriveracom/org-zeroemployeeorg#879 (zeofetch SOW-01 records, Gmail P0 critical path) | AWAITING_AUTHOR | council and zeoreviewer CHANGES at fde41182, main sync only: the author merges current main without changing SOW content, then a recheck |
| rodriveracom/org-ducktyper-ai#64 (dt-library recovery records) | UNDER_REVIEW | zeoreviewer routed it to tier 2 for a dependency/runtime decision; needs a council combined review or an explicit split |

There are no open records PRs from the zeoconnect or zeoconnect-ops seats.

## PRs missing a `sow:` line

Nine PRs, all external community submissions in RasaHQ/rasa-community-resources: #36, #37, #38, #40, #42, #43, #44, #45 and #49. Every org-seat PR has one.

## PRs where the head moved after an approval

None at 13:50Z.
- zeointegrations#2 showed this on the first read: the approval was at 7f52f11b and the head was c1634f2d. It was then re-approved at c1634f2d with verdict/v1 and council/approve.

Heads that moved after CHANGES or a maintainer comment, with no review of the new head:
- zeoconnect#158 and #162;
- rasa-community-resources#37, #38, #40 and #45.

## PRs needing the operator's hand merge

PRs that touch `.github/workflows/`:
- RasaHQ/rasa-community-resources#110: approved, operator hand merge;
- zeroemployeeorg/zeointegrations#2: approved, and zeomerger's token cannot merge workflows;
- zeroemployeeorg/dt-ffmpeg#5 (ducktyper-SOW-03): awaiting assignment, opened 13:36Z;
- zeroemployeeorg/dt-video#3 (ducktyper-SOW-04): awaiting assignment, opened 13:43Z.

RasaHQ PRs always need his hand merge. Besides #110, that means the nine community PRs above (none are approved).

## Decisions and loose ends for the Architect

- **org-zeroemployeeorg#890** (zeoreviewer's own records): the content is adequate, but the lane refuses the route because the zeoreviewer seat prefix is not listed. The council file says it is the Architect's choice: zeo-ledger republishes it under a zeo-ledger/ branch, or a zeocouncil config change lists zeoreviewer.
- **zeocouncil#34** waits on the Architect as the second voice. It is stale, 6 behind, and the council recommends a rebase after its own update PR (zeocouncil design 2026-10-18, D7).
- **profrod-site#310:** the SOURCE APPROVE is scoped, and verdict/v1 follows only once the P2 is fixed or labelled.
- **Awaiting assignment:**
  - org-zeroemployeeorg#880 (zbs records) and #883 (zeonewsroom records);
  - dt-broadcastingstudio-assets#15 (now ready, no longer a draft);
  - zeocreator#37;
  - dt-ffmpeg#5 and dt-video#3.

## Repos outside the scoped list with open PRs (found by `gh search prs`)

None of these is an org seat lane today.
- rodriveracom/juice-shop#1: Patchwork autofix, 2024.
- rodriveracom/rodrigo_rivera_com#12, #16, #17, #18: dependabot, 2022 and 2023.
- rodriveracom/Tracktis#2, #3: dependabot, 2020 and 2021.
- zeroemployeeorg/ai-agency-os#1: profrod-sparring recon, 2026-08-31.
- zeroemployeeorg/heist#3, zeroemployeeorg/zeotool#3, zeroemployeeorg/homework-pub-booking#23 and #24: matorclawson principal/ branches, 2026-09-25.
- zeroemployeeorg/homework-pub-booking#15, #18, #20: qm2k, May 2026.
- zeroemployeeorg/sovereign-agent-lab#5: RadionBik, April 2026.

The RasaHQ owner search returned its 200-result limit, mostly RasaHQ/rasa, rasa-demo and the like. That is the company product org, outside the community lanes, and I did not queue it.

## UNKNOWN

- **Reviewer assignment by mail:** I did not read mailboxes, because reading could change their state. The six AWAITING_ASSIGNMENT rows can be assigned by mail I did not see.
- **zeoreviewer evidence:** limited to `reviews-workspace` and `records-workspace/projects/zero-employee/evidence/zeoreviewer`. The full 1.7 GB records clone was too slow to scan, and its other hits were PR listings, not reviews.
- **Markdown verdicts:** taken from the first `VERDICT:` or `RESULT:` line, or from the filename suffix when there is no such line. A finer meaning, like "scoped" or "pending install", is carried in the TSV text, not in the state.
