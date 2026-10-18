**Created:** 2026-10-18 · **Status:** FINDING (snapshot 2026-10-18T14:20:12Z)

# Org PR review queue v2, 2026-10-18

Supersedes review-queue-v1-2026-10-18 (its states summed to 47 while it said 46). Read-only, taken as matorclawson with `gh`. Nothing was commented, approved, merged, pushed or mailed.
Table (one row per open PR, 41 columns): `review-queue-v2-2026-10-18.tsv` in this directory.

**How the snapshot was taken.** One pass, 14:20:12Z to 14:21:31Z:
- one GraphQL read per repository covering every open PR, its head, draft flag, checks, reviews, comments and timeline. That is 93 repositories: the pr-overview-v1 repo list plus the matorclawson forks;
- `gh pr view --json files` for every PR;
- for the 10 PRs over 100 files, the full list from the paginated REST files endpoint (14:22:58Z to 14:23:41Z). Every head matched the 14:20Z head, so nothing moved during the read.

Evidence files (council reviews, the zeoreviewer workspace, Architect signatures, Rasa comment logs) count only if their mtime is no later than 14:21:31Z. Three files landed after that. Each row notes them, but they do not set its state:
- zeocore#142 CONTENT APPROVE, 14:22:17Z;
- the Architect's envelope for org-zeroemployeeorg#901, 14:22:59Z;
- the dt-library checkpoint ADEQUATE for #64, 14:25:04Z.

**v1 to v2 reconciliation.** v1 had 47 rows:
- org-zeroemployeeorg#893 had already merged at 13:49:35Z, 41 s before v1's snapshot;
- #894 merged at 13:51:47Z;
- #890 closed at 14:03:40Z.

That leaves 44. Six PRs opened since: RasaHQ/rasa-community-resources#111, dt-animationstudio-assets#6, org-rasahq#87, org-zeroemployeeorg#901 and #902, and zeocore#142. 44 + 6 = 50.

## Counts by state

Scope: 53 PRs are open across the 93 repositories. 50 are in seat lanes. 3 are outside the lanes (see the last section).

| State | Lane PRs | All open PRs |
|---|---|---|
| AWAITING_ASSIGNMENT | 5 | 7 |
| UNDER_REVIEW | 9 | 9 |
| AWAITING_AUTHOR | 7 | 7 |
| APPROVED_AWAITING_INTEGRATION | 13 | 13 |
| DRAFT_PARKED | 16 | 17 |
| **Sum** | **5+9+7+13+16 = 50** ✓ | **7+9+7+13+17 = 53** ✓ |

Every PR gets exactly one state. The first rule that matches wins (the `state_rule` column):
- **R1:** an approval on the current head (an approve verdict/v1, a council/approve success, or a council APPROVE or CONTENT APPROVE file naming the head) → APPROVED_AWAITING_INTEGRATION, even if the PR is a draft. A draft then shows as its blocker.
- **R2:** a draft → DRAFT_PARKED.
- **R3:** CHANGES at the current head with no push since → AWAITING_AUTHOR.
- **R4:** a reviewer is engaged → UNDER_REVIEW.
- **R5:** otherwise → AWAITING_ASSIGNMENT.

v1 let some drafts count as AWAITING_AUTHOR, which is why its states overlapped. Here, zeomessenger#44 and #45 and org-zeroemployeeorg#882 are DRAFT_PARKED.

I set 15 states by hand from evidence, and confirmed 3 more the same way. Each has `HAND-SET` in `state_rule` and its evidence in `notes`:
- the nine Rasa Heroes PRs, from the live PR comments and commits;
- dt-animationstudio-assets#6: its approval sits in a combined council file;
- zeoconnect#162: the CONTENT APPROVED at 0b82a096 is in the delta section of its CHANGES file;
- profrod-site#310: the approval is scoped, and one P2 must be fixed or labelled;
- org-ducktyper-ai#64, zeocouncil#34 and zeomessenger#46;
- confirmed the same way: org-profrodai#190, org-zeroemployeeorg#879 and pomar#141.

## Counts by tier, ready (non-draft) lane PRs only

