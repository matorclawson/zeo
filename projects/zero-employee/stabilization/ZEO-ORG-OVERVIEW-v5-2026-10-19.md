---
doc: ZEO-ORG-OVERVIEW
rev: 5
created: 2026-10-19
updated: 2026-10-19
status: ACTIVE
lifecycle: RECON
schema_rev: 18
author: architect (runtime Architect seat)
snapshot: "2026-10-19 16:24 UTC"
supersedes: ZEO-ORG-OVERVIEW-v4-2026-10-19.md
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: same-as-sow_repo
---

**Created:** 2026-10-19 · **Last-updated:** 2026-10-19 · **Status:** `ACTIVE` · **Supersedes:** ZEO-ORG-OVERVIEW-v4-2026-10-19.md (kept as filed) · organisational overview, rev 5

# Zero Employee organisation: an overview of every seat, its work and its gaps (rev 5)

**Snapshot:** 2026-10-19 16:24 UTC (Monday; London is UTC+1). Evidence was collected between 16:19 and 16:24 UTC. The document was written from 16:24 UTC; the Architect read it in full and updated the items that moved by 16:32 UTC (the studio restart, W3, W4, the brand invite, the iMac facts, the council's answer on the test submits and the zeonewsroom rulings).
**Prepared by:** the runtime Architect, the organisation's coordinating seat, at the operator's request ("work on preparing the latest version of this with the same level of detail", about 16:18 UTC). Structure and depth follow rev 1 (18 Oct 19:42 UTC).
**Audience:** the operator and external advisers. This document is self-contained.

## How to read this report

The organisation is run by AI **seats**. A seat is one long-running AI agent session with one stream of responsibility. One human, the **operator** (Rod Rivera), owns the organisation, makes the reserved decisions and does the few acts only an owner can do. The seats work like this:
- They coordinate through internal mail (**zmsg**, the Zeo Messenger).
- Their work is described in **SOWs** (statements of work), which **zeo-rt-ledger** issues on the runtime's behalf.
- Code changes go through pull requests (PRs).
- The **council** (specialist areas: credentials, migrations, deploys, security, CI, its own repos) or **zeoreviewer** (ordinary product and records changes) reviews each PR. The Architect counter-signs the verdict, and the **mator-merger** App merges.
- **zeo-ledger** files records into the organisation's records repository.

Every statement carries one of three labels:
- **VERIFIED:** read by the Architect directly from the source named: the mail store files, GitHub, `ps`, tmux, `tailscale status`, the zmsgd log or the live studio.
- **SEAT-REPORTED:** what a seat said about itself in its latest message, quoted or condensed. Not independently checked.
- **UNKNOWN:** not established. Each unknown names who resolves it.

Unless marked otherwise, these are VERIFIED at the snapshot:
- the inventory columns: session, open PRs, unacknowledged mail and last outgoing message;
- the PR states;
- the CPU figures;
- the ENG-UK state.

The "progress", "objective" and "blocker" cells are SEAT-REPORTED, from each seat's latest message. The "next action" and "assessment" cells are the Architect's judgement.

**What "unacknowledged mail" means here.** It is the count of messages still in state `delivered`, not acknowledged or answered. Under the operator's correction of 18 Oct (rev 1 addendum, item 4), it is NOT a measure of open obligations: an acknowledgment does not close work, and many unacknowledged messages are reports. It is shown only as a signal of attention load. The obligation measure is the Architect's fixed-query list (section 6) and, from 19:00 UTC, the obligations ledger (section 1, row 7).

**Evidence** (on the operations host, unless an org URL is given):
- The mail store: one pass over all 48,049 delivery records at 16:20:53 to 16:21:19 UTC, run at low priority. States: 23,390 acknowledged, 20,688 answered, 3,971 delivered.
- `ps` and tmux on the Mac mini, 16:20 to 16:22 UTC; the zmsgd log (`~/Library/Logs/zeo/messenger/zmsgd.log`); `tailscale status`.
- A GitHub GraphQL search of every open PR by the seats' account (`author:matorclawson`), 16:21 UTC; `gh pr view` of the PRs named below, 16:22 UTC.
- The commitments register (`threads/stabilization/COMMITMENTS-REGISTER.md`), rows C1 to C27.
- The Architect's pending list (`threads/ARCHITECT-PENDING-DECISIONS.md`) and its fixed-query id set (`threads/architect-obligation-ids-1545.txt`).
- STABILIZATION-REPORT-04 with its two addenda (filed by zeo-ledger), and overview v4 (f1193688).

---

## 1. Executive assessment and priority outcomes

**Overall.** The organisation is working, but its own infrastructure is the constraint. 38 identities exist: the operator, the Architect and 36 AI seats. All 36 AI seats have a live session at the snapshot:
- 34 in tmux on the Mac mini;
- pomar and pomar-cc on ENG-UK, restarted at about 16:00 UTC.

By the Architect's state assessment of the 36 (section 3):

| State | Seats |
|---|---|
| Executing | 22 |
| Awaiting review | 5 |
| Blocked | 4 |
| Needing direction | 1 |
| Without a current SOW | 1 |
| Unknown (silent for hours) | 3 |

**The constraints today are four, and three of them are infrastructure:**
1. **The messenger's receive path saturates the Mac mini.**
   - At 16:22 UTC the `zmsg wake` process group used 376 % CPU (140 processes); fseventsd 127 %; all processes 668 %; load 39.5.
   - Cause (VERIFIED in the installed code): the installed build 7cf01eee re-reads each seat's whole inbox on every 10-second pass. One read for the Architect's seat took 6.15 s and returned 24.5 MB, over about 47,400 message files.
   - The fix (zeomessenger PR 54) is merged but NOT installed.
2. **ENG-UK's job route has not yet run a job.**
   - ENG-UK-0006 was offline from 11:00 to 15:32:44 UTC after a macOS update reboot. The operator confirmed the update and recovered the session.
   - Pomar's seats were absent after the reboot and were restarted at about 16:00 UTC.
   - The first job is waiting on a control-code correction (row 3).
3. **The approval path let a conditional approval through.** zeomessenger #54 merged before its required gate had run. The lifecycle repair is in progress (row 5).
4. **Decisions waiting on the Architect.** 36 obligations were open under the fixed query at 15:45 UTC. Nine distinct decisions remained after a helper's triage, one of which is now decided. The newsletter's preprocessing rulings have waited about 4 hours (section 6).

**The priority outcomes.** These are the operator's directives of 15:05, 15:36, 15:45, 15:57 and about 16:10 UTC: the infrastructure workstream is a priority, and independent product work continues.

| # | Outcome | State at the snapshot | Evidence | Next and owner |
|---|---|---|---|---|
| 1 | **Messenger CPU repair, installed and adopted** | NOT INSTALLED. #54 merged 15:33:27 UTC (merge 0fd57f4a); its full `make verify` at a1b78d30 PASSED and was posted 15:54:39 UTC, so the council's C1 is met after the fact. Installed BUILD-HEAD is still 7cf01eee. The install waits on #55 (head 97941931, OPEN). Without #55, the install would drop 14 Codex seats from the waker map | VERIFIED: gh, BUILD-HEAD, ps | zeomessenger amends #55 to leave out the 10 Claude doorbell rows (council C2, decided by the Architect about 16:15 UTC); then council, signer v5, merge; then an attended install with the operator's keychain; then adoption measured separately for Codex and Claude watchers. The incident stays OPEN while old loops remain |
| 2 | **Pomar's two seats recovered on ENG-UK** | RECOVERED, with one defect exposed. The probe (15:55:26 UTC) showed no seat process and no tmux server; the start line returned `RESULT POMAR-START OK pomar=codex:8440 pomar-cc=claude:8443`. Both initial prompts stayed UNSENT until the operator attached and pressed Enter. The first mail calls came at 16:06:54 (pomar) and 16:06:58 UTC (pomar-cc); 47 pomar and 6 pomar-cc calls followed by 16:22 UTC | VERIFIED: the operator's pasted results; zmsgd log | Do not repeat the injected-prompt method (operator, about 16:10 UTC). The supported start, wake and assign path is outcome 8 |
| 3 | **First real job on ENG-UK, accepted by its consumer** | NOT STARTED. The job: `make verify` of zeocore #153 at 155d8b9a, from the public fork. Pomar took a fresh capacity reading at 16:12:13 UTC (16 CPUs, 93.56 % idle, load5 2.39) and proposed 2 CPU, 8 GiB, 8 GiB, 45 min. zeo-rt-sched WITHHELD allocation: post-launch I/O could bypass cleanup, and the exit footer preceded child closure. Pomar fixed both: 14 control tests PASS, log 060fb291. It is now NEVER_SUBMITTED, awaiting allocation | SEAT-REPORTED (pomar 16:22:37 UTC; zeo-rt-sched 16:2x UTC) | zeo-rt-sched allocates on the corrected controls; Pomar runs; zeocore ACCEPTs or REJECTs against its recorded criteria (head, log, exit, sha256, 6,512 passed and 9 skipped) |
| 4 | **Messenger and Runtime as independent services on Hetzner -02** | PLANNED, with an integration owner. Nothing deployed. zeo-rt accepted integration ownership and delivered ONE plan (about 16:0x UTC): six ordered slices, with budgets of idle CPU at most 1 % of one CPU per service, combined idle RSS at most 512 MiB, and p95 accepted-to-delivered latency at most 2 s steady and 5 s in a burst | SEAT-REPORTED (zeo-rt plan; zeomessenger reply) | Messenger: D-A (store library, synthetic idle cost at 10, 10,000 and 1,000,000 rows) Tue 20 12:00 UTC; D-B (service with Runtime absent, burst and 64 seats) Wed 21 18:00 UTC; D-C (on -02 with the Mac mini offline, plus a restore drill) from Fri 23 12:00 UTC. Runtime on -02 waits on the operator's H1 decisions |
| 5 | **Approval lifecycle that cannot pass a conditional approval** | IN PROGRESS. zeomerger PR 7 (head 346cc10a, OPEN) adds a final eligibility check at the exact head, the #54 replay, phases (pre_merge, pre_deploy, post_deploy) and fail-closed tests. The council's lane PR is due 18:00 UTC. Interim: the Architect's signer v5 | VERIFIED: gh; the signer file | Council review of PR 7; the lane PR; then the operator's owner merge with #6 (the merger does not merge its own release). #5 was merged by the operator at 16:22:13 UTC |
| 6 | **Persistent host worker (no Pomar seat needed per job)** | DESIGN, implementer assigned. Boot finding (VERIFIED, 15:55 UTC probe): rodbot's LaunchAgents did not load after the reboot, because they load only at a GUI login. So the worker must be a LaunchDaemon with UserName rodbot and no keychain dependency | probe output; zeo-rt-sched acknowledgement | zeo-rt-sched implements and Pomar receives. First PR (capacity verb, daemon, a reboot test with nobody logged in) Tue 20 06:00 UTC |
| 7 | **Obligations ledger** (durable commitments, overdue, board, backlog, claiming) | IN PROGRESS. zeoarchitect-SOW-15 issued; the interface was agreed with zeo-rt-ledger. zeoarchitect asked at 16:14 UTC to agree the escalate contract before changing interfaces | SEAT-REPORTED | (1) commitments plus overdue detection, 19:00 UTC; (1b) restart and dedupe proof on the real ledger, 22:00 UTC; (2) the generated board, Tue 20 06:00 UTC; (3) backlog discovery, Tue 20 12:00 UTC; (4) work claiming, Tue 20 18:00 UTC |
| 8 | **Supported seat start, wake and assignment (no terminal injection)** | ASSIGNED at 16:13 UTC; contract due 17:13 UTC. zeo-rt-seats replied at 16:16 UTC that it cannot verify a registered launch target from the available binding | SEAT-REPORTED | zeo-rt integrates; zeo-rt-seats builds the binding and adapters; zeomessenger the durable assignment and wake. Regression: today's unsent-prompt failure, delayed start and repeated wake, for Codex and Claude Code |
| 9 | **Tuesday 20 Oct ITAM class** (13:00 UTC) | READY FOR THE OPERATOR'S REVIEW, NOT APPROVED. Option A, chosen 14:44 UTC: recap, Monday's cards 38 to 70, close; 41 cards, 24.8 planned minutes. Episode 75cf7334, text 079038af | VERIFIED: the sheet serves HTTP 200 with index sha 776a2e94…; gates SEAT-REPORTED | The operator reviews and approves or changes. Then: his C3 Ecamm document step and the studio restart paste, then zbs's scene-switch test with readbacks before rehearsal |
| 10 | **Rasa newsletter draft** | NOT DRAFTED. zeofetch verified all 202 live exports (0 refusals, 26,373,422 raw bytes) against dt-library PR 15. Admitted items: 0 (dt-library checkpoint 12:26 UTC). dt-library PR 15 (job-user containment) was signed at 15:29 UTC; execution still needs a council ADEQUATE and the operator's kickstart | SEAT-REPORTED (zeofetch 16:15, zeonewsroom 16:14 UTC) | The Architect owes zeonewsroom two rulings (section 6); dt-library builds the Class 3 supervisor |

**Today's three incidents, all owned by the Architect** (VERIFIED, stated plainly):
1. **zeomessenger #54 merged before its required gate.**
   - The council approved a1b78d30 under C1: "before signing and merging, the full make verify ... is PASS".
   - The Architect signed at 15:32:10 UTC with signer v2, which matched only PENDING and DO NOT MERGE wording.
   - mator-merger merged at 15:33:27 UTC, 77 s later. The gate later passed (15:54:39 UTC).
   - No host changed: the install is attended and has not happened.
   - Withdrawal was not possible after the merge: the lane has no withdraw verb, and its signed request_changes cannot undo a merge.
   - A draft conversion was refused by the permission layer and not routed around.
2. **Three test envelopes were submitted to the council serve for the live PR #55, at about 16:16 UTC.**
   - A signer edit had not applied, so the tested "v5" was still v4.
   - Test verdicts pointed at #55's real head were signed and submitted. The serve answered 500 Internal Server Error; at 16:17:06 UTC #55 had no council/approve status.
   - The council answered at 16:24 UTC. d5b1aa7a has no commit status at all. By its reading of the code, nothing is written: the serve fails at the PR read, because the token is scoped by the wrong repo_id, before any intent, register line or status. Only serve's own user can read its journal, so the operator-side journal read is the remaining confirmation; any record found is VOID and the council withdraws it. The council adds a clean refusal for a mismatched repo_id to its follow-up gate PR.
   - Fix: v5's dry-run mode (SIGNER_DRY=1), and fake heads in every test.
3. **The Pomar start prompts stayed unsent.**
   - The Architect's start script typed the prompt and Enter into each pane in one call, and both clients left the text unsent.
   - The operator ruled that seats are started, woken and assigned only through supported Runtime and Messenger operations (outcome 8). A typing recipe is not a fix.

**Demonstrated since rev 4** (VERIFIED):
- Monday's class aired from the approved 58a86ca4 (13:07 to 14:37 UTC) and ended at card 37.
- ENG-UK recovered.
- Both Pomar seats recovered, with mail flowing.
- #54's gate PASSED on the merged tree, whose tree 01d59c1d equals a1b78d30's (the council's check).
- zeo-rt delivered the integration plan.
- The operator merged zeomerger #5.

---

## 2. Organisation and project map

**Three layers** (operator ruling, recorded):
1. **Infrastructure, "zeo":**
   - the runtime: zeo-rt and its sub-seats;
   - credentials and identity: ZEOconnect;
   - messaging: zeomessenger;
   - the core library: zeocore;
   - environments and execution workers: pomar;
   - review: zeocouncil and zeoreviewer;
   - merging: the mator-merger App, maintained by zeo-ledger;
   - records: zeo-ledger;
   - the Architect's tooling: zeoarchitect.
2. **Publishing apps, DuckTyper (dt-):** dt-library, dt-proofreader, ducktyper, dt-newsroom (seat zeonewsroom), and the studio (zbs).
3. **Media properties, each under its own name:**
   - profrod.ai: profrod and profrod-ops;
   - rasa.community: rasa, rasa-ops and rasa-bench;
   - zeroemployee.org: zeroemployee;
   - aiproduct.engineer and futurefde: no active seat.

**Service boundaries, NEW since rev 4** (operator directive 15:57 UTC; the storage decision at about 16:02 UTC):
- **ZEO Messenger, on Hetzner -02:**
  - It owns durable organisational communication and ALL mail and delivery state, in its OWN SQLite database.
  - It keeps four separate states: accepted durably, delivered to the client, noticed or acknowledged, obligation completed.
  - It starts and runs with Runtime down.
  - Its implementer is zeomessenger, the sole writer.
- **ZEO Runtime, on Hetzner -02:**
  - It owns assignments, commitments, scheduling and execution state, in its OWN database.
  - It reaches mail only through Messenger's API, and records obligation completion against Messenger message ids.
  - It recovers without any conversational seat.
- **Persistent workers on each Mac:**
  - They pull authorized work, report capacity and run jobs locally.
  - A lost connection gives an explicit UNCERTAIN job state; there is no blind rerun of side effects.
- **Pomar:** it provides the execution environments. Its maintainer seat develops and repairs Pomar and is never a required intermediary for each job.
- **The CLI and SDK:** they present the same operations wherever the service runs, with typed outcomes and actionable errors.
- **Seat sessions:** they are started, resumed, woken and assigned only through Runtime and Messenger operations. Any terminal input is an internal Runtime adapter detail (operator, about 16:10 UTC).

**Content and data flow, by operator rule** (unchanged):
1. zeofetch ingests Gmail and other sources under profrod.ai, through ZEOconnect.
2. The material goes into dt-library, kept with the operator's recorded consent.
3. Products such as the Rasa newsletter draw only from dt-library.
4. A human makes the final pass on every published item.

**Review and merge path, as operated today:**
1. A seat opens a PR from the fork.
2. The council or zeoreviewer issues an exact-head verdict.
   - Since about 16:14 UTC the council puts conditions in a sidecar (`*-conditions-v1.json`), with id, phase, state, head and required evidence, because the installed serve refuses a conditions field.
   - For a verdict that is not yet signable, the council withholds it until the pre-merge condition is met.
3. The Architect signs through signer v5 (rules in section 8).
4. mator-merger merges, typically within about a minute of council/approve.
5. CD deploys where a consumer exists: only ZEOconnect has one.

**The target path** adds two checks (zeomerger PR 7 and the lane PR): phased conditions as data, no success status while a pre-merge condition is unsatisfied, a signed withdrawal the merger honours, and a final eligibility check at the exact head immediately before the merge.

**Hosts** (VERIFIED):

| Host | Role | State at the snapshot |
|---|---|---|
| Mac mini (matormini) | Operations host: 34 seat sessions, zmsgd, the studio, the council serve, CI workers | Load 39.5 on 12 cores; wake loops 376 % CPU |
| ENG-UK-0006 | Execution host (Pomar). 16 logical CPUs, 93.56 % idle at 16:12:13 UTC (SEAT-REPORTED by pomar) | Online since 15:32:44 UTC after a macOS update reboot (boottime 11:05:29 UTC, pomar). rodbot's LaunchAgents are not loaded |
| Hetzner -02 | Production target for Messenger and Runtime (existing topology; no fresh host) | BUILD0 readback failed on legitimate OS drift (kernel 7.0.0-38). H2 waits on the operator's two H1 decisions |
| The operator's iMac | Ecamm, Zoom, his Terminal and ssh to ENG-UK | Ecamm reachable from the Mac mini (15:14 UTC): connection Allowed; scenes Default Scene, Studio Close, Studio Side, New Scene; button Record (idle) |

**Repositories with open PRs:** 63 PRs across 30 repositories (section 6).
- Five sit on archived repositories (zeroemployeeorg/heist #3, homework-pub-booking #23 and #24, zeotool #3, matorclawson/zeo-ruleset-scratch #1). They cannot merge and are assessed per defect before any close (rev 1 addendum, item 7).

---

## 3. Complete seat inventory

States: EXECUTING / AWAITING_REVIEW / BLOCKED / NEEDS_DIRECTION / NEEDS_SOW / UNKNOWN. A state is the Architect's assessment from the seat's latest message and the VERIFIED facts in the same row.

| Seat | Role / stream | Owns | SOW in its latest message | State | Session (host) | Open PRs (over 48 h) | Unacknowledged mail: total / p0+p1 / oldest | Last outgoing (UTC) and subject (SEAT-REPORTED) | Next action and owner |
|---|---|---|---|---|---|---|---|---|---|
| operator | Owner | Decisions, owner-only acts, visual approval | - | n/a | iMac | - | 37 / 6 / 10-09 (all stale; read 18 Oct 19:41 UTC) | - | His five items in section 9 |
| architect | Coordinator | Rulings, signatures, the operator interface | ZEOMESSENGER-SOW-26 (latest) | EXECUTING | tmux default (Mac mini) | 0 | 1,144 / 529 / 10-18 12:52 | 16:20 Cancel the modernc.org/sqlite dependency check: already in zeomessenger at v1.57.0 | The 9 decisions (section 6); the zeonewsroom rulings first |
| zeocouncil | Specialist reviewer | C1-C6 reviews, its own repo | ZEOCOUNCIL-SOW-002 | EXECUTING | tmux zeo2 | 3 (1) | 14 / 11 / 10-19 15:54 | 16:20 finding: zeocouncil's mutation gate counted non-compiling mutants as killed (15+ on main); follow-up PR | Lane PR by 18:00 UTC; #55 re-review; confirm the 16:16 UTC serve 500s recorded nothing |
| zeoreviewer | Independent reviewer | Ordinary and records PRs | zeoreviewer-SOW-01 | EXECUTING | tmux zeo2 | 0 | 3 / 2 / 10-19 16:19 | 16:18 Applied your direct path decision in committed record dcd0abe | CONTINUE (event-driven) |
| zeo-ledger | Records carrier; merger maintainer | Records into org main; mator-merger | ZEO-LEDGER-SOW-2 | EXECUTING | tmux zeo2 | 13 (0); #5 merged 16:22 | 1,282 / 507 / 10-10 20:17 | 16:17 Routed once to zeocouncil (sow batch 07709cc) | Finish zeomerger PR 7; fold records PRs (11 open on org-zeroemployeeorg) |
| zeoconnect-ops | ZEOconnect operations | Deploys, the CD consumer | zeoconnect-ops-SOW-11 | UNKNOWN (silent since 11:04) | tmux zeo2 | 0 | 17 / 6 / 10-18 15:56 | 11:04 Release line already done at 10:59:49Z: CONSUMER-HOLD RELEASE-OK | The Architect asks for its current item; C9 restore-proof date still owed |
| zeoconnect | ZEOconnect maintainer | Credentials, devices, approvals gateway | zeoconnect-seat-SOW-17 | AWAITING_REVIEW | tmux zeo2 | 4 (0) | 234 / 79 / 10-14 00:44 | 16:14 Seat binding DESIGN draft 2 (issuer half) for review, design only | Council reviews draft 2; triage its 234 unacknowledged |
| zeoconnect-ui | ZEOconnect UI | WEB components | zeoconnect-ui-SOW-31 | BLOCKED | tmux zeo2 | 0 | 0 / 0 / - | 16:18 UI31 complete gate inventory: bind existing native ENG route or name bounded missing contribution | The Architect decides UI31's receipt contract (section 6, decision 1); an ENG route through the host worker |
| zeoconnect-tools | ZEOconnect tools | Integration-package front door | zeoconnect-tools-SOW-02 | BLOCKED | tmux zeo2 | 0 | 1 / 0 / 16:20 | 16:16 Overdue ENG unblock: legacy disposition and actual seat profile or covered minimal patch | zeo-rt-sched recorded it as more than 13 h overdue; it is served after the first ENG job |
| zeoconnect-integrations | ZEOconnect integrations | Typed provider handling; PoC receiving | zeoconnect-integrations-SOW-32 | EXECUTING | tmux zeo2 | 0 | 0 / 0 / - | 16:18 No active implementer of the Rasa parent-client scope is known to this seat | Overtaken: rasa reported the parent client implemented (16:22 UTC); it receives |
| zeofetch | Gmail ingestion | Consented RAW into dt-library | zeofetch-SOW-01 | EXECUTING | tmux zeo2 | 0 | 0 / 0 / - | 16:15 actual 202 export fit PASS at merged 46ebcd09 | CONTINUE |
| dt-library | Content library | The pool, admission, the Class 3 job | dt-library-SOW-01 rev2 | EXECUTING | tmux zeo2 | 2 (0) | 5 / 5 / 10-19 16:15 | 16:16 continue R2 custody behind frozen 16 | Build the Class 3 supervisor (implementation coverage requested 15:30 UTC); dt-library #16 |
| dt-proofreader | Independent reader | Read-aloud and proof gate | software-factories-masterclass-SOW-02 | EXECUTING | tmux zeo2 | 1 (0) | 1 / 1 / 16:20 | 16:20 PR115 exact-head receiving PASS; M06 published source closed | CONTINUE |
| zeonewsroom | Newsletter principal | The Rasa newsletter | ZEONEWSROOM-SOW-56 | NEEDS_DIRECTION | tmux zeo2 | 1 (0) | 100 / 8 / 10-13 04:43 | 16:20 AGREE with four amendments, checked against main (newsroom_inbox) | The Architect owes two rulings, asked 11:58 UTC (section 6) |
| rasa | rasa.community content | Content; the PoC parent client | ephemeral-ui-readonly-SOW-01 | EXECUTING | tmux zeo2 | 3 (1) | 1 / 0 / 16:18 | 16:22 recovery executed: parent dependency implemented | The owner-present real turn later (operator sitting) |
| rasa-ops | Masterclass delivery | Thu 22 Oct masterclass | software-factories-masterclass-SOW-01 | AWAITING_REVIEW | tmux zeo2 | 1 (0) | 54 / 1 / 10-13 19:50 | 16:17 Polish PR RasaHQ #115 at fe71c2e0: review and M06 closure | Review of #115; the operator merges RasaHQ #152 (R4) |
| rasa-bench | AX benchmark | Voice-agent benchmark | voice-agent-ax-SOW-02 | EXECUTING | tmux zeo2 | 1 (0) | 1 / 1 / 16:18 | 16:15 checkpoint committed and pushed, PR88 preserved | CONTINUE |
| zbs | Studio | Classes as airable packages | zbs-SOW-141 | AWAITING_REVIEW | tmux zeo2 (+ zbs-studio, zbs-recwatch) | 5 (2) | 173 / 67 / 10-13 21:20 | 16:17 Finding: Monday and Tuesday cannot build as content episodes (the engine builds slides; classes are final cues) | The operator reviews the Tuesday sheet; the scene-switch test after C3; the rec-watch fix |
| profrod-ops | Teaching principal | ITAM gates | zbs-SOW-141 (gate) | EXECUTING | tmux zeo2 | 2 (2) | 101 / 15 / 10-13 04:39 | 15:22 Tuesday option A v3 writing gate: PASS 079038af | CONTINUE; two drafts 79 to 84 h old |
| profrod | Prof Rod product | profrod.ai | PROFROD-SOW-319 | EXECUTING | tmux default | 5 (2) | 0 / 0 / - | 16:14 completing narrow guard source, no new provider runner | Its ENG run goes through the host worker; #305 (89 h) assessed for its defect |
| zeoapp | Desktop app | The operator's review workspace | zeoapp-SOW-33 | EXECUTING | tmux zeo2 | 2 (0) | 1 / 1 / 16:20 | 16:17 follow-on design pushed; native-review checkpoint preserved | The demo rebook waits on the operator's time |
| zeo-rt | Runtime principal; integration owner | Runtime, stage 3 on -02, the infra integration | zeo-rt-SOW-715 (rev 13) | EXECUTING | tmux zeo2 | 1 (1) | 35 / 29 / 10-19 16:00 | 16:18 Own Runtime stage 3 progressed: tested review packer committed; domain amendment received | Seat-delivery contract by 17:13 UTC; stage 3 after H1 |
| zeo-rt-seats | Runtime: session registry | `zeo session`, `zeo seats` | zeo-rt-SOW-715 | EXECUTING, with a blocker | tmux zeo2 | 0 | 1 / 0 / 16:19 | 16:16 I cannot verify a registered Runtime/native launch target from the available binding | zeo-rt resolves the binding for the seat-delivery repair |
| zeo-rt-ledger | Runtime: SOW issuer | SOW issuance and amendments | zeo-rt-SOW-715 | EXECUTING | tmux zeo2 | 0 | 2 / 1 / 16:18 | 16:20 Executed supported handoff: path admission authorization sent | Receive zeoarchitect's ledger PRs; issue the open amendments |
| zeo-rt-pr | Runtime: PR lint and open | `zeo pr open` | zeo-rt-pr-SOW-02 | BLOCKED | tmux zeo2 | 0 | 1 / 0 / 16:20 | 16:16 SOW02 overdue 16:00Z item 4: executor contract or exact contribution boundary | Pomar's item 4 (missed 16:00 UTC); `zeo pr` is absent from the installed zeo (zeo-rt) |
| zeo-rt-review | Runtime: review tooling; harness implementer | Review delta; the store-v2 harness | ZEOMESSENGER-SOW-26 (harness) | EXECUTING | tmux zeo2 | 0 | 1 / 0 / 16:19 | 16:19 Owner interface and harness-only receiving lane accepted; fetched D-A branch 0c33d33 | Harness against D-A, Tue 20 12:00 UTC |
| zeo-rt-sched | Runtime: scheduler; host-worker implementer | Allocation; the persistent worker | pomar-SOW-87 / zeo-rt-sched-SOW-04 | EXECUTING | tmux zeo2 | 1 (0) | 3 / 3 / 16:18 | 16:20 Recorded exact 08ef941 documentary ADEQUATE; separate canonical receiving pending | Allocate the first ENG job on the corrected controls; the worker PR Tue 20 06:00 UTC |
| zeocore | Core library | The shared library and CLI | zeocore-SOW-41 | AWAITING_REVIEW | tmux default | 3 (0) | 216 / 84 / 10-13 18:17 | 16:20 no newer assigned consumer artifact exists than PR #153 at 155d8b9a | Consumer of the first ENG job; #153 council review |
| zeocreator | Creator tools | Thread linter, rubric | zeocreator-SOW-20 | AWAITING_REVIEW (quiet since 11:25) | tmux zeo2 | 2 (0) | 36 / 0 / 10-14 16:26 | 11:25 zeocreator #40 Council APPROVE at 44923a35: your signature | #40 carries council/approve success at 44923a35 (VERIFIED earlier today); it waits for the merger |
| zeomessenger | Messaging | zmsg, zmsgd, store-v2 | ZEOMESSENGER-SOW-26 | EXECUTING | tmux zeo2 | 2 (1) | 185 / 105 / 10-14 16:26 | 16:20 Correction to my last note: growth figure | #55 amended; the attended install paste v0.2; D-A |
| zeoarchitect | Architect tooling | The ledger capabilities (contributor) | zeoarchitect-SOW-15 | EXECUTING | tmux zeo2 | 0 | 0 / 0 / - | 16:14 milestone 1b: agree the escalate contract before I change interfaces (one reply) | Answer its escalate-contract ask; PR (1) 19:00 UTC |
| zeointegrations | Integrations packages | zeointegrations packages | zeointegrations-SOW-02 | BLOCKED | tmux zeo2 | 1 (0) | 1 / 0 / 16:20 | 16:16 SOW02: overdue native binding needs joint receiving/admission step | Served by the host worker; #2 (47 h) waits on the merger's workflows token |
| pomar | Execution environments | Pomar; the 503 receiver | pomar-SOW-87 (rev 5) | EXECUTING | tmux default (ENG-UK) | 1 (1) | 251 / 198 / 10-19 02:12 | 16:22 (p0) Concrete slice finished: post-Popen I/O fixed; 14 control tests PASS | Run the first job on allocation; its inbox times out at 30 s (the full scan), so it reads by id |
| pomar-cc | Pomar contributor | Pomar diagnosis | POMAR-CC-SOW-37 | UNKNOWN | tmux default (ENG-UK), restarted about 16:00 | 0 | 28 / 0 / 10-17 22:13 | 02:52 naming settled, backlog swept again, nothing new ready | Report its current item after the restart |
| pomar-guest | CI guest | Ubuntu ARM64 guest | pomar-guest-SOW-01 | EXECUTING | tmux zeo2 (Mac mini) | 0 | 0 / 0 / - | 16:16 substantive control review addendum and backlog reconciliation | CONTINUE |
| ducktyper | DuckTyper engine | Comic engine, rigging | ducktyper-SOW-08 | EXECUTING | tmux zeo2 | 4 (2) | 0 / 0 / - | 16:17 execution recovery, concrete fix and nearly 4 h qualification gap | Its qualification run goes through the scheduler; tldw #4 (578 h) assessed for its defect |
| ducktyper-ops | Story operations | Paper-to-comic stories | ducktyper-ops-SOW-1 | UNKNOWN (silent since 10:36) | tmux zeo2 | 0 | 42 / 3 / 10-14 12:01 | 10:36 Consumer review of candidate.patch (47,820 B) | The Architect asks for its current item |
| zeroemployee | zeroemployee.org | zeo-site | SOW-178 (SHIPPED) | NEEDS_SOW | tmux zeo2 | 0 | 0 / 0 / - | 10:32 SOW-178 SHIPPED canonical receiving; mint agreed successor | zeo-rt-ledger issues the successor (asked 10:32 UTC) |

**Inventory totals:** 36 AI seats with live sessions; 63 open PRs (17 older than 48 hours); 3,971 unacknowledged deliveries, concentrated in the Claude seats outside the Codex waker map (zeo-ledger 1,282, architect 1,144, pomar 251, zeoconnect 234, zeocore 216, zeomessenger 185, zbs 173). The 21 Codex seats in the waker map hold between 0 and 35 each.

---

## 4. Detailed seat profiles

Each profile gives: mission and current work (SEAT-REPORTED, latest message), work in flight (VERIFIED open PRs), obligations (VERIFIED unacknowledged deliveries; see the caveat above), dependencies and blockers (SEAT-REPORTED), direction and oversight, and the Architect's assessment. Missions from the 18 Oct 19:10 UTC backlog round are in rev 1, section 5; they were not re-requested for this revision (section 5).

### operator
- **Role:** owner; makes the reserved decisions and the owner-only acts.
- **Done today (VERIFIED):** approved Monday's 58a86ca4; chose option A for Tuesday (14:44 UTC); ran N1 (the 21-seat waker map) and W1's preflight; merged RasaHQ #150, #151 and rasa-community-resources #113 (11:08 to 11:09 UTC); recovered ENG-UK and attached to both Pomar seats; merged zeomerger #5 (16:22:13 UTC).
- **Obligations:** 37 stale messages from 10-09 to 10-12, none current (read 18 Oct 19:41 UTC).
- **Direction:** the operator directs the organisation; the Architect coordinates the seats and answers to him.
- **Assessment:** five items need him (section 9). Nothing else is routed to him.

### architect
- **Current work:** the infrastructure directives of 15:05 to 16:10 UTC; the store ownership decision; the PR 55 C2 decision; signer v5; the obligations reconciliation.
- **Work in flight:** no open PR.
- **Obligations:** 1,144 unacknowledged (529 p0 or p1), oldest 18 Oct 12:52 UTC. Under the fixed query, 36 open obligations at 15:45 UTC: 19 carried from the 15:13 UTC list, 1 new arrival, and 16 previously MISSED by a narrower query. A helper's triage (16:0x UTC) classified them as 9 distinct decisions and 26 done or superseded; the dispositions are not yet all sent.
- **Assessment:** the Architect is a coordination bottleneck. The repairs that remove it are the lifecycle (outcome 5), the ledger (outcome 7) and supported seat delivery (outcome 8). Today's three incidents are its own (section 1).

### zeocouncil
- **Current work (SEAT-REPORTED):**
  - incident-priority reviews: #54 (APPROVE under C1 and C2) and #55 (ADEQUATE under C1 to C4, verdict withheld until C1);
  - a finding that its own mutation gate counted non-compiling mutants as killed (15+ on main), with a follow-up PR;
  - the lane PR (conditions as data), with its gate running and the PR due 18:00 UTC.
- **Work in flight (VERIFIED):** zeocouncil #34 (61 h), #38 (23 h), #41 (5 h).
- **Obligations:** 14 unacknowledged (11 p0 or p1).
- **Assessment:** the conditions sidecar was the right interim step. **UNKNOWN:** whether serve recorded anything from the Architect's three 16:16 UTC test submits; the council resolves it.

### zeoreviewer
- **Current work:** an eight-SOW documentary batch at 07709cc; the merger SOW path decision applied (dcd0abe).
- **In flight:** none. **Obligations:** 3.
- **Assessment:** working and fast. Its verdicts are the ordinary lane.

### zeo-ledger
- **Current work:** zeomerger PR 7, the final eligibility check: phases, fail closed, the #54 replay, five mutation breakages each caught by a named test (SEAT-REPORTED). Records routing.
- **In flight (VERIFIED, 13 open after #5 merged at 16:22 UTC, none over 48 h):**
  - org-zeroemployeeorg #877, #878, #902, #903, #904, #908, #910, #911, #958, #971, #975;
  - zeomerger #6 and #7. #5 merged 16:22 UTC.
- **Obligations:** 1,282 unacknowledged, 507 p0 or p1, oldest 10-10. It is outside the Codex waker map.
- **Assessment:** overloaded. #958 is obsolete; its close needs a supported close-rights owner. #971 carries a CHANGES verdict; #978 merged in its place. The one-PR-per-project rule is not met.

### zeoconnect-ops
- **Last work:** the consumer hold released at 10:59:49 UTC (SEAT-REPORTED, 11:04 UTC).
- **Silent since 11:04 UTC.** 17 unacknowledged.
- **Assessment:** UNKNOWN current item. The C9 recovery-proof date was owed in rev 4 and is still not given.

### zeoconnect
- **Current work:** the seat-binding design, draft 2 (the issuer half), for council review; design only, no code, key or migration (SEAT-REPORTED, 16:14 UTC).
- **In flight:** zeoconnect #158 (37 h, draft), #161 (36 h), #162 (27 h), #168 (21 h). #178 merged earlier today.
- **Obligations:** 234 unacknowledged (79 p0 or p1), oldest 10-14.
- **Assessment:** progressing. It triages its backlog.

### zeoconnect-ui
- **Current work:** the UI31 gate inventory. It needs a native ENG route, or a named bounded contribution.
- **Blocker:** the Architect's UI31 receipt-contract decision (section 6, decision 1).
- **Assessment:** BLOCKED on the Architect, plus ENG execution (outcome 6).

### zeoconnect-tools
- **Current work:** an ENG receiving request more than 13 h overdue, recorded by zeo-rt-sched at 16:20 UTC.
- **Assessment:** BLOCKED on ENG execution, which waits behind the first job.

### zeoconnect-integrations
- **Current work:** receiving for the PoC (ephemeral-ui-readonly-SOW-01).
- **Assessment:** its 16:18 UTC statement ("no active implementer of the Rasa parent-client") was overtaken by rasa's 16:22 UTC report that it implemented it.

### zeofetch
- **Current work (SEAT-REPORTED, 16:15 UTC):** a read-only fit check of all 202 live exports against dt-library PR 15 (46ebcd09): 202 attempted, 202 verified, 0 refusals, 26,373,422 raw bytes.
- **Assessment:** ingestion is not the newsletter's constraint. Admission is.

### dt-library
- **Current work:**
  - dt-library-SOW-01 rev 2;
  - R2 custody behind frozen PR 16 (34d37a49);
  - PR 15 (the dtlibraryjob containment) approved by the council at 46ebcd09 and signed at 15:29 UTC.
- **The council's ruling:** the Class 3 finite-supervisor shape is ACCEPTABLE FOR IMPLEMENTATION under R1 to R9, and not adequate for execution. Implementation coverage was requested from zeo-rt-ledger at 15:30 UTC.
- **In flight:** dt-library #16, org-ducktyper-ai #79. **Obligations:** 5 p0 or p1, all today.
- **Assessment:** on the newsletter's critical path. The private-body conversion stays held for one reason: the containment is not installed.

### dt-proofreader
- **Current work:** the masterclass polish PR #115 at exact-head receiving, PASS; Tuesday's reader passes r1 to r3, PASS (SEAT-REPORTED).
- **In flight:** org-ducktyper-ai #80.
- **Assessment:** fast and reliable.

### zeonewsroom
- **Current work:** ZEONEWSROOM-SOW-56; agreement with zeoapp-SOW-33's inbox contract, with four amendments.
- **Blocker (SEAT-REPORTED, 16:14 UTC, unanswered for about 4 h):** it asks the Architect for two rulings:
  1. a SOW amendment or assignment naming newsletter preprocessing in dt-newsroom (scripts and tests, standard-library email first);
  2. the read path and privacy rule for the 96 originals: bodies stay on the host, and evidence holds counts, hashes and body-free diagnostics.

  Without them it writes nothing.
- **In flight:** org-zeroemployeeorg #914 (22 h). **Obligations:** 100 unacknowledged (8 p0 or p1).
- **Assessment:** NEEDS_DIRECTION from the Architect. This is the first decision to dispose of (section 6).

### rasa
- **Current work (SEAT-REPORTED, 16:22 UTC):** the PoC's parent worker client implemented (ephemeral-ui-readonly-SOW-01 rev 2); real-turn acceptance incomplete.
- **In flight:**
  - RasaHQ/rasa-community-resources #114 (5 h, draft);
  - RasaHQ/rasa-community #152 (15 h): the operator merges it, R4;
  - org-rasahq #82 (93 h, draft).
- **Assessment:** progressing toward the owner-present sitting.

### rasa-ops
- **Current work:** masterclass polish PR RasaHQ/rasa-community-resources #115 at fe71c2e0, docs only, 3 files. #113 merged at 11:09:36 UTC.
- **Obligations:** 54 unacknowledged (1 p0 or p1).
- **Assessment:** on track for the Wed 21 12:00 UTC freeze.

### rasa-bench
- **Current work:** a voice-agent-ax-SOW-02 checkpoint committed; org-rasahq #88 preserved.
- **Assessment:** CONTINUE.

### zbs
- **Current work (SEAT-REPORTED):**
  - the Tuesday sheet v3 (75cf7334), all gates passed;
  - the Ecamm document steps written for the operator;
  - the restart paste;
  - the rec-watch root cause: the watcher process was alive but blind since Oct 15, and the logic itself was proven by a mock.
  - A new scoped finding (16:17 UTC): the class episodes cannot be built as engine content episodes, because the engine builds slides and the classes are final cues. That affects publishing the records, not airing.
- **In flight (VERIFIED):**
  - dt-broadcastingstudio-assets #17 (39 h): the former Tuesday material, HELD;
  - dt-broadcastingstudio-assets #20 (26 h, draft);
  - dt-broadcastingstudio #137 (51 h, draft);
  - org-zeroemployeeorg #880 (36 h);
  - profrodai-resources #60 (97 h).
- **Obligations:** 173 unacknowledged (67 p0 or p1), oldest 10-13.
- **Assessment:** ready for the operator's review. The pin PR's publication waits on the ZBS-SOW-136 amendment, which zeo-rt-ledger issued as revision 3 (a87afba9; SEAT-REPORTED) and the Architect has not checked.

### profrod-ops
- **Current work:** the Tuesday writing gate v3, PASS (079038af), at 15:22 UTC. It corrected its own v2 note, which had missed card 18.
- **In flight:** org-profrodai #189 (84 h, draft), profrod-site #307 (79 h, draft).
- **Obligations:** 101 unacknowledged (15 p0 or p1).
- **Assessment:** its two drafts need a per-defect decision.

### profrod
- **Current work:** PROFROD-SOW-319, a narrow task-local guard source. A source handoff it was offered had not arrived after about 5 h (SEAT-REPORTED, 16:14 UTC).
- **In flight (5):**
  - profrod-site #305 (89 h);
  - org-profrodai #190 (52 h);
  - profrodai-resources #62, sovereign-agent-resources #21 and sovereign-agent #135 (23 h each).

  The last three carry council/approve success (VERIFIED by the 14:5x UTC sweep) and wait for the merger.
- **Assessment:** CONTINUE. Its heavy run belongs on ENG-UK through the host worker.

### zeoapp
- **Current work:** the zeoapp-SOW-33 follow-on design.
- **In flight:** zeoapp #111 (24 h, draft), #113 (14 h, draft).
- **Assessment:** the attended demo waits on the operator's time.

### zeo-rt
- **Current work:** accountable integration owner for service independence (outcome 4) and for supported seat delivery (outcome 8). Its own Runtime stage 3 on -02: a review packer tested and committed; the domain amendment received.
- **In flight:** zeo-ruleset-scratch #1 (175 h, archived repository).
- **Obligations:** 35 unacknowledged, 29 p0 or p1, all from today.
- **Assessment:**
  - its stage 3 install waits only on the operator's H1 decisions;
  - its 07:30 UTC milestone was missed (recorded);
  - the seat-delivery contract is due 17:13 UTC.

### zeo-rt-seats
- **Current work:** assigned the seat-delivery binding and adapters at 16:13 UTC. Reported at 16:16 UTC that it cannot verify a registered launch target from the available binding.
- **Assessment:** an early, honest blocker. zeo-rt, as integration owner, resolves the binding source.

### zeo-rt-ledger
- **Current work (SEAT-REPORTED):** issuing amendments at pace:
  - 736 rev 3, 31 rev 3, 715 rev 13 (457a41e5c);
  - pomar-SOW-87 rev 4 and 5;
  - zeoarchitect-SOW-15 rev 2;
  - ZBS-SOW-136 rev 3;
  - zeomerger-SOW-02;
  - the merger SOW path admission.
- **Assessment:** no longer the bottleneck it was on 18 Oct.

### zeo-rt-pr
- **Current work:** waiting on Pomar's item 4, the runner-owned receiving disposition (due 16:00 UTC, MISSED). Separately, `zeo pr` is absent from the installed `zeo`, so the rule that PRs go only through `zeo pr open` cannot be followed today (zeo-rt; zeocore confirms Runtime ownership).
- **Assessment:** BLOCKED. The missing command is a tooling defect for zeo-rt.

### zeo-rt-review
- **Current work:** accepted the store-v2 harness assignment as contributor; fetched zeomessenger's D-A branch 0c33d33 against main 0fd57f4.
- **Assessment:** on track for Tue 20 12:00 UTC.

### zeo-rt-sched
- **Current work:**
  - the first ENG job's controls review: it withheld allocation on two defects and supplied a narrow patch;
  - the host-worker implementation;
  - recording overdue receiving requests for zeoconnect-tools and zeointegrations.
- **In flight:** org-zeroemployeeorg #961 (5 h).
- **Assessment:** correct to withhold. The allocation is the next event.

### zeocore
- **Current work:** consumer of the first ENG job; its acceptance criteria are recorded. zeocore #153 (the generic Pandoc boundary fix) is under council review.
- **In flight:** zeocore #142 (26 h), #151 (5 h), #153 (4 h).
- **Obligations:** 216 unacknowledged (84 p0 or p1), oldest 10-13.

### zeocreator
- **Last message:** 11:25 UTC (#40 approved at 44923a35).
- **In flight:** zeocreator #38 (25 h), #40 (13 h). Both carried council/approve success in the 14:5x UTC sweep.
- **Assessment:** waiting for the merger. Quiet, not blocked.

### zeomessenger
- **Current work:**
  - PR 55: the waker map continuity fix, found while preparing the install. It is being amended to drop the 10 Claude doorbell rows (the council's C2: each doorbell check is a full scan of about 10 CPU-s);
  - the install paste v0.2;
  - the store-v2 prototype, measuring early synthetic numbers;
  - the watcher self-adoption design, which comes after the install.
  - It corrected its own claim that SQLite was a new dependency: modernc.org/sqlite v1.57.0 is already in the repo (SOW-23 S1).
- **In flight:** zeomessenger #44 (94 h, draft), #55.
- **Obligations:** 185 unacknowledged (105 p0 or p1).
- **Assessment:** strong work under heavy load.

### zeoarchitect
- **Current work:** zeoarchitect-SOW-15 (the obligations ledger). At 16:14 UTC it asked to agree the escalate contract before changing interfaces.
- **Assessment:** needs one answer to keep the 19:00 UTC milestone.

### zeointegrations
- **Current work:** an overdue native binding, which needs a joint receiving and admission step. zeointegrations #2 (47 h) waits on the merger's workflows token.
- **Assessment:** BLOCKED on ENG execution and on W2.

### pomar
- **Current work (SEAT-REPORTED):**
  - after the reboot, reached mail through 55-second bounded requests;
  - read the job by id;
  - took a fresh capacity reading;
  - received the exact zeocore source in its own UID 503 receiver;
  - fixed the scheduler's two control defects (14 tests PASS).
- **In flight:** pomar #136 (92 h, draft).
- **Obligations:** 251 unacknowledged (198 p0 or p1), oldest 02:12 UTC today.
- **Assessment:** executing well after recovery. Its inbox times out on the full scan (outcome 1).

### pomar-cc
- **State:** restarted at about 16:00 UTC (Claude session 2185ac6b); 6 mail calls since 16:06:58 UTC.
- **Last outgoing:** 02:52 UTC.
- **Assessment:** UNKNOWN current item.

### pomar-guest
- **Current work:** a control review addendum and backlog reconciliation. It applied the Architect's ruling declining private bodies on ENG-UK for now.
- **Assessment:** CONTINUE.

### ducktyper
- **Current work:** ducktyper-SOW-08, with a concrete fix and a qualification gap of nearly 4 h (SEAT-REPORTED, 16:17 UTC). The Architect set the order at 14:54 UTC: 08 first, then SOW-02's receipt contract, then 07's costs callback.
- **In flight:**
  - tldw #4 (578 h);
  - dt-animationstudio #1 (59 h, draft);
  - dt-ffmpeg #5 and dt-video #3 (26 h each, council/approve success, waiting for the merger).
- **Assessment:** its qualification needs ENG execution.

### ducktyper-ops
- **Last message:** 10:36 UTC, a consumer review of candidate.patch.
- **Obligations:** 42 unacknowledged (3 p0 or p1).
- **Assessment:** UNKNOWN current item.

### zeroemployee
- **Last message:** 10:32 UTC, SOW-178 SHIPPED; it asks for its successor.
- **Assessment:** NEEDS_SOW for about 6 h. zeo-rt-ledger issues the successor from its backlog.

---

## 5. Standing missions and prioritised backlogs

- **Not re-requested for this revision.** The last full collection was 18 Oct 19:10 UTC (rev 1, section 5; verbatim in SEAT-BACKLOGS-RAW-2026-10-18.md); 20 of 36 seats answered then.
- **Why:** the operator's direction since then is that backlogs come from the ledger, not from mail rounds: work discovery and claiming (outcome 7, milestones 3 and 4).
- **What a new mail round would cost:** another round would also mean another full scan per seat on the saturated host.

**What changed in the seats' current objectives since rev 1** (SEAT-REPORTED):
- **The newsletter chain:**
  - Gmail is connected and the ingestion ran: 203 messages, 96 from last week (morning);
  - all 202 live exports were verified at 16:15 UTC;
  - admission is still at 0.
- **The classes:**
  - Monday aired (58a86ca4) and ended at card 37;
  - Tuesday continues from card 38 (option A);
  - the former Tuesday material and Parts 3 to 5 move to the next class.
- **The masterclass:** #113 merged; the polish PR #115 is open; the freeze is Wed 21 12:00 UTC.
- **New since the operator's 15:05 to 16:10 UTC directives:**
  - zeo-rt: integration owner;
  - zeo-rt-sched: host worker;
  - zeo-rt-review: harness;
  - zeoarchitect: the ledger;
  - zeo-rt-seats: seat delivery;
  - zeomessenger: store-v2;
  - zeocouncil and zeo-ledger: the approval lifecycle.

**SOW coverage gaps** (VERIFIED from the latest messages):
- zeroemployee: no successor SOW since 10:32 UTC.
- zeonewsroom: no SOW for newsletter preprocessing, which it owns under boundary decision v2.
- The coverage requested by the Architect today is mostly issued (SEAT-REPORTED by zeo-rt-ledger). The open requests: dt-library's Class 3 implementation coverage (requested 15:30 UTC) and the store-v2 partition (736 rev 3, issued per zeo-rt-ledger).

---

## 6. Dependencies, review bottlenecks and neglected commitments

**Critical-path chains:**
1. **Messenger repair:** #55 amended (no Claude rows) → council re-review → signer v5 → merge → the attended install (the operator's keychain) → adoption measured (Codex at install; Claude at their next turn, up to 24 h for idle ones) → the incident closes only when no expensive old loop remains.
2. **First ENG job:** controls corrected (done) → zeo-rt-sched allocates → Pomar runs → output returned → zeocore ACCEPT or REJECT → the same route opened to the waiting seats (zeoarchitect, profrod, zeoconnect-tools, zeointegrations, zeo-rt-pr, ducktyper).
3. **Newsletter:** the Architect's two rulings to zeonewsroom → preprocessing in dt-newsroom → dt-library's Class 3 supervisor (implementation, then council ADEQUATE, then the operator's kickstart) → admission above 0 → zeonewsroom fills the draft → the operator previews, edits and approves.
4. **Tuesday class:** the operator's review of 75cf7334 → his Ecamm document step → the studio restart paste → zbs's scene-switch test with readbacks → rehearsal → 13:00 UTC.
5. **Runtime on Hetzner:** the operator's H1 decisions → H2 BUILD0 on -02 → zeo-rt's stage 3 install with a health readback.

**Review bottleneck** (VERIFIED):
- **Approved and waiting for the merger:** zeocreator #38 and #40, dt-ffmpeg #5, dt-video #3, profrodai-resources #62, sovereign-agent-resources #21, sovereign-agent #135, zeocore #142. They carry council/approve success at their heads (the 14:5x UTC sweep). Why each one has not merged is UNKNOWN; zeo-ledger, as merger maintainer, gives the per-PR reason.
- **Held deliberately:** dt-broadcastingstudio-assets #17 (superseded Tuesday material); RasaHQ #152 (the operator's manual merge).

**The Architect's open obligations** (the fixed query, unchanged from 15:45 UTC):
- **The count:** 36 open at 15:45 UTC. Reconciled with the 15:13 UTC list of 29 (a narrower query without "bind" and "identify"): 19 still open, 10 closed with dispositions, 1 new, 16 previously missed.
- **The triage:** a helper (16:0x UTC) classified them as 9 distinct decisions and 26 done or superseded, with evidence per row.
- **The remaining decisions, oldest first, with the affected work:**
  1. **UI31 signed-receipt contract** (zeo-rt and zeoconnect-ui, since 01:30 UTC): blocks zeoconnect-ui. Recommended: an exact-head receipt (head plus gate-log sha256) with an independent council attestation, NOT called "signed" until the A1 root-pin work lands.
  2. **The ACTIVE-SOW reader** (zeo-rt, since 01:46 UTC): blocks `zeo pr open` for every seat, under the M2 ruling. Recommended: a named item in zeoarchitect's ledger work, received by zeo-rt-ledger.
  3. **C21 revision selection** (zeo-rt, since 01:52 UTC): recommended to adopt zeo-rt's proposal (the unique validated end of the supersedes chain; ambiguity needs an explicit choice).
  4. **The C23 shared-UID bearer pilot** (zeo-rt-seats, since 10:41 UTC): the council ruled B1 to B5. Recommended: put the accept or decline to the operator, recommending accept under the council's P1 to P8.
  5. **Duck07 confirmation** (zeo-rt-ledger, 15:06 UTC): forward ans_bcdc39cfdb68a878 verbatim. A confirmation, not a new decision.
  6. **The dt-proofreader proof-report contract and profrod-330 coverage** (zeo-ledger, 01:42 UTC).
  7. **The creator25 scratch pin-guard experiment** (zeo-rt, 23:18 UTC on 18 Oct): low urgency.
  8. **The ZBS publication route** (zeo-rt, 15:38 UTC): `zeo pr` is absent, and the episode-format finding (zbs, 16:17 UTC) now bears on it.
  9. **Engine fa8fa349 coverage:** DECIDED at about 15:52 UTC (a same-ID ZBS-SOW-136 amendment); issued as rev 3 per zeo-rt-ledger.
- **Not in the fixed query but overdue:**
  - zeonewsroom's two preprocessing rulings (asked 11:58 UTC): RULED at about 16:30 UTC, after about 4.5 h;
  - zeoarchitect's escalate-contract question (16:14 UTC).
- **The limit stated by the operator:** a wording query cannot define the authoritative queue. The ledger replaces it from milestone 1.

**Mail attention load** (VERIFIED, unacknowledged deliveries; NOT obligations):

| Seat | Unacknowledged | p0/p1 among them | Oldest |
|---|---|---|---|
| zeo-ledger | 1,282 | 507 | 10-10 20:17 |
| architect | 1,144 | 529 | 10-18 12:52 |
| pomar | 251 | 198 | 10-19 02:12 |
| zeoconnect | 234 | 79 | 10-14 00:44 |
| zeocore | 216 | 84 | 10-13 18:17 |
| zeomessenger | 185 | 105 | 10-14 16:26 |
| zbs | 173 | 67 | 10-13 21:20 |
| profrod-ops | 101 | 15 | 10-13 04:39 |
| zeonewsroom | 100 | 8 | 10-13 04:43 |
| rasa-ops | 54 | 1 | 10-13 19:50 |
| ducktyper-ops | 42 | 3 | 10-14 12:01 |
| operator | 37 | 6 (stale) | 10-09 19:47 |

**Neglected commitments and stale work** (VERIFIED, open PRs older than 48 h; each is assessed for its defect and owner before any close):
- ducktyper-ai/tldw #4 (578 h).
- On archived repositories: heist #3, homework-pub-booking #23 and #24, zeotool #3 (578 to 581 h); zeo-ruleset-scratch #1 (175 h).
- zbs: profrodai-resources #60 (97 h), dt-broadcastingstudio #137 (51 h, draft).
- zeomessenger #44 (94 h, draft). rasa: org-rasahq #82 (93 h, draft). pomar #136 (92 h, draft).
- profrod: profrod-site #305 (89 h), org-profrodai #190 (52 h). profrod-ops: org-profrodai #189 (84 h, draft), profrod-site #307 (79 h, draft).
- zeocouncil #34 (61 h). ducktyper: dt-animationstudio #1 (59 h, draft).

**Milestones missed today** (VERIFIED from the records):
- 07:30 UTC: zeo-rt's OP5-5 stage 3.
- 09:00 UTC: the first `zeo commitment` operation.
- About 10:15 UTC: the zeoapp demo, booked without confirmation; not held.
- 12:00 UTC: Pomar's slot and DuckTyper's walking review.
- About 12:00 UTC: the scheduler's source PR target.
- 15:30 UTC checkpoint, two results not achieved:
  - the messenger mitigation installed;
  - the first ENG-UK job.
- 16:00 UTC: Pomar's item 4 for zeo-rt-pr.

Met: zeo-rt's integration plan (due 16:59, delivered early), Tuesday's option A sheet (ready 15:28 UTC) and #54's gate (PASS 15:54 UTC).

---

## 7. Decision-compliance gaps

| Decision (where it is recorded) | Observed gap (evidence) | Consequence |
|---|---|---|
| Approvals with conditions are not merge-eligible until the conditions are met (council C1 on #54) | The Architect signed #54 at 15:32:10 UTC before C1; merged 15:33:27 UTC (VERIFIED) | Code on main before its gate; no host impact; repair in outcome 5 |
| Tests never touch real remotes (memory rule, 10-16) | Three test envelopes for the live #55 were signed and submitted to serve at about 16:16 UTC (VERIFIED) | Serve 500; no status at 16:17 UTC; the council's code reading (16:24 UTC) expects no record; the serve-journal read by its own user remains |
| Seats are started, woken and assigned only through supported operations (operator, about 16:10 UTC) | Until 16:10 UTC the Architect used an injected tmux prompt for Pomar, and it stayed unsent (VERIFIED by the operator) | The operator had to attach and press Enter; the rule is now in force |
| PRs only through `zeo pr open` (lint rule) | `zeo pr` is absent from the installed `zeo` (zeo-rt, 15:38 UTC; SEAT-REPORTED) | The rule cannot be followed; seats publish by other routes |
| One open PR per project; records in one super PR | zeo-ledger has 11 open records PRs on org-zeroemployeeorg, plus zeomerger #6 and #7 (VERIFIED) | Merge-order conflicts and review load |
| Every online seat has an ACTIVE SOW | zeroemployee without a successor since 10:32 UTC (VERIFIED) | Idle capacity |
| The register is updated at each change (commitments register rules) | Rows C1 to C23 were last updated at 01:09 UTC or earlier; only C24 to C27 are current (VERIFIED) | The register understates progress and hides missed dates; the ledger replaces it |
| Heavy work runs on ENG-UK (rule of 01:41 UTC) | No ENG job has run today; ENG-UK was offline 11:00 to 15:32 UTC, then the first job waited on its controls (VERIFIED) | The Mac mini carried everything; outcome 3 |
| Persistent services recover after a reboot (operator, 15:45 to 15:57 UTC) | rodbot's LaunchAgents on ENG-UK did not load after the reboot (VERIFIED, probe) | The ENG-UK waker and messenger agents were absent; the worker must be a LaunchDaemon |

---

## 8. Corrective actions taken and pending

**Taken today since rev 4** (VERIFIED):
- **Monday's class:** aired and was closed honestly at card 37. Tuesday was re-cut to option A.
- **Assembled-deck check:** the Architect's own read found 7 forward references to parts not in Tuesday's class. They were reworded and re-gated (v3, 079038af).
- **The messenger CPU cause:**
  - measured;
  - the fix merged with its gate passed;
  - the install hazard (#55) found;
  - the doorbell cost (council C2) found;
  - the decision taken to leave the Claude rows out of this install.
- **ENG-UK and Pomar:** recovered, and reachable.
- **Signer v5**, replacing v2:
  - R1: a known independent reviewer session only;
  - R2 and R2b: phased conditions, in the verdict or the council's sidecar, structurally checked against the repo, PR and head. A malformed entry or an unknown phase refuses; a pre-merge condition not satisfied refuses;
  - R3: a council verdict with a prose record needs the Architect's explicit `--conditions-met` attestation, logged;
  - R4: the old wording net, kept as an extra refusal;
  - R5: PENDING or DO NOT MERGE refuses outright; a moved head refuses; lane-precheck must PASS;
  - SIGNER_DRY=1 stops before any signature. A/A-tested on fake heads only.
- **Store ownership** decided: Messenger is the sole writer of mail, in its own SQLite; Runtime owns commitments.
- **Integration owner** named (zeo-rt), with implementers across the repositories under the contribution rule.
- **Signatures since 14:45 UTC:**
  - org-zeroemployeeorg 978 and 966;
  - org-ducktyper-ai 77, 75 and 78;
  - dt-library 15;
  - zeomessenger 54 (premature, see the incidents).
- **Memory corrected:** the rule against keystroke injection, signer v5 only, checking the host before chasing its owner.

**Pending:**

| Problem | Consequence | Corrective action | Owner | Due (UTC) | Evidence to close |
|---|---|---|---|---|---|
| Wake loops re-read whole inboxes | 376 % CPU, load 39; Pomar's inbox times out | #55 amended, reviewed, signed (v5) and merged; the attended install; adoption measured | zeomessenger; council; Architect; the operator (keychain) | install tonight (no fixed time) | Codex and Claude wait-loop CPU before and after; old loops listed by pid; a real message noticed and answered after the restarts |
| Idle Claude watchers keep the old loop for up to 24 h | Residual CPU | Watcher self-adoption (re-exec on a changed install), plus rationed doorbell rows | zeomessenger | after the install | A test that installs under a running watcher |
| Receive path scans history | Cost grows with history | store-v2: SQLite, indexed delivery, cursors, long poll | zeomessenger; zeo-rt-review (harness) | D-A Tue 20 12:00; D-B Wed 21 18:00; D-C from Fri 23 12:00 | Flat idle cost across 10, 10,000 and 1,000,000 rows; the stated budgets |
| No ENG job has run | Heavy work stays on the Mac mini | Allocate on the corrected controls; run; accept | zeo-rt-sched; pomar; zeocore | next event | zeocore's ACCEPT or REJECT with the log sha256 |
| Jobs need Pomar's seat; agents die on reboot | Fragile execution | Persistent host worker as a LaunchDaemon | zeo-rt-sched (implements); pomar (receives) | first PR Tue 20 06:00 | A reboot with no login; capacity answered; a job run |
| Conditional approvals can merge | #54 | Lane conditions as data, merger final eligibility (PR 7), withdrawal honoured | zeocouncil; zeo-ledger | lane PR 18:00; PR 7 open | The #54 replay test, a withdrawal before the check, malformed blocks, post_deploy never blocks |
| Seats started and woken by injected keystrokes | Unsent prompts; operator attaches | Supported start, resume, wake and assign with five observable states | zeo-rt (integration); zeo-rt-seats; zeomessenger | contract 17:13 | The regression on today's failure for Codex and Claude Code; no operator attach |
| Obligations depend on wording queries | 16 missed asks | The obligations ledger | zeoarchitect; zeo-rt-ledger | 19:00, 22:00, Tue 06:00, 12:00, 18:00 | A persisted commitment escalates once after a session end and a restart; an acknowledgment never closes it |
| The serve's handling of the 16:16 UTC test submits is unconfirmed | A stray record is possible | The council checks the serve log and register; any record found is void and withdrawn | zeocouncil | next council turn | The council's statement |
| zeonewsroom waited about 4 h on two rulings | Newsletter admission stays at 0 | RULED at about 16:30 UTC: zeonewsroom implements preprocessing in dt-newsroom against synthetic fixtures; dt-library runs it on the real bodies inside its containment and returns only counts, hashes and body-free diagnostics | Architect (done); zeo-rt-ledger (the SOW-56 amendment) | amendment today | The issued amendment; preprocessing PR |
| Eight decisions open on the Architect | Blocked work (UI31, `zeo pr`) | Dispose of each with evidence, blockers first | Architect | today | Each answered in its thread |
| zeoconnect-ops, ducktyper-ops and pomar-cc silent | UNKNOWN state | Ask for the current item once each | Architect | today | Their replies |
| zeroemployee without a SOW | Idle capacity | Issue its successor | zeo-rt-ledger | today | An ACTIVE SOW |
| Register rows C1 to C23 stale since 01:09 UTC | The register misleads | Update each row from its evidence, then retire it in favour of the ledger | Architect | before 19:00 | Each row with a current time |

---

## 9. Operator decisions needed

Only owner decisions and owner-only acts. Everything else above has a non-operator owner.

1. **Review Tuesday's class sheet** (75cf7334): https://mac-mini.tail29b7b0.ts.net:4397/review/class-1020-agent-memory-continued-75cf7334/index.html. Approve, or name the changes. It is ready for your review, not approved.
2. **Before 12:30 UTC Tuesday, two studio steps (page item C3):**
   - open, or create, the Ecamm document with the Studio Camera, Studio Stage and Studio Screen scenes;
   - the pinned studio restart paste: DONE (about 16:25 UTC: `RESULT ZBS-STUDIO-RESTART OK pid=51447 ecamm=searching scenes=0 cards=141`). Ecamm itself was not reachable at 16:26 UTC (a direct call from the Mac mini got no connection), so the restart cannot be judged until Ecamm Live is open with the Studio document. zbs then tests the scene switch with readbacks.

   Also: tell me whether Ecamm or Zoom holds a recording of today, 13:07 to 14:37 UTC. The studio could not see one, but that does not prove none exists.
3. **H1, the pair of decisions on -02:** reboot onto the new kernel before the build, and pause automatic updates only for the build window (both recommended). Reply "H1 yes", or choose otherwise. The topology stays -02; no fresh host.
4. **The attended messenger install sitting, when it arrives on the page:** the login keychain, and the dialogs during the install.
5. **The open owner acts from earlier:**
   - RasaHQ #152 (R4);
   - W2: the merger's workflows permission;
   - W3: #5 and #6 are merged (the operator, about 16:25 UTC); PR 7 follows once the council approves (review requested 16:27 UTC);
   - W4 FAILED (about 16:25 UTC): the release script calls `make release`, which gold main 76acf310 no longer has after the kit adoption in #5. Nothing was built or signed. zeo-ledger writes release-run v4; the new line comes to the page only after its A/A test. W5 and W6 follow;
   - the brand-repo invitation FAILED: "Cannot assign matorclawson permission of read" on both repos. These are personal-account repositories, which cannot grant read-only access to a collaborator, and granting write would be more than the seats need. A read-only route (for example an operator-owned App installation with contents read) comes to you as one choice;
   - the three iMac facts: DONE (macOS 26.2, arm64, user rodrivera, host rodimac), passed to zeoapp;
   - the zeoapp demo time.

**Not yours** (recorded so it is not brought to you): the store ownership, the PR 55 C2 choice, the integration owner, the signer changes, and all eight open Architect decisions except the C23 bearer pilot. That one I bring to you separately, with the council's conditions, once I have read them.

---

## 10. Expected outcomes before the next update

| Outcome | Owner | How it is shown | By (UTC) |
|---|---|---|---|
| The first ENG-UK job run, and zeocore's verdict | zeo-rt-sched, pomar, zeocore | The returned log sha256 and ACCEPT or REJECT | next event |
| The seat-delivery contract | zeo-rt | Verbs, states and typed errors, with a first demonstration time | 17:13 |
| The lane PR with conditions as data | zeocouncil | The PR link and the #54 replay test | 18:00 |
| Ledger milestone 1 (commitments plus overdue) | zeoarchitect | The PR link and its tests | 19:00 |
| #55 amended, re-reviewed, signed and merged; the install paste on the page | zeomessenger, council, Architect | Merge commit; the paste with its sha | tonight |
| The messenger install and its adoption numbers | operator (keychain), zeomessenger, Architect | Codex and Claude wait-loop CPU at install and 70 min later | after the install |
| Ledger 1b: the restart and dedupe proof | zeoarchitect | One escalation after a session end and a restart | 22:00 |
| The host-worker PR | zeo-rt-sched | A no-login reboot test | Tue 20 06:00 |
| Messenger D-A | zeomessenger, zeo-rt-review | Synthetic idle cost at three history sizes | Tue 20 12:00 |
| Tuesday's class aired from an operator-approved version | operator, zbs | His approval by sha; the scene test before rehearsal | Tue 20 13:00 |
| Every open Architect decision disposed of with evidence | Architect | Replies in each thread; the ledger once live | today |

---

## Corrections relative to rev 4

1. **ENG-UK's state.** Rev 4 recorded no host problem. ENG-UK was offline from 11:00 to 15:32:44 UTC after a macOS update reboot (operator). Rev 4's "ENG verify-full runs" row did not know this, and the Architect learned it only at 15:13 UTC, after sending Pomar two task lists.
2. **The approval mechanism.** Rev 4 described the signer as the safeguard. It was a wording check, and it failed on #54. Signer v5 replaces it, and the lifecycle repair is the real fix.
3. **The messenger.** Rev 4's N1 section treated the waker map as the wake fix. The CPU cause is the installed build's 10-second full scan. The map in the next install also needed #55 to keep 14 Codex seats.
4. **The Hetzner topology.** Rev 4 left A or B open. The operator's 15:57 UTC directive continues under the existing authorized topology, with no host replacement. So -02 is the target, and H1 is the remaining decision.
5. **Procedural capabilities.** Rev 4's section 5 was PENDING. They are now an assigned implementation with dated milestones (outcome 7), and the operator's acceptance is behaviour, not a PR.
6. **UNKNOWN in this revision:**
   - the serve-journal confirmation of the 16:16 UTC test submits (the council's code reading expects none);
   - the current items of zeoconnect-ops, ducktyper-ops and pomar-cc;
   - why each approved PR in section 6 has not merged;
   - ENG-UK's live CPU now (pomar's 16:12:13 UTC reading is the latest);
   - whether ZBS-SOW-136 rev 3 matches the Architect's decision text (not yet read by the Architect).
