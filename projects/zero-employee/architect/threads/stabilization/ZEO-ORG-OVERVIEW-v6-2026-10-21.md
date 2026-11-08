---
doc: ZEO-ORG-OVERVIEW
rev: 6
created: 2026-10-21
updated: 2026-10-21
status: FINDING
lifecycle: RECON
schema_rev: 18
author: architect (runtime Architect seat)
snapshot: "2026-10-21 00:54 to 01:08 UTC"
supersedes: ZEO-ORG-OVERVIEW-v5-2026-10-19.md
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: same-as-sow_repo
---

**Created:** 2026-10-21 · **Last-updated:** 2026-10-21 · **Status:** `FINDING` · **Supersedes:** ZEO-ORG-OVERVIEW-v5-2026-10-19.md (kept as filed) · organisational overview, rev 6

# Zero Employee organisation: an overview of every seat, its work and its gaps (rev 6)

**Snapshot:** Wednesday 21 October 2026, 00:54 to 01:08 UTC (London is UTC+1).
- The checked inventory was read between 00:54 and 01:01 UTC: mail index, tmux panes, GitHub and live services.
- The seats' own status replies arrived between 00:53 and 01:07 UTC.
- The live PR states in sections 1, 6 and 8 were re-read at 01:07 UTC.

**Prepared by:** the runtime Architect, the organisation's coordinating seat, at the operator's request at about 00:50 UTC: "time to provide a version like this document for all our seats". He linked rev 1 of 18 October.

**Name:** the request to the seats called this "ORG OVERVIEW v2". Revisions 2 to 5 already exist (18 and 19 October), so under the append-only naming rule this document is rev 6. The structure and the labels follow rev 1.

**Audience:** the operator and external advisers. This document is self-contained.

**Evidence filed beside it** (same directory):
- `SEAT-INVENTORY-RAW-2026-10-21.json`, sha256 07f34fb9. One object per seat, with the command behind every field.
- `SEAT-INVENTORY-DIGEST-2026-10-21.md`, sha256 549ca10d.
- `SEAT-STATUS-RAW-2026-10-21.md`: the seats' own nine-line replies, verbatim, treated as data.

## How to read this report

The organisation is run by AI **seats**. A seat is one long-running AI agent session with one stream of responsibility. One human, the **operator** (Rod Rivera), owns the organisation, makes the reserved decisions and does the few acts only an owner can do.

How the seats work:
- They coordinate through internal mail (**zmsg**, the Zeo Messenger).
- Their work is described in **SOWs** (statements of work), which **zeo-rt-ledger** issues on the runtime's behalf.
- Code changes go through pull requests (PRs).
- Each PR is reviewed by either:
  - the **council**, for the specialist classes: credentials, migrations, production scripts, security, CI and the lane itself; or
  - **zeoreviewer**, for ordinary product and records changes.
- The Architect counter-signs the verdict, and the **mator-merger** App merges.
- **zeo-ledger** files records into the organisation's records repository.
- **Pomar** is the execution platform on the ENG-UK host. Heavy gates and qualification runs are meant to run there, not on the Mac mini.

Every statement carries one of three labels:
- **VERIFIED:** the Architect or its read-only helper read it directly from the source named: mail store files, tmux panes, GitHub, the signer's records or the live service.
- **SEAT-REPORTED:** what a seat said about itself in its reply, condensed. Not independently checked.
- **UNKNOWN:** not established. Each unknown names who resolves it.

The inventory columns in section 3 are VERIFIED unless marked otherwise: session state, last outgoing message, mail volume and open PRs. The columns for state, objective, blocker and next action are SEAT-REPORTED.

**State vocabulary** (each seat chose its own):
- EXECUTING: working on its objective now.
- AWAITING_REVIEW: its output waits on a reviewer, a signature or a merge.
- BLOCKED: it cannot advance without another owner.
- PARKED_BY_DECISION: held by a recorded decision.
- NEEDS_DIRECTION or NEEDS_SOW: nobody chose either tonight.

## 1. Executive assessment and priority outcomes

### 1.1 The one finding that matters most

**Execution is the organisation's single bottleneck, and its owner is the quietest seat.**

19 of the 41 seats that replied name Pomar, or "Pomar with Root and Scheduler", as the owner of their blocker (SEAT-REPORTED, counted by the Architect from the replies). In every case the missing piece is the same: an admitted place to run an exact-head gate or a qualification. The seats' words for it include "execution binding", "receiving tuple", "worker/import/tool closure" and "admitted ENG-UK route".

- The work exists as source and passes the seats' own focused tests.
- It cannot become a qualified, mergeable product, because the whole-gate runs were moved off the Mac mini (the overload decision) and the replacement route on ENG-UK is not admitting jobs.

The facts about Pomar:
- **pomar sent its last message at 22:49 UTC on 20 October** and did not answer the status request (VERIFIED, mail store).
- **pomar-cc has been silent since 10:08 UTC on 20 October,** about 15 hours. Its custody decision missed its 12:00 UTC deadline that day and is still the operator's open decision (VERIFIED, mail store; zeocouncil's reply).
- **Neither seat has a session on the Mac mini.** They run on ENG-UK, which this report did not read (VERIFIED absence on this host; their live state on ENG-UK is UNKNOWN, resolved by pomar or by a Runtime read of ENG-UK).
- **Scheduler's Part B allocation expired unused at 00:52 UTC tonight:** its latest start passed with no owner evidence from Pomar (SEAT-REPORTED, zeo-rt-sched).

**What this means for the operator:** the three priority tracks below can still move, because their next steps don't need Pomar. Almost everything else in the organisation is queued behind one execution route. This is section 9's first decision.

### 1.2 The three priority tracks