| Tier | Ready PRs |
|---|---|
| tier 0 (records or docs) | 7 |
| tier 1 (tests only) | 1 |
| workflow-cut | 4 |
| tier 2 | 21 |
| **Sum** | **33** (+ 17 lane drafts = 50) |

How the tier is set: from the path list of each PR (`gh pr view --json files`, or the paginated REST list above 100 files).
- **tier 0:** every path is one of these:
  - `projects/*/sow/*`;
  - under an `evidence/` or `learnings/` directory;
  - a `*.md` file outside `.github/`;
  - in an `org-*` records repo, a non-executable data file under `projects/` (.json, .txt, .tsv, .log, .patch, .sha256, SHA256SUMS and the like).
- **workflow-cut:** at least one `.github/workflows/` file, and every other path is tier 0.
- **tier 1:** only test paths (tests/, test_*.py, *_test.go, *.test.ts|mjs, fixtures/), optionally with tier-0 files. I did not mark "small follow-ups" of product source as tier 1, because the brief puts any product source in tier 2.
- **tier 2:** everything else. That includes executables in records repos (.sh, .py, .mjs, Caddyfile) and class or article content assets (deck beat JSON, notebooks, images).

One override: org-ducktyper-ai#64 is tier 0 by its paths, but zeoreviewer routed it to tier 2 for a dependency and runtime decision. The TSV keeps both values (`tier_path` and `tier`).

## Tier by state (all 50 lane PRs)

| Tier | AWAITING_ASSIGNMENT | UNDER_REVIEW | AWAITING_AUTHOR | APPROVED_AWAITING_INTEGRATION | DRAFT_PARKED | Total |
|---|---|---|---|---|---|---|
| tier 0 | 3 | 1 | 1 | 2 | 5 | 12 |
| tier 1 | 0 | 1 | 0 | 0 | 0 | 1 |
| workflow-cut | 0 | 0 | 0 | 4 | 1 | 5 |
| tier 2 | 2 | 7 | 6 | 7 | 10 | 32 |
| **Total** | **5** | **9** | **7** | **13** | **16** | **50** |

## The 10 longest waits (the reviewer or the integrator owes the next act)

How WAIT is measured: from the latest of these three:
- the last push;
- the last ready-for-review event;
- the PR's creation.

GitHub no longer returns push times for ordinary pushes. So "last push" means the later of the head commit's committer date and the last force-push event. That is close, but not exact: a commit can be made well before it is pushed. Read waits as approximate. AWAITING_AUTHOR rows and drafts are left out of this table, because their clock belongs to the author.

| # | PR | State | Wait | Counted from |
|---|---|---|---|---|
| 1 | RasaHQ/rasa-community-resources#36 | UNDER_REVIEW | 122.0 h (5.1 d) | force-push 10-13T12:21Z. The author replied "Fixed" at 10-14T23:53Z, which gives 86.5 h. |
| 2 | RasaHQ/rasa-community-resources#37 | UNDER_REVIEW | 72.4 h | push 2d17c6fe, 10-15 |
| 3 | profrodai/profrodai-resources#60 | APPROVED_AWAITING_INTEGRATION | 71.1 h | created; no later push |
| 4 | rodriveracom/profrod-site#301 | APPROVED_AWAITING_INTEGRATION | 69.1 h | created |
| 5 | rodriveracom/profrod-site#305 | APPROVED_AWAITING_INTEGRATION | 63.3 h | created |
| 6 | RasaHQ/rasa-community-resources#38 | UNDER_REVIEW | 57.4 h | push 3c0a422f, 10-16 |
| 7 | RasaHQ/rasa-community-resources#40 | UNDER_REVIEW | 43.0 h | push 690dce07, 10-16 |
| 8 | rodriveracom/zeocouncil#34 | UNDER_REVIEW | 33.6 h | head commit, 10-17 |
| 9 | rodriveracom/org-profrodai#190 | UNDER_REVIEW | 26.1 h | created |
| 10 | rodriveracom/org-zeroemployeeorg#880 | AWAITING_ASSIGNMENT | 10.6 h | created (tied with zeroemployeeorg/zeocreator#37, 10.6 h) |

