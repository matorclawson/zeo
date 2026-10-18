**Created:** 2026-10-18 · **Status:** `ACTIVE` · **Last-updated:** 2026-10-18 14:12 UTC (VeyraX corrected to implementation) · **Author:** the Architect · **Period:** the stabilization order (about 13:25 UTC) to 14:05 UTC, 2026-10-18

# Stabilization report 01 (the initial report)

**Records in this folder:**
- portfolio-v1-2026-10-18.tsv (one row for each of the 38 seats), plus its findings file;
- review-queue-v1-2026-10-18.tsv (46 open PRs), plus its summary;
- DECISION-REGISTER-v1-2026-10-18.md (59 decisions in force), plus decision-register-gaps-v1.md;
- AUDIT-zeoconnect-gmail-own-app-v1;
- DECISION-operator-priorities-and-backup-v1;
- ARCHITECT-READ-itam-1019-1020-v1.

**Evidence labels:** VERIFIED means read from gh, a file or an operator RESULT line. SEAT-REPORTED means taken from a status message only. UNKNOWN means not established.

## 1. Priority outcomes (the operator's ranking, 13:50Z)
1. **The Rasa newsletter working end to end:** Gmail download, cleaning, draft, HubSpot, his preview, the Friday test, the send.
   - It is first, and it unblocks dt-library, dt-proofreader and zeonewsroom, which today sit idle on 0 RAW messages.
   - The current bottleneck is production ZEOconnect: the release with the Connect Gmail button is not deployed.
2. **The ITAM classes on Mon 19 and Tue 20 Oct, 13:00 UTC.** They have a hard deadline: under 23 hours to the first.
3. **The Rasa masterclass, Thu 22 Oct, 14:30 London, in person, 3 hours, with the operator as facilitator.** It has a hard deadline.
4. **A VeyraX-equivalent, IMPLEMENTED in full** (corrected by the operator, 14:10Z: "implementation", not a survey): zeoconnect UI components, zeocore integrations and rasa-mantle adapters, covering everything veyrax-platform does. The first deliverable is the build plan and the first slice of PRs.
- **Cross-cutting unblocker:** review and merge throughput, plus the CI cut. Every other priority waits on it.

## 2. Accepted progress (demonstrated; merged ≠ accepted)
- **Key swap part one (VERIFIED, operator RESULT lines):** K1 is on production root exactly once, and the old key is kept. The census-before is council-ADEQUATE: no unknown door; 640 logins, all with known keys.
- **Google, the app-owner side, done once (OPERATOR-REPORTED):** Audience External, the Gmail callback is on the existing ZEOconnect sign-in client, and 3 test users are listed. No console step for any user who connects.
- **Database (VERIFIED):** 23 of 32 pending migrations applied. A data recovery point was taken first (12 tables, 35 rows, MANIFEST 97f86195). Production still serves: /healthz is ok, read at 13:55Z.
- **Merged today (VERIFIED by gh):** zeofetch#4 (token-refresh durability), dt-library#2 (intake guards), zeocore#141, org-rasahq#86, and org-zeroemployeeorg #885, #886, #887, #888, #889, #891 and #892. These are merged, not yet "accepted" outcomes.
- **Not yet accepted:** the Gmail connection itself. Zero messages have been downloaded.