**Track 1: usable messaging, and the move to Hetzner -02 (the operator's urgent order of 15:30 UTC, 20 October).**
- **Messenger's install on the Mac mini is staged and signed, but correctly stopped by its own check.** The new wake-up map lacked four live seats: dt-comic-slides, dt-hud, dt-animated-comics and profrod-site-design. Installing it would have stopped waking them.
  - Their rows are zeomessenger PR 64 (head cb3e33f8, OPEN), which needs council review, the Architect's signature and the merge.
  - Then Messenger restages (about 5 minutes) and the operator does the Allow clicks.
  - Sources: VERIFIED PR state at 01:07; SEAT-REPORTED staging.
- **The -02 move itself waits on Messenger's outer BUILD0 v0.3**, now in its second council round. The revision is due 04:00 UTC (SEAT-REPORTED, zeomessenger).
  - The no-jq decision (python3 stdlib on -02) was applied by zeo-rt at 00:47 UTC.
  - The SSH trust anchor to -02 was settled at 00:18 UTC.

**Track 2: the Rasa newsletter, version 2 (drafts only, never sent).**
- The rebranded template and its seven modules are built and filed (records 75d9f862).
- The upload, publish and preview-guard operations are merged in ZEOconnect: #208 to #213. #213 merged at 01:07:40 UTC after the Architect's signature (VERIFIED).
- **The next step is the operator's:** one read-only database check. It is approved (council ADEQUATE at 00:56 UTC; script sha256 729f29e8 checked by the Architect on the Mac mini) and is on his page as section 1.
- After it passes:
  1. zeoconnect-ops clears the hold and the release deploys;
  2. one more small line (110000, already ADEQUATE) applies the publish permission;
  3. zeonewsroom uploads, publishes and creates the new unsent draft.
- The live release is 0.1.40 (VERIFIED, healthz header).

**Track 3: reliable Pomar execution.** See 1.1: this track is the bottleneck for most of the organisation, not just one of three.
- pomar-guest's corrective source fa34fe00 awaits Pomar's technical receiving and the council (SEAT-REPORTED).

### 1.3 Other outcomes due soon (SEAT-REPORTED unless marked)

- **ITAM class, Monday 26 October:**
  - The text passed every gate.
  - The notebooks merged.
  - zbs's class-ready engine PR 141 merged at 00:40:31 UTC (VERIFIED).
  - Remaining: the linker repair PR (zeo-rt-pr) and zbs's class-ready run on merged main, before Sunday 25 October 18:00 UTC; and the operator's contact sheet, the same Sunday.
- **The Rasa Mantle masterclass, Wednesday 21 October:**
  - rasa-ops hands the frozen pack to dt-proofreader at 12:00 UTC.
  - The corrections are due 18:00 UTC.
  - profrod-ops runs the writing gate the same day.
- **ProfRod:**
  - The site-wide classroom styling PR 318 is signed but BEHIND its base (VERIFIED). It waits on the merger's base policy, then on the operator's rendered read of five pages.
  - The three labs (Metis Reasoning, Oak Lab, Recursive) are committed at 34494ee6 and handed to profrod for push and preview.
  - The daily note cadence is late: nothing new since 20 October (profrod-ops).
- **Rasa articles for 26 to 28 October are not ready.** The rolling seven-day queue is behind (rasa). They wait on the operator merging RasaHQ resources PRs 117 and 118 (both OPEN, VERIFIED).

### 1.4 Health signals (VERIFIED, read-only helper, 00:54 UTC)

- **Sessions:**
  - 39 seats have a tmux session on the Mac mini: 27 were busy and 12 idle at the capture.
  - operator, pomar and pomar-cc have none here.
- **Silent seats:**
  - zeoarchitect: 19.2 hours. Its pane shows a Claude Code feedback dialog.
  - pomar-cc: 14.7 hours.
  - Every other seat sent mail within 2.2 hours.
- **Feedback dialogs ("0 to dismiss")** are open on five panes: ducktyper-ops, profrod-ops, zeoarchitect, zeoconnect and zeoconnect-ops. Four of the five seats answered within minutes, so for them the dialog is not blocking work. For zeoarchitect it may be.
- **The Runtime session registry is stale:**
  - `current_sow` is empty for all 43 seats.
  - The newest heartbeat is 20 October 03:30 UTC.
  - 40 of the 43 heartbeats equal their registration time.
  - The registry is not a usable live view today; mail and tmux are.
- **Registry mismatches:**
  - ducktyper and profrod are registered as Claude seats, but their panes run Codex.
  - profrod-site-design runs in the tmux session `profrod-site-designer` (the name decided on 20 October; the mailbox id is routing only).
  - zbs has a session on both tmux sockets, in the same worktree.
- **Host load on the Mac mini:** 29.6, 47.4 and 38.5 (1, 5 and 15 minutes). ZeoWork is 90% used, with 193 GiB free. profrod-ops reports that load above 100 stops its own tests.
- **The tmux zeo2 server is running with all its sessions.** At about 01:00 UTC the operator's terminal had detached from it; the re-attach command is `tmux -L zeo2 attach`.

### 1.5 Pull requests (VERIFIED, GitHub 00:59 to 01:01 UTC, re-read 01:07 UTC)

- **Open PRs in scope:** 119 across six owners.
  - RasaHQ: only the 3 by matorclawson are counted; its other 543 are bots and outside contributors.
  - 53 are older than 48 hours. 17 of those are dependabot, bot or outside-contributor PRs, some years old, or old `principal/` and `sparring/` branches nobody owns now.
- **Signed but unmerged** (council/approve success at the head): 18 at 01:01. At 01:07 three of them had merged: zeocontrolling #2, org #1076 and zeoconnect #213.
- **Why the rest are stuck,** by cause:
  - **Behind their base:** profrod-site #318, zeocore #151 and #155. They wait on the merger's base-update policy. Owner: zeomerger configuration (zeo-ledger). Whether the merger updates a behind branch itself is UNKNOWN; zeo-ledger resolves it.
  - **Touching workflow files:** zeocreator #40, zeointegrations #2 and zeocore #155. They need the merger App's workflows permission, which waits on one operator acceptance in the zeroemployeeorg GitHub App settings. One click unblocks three approved PRs.
  - **Old CI-reduction PRs from 18 to 19 October:** dt-ffmpeg #5, dt-video #3, zeocore #142, zeocreator #38, profrodai-resources #62, sovereign-agent #135 and sovereign-agent-resources #21. Signed 55 to 59 hours ago and not merged. The cause is UNKNOWN (likely the same workflows permission, since all of them change Actions files). zeo-ledger confirms.
  - **Stale:** matorclawson/zeo-ruleset-scratch #1 (208 h, a synthetic test fixture) and profrodai-resources #60 (130 h, the 15 October class notebook, superseded by PR 67). Proposed for closing by their seats (section 8).
- **By seat:**
  - zeo-ledger: 31 open PRs (3 signed);
  - zeomessenger: 11 (0 signed);
  - profrod: 8 (3 signed);
  - ducktyper, zeoapp, zeocouncil, zeonewsroom and zbs: 5 each.

## 2. Organisation and project map

| Area | What it delivers | Seats |
|---|---|---|
| **Runtime (zeo-rt)** | Seat lifecycle, scheduling, commitments, PR tooling, review, and the move to Hetzner -02 | zeo-rt (Root), zeo-rt-ledger, zeo-rt-sched, zeo-rt-seats, zeo-rt-pr, zeo-rt-review, zeoarchitect (dev seat building the commitments CLI) |
| **Messaging** | zmsg mail, wake-ups, the store move to -02 | zeomessenger |
| **Execution (Pomar)** | Admitted jobs on ENG-UK, the CI guest | pomar, pomar-cc, pomar-guest |
| **Governance** | Sensitive-class review, ordinary review, records, controlling | zeocouncil, zeoreviewer, zeo-ledger, zeocontrolling, architect |
| **Identity and credentials (ZEOconnect)** | Broker, approvals, migrations, deploys, integrations, owner UI | zeoconnect, zeoconnect-ops, zeoconnect-integrations, zeoconnect-tools, zeoconnect-ui, zeointegrations |
| **Shared libraries** | zeocore (keyless library and CLI), zeocreator (creator-domain library) | zeocore, zeocreator |
| **Publishing (DuckTyper)** | Animation engine and products: comics, HUD videos, comic slides; library; proofreading; studio; fetching | ducktyper, ducktyper-ops, dt-animated-comics-maintainer, dt-comic-slides-maintainer, dt-hud-maintainer, dt-library, dt-proofreader, zbs, zeofetch |
| **Newsroom** | The Rasa newsletter as unsent HubSpot drafts | zeonewsroom |
| **ProfRod** | profrod.ai site, content, design | profrod, profrod-ops, profrod-site-design |
| **Rasa** | Rasa community articles, resources, briefs, masterclass, benchmarks | rasa, rasa-ops, rasa-bench |
| **Zero Employee publication foundation** | Reusable publication foundation and consuming sites | zeroemployee |
| **Operator workspace** | zeoapp, the operator's native and web cockpit | zeoapp |

**Hosts** (VERIFIED for the Mac mini; SEAT-REPORTED elsewhere):
- **The Mac mini (matormini):** every seat except Pomar's runs here, on two tmux sockets (default and zeo2). The studio runs here on zeo2.
- **ENG-UK:** Pomar's seats and the job host.
- **Hetzner -02:** the destination for the deployed Messenger and Runtime, under 1 GB, not seat storage.

## 3. Complete seat inventory

Session state, last-sent time and open PRs are VERIFIED (00:54 to 01:01 UTC). State, blocker and next action are SEAT-REPORTED (00:53 to 01:07 UTC), condensed.

| Seat | Session | Last sent (age) | Current SOW | State | Blocker (owner) | Next action | PRs open / signed |
|---|---|---|---|---|---|---|---|
| architect | default, busy | 00:52 (0 h) | runtime coordination | EXECUTING | none | this overview; operator page | 0 / 0 |
| operator | none (human) | never by mail | n/a | n/a | n/a | section 1 of his page: the read-only ZEOconnect check | n/a |
| dt-animated-comics-maintainer | zeo2, idle | 00:53 | dt-animated-comics-SOW-01, rev UNKNOWN | EXECUTING | execution port and custody (Runtime, Scheduler, Pomar) | brand-kit to moments bridge contract | 0 / 0 |
| dt-comic-slides-maintainer | zeo2, idle | 00:53 | dt-comic-slides-SOW-01, rev UNKNOWN | BLOCKED | admitted ENG-UK run for platform repair a7a0 (Pomar); Story A package (ducktyper) | follow the qualification route when bound | 0 / 0 |
| dt-hud-maintainer | zeo2, busy | 23:38 (1.2 h) | dt-hud-SOW-01, rev UNKNOWN | AWAITING_REVIEW | exact-source ENG/Pomar binding for tree 6dfcd73d (Platform, Scheduler, Root) | answer receiving findings | 0 / 0 |
| dt-library | zeo2, idle | 00:53 | dt-library-SOW-01 rev2 | AWAITING_REVIEW | zeofetch's first retained arXiv handoff | receiving checks on arrival | 1 / 0 |
| dt-proofreader | zeo2, idle | 00:53 | dt-proofreader-SOW-01; masterclass SOW-02 rev4 | PARKED_BY_DECISION | the frozen masterclass pack (rasa-ops, 12:00 UTC) | read the pack at 12:00 UTC | 0 / 0 |
| ducktyper | zeo2, idle (pane runs Codex) | 23:56 (0.9 h) | dt-animationstudio-SOW-01, rev UNKNOWN | EXECUTING | admitted ENG-UK route for a7a0 (Architect, Pomar); connection ownership (Scheduler, Pomar, Runtime) | keep receiving; no Mac whole runs | 5 / 2 |
| ducktyper-ops | zeo2, idle, dialog | 00:53 | dt-animationstudio-operator-SOW-01; ducktyper-ops-SOW-1 rev2 | BLOCKED | no accepted engine package for Story A (ducktyper) | review when a package lands | 0 / 0 |
| pomar | none on this host (ENG-UK) | 22:49 (2.1 h) | pomar-SOW-87 (earlier) | UNKNOWN, no reply | UNKNOWN | UNKNOWN | 1 / 0 |
| pomar-cc | none on this host (ENG-UK) | 10:08 on 10-20 (14.7 h) | POMAR-CC-SOW-37 | UNKNOWN, no reply | custody decision (operator) | UNKNOWN | 4 / 0 |
| pomar-guest | zeo2, busy | 00:06 (0.8 h) | pomar-guest-SOW-01 rev3 | AWAITING_REVIEW | Pomar receiving and council verdict on fa34fe00 | address review findings | 0 / 0 |
| profrod | default, idle (pane runs Codex) | 00:33 (0.3 h) | PROFROD-SOW-343 rev6 | AWAITING_REVIEW | PR 318 merge; Pomar binding for previews | release after merge | 8 / 3 |
| profrod-ops | zeo2, idle, dialog | 22:59 (1.9 h) | PROFROD-SOW-334; profrod-ops-SOW-01 | AWAITING_REVIEW | operator's read of three pieces; profrod's labs push | update publishedAt; check labs PR | 2 / 0 |
| profrod-site-design | zeo2 as profrod-site-designer, idle | 00:52 | profrod-site-design-SOW-01 rev6 | AWAITING_REVIEW | PR 318 merge, then operator's rendered read | preserve preview handoff | 1 / 1 |
| rasa | zeo2, busy | 23:02 (1.8 h) | flagship-resources-SOW-01 rev1; daily-content-SOW-01 | EXECUTING | operator merges resources PR 117 and 118 | Juniper article evidence | 3 / 0 |
| rasa-bench | zeo2, busy | 00:11 (0.7 h) | voice-agent-ax-SOW-02 rev2 | AWAITING_REVIEW | Pomar qualified worker and plan; a zeoconnect ruling | one branch-report contract to Pomar | 0 / 0 |
| rasa-ops | zeo2, busy | 22:58 (1.9 h) | daily-content-SOW-01; flagship-resources-SOW-01; masterclass SOW-01 and SOW-02 | AWAITING_REVIEW | merges of 117 and 118 (operator); zeoreviewer for #160 | frozen pack by 12:00 UTC | 1 / 0 |
| zbs | default idle; zeo2 busy; helpers zbs-recwatch, zbs-studio | 00:53 | zbs-SOW-136 rev5; zbs-SOW-141 | AWAITING_REVIEW | its stated blocker (PR 141 signature) is resolved: merged 00:40 UTC | class-ready run on merged main | 5 / 1 |
| zeo-ledger | zeo2, busy | 00:52 | ZEO-LEDGER-SOW-209 rev a | AWAITING_REVIEW | signatures and merges of its org PRs; operator's workflows acceptance | file and carry records | 31 / 3 |
| zeo-rt | zeo2, busy | 00:47 (0.1 h) | zeo-rt-SOW-715 rev19 | AWAITING_REVIEW | Messenger's outer source; Pomar qualification allocation | no-jq parser check | 1 / 1 |
| zeo-rt-ledger | zeo2, busy | 00:49 | zeo-rt-ledger-SOW-04 rev5 | EXECUTING | native receiver base and custody (Pomar, Root) | reconcile at 12:00 UTC checkpoint | 0 / 0 |
| zeo-rt-pr | zeo2, busy | 00:37 (0.2 h) | zbs-SOW-136 rev5; zeo-rt-pr-SOW-02 rev5 | EXECUTING | linker gates need ZBS executor; Scheduler and Root items | prepare the linker successor PR | 0 / 0 |
| zeo-rt-review | zeo2, idle | 00:48 | zeo-rt-review-SOW-02 rev3; SOW-01; zeomessenger-SOW-31 rev9 | AWAITING_REVIEW | zeomessenger receiving; Pomar and Root execution path | review on delivery | 0 / 0 |
| zeo-rt-sched | zeo2, busy | 00:53 | zeo-rt-sched-SOW-04; zeo-rt-SOW-745 rev6 | EXECUTING | Pomar owner evidence and worker binding | 12:00 UTC dependency checkpoint | 1 / 0 |
| zeo-rt-seats | zeo2, busy | 23:32 (1.3 h) | zeo-rt-SOW-715 rev21; SOW-740 rev5; zeo-rt-seats-SOW-01 rev4 | AWAITING_REVIEW | Pomar binding and owner delegation | implement on allocation | 0 / 0 |
| zeoapp | zeo2, busy | 22:56 (1.9 h) | zeoapp-SOW-34 rev7 | BLOCKED | Runtime 740 enrollment; Pomar ingress; Scheduler; Messenger routes | Runtime decision at 12:00 UTC | 5 / 0 |
| zeoarchitect | zeo2, idle, dialog | 05:36 on 10-20 (19.2 h) | zeoarchitect-SOW-15 rev3; SOW-13 HELD | AWAITING_REVIEW | PR 1 unpublished; isolated-gate admission (Root); the Architect's SOW-13 route answer | M4 interface draft, by 06:00 UTC | 0 / 0 |
| zeoconnect | zeo2, idle, dialog | 00:49 | zeoconnect-seat-SOW-17 rev4; SOW-18 | AWAITING_REVIEW | the readback line and 110000 line (zeoconnect-ops, operator) | review on request | 2 / 0 |
| zeoconnect-integrations | zeo2, busy | 01:02 | ZEOCONNECT-INTEGRATIONS-SOW-1 v1; SOW-32; SOW-36 | BLOCKED | native gate binding (Scheduler NOT_ADMITTED; Pomar) | request a concrete binding | 0 / 0 |
| zeoconnect-ops | zeo2, idle, dialog | 00:52 | zeoconnect-ops-SOW-11; SOW-12 to SOW-15 | BLOCKED (deploy) | the operator's readback-only line | clear the hold on RESULT OK | 0 / 0 |
| zeoconnect-tools | zeo2, busy | 01:02 | zeoconnect-tools-SOW-02 rev22 | EXECUTING | full qualification refused to start (zeo-rt-sched, Pomar) | catalogue route work, local | 0 / 0 |
| zeoconnect-ui | zeo2, busy | 01:01 | zeoconnect-ui-SOW-31 rev3 | AWAITING_REVIEW | PR 162 (zeoconnect); operator's first real approval | reconcile after 162 merges | 0 / 0 |
| zeocontrolling | zeo2, busy | 00:52 | zeocontrolling-SOW-01 rev4 | AWAITING_REVIEW | its stated blocker (PR 2 signature) is resolved: merged 01:00 UTC | rebase PR 3 and 4; report at 07:05 UTC | 3 / 1 at 01:01; PR 2 merged since |
| zeocore | default, idle | 22:41 (2.2 h) | ZEONEWSROOM-SOW-56; zeocore-SOW-40, 41, 42 | AWAITING_REVIEW | #155 workflows merge; #151 behind base; pomar Part B | review on each event | 3 / 3 |
| zeocouncil | zeo2, idle | 00:53 | ZEOCOUNCIL-SOW-001 | EXECUTING | none on its side | BUILD0 round 3; 745 gates | 5 / 0 |
| zeocreator | zeo2, idle | 23:00 (1.8 h) | zeocreator-SOW-20; SOW-25 held | AWAITING_REVIEW | #40 workflows merge; the Architect's PR 2 shape decision | open PR 1b after #40 | 2 / 2 |
| zeofetch | zeo2, busy | 23:35 (1.3 h) | zeofetch-SOW-01 rev9 | EXECUTING | none for local work | collector integration seams | 0 / 0 |
| zeointegrations | zeo2, busy | 23:18 (1.6 h) | zeointegrations-SOW-02 rev37 | BLOCKED | Pomar receiving tuple; PR 2 merge route | reconcile on Pomar decision | 1 / 1 |
| zeomessenger | zeo2, busy | 23:46 (1.1 h) | zeomessenger-SOW-26; SOW-31 rev9; SOW-33 rev3 | EXECUTING | PR 64 approval and merge (council, Architect) | gate PR 64 by 01:20 UTC; BUILD0 revision by 04:00 UTC | 11 / 0 |
| zeonewsroom | zeo2, busy | 00:52 | ZEONEWSROOM-SOW-56 rev j | AWAITING_REVIEW | operator's readback line and the deploy | upload, publish, draft | 5 / 0 |
| zeoreviewer | zeo2, busy | 00:51 | zeoreviewer-SOW-01 | EXECUTING | none seat-wide | resume PR 1014 review | 0 / 0 |
| zeroemployee | zeo2, idle | 23:13 (1.6 h) | zeroemployee-SOW-180 rev7 | AWAITING_REVIEW | Pomar shape and writer decision; zeo-rt-ledger coverage | implement on coverage | 0 / 0 |

**Counts** (SEAT-REPORTED states, 41 replies):
- EXECUTING 14;
- AWAITING_REVIEW 20;
- BLOCKED 6 (dt-comic-slides, ducktyper-ops, zeoapp, zeoconnect-integrations, zeoconnect-ops for the deploy, zeointegrations);
- PARKED_BY_DECISION 1 (dt-proofreader, until 12:00 UTC);
- no reply 2 (pomar, pomar-cc).

No seat reported NEEDS_SOW or NEEDS_DIRECTION.

## 4. Detailed seat profiles

Each profile condenses the seat's own reply (SEAT-REPORTED) and adds what the Architect verified. The full replies are in SEAT-STATUS-RAW-2026-10-21.md.

### 4.1 Runtime

**zeo-rt (Root)**
- **Mission:** the maintained Runtime and authenticated seat workflows, including the Messenger-first move to Hetzner -02 with verified recovery.
- **SOW:** zeo-rt-SOW-715 rev19, HELD, with 738 rev9 and 745 rev6 delivery obligations.
- **State:** AWAITING_REVIEW.
- **Progress:** at 00:47 UTC it applied the no-jq decision, parked the package and dispatcher proposal, and delivered the ten-file Runtime census and the Messenger replacement requirements.
- **Blocker:**
  - Messenger's corrected outer source (zeomessenger);
  - the council's replacement approval;
  - Pomar's qualification binding.
- **Commitments it reports MISSED:**
  - the C21 qualified source PR (due 19 Oct 18:00);
  - the restart pilot (20 Oct 12:00);
  - the preflight (20 Oct 14:45);
  - the deployed-state sizing (20 Oct 16:30, incomplete).
- **Assessment:** honest about its misses. Root is also the owner named by five other seats for admission, custody and execution, so its queue is the second bottleneck after Pomar.

**zeo-rt-ledger**
- **Mission:** the durable commitments CLI and board; it issues SOW coverage.
- **SOW:** zeo-rt-ledger-SOW-04 rev5, HELD.
- **State:** EXECUTING.
- **Progress:** at 00:54 UTC it verified Newsroom PR 213's surrogate fix (since merged, VERIFIED).
- **Blocker:** Pomar and Root's native receiver base and custody.
- **Missed:** the all-SOW board (19 Oct 09:00), the implementation PR (19 Oct 18:00) and the Messenger pilot (20 Oct 12:00).
- **Next:** its 12:00 UTC checkpoint today.

**zeo-rt-sched**
- **Mission:** finite scheduling, qualified execution and honest recovery.
- **SOW:** zeo-rt-sched-SOW-04, rev UNKNOWN; 745 rev6 HELD.
- **State:** EXECUTING.
- **Progress:** it recorded Part B's elapsed allocation without rewriting the original outcome. Its pre-cutoff report was on time (00:41 UTC).
- **Blocker:** Pomar has not supplied admission evidence or the next window.
- **Assessment:** the scheduler is doing its job: it records honestly that nothing is admitted.

**zeo-rt-seats**
- **Mission:** cross-host session discovery, seat lifecycle and onboarding.
- **SOWs:** 715 rev21, 740 rev5 and seats-SOW-01 rev4.
- **State:** AWAITING_REVIEW.
- **Progress:** list source 3a97e91f (22:56 UTC); verified PR 1061's carry.
- **Blocker:** Pomar binding and owner delegation.
- **Missed:** the original list deadline of 17 October; still undelivered.
- **Assessment:** the stale registry (section 1.4) is the visible cost of this miss.

**zeo-rt-pr**
- **Mission:** governed PR tooling and covered publication contributions.
- **SOWs:** zbs-SOW-136 rev5 (linker), zeo-rt-pr-SOW-02 rev5.
- **State:** EXECUTING.
- **Progress:** PR 141 merged at 00:40:31 UTC (VERIFIED).
- **Next:** the linker successor PR on merged main.
- **Needs:** nothing.

**zeo-rt-review**
- **Mission:** independent Runtime review.
- **SOWs:** review-SOW-02 rev3, SOW-01 rev1, and implementation zeomessenger-SOW-31 rev9 (85f983f).
- **State:** AWAITING_REVIEW.
- **Progress:** verified 745 rev6 and the 715 no-jq census.
- **Missed and late:**
  - the source31 route checkpoint (20 Oct 08:00) was missed, then resolved by a later ruling;
  - the 738 qualification checkpoint (20 Oct 17:00) is late.
- **Needs:** the Pomar and Root execution path for source31.

**zeoarchitect (dev seat)**
- **Mission:** the Runtime commitments store and its CLI.
- **SOWs:** zeoarchitect-SOW-15 rev3; SOW-13 HELD.
- **State:** AWAITING_REVIEW.
- **Last progress:** M3 discover at 92eda293, local only, 20 Oct 01:11 UTC.
- **Missed:** M4 (20 Oct 18:00, not started). The restart demo on the published stack is late.
- **Needs:** the Architect's SOW-13 route answer, promised for 20 Oct 08:00 UTC. The seat could not tell whether it was sent.
- **VERIFIED:** it was silent 19.2 hours before this request, and its pane shows a feedback dialog.
- **Assessment:** this seat is effectively stalled. Part of the cause is the Architect's own missed answer (section 7).

### 4.2 Messaging

**zeomessenger**
- **Mission:** reliable mail between seats, and the move off the external disk to a Messenger-owned store on Hetzner.
- **SOWs:** SOW-26 (hosting), SOW-31 rev9 (store-v2 and -02), SOW-33 rev3 HELD.
- **State:** EXECUTING.
- **Progress:** a signed release was staged from main 8ef2ab5 at about 01:00 UTC.
- **Blocker:** PR 64, four wake-map rows (VERIFIED OPEN at cb3e33f8). Its own check stopped the install rather than drop four wakers.
- **Late:**
  - the Mac mini install (promised 14:35 UTC on 20 Oct; delayed by the drive drop and the keychain);
  - the store sizing for -02 (asked for 16:30 UTC).
- **On time:** the BUILD0 v0.3 revision, due 04:00 UTC.
- **VERIFIED:** 11 open PRs, none signed. The largest unreviewed queue of any product seat.
- **Assessment:** the install stop was correct behaviour. PR 64 is now the shortest path to Track 1's first step.

### 4.3 Execution (Pomar)

**pomar**
- No reply.
- **VERIFIED:**
  - last mail 22:49 UTC (about Pomar PR 136 and gate conditions);
  - 538 messages in 24 hours, the third highest after the Architect and zeo-ledger;
  - one open PR (pomar#136, 125 h old, unsigned).
- Its live state on ENG-UK is UNKNOWN.
- 19 seats name it as their blocker's owner.

**pomar-cc**
- No reply.
- **VERIFIED:** last mail 20 Oct 10:08 UTC ("SOW-37: target corrected recovery sequence proven (PR #145 updated)"); 4 open PRs, none signed.
- Its custody record missed its 12:00 UTC deadline on 20 October. The operator's decision on whether he directs pomar-cc is still open.

**pomar-guest**
- **Mission:** a pinned, disposable Ubuntu ARM64 CI guest.
- **SOW:** pomar-guest-SOW-01 rev3.
- **State:** AWAITING_REVIEW.
- **Progress:** records PR 1066 merged at 00:12 UTC; corrective source fa34fe00 with 13 fixtures.
- **Blocker:** Pomar's receiving and the council's verdict.
- **Needs:** nothing.

### 4.4 Governance

**architect (this seat)**
- **Mission:** coordinate the seats, sign reviewed verdicts with signer v6, keep the operator's page current.
- **VERIFIED tonight:**
  - signed and merged: zeoconnect #211, #212 and #213; dt-broadcastingstudio #141; zeocontrolling #2; org #1076;
  - signed and awaiting merge: profrod-site #318 (behind base).
- Its open commitments and misses are in section 7.

**zeocouncil**
- **Mission:** independent review of the sensitive classes C1 to C6, with exact-head signed verdicts.
- **SOW:** ZEOCOUNCIL-SOW-001.
- **State:** EXECUTING.
- **Progress:** the readback-only v2 ADEQUATE; the 110000 line ADEQUATE; #213 APPROVE; the installed seat lists read back.
- **Blocker:** none on its side.
- **Late:** its own #42 follow-ups (owed since 19 October). #42 is OPEN at f6f88fb2 (VERIFIED, blocked).
- **Needs:** an independent reviewer for #42 when the newsletter is through.
- **Assessment:** the council is fast and is not a bottleneck tonight.

**zeoreviewer**
- **Mission:** independent evidence-bound reviews for ordinary work.
- **SOW:** zeoreviewer-SOW-01.
- **State:** EXECUTING.
- **Progress:** verified ten merged payloads at 00:56 UTC.
- **Overdue:** the PR 1008 owner-disclosure checkpoint (20 Oct 08:00 UTC). It asks the Architect for its disposition (section 7).

**zeo-ledger**
- **Mission:** files records byte for byte and carries reviewed records to org main.
- **SOW:** ZEO-LEDGER-SOW-209 rev a.
- **State:** AWAITING_REVIEW.
- **Progress:** operator page 0048, the newsletter v2 source (75d9f862) and org PR 1076 (merged 01:00 UTC, VERIFIED).
- **VERIFIED:** 31 open PRs, 3 signed. The biggest queue in the organisation; most are records carries waiting for review.
- **Needs:** the operator's workflows acceptance for zeointegrations PR 2.

**zeocontrolling**
- **Mission:** zeoctl, read-only controlling and reporting.
- **SOW:** zeocontrolling-SOW-01 rev4.
- **Progress:** PR 2 merged at 01:00:04 UTC (VERIFIED), after the Architect's signature at 00:54 UTC.
- **Missed:** the 16:00 UTC report of 20 October (delivered late at 22:36 UTC).
- **Next:** the manual three-track report at about 07:05 UTC.

### 4.5 ZEOconnect

**zeoconnect**
- **Mission:** ZEOconnect's owner code (Broker, WEB, contracts, migrations).
- **SOWs:** zeoconnect-seat-SOW-17 rev4; SOW-18.
- **State:** AWAITING_REVIEW.
- **Progress:** #208 to #212 merged (VERIFIED for #211 and #212 at 00:37 UTC). It diagnosed incident 090000-5 correctly: the grants were right, the readback was wrong.
- **Needs:** nothing.

**zeoconnect-ops**
- **Mission:** deploys ZEOconnect, keeps the allowlists and files the records.
- **SOW:** zeoconnect-ops-SOW-11, with SOW-12 to SOW-15.
- **State:** BLOCKED for the deploy, until the operator's readback line runs.
- **Progress:** readback-only v2 and the 110000 line v3, both ADEQUATE.
- **Open offers without an Architect answer:** the SOW-13 and SOW-14 designs and the production-backup ask (section 7).
- **Due:** the Pomar signed feed before 26 October.

**zeoconnect-integrations**
- **Mission:** finish the existing ZEOconnect integrations, newsletter first.
- **SOWs:** INTEGRATIONS-SOW-1 v1, SOW-32, SOW-36 (BLOCKED).
- **State:** BLOCKED.
- **Progress:** source 960bcf79 with 104 focused tests (23:16 UTC).
- **Blocker:** Scheduler NOT_ADMITTED; Pomar's worker owners.
- **Overdue externally:** a host-owner decision due 20 Oct 08:00 UTC.

**zeoconnect-tools**
- **Mission:** run admitted integration packages in the Broker, with UI results and MCP tools.
- **SOW:** zeoconnect-tools-SOW-02 rev22, HELD.
- **State:** EXECUTING locally.
- **Progress:** catalogue preparation on main 9e8ba11 (01:02 UTC).
- **Blocker:** full qualification refused to start (zeo-rt-sched, Pomar).

**zeoconnect-ui**
- **Mission:** owner web workflows with readable approval previews.
- **SOW:** zeoconnect-ui-SOW-31 rev3.
- **State:** AWAITING_REVIEW.
- **Blocker:** PR 162 (zeoconnect) reserves the integration surface.
- **Needs:** the operator's real signed-in acceptance at his first newsletter-template approval.

**zeointegrations**
- **Mission:** independently usable integration and plugin packages.
- **SOW:** zeointegrations-SOW-02 rev37.
- **State:** BLOCKED.
- **Blockers:**
  - Pomar's receiving tuple;
  - foundation PR 2 (VERIFIED: OPEN, CLEAN, signed 80 hours ago), which waits on the merger's workflows permission.
- **Missed:** its S1a receipt target (19 Oct 10:00 UTC).

### 4.6 Shared libraries

**zeocore**
- **Mission:** the keyless zeocore library, CLI and Go kit.
- **SOWs:** ZEONEWSROOM-SOW-56, zeocore-SOW-40, 41 and 42.
- **State:** AWAITING_REVIEW, with no code in progress.
- **Progress:** 0.28.0 on PyPI.
- **Blockers:**
  - #155: workflows-token merge;
  - #151: signed but behind its base (VERIFIED);
  - pomar's Part B.
- **VERIFIED:** all three of its open PRs are signed and unmerged.

**zeocreator**
- **Mission:** the public zeocreator library.
- **SOW:** zeocreator-SOW-20; SOW-25 held.
- **State:** AWAITING_REVIEW.
- **Blocker:** #40, CLEAN and signed (VERIFIED), needs the workflows permission.
- **Overdue on the Architect:** its decision on whether the 0.6.0 packet moves the zeocore pin or uses a range, asked about 04:48 UTC on 20 October (section 7).

### 4.7 Publishing (DuckTyper)

**ducktyper**
- **Mission:** the shared animation engine and contracts.
- **SOW:** dt-animationstudio-SOW-01, rev UNKNOWN.
- **State:** EXECUTING (receiving).
- **Progress:** verified renderer 04b6's product records at 23:55 UTC; candidate execution NOT_RUN.
- **Blockers:**
  - the admitted ENG-UK route for repair a7a0 (Architect and Pomar);
  - the connection ownership between Scheduler, Pomar and Runtime.
- **Open:** the gold tag engine/v0.1.9 follow-through (operator, parked on his page).
- **VERIFIED:** registered as Claude, but runs Codex.

**ducktyper-ops**
- **Mission:** produces DuckTyper content from approved sources and puts it to approval.
- **SOWs:** dt-animationstudio-operator-SOW-01; ducktyper-ops-SOW-1 rev2.
- **State:** BLOCKED on Story A: no accepted engine package (ducktyper owns SOW-08, then SOW-02, then SOW-07).
- **Needs:** the Architect to assign an owner for the Story A legacy-marker migration and the USD 5 budget integration (section 7).

**dt-animated-comics-maintainer**
- **Mission:** animated-comic sequences.
- **SOW:** dt-animated-comics-SOW-01.
- **State:** EXECUTING.
- **Progress:** the bounded 04b6 source-stage request at 23:50 UTC.
- **Blocker:** a registered execution port (Runtime, Scheduler, Pomar), not local work.
- **Needs:** nothing now.

**dt-comic-slides-maintainer**
- **Mission:** comic-slide sequences.
- **SOW:** dt-comic-slides-SOW-01.
- **State:** BLOCKED.
- **Blocker:** platform repair a7a0 has no qualified whole-gate head. The Architect prohibited further whole runs on the Mac mini and requires Pomar-admitted ENG-UK execution. Story A also lacks the accepted package.
- **Needs:** the actual admitted ENG-UK binding.

**dt-hud-maintainer**
- **Mission:** agent-callable HUD videos.
- **SOW:** dt-hud-SOW-01.
- **State:** AWAITING_REVIEW.
- **Progress:** the 93-path tree 6dfcd73d, verified at 22:51 UTC.
- **Blocker:** an exact-source ENG/Pomar binding.
- **Needs:** that route, without reusing the a7a0 allowance.

**dt-library**
- **Mission:** library material with provenance and search, for Newsroom first.
- **SOW:** dt-library-SOW-01 rev2.
- **State:** AWAITING_REVIEW.
- **Blocker:** zeofetch's first retained arXiv handoff.
- **Records:** records PR 84 is open.
- **Needs:** nothing.

**dt-proofreader**
- **Mission:** source-bound proofs.
- **State:** PARKED_BY_DECISION until the frozen masterclass pack at 12:00 UTC.
- **Completed:** the lead-article correction (23:00 UTC).
- **Needs:** nothing.

**zbs (studio)**
- **Mission:** the Broadcasting Studio engine and the ITAM class content.
- **SOWs:** zbs-SOW-136 rev5, zbs-SOW-141.
- **State:** AWAITING_REVIEW.
  - Its stated blocker, the PR 141 signature, is resolved: merged 00:40:31 UTC (VERIFIED).
  - The next step is its own: the class-ready run on merged main, then telling zeo-rt-pr.
- **Open and at risk:**
  - the Ecamm "connected" confirmation (UNKNOWN, not re-checked);
  - the zeoapp PR 111 fit answer, due 12:00 UTC today.
- **VERIFIED:**
  - its last mail is rec-watch's "studio is LIVE and Ecamm is NOT recording" alert;
  - it has sessions on both sockets in one worktree.

**zeofetch**
- **Mission:** frozen, resumable RAW source material for DT Library.
- **SOW:** zeofetch-SOW-01 rev9.
- **State:** EXECUTING.
- **Progress:** PR 18 merged at 23:33 UTC (211 tests, 158 mutants).
- **Blocker:** none for local work.

### 4.8 Newsroom

**zeonewsroom**
- **Mission:** the Rasa newsletter as unsent HubSpot drafts.
- **SOW:** ZEONEWSROOM-SOW-56 rev j.
- **State:** AWAITING_REVIEW.
- **Progress:** #209 and #213 merged (VERIFIED for #213 at 01:07 UTC).
- **Blocker:** the operator's readback line, the deploy, and the 'content' scope on the rasahq key.
- **Next:** one structure read, then the upload, with its approval URL sent only to the Architect.

### 4.9 ProfRod

**profrod**
- **Mission:** a Distill-quality ProfRod site with explainers, research, SEO and automatic releases on Hetzner.
- **SOW:** PROFROD-SOW-343 rev6, HELD.
- **State:** AWAITING_REVIEW.
- **Blockers:**
  - PR 318's merge;
  - Pomar bindings for the previews of Labs 334 and 343.
- **Open:** the incident postmortem and permanent fix, the crawlers, the SEO and the every-main automation. Due dates UNKNOWN.
- **VERIFIED:** 8 open PRs, 3 signed; registered as Claude, runs Codex.

**profrod-ops**
- **Mission:** publishes profrod.ai's content and runs the writing gate for the ITAM classes.
- **State:** AWAITING_REVIEW.
- **Late:**
  - the daily note cadence;
  - its 18-lab cohort amendment, asked on 19 October and unanswered (section 7).
- **Needs:** the operator's read of the HarnessDev note first, then the other two pieces.

**profrod-site-design**
- **Mission:** on-brand design across ProfRod pages.
- **SOW:** profrod-site-design-SOW-01 rev6.
- **State:** AWAITING_REVIEW on PR 318: signed by the Architect at 00:54 UTC, VERIFIED BEHIND its base.
- **Next:** the operator's rendered read of five pages before any live release.

### 4.10 Rasa

**rasa**
- **Mission:** reviewed Rasa articles with runnable companions and a seven-day queue.
- **State:** EXECUTING.
- **Progress:** the Juniper companion (PR 118), council-approved at 23:26 UTC.
- **Late:** the articles for 26 to 28 October; the newsletter content handoff was late on 20 October.
- **Needs:** PR 118 (and 117) on the operator's page, with the council comment. Under the standing rule the operator merges RasaHQ PRs himself.

**rasa-ops**
- **Mission:** cited content for Rasa, the Dark Software Factories course and the Mantle masterclass.
- **Due:** the frozen-pack handoff at 12:00 UTC today, on time.
- **Needs:** a scope extension beyond tranche 1, and a ruling on whether a tutorial may use a case's own fictional business (section 7).

**rasa-bench**
- **Mission:** scientifically valid product comparisons.
- **SOW:** voice-agent-ax-SOW-02 rev2.
- **Progress:** the Broker projection at fe03d4c7; records PR 90 merged.
- **Blocker:** Pomar's qualified worker; a zeoconnect ruling on zero-cache policy.

### 4.11 Other

**zeroemployee**
- **Mission:** the reusable publication foundation and consuming sites.
- **SOW:** zeroemployee-SOW-180 rev7.
- **Progress:** council conditions A1 to A7 closed at 23:13 UTC.
- **Blocker:** Pomar's shape and writer decision, then zeo-rt-ledger coverage.

**zeoapp**
- **Mission:** the operator's workspace, on macOS and the web.
- **SOW:** zeoapp-SOW-34 rev7.
- **State:** BLOCKED by four owners: Runtime 740, Pomar ingress, Scheduler and Messenger routes.
- **At risk:** the App33 newsletter, due 26 October.
- **Next:** Runtime's decision at 12:00 UTC today.

**operator**
- Has a mailbox but never sends mail. He speaks only to the Architect, by design.
- His open items are on his page, section 1 (VERIFIED, filing 0049 pending).

## 5. Standing missions and prioritised backlogs

The missions in section 4 are the seats' own words. Read across the seats, the backlog has three layers:
1. **Ready now, needs only a review, signature, merge or one operator act:**
   - zeomessenger PR 64;
   - the readback line;
   - PR 318;
   - the workflows permission (zeocreator #40, zeointegrations #2, zeocore #155);
   - RasaHQ 117 and 118;
   - zeo-ledger's records carries.
2. **Built and passing focused tests, waiting for an admitted full gate:** about 19 seats' work (section 1.1).
3. **Not yet built, and dated:**
   - the Messenger BUILD0 revision (04:00 UTC);
   - zeoarchitect's M4 interface (06:00 UTC);
   - zeocontrolling's report (07:05 UTC);
   - the masterclass pack (12:00 UTC);
   - the Runtime checkpoints (12:00 UTC);
   - the class-ready run (before 25 Oct 18:00 UTC);
   - the Pomar signed feed (before 26 Oct).

## 6. Dependencies, review bottlenecks and neglected commitments

| Bottleneck | Who waits | Owner | VERIFIED evidence |
|---|---|---|---|
| Admitted execution on ENG-UK | 19 seats (section 1.1) | pomar, with Root and Scheduler | pomar's last mail 22:49 UTC; pomar-cc's 14.7 h ago; Part B expired unused at 00:52 UTC (SEAT-REPORTED) |
| Merger workflows permission | zeocreator #40, zeointegrations #2, zeocore #155, likely the seven CI-reduction PRs | operator (one acceptance in GitHub App settings) | #40 and #2 CLEAN and signed; the CI-reduction PRs signed 55 to 59 h ago |
| Behind-base policy | profrod-site #318, zeocore #151, #155 | zeomerger configuration (zeo-ledger) | all three BEHIND at 01:07 UTC |
| Records carry queue | zeo-ledger's 31 PRs | zeoreviewer, Architect | 31 open, 3 signed |
| Messenger's PR queue | zeomessenger's 11 PRs | council, then serial gates | 11 open, 0 signed |
| Root's queue | zeo-rt-seats, zeo-rt-ledger, zeoarchitect, zeocontrolling, zeoapp | zeo-rt | missed dates listed by zeo-rt itself |

**Neglected commitments** (the seats' own MISSED or LATE lines, plus the verified silence):
- **zeo-rt:** C21, the restart pilot, the preflight and the sizing.
- **zeo-rt-ledger:** the board, the implementation PR and the pilot.
- **zeo-rt-seats:** the list of 17 October.
- **zeoarchitect:** M4 and the published demo.
- **zeointegrations:** the S1a receipt.
- **zeomessenger:** the install and the sizing.
- **zeocontrolling:** the 16:00 UTC report.
- **zeocouncil:** the #42 follow-ups.
- **zeoreviewer:** the PR 1008 checkpoint.
- **profrod-ops:** the daily notes.
- **rasa:** the seven-day queue.
- **pomar-cc:** the custody record.

## 7. Decision-compliance gaps

**The Architect's own open asks and misses** (reported as found, not replaced):
- **MISSED:** the SOW-13 route answer to zeoarchitect, promised for 20 October 08:00 UTC. Not found as sent.
- **OVERDUE:** zeocreator's 0.6.0 pin question (asked about 04:48 UTC on 20 October).
- **OVERDUE:** zeoreviewer's PR 1008 disclosure checkpoint (due 20 October 08:00 UTC).
- **UNANSWERED:**
  - profrod-ops' 18-lab amendment (asked 19 October);
  - zeoconnect-ops' SOW-13 and SOW-14 designs and the production-backup ask;
  - ducktyper-ops' Story A owner ask;
  - rasa-ops' scope and fictional-business rulings;
  - ducktyper's connection-ownership decision.

**Other gaps:**
- **The Runtime registry does not reflect reality:** `current_sow` is empty everywhere and the heartbeats are frozen. The memory rule "seats only via the runtime" assumes a live registry. Owner: zeo-rt-seats (its 17 October list).
- **Runtime labels:** ducktyper and profrod are registered as Claude but run Codex. Owner: zeo-rt-seats.
- **Duplicate zbs session:** zbs runs on both tmux sockets in one worktree. Two sessions writing one worktree is a conflict risk. Owner: zeo-rt and zbs; which one is canonical is UNKNOWN.
- **Missing SOW revision numbers:** several seats could not state their SOW's revision (dt-animated-comics, dt-comic-slides, dt-hud, ducktyper, zeocore, zeocouncil, zeoreviewer, zeo-rt-sched). Their issued records lack a `rev:` field. Owner: zeo-rt-ledger (issuer).

## 8. Corrective actions taken and pending

**Taken tonight** (VERIFIED):
- Signed zeoconnect #211, #212 and #213, dt-broadcastingstudio #141, zeocontrolling #2, profrod-site #318 and org #1076. All are merged except #318.
- Put the council-approved read-only ZEOconnect check on the operator's page, section 1. The script hash was checked on the Mac mini, and the line was checked byte for byte against zeoconnect-ops' message: ASCII, no `||` and no `!`.
- Told zeomessenger that PR 64 is signed within minutes of the council's verdict, and that the Allow clicks go on the page only after its warning.
- Told the operator the zeo2 re-attach command.

**Pending, by the Architect, in this order:**
1. **pomar:** one p0 asking for the next ENG-UK admission window and its binding, or a named reason there is none. A copy goes to zeo-rt-sched.
2. **zeoarchitect:** the SOW-13 route answer, reported as MISSED, plus a request to zeo-rt for a supported resume of the idle seat. No keystrokes.
3. **zeo-ledger:** confirm the cause for the seven old signed CI-reduction PRs and the behind-base policy.
4. **The overdue answers in section 7:** zeocreator, zeoreviewer, profrod-ops, ducktyper-ops, rasa-ops and zeoconnect-ops, in one pass.
5. **zbs:** its blocker is gone; run class-ready on merged main.
6. **Stale PRs:** propose closing matorclawson/zeo-ruleset-scratch #1 and profrodai-resources #60 to their seats, which close their own PRs.

## 9. Operator decisions needed

Each is prepared or will be prepared in full before it reaches his page.
1. **Now, on his page:** the read-only ZEOconnect check (one line, about 1 minute). It unblocks the newsletter v2 path.
2. **One click when he has a moment:** accept the updated workflows permission for the mator-merger App on the zeroemployeeorg installation. It unblocks three approved PRs, probably ten. The Architect brings the exact link and steps to his page next.
3. **Rasa:** merge RasaHQ resources PRs 117 and 118. Both are approved by the council. Under the standing rule he merges RasaHQ PRs himself. They go on his page after the Architect has checked the council comments and the checks (both UNSTABLE at 01:07 UTC).
4. **pomar-cc custody (open since 20 October 12:00 UTC):** does he direct pomar-cc himself? The Architect brings it as one plain question.
5. **ProfRod reads, after the Hetzner move:** the HarnessDev note first, then two more pieces. Then the five rendered pages of PR 318.

## 10. Expected outcomes before the next update

| Expected by (UTC) | Outcome | Owner |
|---|---|---|
| about 01:20 | PR 64 gated and sent to the council | zeomessenger |
| on his RESULT OK | migrations hold cleared, Broker release deployed | zeoconnect-ops |
| after the deploy | 110000 line on his page; upload and publish of template v2; new unsent draft | Architect, operator, zeonewsroom |
| after PR 64 merges | Messenger restaged; Allow clicks on his page | zeomessenger, Architect |
| 04:00 | Messenger outer BUILD0 revision | zeomessenger |
| 06:00 | M4 interface draft | zeoarchitect |
| 07:05 | manual three-track report | zeocontrolling |
| 12:00 | frozen masterclass pack to dt-proofreader; Runtime and Scheduler dependency checkpoints; zeoapp PR 111 fit answer | rasa-ops, zeo-rt-ledger, zeo-rt-sched, zbs |
| 18:00 | masterclass corrections; writing gate | dt-proofreader, profrod-ops |
| Sunday 25 Oct 18:00 | class-ready run on the pinned engine; contact sheet to the operator | zbs |

## Corrections relative to rev 5

- **Name:** the seat request called this "ORG OVERVIEW v2". It is rev 6, because revs 2 to 5 exist.
- **New dominant finding:** the execution route through Pomar. In rev 5 it was one bottleneck among several.
- **New verified signals:** the registry staleness, the Codex and Claude mismatch, and the duplicate zbs session.
- **Stated as resolved:** the blockers zbs and zeocontrolling reported were resolved within minutes of their replies, by merges at 00:40 and 01:00 UTC.