The longest author-side waits are RasaHQ/rasa-community-resources#43 (692.7 h, 28.9 d), #44 (663.4 h), #49 (488.2 h) and #42 (100.3 h), and profrod-site#310 (36.2 h).

## Approved, not integrated (13)

Six of the 13 wait on one thing: the operator's hand-merge batch (OPERATOR-BATCH-after-gmail-v1, items 5, 11 and 15). That batch is `HELD` until the Gmail p0 is through.

| PR | Why not merged | Owner of the next act | Disposition |
|---|---|---|---|
| profrodai/profrodai-resources#60 | Failing check: all four `verify` check-runs (3.10 to 3.14) fail on the head; council/approve is success | zbs (author) | Author fixes CI (or takes the CI cut), then merge by zeomerger |
| RasaHQ/rasa-community-resources#110 | A workflow file needing a hand merge; RasaHQ is a manual-merge org; markdown approval only, and no verdict/v1 posts in RasaHQ; batch item 11 is HELD | operator | Operator hand merge in the batch |
| rodriveracom/dt-animationstudio-assets#6 | A workflow file needing a hand merge; an unlisted lane (the repo is not in the zeocouncil config), so no verdict/v1 can post; content APPROVE zc-dtassets6-482a-v1; batch item 15 is HELD | operator | Operator hand merge in the batch (admin bypass) |
| rodriveracom/dt-broadcastingstudio-assets#20 | Draft: converted at 13:44:51Z, after its verdict/v1 at 13:43:35Z; no council/approve status on the head; why it was drafted is not recorded (UNKNOWN), probably sequencing behind #15 | Architect (marks it ready, since the wrapper cannot), then zbs | Mark ready when sequencing allows, then merge by zeomerger |
| rodriveracom/org-zeroemployeeorg#901 | No council/approve at the snapshot: verdict/v1 at 14:19:29Z, the Architect's envelope at 14:22:59Z (after the snapshot); three other ready PRs in the repo | council serve (posts council/approve from the signed envelope) | Merge by zeomerger |
| rodriveracom/profrod-site#301 | No verdict/v1: markdown approval only (10-15); the branch is BEHIND main | rasa-ops (merge main), then council | Re-verdict at the current head, then merge by zeomerger |
| rodriveracom/profrod-site#305 | No verdict/v1: markdown approval only (10-16); the branch is BEHIND main | profrod (merge main), then council | Re-verdict at the current head, then merge by zeomerger |
| rodriveracom/zeoconnect#161 | Merge freeze: no zeoconnect merge until STEPENV OK, and the Architect signs #161 only after that (DECISION-gmail-download-critical-path-v2, addendum 04:57Z); I found no record of the freeze lifting; no council/approve | Architect (signs after STEPENV OK) | Merge by zeomerger after the signature |
| rodriveracom/zeoconnect#162 | No verdict/v1 yet (content approval at 0b82a096; the verdict is written once the PR is ready and the precheck passes; ready since 13:54:39Z); waiting on another PR: the council put it behind #161; the same freeze | council (verdict/v1), after #161 | Re-verdict at 0b82a096, then merge by zeomerger after #161 |
| rodriveracom/zeomerger#5 | zeomerger will not merge itself (batch item 5); after the merge, no new binary is installed until zeo-ledger changes the plist (council condition a); the batch is HELD | operator | Operator hand merge in the batch |
| zeroemployeeorg/dt-ffmpeg#5 | A workflow file needing a hand merge; an unlisted lane, so no verdict/v1; content APPROVE zc-dtff5-4c92-v1; batch item 15 is HELD | operator | Operator hand merge in the batch (admin bypass), plus the zeocouncil config change that lists the repo |
| zeroemployeeorg/dt-video#3 | A workflow file needing a hand merge; an unlisted lane, so no verdict/v1; content APPROVE zc-dtv3-a1de-v1; batch item 15 is HELD | operator | Operator hand merge in the batch (admin bypass), plus the zeocouncil config change that lists the repo |
| zeroemployeeorg/zeointegrations#2 | A workflow file: the zeomerger token cannot merge workflows; council/approve is success, and it is signed; batch item 11 is HELD | operator | Operator hand merge in the batch |