## 3. Active portfolio (summary; the full table is portfolio-v1)
| Initiative | Masters (seats) | SOW | State | Next milestone | Sparring |
|---|---|---|---|---|---|
| Newsletter E2E | zeoconnect-ops, zeoconnect, zeoconnect-integrations, zeofetch, dt-library, dt-proofreader, zeonewsroom, zeocore | ops-SOW-11, seat-SOW-17, INTEGRATIONS-SOW-1, zeofetch-SOW-01, dt-library-SOW-01, ZEONEWSROOM-SOW-56 | BLOCKED on deploy (VERIFIED) | migration fix, then batch v12, then CD consumer, then env, then the first download | proposed: spar-A |
| ITAM 19/20 | zbs, profrod-ops, dt-proofreader | zbs-SOW-137/138/141 | NOT READY (VERIFIED: 2 content blockers M1 and M2, the read-aloud missing, his look pending) | fixed heads, then gates, then pin PRs, then loaded at least 2 h before class | proposed: spar-B |
| Masterclass 22 | rasa-ops, rasa | software-factories-masterclass-SOW-01 | IN PROGRESS (SEAT-REPORTED) | run-of-show outline today; final text Wed 12:00 UTC | proposed: spar-B |
| VeyraX-equivalent (IMPLEMENTATION) | zeoconnect-tools (lead), zeoconnect, zeointegrations, zeocore, rasa | zeoconnect-tools-SOW-01, then an implementation SOW per repo | the build plan is due Mon 12:00 UTC, then the slices are built | the build plan with slice 1 PRs opened | proposed: spar-A |
| Throughput: review, merge, CI cut | zeocouncil (reviewer), zeoreviewer, zeo-ledger, zeo-rt (+sched, pr, review), pomar, ducktyper, profrod, zeocreator, rasa, zeoarchitect | various | EXECUTING | CI-cut PRs into one operator batch; the receipt design (735) | proposed: spar-C |
| **PARKED, deliberately, state recorded** | zeroemployee (SOW-178), ducktyper rigging (SOW-85), rasa-bench, zeoapp receiver, zeoconnect-ui, pomar-guest Ubuntu lane, profrod-ops labs, zeoconnect #158 and five connector branches, zeroemployee site | — | PARKED | resume triggers recorded per seat | — |

Silent or prose-only today: pomar, pomar-cc, zeocore (silent since 10:32Z) and zeo-ledger. Status: UNKNOWN beyond their last messages.

## 4. Review queue (46 open at 13:50Z; review-queue-v1)
| State | Count |
|---|---|
| Approved, awaiting integration | 11 |
| Under review | 10 |
| Awaiting author | 9 |
| Draft or parked | 11 |
| Awaiting assignment | 6 |

- **Oldest waits:** nine RasaHQ community "Heroes" PRs (20 to 32 days). Five are owed a re-check after the authors pushed; four await their authors.
- **Bottlenecks found:**
  1. ONE tier-2 reviewer (the council). zeoreviewer covers tier 0 and 1.
  2. **Lane gaps:** dt-ffmpeg and dt-video are not in the council config, so their verdicts cannot post. The zeoreviewer seat is not listed for org-zeroemployeeorg.
  3. **Draft-ready toggles:** zeo-ledger's wrapper cannot mark PRs ready, so the Architect toggles them by hand. Nine done today.
  4. **Approvals without a machine verdict:** profrod-site#301 and #305 carry markdown approvals but no verdict/v1.
  5. **profrodai-resources#60:** approved, but its 4 CI checks fail.
- **Actions taken:**
  - the council queue is reordered to the priority stack;
  - the Architect signs verdicts within minutes (14 signed today);
  - the Architect marks drafts ready;
  - zeo-ledger republishes zeoreviewer's own records (#890) under its branch;
  - workflow-file PRs go to one operator hand-merge batch.
- **Proposed:** parallel council capacity (decision 5 below).