Not yet in this state: zeocore#142, a CI cut. It is DRAFT_PARKED at the snapshot, and its CONTENT APPROVE arrived at 14:22Z. It must be hand-merged together with the ruleset change ('smoke' replaces zeo and verify-all), or every PR blocks.

## P1, P2 and P3 PRs

**P1, the Rasa newsletter end to end.** There are no open PRs in zeofetch, dt-library, dt-proofreader or zeonewsroom. zeocore's only open PR is the #142 CI cut, filed under UNBLOCKER.

| PR | State | Impact | Note |
|---|---|---|---|
| rodriveracom/zeoconnect#161 (the Broker as owner on the Google client file) | APPROVED_AWAITING_INTEGRATION | high | Behind the freeze until STEPENV OK |
| rodriveracom/zeoconnect#162 (public /about and /privacy pages for the consent screen) | APPROVED_AWAITING_INTEGRATION | high | Behind #161; Testing mode must end before 10-25 |
| rodriveracom/zeoconnect#158 (the Rasa connection move) | DRAFT_PARKED | medium | CHANGES at a3bae873; the head moved to 580ba41a, unreviewed; whether the download needs it is UNKNOWN |
| rodriveracom/org-zeroemployeeorg#879 (zeofetch SOW-01 records) | AWAITING_AUTHOR | medium | Main sync only, then a recheck |
| rodriveracom/org-zeroemployeeorg#883 (zeonewsroom records) | AWAITING_ASSIGNMENT | medium | No reviewer evidence |
| rodriveracom/org-zeroemployeeorg#882 (zeocore records) | DRAFT_PARKED | medium | The approval at 726c2375 is stale; the head is now b9fa4751 |
| rodriveracom/org-ducktyper-ai#64 (dt-library records) | UNDER_REVIEW | medium | Routed to tier 2; the council's checkpoint validation (14:25Z) is not a PR verdict |

**P2, the ITAM classes on Mon 19 and Tue 20.**

| PR | State | Impact | Note |
|---|---|---|---|
| rodriveracom/dt-broadcastingstudio-assets#15 (the Mon 19 class) | AWAITING_ASSIGNMENT | high | Ready with no review; M1 and M2 content fixes are due by 20:00 UTC, so expect a new head |
| rodriveracom/dt-broadcastingstudio-assets#17 (the Tue 20 class) | DRAFT_PARKED | high | Still a draft; no review at the head |
| rodriveracom/org-zeroemployeeorg#880 (zbs records, SOW 124 to 141) | AWAITING_ASSIGNMENT | medium | Records; they do not gate the class itself |
| rodriveracom/dt-broadcastingstudio-assets#20 (the 29 Oct class) | APPROVED_AWAITING_INTEGRATION | low | A draft |
| profrodai/profrodai-resources#60 (the 15 Oct class notebook) | APPROVED_AWAITING_INTEGRATION | low | CI is red |
| rodriveracom/dt-broadcastingstudio#137 (the studio as launchd services) | DRAFT_PARKED | low | Not on the named path |

**P3, the Rasa masterclass on Thu 22.**

| PR | State | Impact | Note |
|---|---|---|---|
| RasaHQ/rasa-community-resources#111 (the facilitator script and card) | DRAFT_PARKED | high | Opened 14:03Z; no review |
| RasaHQ/rasa-community-resources#110 (one offline CI job) | APPROVED_AWAITING_INTEGRATION | medium | Operator hand merge |
| rodriveracom/profrod-site#310 | AWAITING_AUTHOR | medium | Fix or label the P2; then the council issues verdict/v1 |
| rodriveracom/profrod-site#301 (the facilitator runbook; matched by content) | APPROVED_AWAITING_INTEGRATION | medium | Needs a re-verdict, and the branch is behind main |
| rodriveracom/org-rasahq#87 (the run-of-show records; matched by content) | AWAITING_ASSIGNMENT | medium | No reviewer evidence |

P4, VeyraX: zeointegrations#2 (APPROVED_AWAITING_INTEGRATION, medium); its inventory covers the 84 VeyraX directories. UNBLOCKER: zeomerger#5, zeocouncil#34, dt-ffmpeg#5, dt-video#3, dt-animationstudio-assets#6, zeocore#142, zeomessenger#46 and #47, and org-zeroemployeeorg#902. All other lane PRs: NONE.

## Tier-2 demand

- **21 ready tier-2 lane PRs.** 7 are UNDER_REVIEW, 2 AWAITING_ASSIGNMENT, 6 AWAITING_AUTHOR and 6 APPROVED_AWAITING_INTEGRATION.
- 9 of the 21 are Rasa Heroes community submissions. The rasa maintainer reviews those, not the council.
- **Oldest wait owed by a reviewer:** RasaHQ/rasa-community-resources#36, at 122.0 h (5.1 d). Outside RasaHQ it is zeocouncil#34, at 33.6 h.
- **Oldest ready tier-2 PR overall:** RasaHQ/rasa-community-resources#43, at 692.7 h (28.9 d). That one waits on its author.
- **11 tier-2 lane drafts** may still become ready.

**Estimate: tier-2 reviews needed a day to clear the backlog in 3 days.** This is an estimate, not a measurement.

Review passes owed over the next 3 days, about 24 in all:
- 9 reviewer-owed now;
- 3 re-verdicts: #305, #162, and #60 once its CI is fixed;
- about 6 returns from the AWAITING_AUTHOR PRs;
- about 6 tier-2 drafts going ready, among them dt-broadcastingstudio-assets#17 for Tue 20 and zeomessenger#44 and #45.

Today the council filed 52 PR-review files (all tiers, 00:00Z to 14:21Z), and 14 of them were CHANGES. That is about 1.4 passes per approval. At that rate, 24 PRs means about 32 passes, or about 11 tier-2 passes a day for the backlog alone.

New work keeps arriving. 11 of the open tier-2 lane PRs were opened today before 14:20Z. That is a lower bound, since PRs that already merged are not counted, and it projects to at least about 15 new tier-2 PRs a day, or about 20 passes. Clearing in 3 days therefore needs about 30 tier-2 passes a day, of which 3 to 4 a day are Rasa community re-reviews for the rasa maintainer.

The council's total output today (about 3.6 PR passes an hour) covers that in aggregate. But it came in bursts: no PR review file appeared between 07:47Z and 09:26Z, or between 09:26Z and 12:58Z. A steady 30 a day needs either no gaps of hours or a second tier-2 reviewer. And 6 of the 13 approved PRs are blocked by the HELD operator batch, not by review, so more review alone will not shrink that column.

## Outside the lanes (in the TSV with `scope=out_of_scope`)

- ducktyper-ai/quackgenai-class-01#1: a template merge by rodriveracom, 2025-03-30. AWAITING_ASSIGNMENT.
- ducktyper-ai/tldw#4: a matorclawson branch, 2026-09-25, workflow-only. AWAITING_ASSIGNMENT.
- matorclawson/dt-animationstudio#1: a PR inside the fork itself (ducktyper consumer foundation, draft). DRAFT_PARKED.

v1's `gh search` list (juice-shop, rodrigo_rivera_com, Tracktis, ai-agency-os, heist, zeotool, homework-pub-booking, sovereign-agent-lab) was not re-searched. Those repos are not in the 93-repo enumeration, so their current state is UNKNOWN.

## UNKNOWN

- **Push times:** approximated by committer dates and force-push events, as described above.
- **Reviewer assignment by mail:** I did not read mailboxes. The five AWAITING_ASSIGNMENT lane PRs may already be assigned by mail I did not see.
- **Why dt-broadcastingstudio-assets#20 was drafted after its verdict:** not recorded.
- **Whether STEPENV OK has been reached:** no record found. The zeoconnect freeze is taken as still in force.
- **zeocouncil#34:** the evidence is v1's reading of the council design D7. I found no council review file at its head ef5cdf49.
- **Priority mapping:** done by named PR, repo and content. Mappings marked "matched by content" (profrod-site#301, org-rasahq#87) and org-rasahq#82 (NONE: the rasa daily-content records, whose link to the newsletter is not verified) are judgment calls.