## 5. Blockers and obligations (owner, then next action)
| Item | Age | Owner | Next action |
|---|---|---|---|
| Migration 20261016040000 fails on production. The council confirmed that SEVEN of the 9 remaining migrations change a public table owner without CREATE on public, which local tests miss because the local migrating role is a superuser. | 15 min | zeoconnect | one fix PR for all seven, edited in place, plus a non-superuser replay test; the council reviews first; ops re-pins as v12; the consumer must not deploy until all 32 are applied |
| Is 0.1.0a1 safe on the partly migrated DB (dropped device_connections)? | 15 min | zeoconnect | answer with code refs (production /healthz is ok) |
| Google key into the Broker without the operator handling it (env v5) | 1.5 h | the operator (yes/no), then ops | blocked by a seat safety check |
| CI-cut workflow edits refused by the safety check (zeocreator) | 1.5 h | the operator (yes/no) | permission rule |
| ITAM content fixes M1 and M2 plus the read-aloud | 30 min | zbs, dt-proofreader (by 20:00 UTC) | fixed heads, then gates, then pins |
| Google Testing mode: only test users can connect, and tokens expire after 7 days | 1 h | zeoconnect (#162 pages), then the operator (one publish step) | publish before 2026-10-25 |
| Expired-token handling ("reconnect needed") | 1 h | zeoconnect-integrations, zeoconnect | frozen heads by 2026-10-23 |
| Storage Box BX11 | DONE 14:05Z (u694405.your-storagebox.de) | zeoconnect-ops | the nightly age-encrypted backup design goes to the council after v12 |
| profrod's CI gate refused before start (remote preparation budget) | 20 min | zeo-rt | diagnosis |

## 6. Decision compliance
- **Drift found and corrected:**
  - **Gmail connect:** Console steps, an Internal audience and a domain lock had come back onto his page. They are withdrawn, and the audit is filed; the remaining gaps are deploy, publish and expiry.
  - **The records route:** I wrongly told a seat it could push to gold; the branch was moved to the fork.
  - **Two stale instructions:** the Gmail v2 Console addenda and the full-gate file without its CI pointer are now marked.
- **Enforcement:**
  - The decision register (59 entries, each with a compliance check) is the record that masters and sparrings consult at start, at a change of approach and at PR time.
  - 19 conflicts are listed. One (C6: OS user versus app token) was resolved by a code check; the Broker uses tokens only.
  - About 30 decisions exist only in the Architect's private memory. zeo-ledger will file them as org decision records (next period).
- **Provider conflict surfaced, not substituted:**
  - Google's restricted gmail.readonly scope means "any account" holds only for up to 100 users, behind an "unverified app" screen, until Google verification. Decision 3 below.

## 7. Coordination coverage (proposal: existing seats, no new terminals)
- **Stream A, Newsletter plus VeyraX recon:**
  - principal: **zeonewsroom** (it owns the newsletter pipeline requirement);
  - sparring: **spar-A**, on-demand zeo-sparring rounds.
- **Stream B, Teaching (ITAM plus the masterclass):**
  - principal: **profrod-ops** (it already gates every class text);
  - sparring: **spar-B**.
- **Stream C, Throughput (review, merge, CI, runtime):**
  - principal: **zeo-rt**;
  - sparring: **spar-C**.
- **Sparring** is a reviewing session that runs only when invoked, at three checkpoints: the approach, the result before PR review, and any change of scope. Its question: does this meet the outcome and the decisions? It never approves PRs; the council keeps PR approval.
- **Gap:** principal authority is operator-reserved (decision 4). Until he answers, the Architect does the reconciliation itself.

## 8. Operator decisions needed (recommendation, then the cost of delay)
1. **Two seat permissions:**
   - zeoconnect-ops prepares the line that moves your 10-09 Google key from where it is stored into the Broker, without showing it;
   - the CI-cut seats may edit .github/workflows.
   - **Recommend YES to both.** Delay holds the Gmail connect step and 13 CI cuts.
2. **dt-library's converter packages** (zeocore 0.24.0, pypandoc 1.17, beautifulsoup4 4.15.0 and 24 pins, installed offline). **Recommend YES.** Delay means the downloaded mail cannot be cleaned (priority 1).
3. **The Google app promise for now:** "unverified, up to 100 users, with a warning screen" versus paying for Google's restricted-scope verification. **Recommend accept unverified for now.**
4. **Principals and sparring** as in section 7. **Recommend YES.** Delay keeps all coordination on the Architect.
5. **Parallel review:** make zeoreviewer an authorized council voice for tier 0, tier 1 and the workflow-cut class through a council config change. The council keeps sensitive tier 2. The install is yours after Gmail. **Recommend YES.** Delay keeps one tier-2 reviewer for 46 PRs.
6. **RasaHQ Heroes community PRs** (20 to 32 days): a short holding comment now, with review after Thursday. **Recommend YES.**

## 9. Next reporting period (to the daily brief, 2026-10-19 about 08:00 UTC)
- **Expect to complete:**
  - the migration fix, v12, the CD consumer and the env lines, so production serves Connect Gmail;
  - the first Connect Gmail by the operator;
  - ITAM 19: content fixed, gates passed, pin merged, episode loaded.
- **Expect to advance:**
  - zeofetch's first download;
  - the #162 pages, so the Google app can be published;
  - the masterclass run-of-show;
  - the VeyraX build plan and its first slice (due Mon 12:00 UTC);
  - the CI-cut batch for his hand merge.
- **Scheduling:** there is no scheduler for the daily brief yet (`zeo` has no schedule verb, and zeo-rt-sched is still in design). The Architect writes the brief by hand from this session each morning. That stops if the session ends, which this report states openly.
