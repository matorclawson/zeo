---
doc: ZEO-ORG-OVERVIEW
rev: 1
created: 2026-10-18
updated: 2026-10-18
status: FINDING
lifecycle: RECON
schema_rev: 18
author: architect (runtime Architect seat)
snapshot: "2026-10-18 19:42 UTC"
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: same-as-sow_repo
---

**Created:** 2026-10-18 · **Last-updated:** 2026-10-18 · **Status:** `FINDING` (organisational overview, rev 1)

# Zero Employee organisation: an overview of every seat, its work and its gaps

**Snapshot:** 2026-10-18 19:42 UTC. The evidence was collected between 19:11 and 19:42 UTC on Sunday 18 October 2026. London is UTC+1.
**Prepared by:** the runtime Architect, the organisation's coordinating seat, at the operator's request.
**Audience:** the operator and external advisers. This document is self-contained; no internal context is assumed.

## How to read this report

The organisation is run by AI "seats". Each seat is one long-running AI agent session with one stream of responsibility: a product, a service or a role. One human, the **operator** (Rod Rivera), owns the organisation, makes the reserved decisions and does the few acts only an owner can do. Seats coordinate through an internal mail system (**zmsg**). Work is described in **SOWs** (statements of work), which the runtime seat **zeo-rt** issues. Code changes go through pull requests (PRs). Every PR is reviewed by the **council** (security, credentials, migrations, CI and similar specialist areas) or by **zeoreviewer** (ordinary product and records changes), and the Architect counter-signs the verdict. **zeomerger** then merges it. Records are filed into the organisation's records repository by the **zeo-ledger** seat.

Every statement carries one of three labels:
- **VERIFIED:** read by the Architect, or by its read-only helper, directly from the source named: the mail store, GitHub, the council's config, tmux, the deploy receipts or the live service.
- **SEAT-REPORTED:** what a seat said about itself in its latest structured status or its backlog reply, quoted or condensed. It is not independently checked.
- **UNKNOWN:** not established. Each unknown names who resolves it.

Unless marked otherwise, the inventory table, PR counts, mail counts and session states are VERIFIED. The "progress", "objective" and "blocker" cells are SEAT-REPORTED. The "next action" and "assessment" cells are the Architect's own judgement.

**Evidence** (all on the operations host unless an org URL is given; zeo-ledger files them beside this report):
- `SEAT-INVENTORY-RAW-2026-10-18.json`: the per-seat raw data, with the source of every field.
- `SEAT-INVENTORY-DIGEST-2026-10-18.md`: its readable digest.
- `SEAT-BACKLOGS-RAW-2026-10-18.md`: the verbatim mission and backlog replies, 20 of the 36 delivery and support seats.
- The council's standing backlog: `/Volumes/ZeoWork/zeo-evidence/zeocouncil/status/2026-10-18-council-standing-backlog-1915Z.md` (sha256 51b85fa5…).
- ZEOconnect deploy receipt `0.1.7-7.json`; the live `curl` of https://connect.zeo.ac/healthz at about 19:40Z.
- Earlier today: Stabilization Report 02 and the operator decision records (directives v4, decisions v3), under `projects/zero-employee/stabilization/` in the org repository.

## 1. Executive assessment and priority outcomes

**Overall.** The organisation is busy but throttled. 38 seats exist: the operator, the Architect and 36 AI delivery and support seats. At the snapshot, of the 36:
- 13 were executing;
- 12 were waiting on a review or a merge;
- 5 were blocked;
- 4 were parked by decision;
- 1 needed direction;
- 1 had no SOW.

The constraint is not effort; it is three narrow pipes:
1. **Review and merge throughput.** One specialist council carries most reviews (964 messages today). Five PRs that are approved and signed are still unmerged. 64 PRs are open, and 14 of them are older than 48 hours.
2. **The coordination channel.** Mail is delivered to every seat. But 14 seats have no "wake route", and 2 more have a dead one, so an idle seat does not see new mail until something else prompts it. Of the 16 seats that did not answer the 19:10Z backlog request, all 16 are in that set. Every seat with a working wake route answered within minutes (zeomessenger's diagnosis, 19:40Z). The runtime owns the fix.
3. **Operator-only steps on the critical path.** Gmail is one owner act (G17) away from its first real download.

**The priority outcomes, in the order directive v4 sets.**

| # | Outcome | State at the snapshot | Evidence | Next and owner |
|---|---|---|---|---|
| 1 | ZEOconnect deployment incident | **Contained; the service is on 0.1.7.** The CD consumer deployed 0.1.7 (commit 5038c8a9) at 17:49:54Z, receipt outcome `deployed`. /healthz now answers `no-store` (it failed this check this morning). In the 17:19 switch window the host logs show 25 requests and 0 server errors. Proxy-level impact (Cloudflare and Caddy) is UNKNOWN: there are no proxy logs. | VERIFIED: receipt `0.1.7-7.json`; curl at about 19:40Z; G10 output | zeoconnect-ops files the incident close-out with the cause, the correction and the impact statement. Due 21:00Z. |
| 2 | Gmail connection and the first real download | **One operator step away.** The Google secret now moves from the JSON file the operator downloaded, through a council-checked line (G17, script v16 sha 42878789…). The line never prints the secret and deletes the file after success. zeofetch is paired (device dev_206f6283, profrod.ai). | VERIFIED: the operator page; the council verdict zc-zcops-envgoogle16-4287-v1 | Operator: G17. Then zeoconnect words Connect Google and the zeofetch app grants. zeofetch downloads within minutes of the grants. |
| 3 | Monday 19 Oct ITAM class (13:00Z) | **On track, with one open choice.** Sheet v14 (98121981) is in the airing build. The Architect reads every card before the operator does. A Plan B recorded package is due 05:00Z. | SEAT-REPORTED (zbs) | zbs sends the sheet URL. The Architect reads it. The operator reviews 06:00–10:00Z. |
| 4 | HubSpot and mailing-list readiness (Rasa newsletter) | **Partly ready.** The HubSpot connection is live: Rasa portal 6711345, connection con_d4f97822. The target list is 7378. It is a new format: no past issue is read, and the subscription type is proposed visibly in the draft preview. The direct read of list 7378 by its id waits on zeoconnect #169 (approved). | VERIFIED: H1 and H2 outputs; record RECORD-rasa-hubspot-list-v1 | After G17: sign and merge #169, then zeonewsroom reads list 7378 by id. |
| 5 | First usable approval interfaces | **Not yet usable.** The class review UI (zeoapp-SOW-32) targets Fri 23 Oct 18:00Z. The newsletter review and editing surface (ZEONEWSROOM-SOW-56 rev d plus zeoapp-SOW-33) targets Mon 26 Oct. Until then, Monday's and Tuesday's class approvals use the contact sheet, recorded by the Architect against each episode's sha. | SEAT-REPORTED (zeoapp, zeonewsroom); decisions v3 | zeoapp and zeonewsroom report milestone proof, not progress claims. |
| 6 | Decisions and obligations without an owner | **None without an owner after this report.** Section 8 gives each one an owner and a due time. 16 seats' backlogs are still missing because of the mail fault; each has an owner. | this report | the Architect |

**Demonstrated today** (VERIFIED):
- ZEOconnect moved from a pinned alpha to 0.1.7 through automatic deployment, after the operator's one-time setup.
- Routine database migrations now apply inside deployment (the CB-STEPB step).
- The rasahq organisation exists.
- The HubSpot connection was identified.
- zeofetch paired with the device flow.
- Review was split so ordinary PRs go to zeoreviewer in parallel with the council.
- rasa-community-resources #112 (the masterclass fixes) merged.

## 2. Organisation and project map

**Three layers** (operator ruling, recorded):
1. **Infrastructure: "zeo".** The runtime (zeo-rt and its sub-seats), credentials and identity (ZEOconnect), messaging (zeomessenger), the core library (zeocore), environments and local CI (pomar), review (zeocouncil and zeoreviewer), merging (zeomerger) and records (zeo-ledger).
2. **Publishing apps: DuckTyper (dt-).** The content library (dt-library), the proofreader (dt-proofreader), the comic engine (ducktyper), the newsroom tooling (dt-newsroom) and the studio (zbs, on dt-broadcastingstudio).
3. **Media properties.** Each keeps its own name:
   - profrod.ai: technical teaching and researcher pages; seats profrod and profrod-ops;
   - rasa.community: seats rasa, rasa-ops and rasa-bench; HubSpot belongs to the rasahq organisation;
   - zeroemployee.org: seat zeroemployee;
   - aiproduct.engineer and futurefde: no active seat.

**Content and data flow, by operator rule:**
1. Gmail and other sources are ingested under profrod.ai, by zeofetch through ZEOconnect.
2. The material goes into dt-library, the durable pool, kept with the operator's recorded consent.
3. Products such as the Rasa newsletter draw only from dt-library and do not know the sources.
4. A human (the operator) makes the final pass on every published item.

**Review and merge path:**
1. A seat opens a PR from its fork.
2. The council (specialist areas C1–C6) or zeoreviewer (ordinary changes) issues an exact-head verdict.
3. The Architect signs the verdict.
4. zeomerger merges.
5. CD deploys where a consumer exists (only ZEOconnect has one today).

**Repositories:** 47 repositories carry open PRs or are configured for review.
- **Council-configured but without merger listing** (from the council config; VERIFIED): dt-ffmpeg, dt-video, dt-animationstudio-assets and sovereign-agent-resources. These are waiting on merger packet v4 and the post-Gmail operator round.
- **Archived repositories with stale open PRs:** zeroemployeeorg/heist, homework-pub-booking and zeotool, plus matorclawson/zeo-ruleset-scratch (all archived=true, VERIFIED). Those PRs cannot merge and should be closed.

**Principals and sparring** (directive v4):
- **Stream A, newsletter:** principal zeonewsroom.
- **Stream B, teaching:** principal profrod-ops.
- **Stream C, runtime:** principal zeo-rt.

The four sparring sessions were cited in today's mail:

| Session | Mentions | Last mention |
|---|---|---|
| spar-A1 | 19 | 14:34Z |
| spar-A2 | 71 | 17:16Z |
| spar-B | 24 | 19:14Z |
| spar-C | 30 | 17:18Z |

These are VERIFIED counts of mentions only. **Each session's distinct contribution (which findings changed a decision) is UNKNOWN**; the owners, the principals, file that list for Report 03.

## 3. Complete seat inventory

States follow the requested vocabulary: EXECUTING / AWAITING_REVIEW / BLOCKED / NEEDS_DIRECTION / NEEDS_SOW / PARKED_BY_DECISION / UNKNOWN. A seat's state is its own last structured report, adjusted where the Architect's ruling parks it; the adjusted ones are noted in section 4.

| Seat | Role / stream | Owned project or responsibility | Current SOW | State | Last meaningful progress and time | Current objective | Blocker / reason for inactivity | Next action and owner |
|---|---|---|---|---|---|---|---|---|
| operator | Owner (Rod) | Decisions, owner-only acts, visual approval | - | n/a | no structured status (n/aZ) | G17 (Google secret from the JSON), then Connect Google, the zeofetch setup and Monday's sheet look | none | His mailbox holds 37 unread, all dated 10-09 to 10-12: 31 from the Architect, sent before the rule that seats talk to him only through the… (owner: operator) |
| architect | Coordinator (runtime Architect) | Org coordination, rulings, signatures, operator interface | - | EXECUTING | no structured status (n/aZ) | Gmail chain to the first download; Monday class read; this report | operator steps G17 and the next round; seats' replies | CONTINUE. Overloaded: 261 unread in its inbox (12 p1). Delegate the evidence passes to helpers (done) and the review routing to the council… (owner: Architect) |
| zeocouncil | Council (specialist reviewer) | Specialist review C1-C6, verdicts, its own repo | - | EXECUTING | no structured status (n/aZ) | the review queue (its own table) | none | CONTINUE. Its review load today is very high (964 messages). Ordinary PRs now route to zeoreviewer. Own open PRs: #34 (40 h), #38, #40. (owner: zeocouncil) |
| zeoreviewer | Independent reviewer (ordinary PRs) | Reviews ordinary product and records PRs in parallel with the council | zeoreviewer-SOW-01 — active; amended scope adopted atb1aacd7a and pub… | EXECUTING | Newsletter914 full-content coverage advanced78 to107 of281 paths, with exact SHA256/size/read modes and174rem… (2026-10-18 19:04Z) | records reviews (#914, #907 and #908) | no wake route (delivered mail waits until it is prompted) | CONTINUE as event-driven. Its wake route is being added by zeo-rt. (owner: zeoreviewer) |
| zeo-ledger | Records carrier | Carries every seat's records into the org main through D2 | ZEO-LEDGER-SOW-2 (ACTIVE); each commit and PR carries its sow line or… | AWAITING_REVIEW | since recovery-4 (18:25): D2 v39 CLEARED by the council and you (full records governance in my carry check; k… (2026-10-18 18:54Z) | carry the verdict-ready records PRs | verdicts | OVERLOADED: 928 unread (285 p1), 12 open PRs. ACTION: a triage pass that closes FYIs, plus the merge-held analysis of 5 signed PRs (asked 1… (owner: zeo-ledger) |
| zeoconnect-ops | ZEOconnect operations (incident owner) | Deploys, host lines, the CD consumer | zeoconnect-ops-SOW-11 (PROGRESS); SOW-12 (PROGRESS, waiting on pomar'… | EXECUTING | cb_batch_v13 OK (61 of 61 migrations, recovery export 6e761876); consumer local/host round 1 OK; consumer_res… (2026-10-18 17:13Z) | env_google v16 (paged as G17); migrations-in-CD design | operator G17 | CONTINUE. Stop multi-versioning: v15, v16 and v17 within 30 min. (owner: zeoconnect-ops) |
| zeoconnect | ZEOconnect maintainer | Credentials, devices and approvals gateway (the Broker plus WEB) | zeoconnect-seat-SOW-17 (active; amendment requested via you for the P… | AWAITING_REVIEW | #165 merged (8437b11) and #166 merged (5038c8a): /healthz no-store, one flow per sign-in form, and a test tha… (2026-10-18 17:47Z) | Gmail critical path; #168, #169 and contract 1.4.2 queued | env_google (operator G17) | CONTINUE. 211 unread (66 p1): triage. Keep PR heads frozen. (owner: zeoconnect) |
| zeoconnect-ui | ZEOconnect UI | WEB components and the UX plan | zeoconnect-ui-SOW-30 covers report/feedback plan; actual zeoconnect-u… | EXECUTING | v1 report filed byte-identically by Ledger at canonical recordsddff0ffd6c35b31b060d120c3923c56033dd05d5. Main… (2026-10-18 18:57Z) | the six-step UX plan from the feedback | no wake route | CONTINUE. Plan due ~20:00Z. (owner: zeoconnect-ui) |
| zeoconnect-tools | ZEOconnect tools (VeyraX lead) | Integration-package front door, capability map | zeoconnect-tools-SOW-02, minted and active; rev6 HELD for independent… | AWAITING_REVIEW | Frozen setup executed; source7b5e995e44bfb9616b06fc0605a51508da37fbde full make verify PASS2373/546skipped/91… (2026-10-18 19:18Z) | S1b provider catalogue | owner source review and a council exact-head verdict | CONTINUE behind the Gmail freeze (no Broker merge before M1). (owner: zeoconnect-tools) |
| zeoconnect-integrations | ZEOconnect integrations | Typed provider failure handling | ZEOCONNECT-INTEGRATIONS-SOW-1 ACTIVE; successor23 HELD on Council ver… | AWAITING_REVIEW | Your fifth-marker ruling executed in commit933a5bd1ac95d4bb5422648ffe642177d8d87979 at BOTH token/resource ov… (2026-10-18 19:04Z) | #167 typed Gmail failures (approved, merge after the first download) | first download | CONTINUE; no wake route (zeo-rt adds it). (owner: zeoconnect-integrations) |
| zeofetch | Gmail ingestion | Consented Gmail Newsletters RAW into dt-library | zeofetch-SOW-01, PROGRESS, runtime-minted and valid | EXECUTING | Records PR922 merged a76549ba7ef537d2577e052d9cd1c7d13a53fc08 after Council zc-org922-1af4-v1 APPROVE at1af4a… (2026-10-18 18:57Z) | the first real download | G17, Connect Google, app grants | CONTINUE; ready the moment its grants are ticked. (owner: zeofetch) |
| dt-library | Content library | The durable content pool, cleaning, the outward view | dt-library-SOW-01, PROGRESS | AWAITING_REVIEW | Source PR6 submitted at a5af8e8; clean-head gate passes 36 tests and 12 mutants, plus two targeted widening c… (2026-10-18 19:06Z) | cleaning link qualification; #67 | real RAW (after the first download); zeocore's pandoc seam | CONTINUE; no wake route (zeo-rt adds it). (owner: dt-library) |
| zeonewsroom | Newsletter principal (stream A) | The Rasa newsletter, editorial to approved send | ZEONEWSROOM-SOW-56 rev d (record on a local branch following the rece… | AWAITING_REVIEW | dt-newsroom #57 merged 17:00Z; readiness table v1 delivered early and updated for H1 (con_d4f97822), the org/… (2026-10-18 18:24Z) | SOW-56 ledger, readiness table, render contract | the first download; rasahq move; HubSpot scopes | CONTINUE; 99 unread: triage. (owner: zeonewsroom) |
| rasa | rasa.community content | Accurate, runnable rasa.community content | daily-content-SOW-01 PROGRESS supporting ZEONEWSROOM-SOW-56; no provi… | EXECUTING | Historical B4 request and separate operator question closed; proposed Updates from Rasa Community59483901 mov… (2026-10-18 18:55Z) | newsletter readiness support (no-history) | the operator's data (closed: new format) | CONTINUE; its #82 draft is 72 h old: finish or close. (owner: rasa) |
| rasa-ops | Masterclass delivery | The Thu 22 Oct masterclass, neutral course | software-factories-masterclass-SOW-01 (PROGRESS; done_when amended, o… | AWAITING_REVIEW | RasaHQ/rasa-community-resources #112 MERGED (council APPROVE at 1428b480: sentence titles, rehearse.py checks… (2026-10-18 17:14Z) | #311 merge (signed, unmerged), then #312 | zeomerger merge of #311 | UNBLOCK: why #311 is signed and unmerged (asked). (owner: zeo-ledger) |
| rasa-bench | AX benchmark | Reproducible voice-agent AX benchmark | voice-agent-ax-SOW-02 — PROGRESS | NEEDS_DIRECTION | Pushed candidate-dependency clarification 30ee0ae to PR86; pushed assigned-owner/Broker-custody/caps proposal… (2026-10-18 13:06Z) | SOW-02 offline execution qualification | Runtime qualification | PARKED behind priorities; last status 6.3 h old. Ask zeo-rt for the qualification date or park explicitly. (owner: zeo-rt) |
| zbs | Studio (classes and video) | Every ITAM class on time as an airable package | zbs-SOW-141 (and -137, -138, ZBS-SOW-136), in progress. | EXECUTING | Tuesday v16 (68700482; episode afae1055): writing PASS, read-aloud PASS, layout gate in the airing build (867… (2026-10-18 18:55Z) | Monday v14 sheet in the airing build; Tuesday; Plan B | the operator's look (07:00-11:00 London) | CONTINUE: the top delivery priority tonight. 6 open PRs. (owner: zbs) |
| profrod-ops | Teaching principal (stream B) | ITAM gates, the labs data | profrod-ops-SOW-01 (active); zbs-SOW-141 for the gate. | EXECUTING | 14Z: Writing gate PASS on the current finals, Mon 19 v11 (13dbc320) and Tue 20 v16 (68700482), each as a bind… (2026-10-18 18:24Z) | the labs push (host load), ITAM delta gates | host load (load 10-35) | CONTINUE. Its 2 drafts are about 60 h old: finish or close. (owner: profrod-ops) |
| dt-proofreader | Independent read-aloud | Proof and read-aloud gate | dt-proofreader-SOW-01, Runtime-amended ITAM coverage valid; actual ne… | EXECUTING | Tuesdayv16 independent read-aloud PASS delivered; Ledger filed that exact report at org-zeroemployeeorg@c35df… (2026-10-18 18:57Z) | Monday v13/v14 delta read-aloud | no wake route | CONTINUE (event-driven). (owner: dt-proofreader) |
| profrod | Prof Rod product | profrod.ai learning and researcher product | profrod-SOW-341, actually reserved by Runtime, HELD/rest3; 330/338/33… | BLOCKED | Received Runtime p2 final ans_76c961ed4b1046ca without replying. Decoded and hash-verified the exact original… (2026-10-18 19:01Z) | brand documents PR (SOW-341) | config-40 install and the merger listing (operator round) | UNBLOCK via the brand transfer round. 5 open PRs: #305 (68 h) is stale. (owner: Architect) |
| zeoapp | Desktop app | The operator's native review and steering workspace | zeoapp-SOW-32 sole active implementation; issued33 received/queued wi… | EXECUTING | Source32 M1-M3 prepared at9c5ebae, exact-head static checks PASS; native gate blocked by unavailable current… (2026-10-18 18:55Z) | SOW-32 class review UI (Fri 23), SOW-33 newsletter surface (Mon 26) | the native contract; council A1 SSH scope | CONTINUE. (owner: zeoapp) |
| zeo-rt | Runtime principal (stream C) | SOW issuing, allocation, the runtime | zeo-rt-SOW-735, current narrowly authorized hermetic baseline TEST-fi… | EXECUTING | Original corrected-head gates terminal at d81fe1eea6bb70152b2759a4ce86050e9181654c: verify exit2/779.109s, ve… (2026-10-18 19:06Z) | SOW-735 baseline-test fixture, SOW mints and amendments | pomar host binding | CONTINUE. It is the SOW issuer for the whole org, so its mint latency directly sets other seats' waits. (owner: zeo-rt) |
| zeo-rt-seats | Runtime: session registry | zeo session list/attach | zeo-rt-SOW-715 ACTIVE | AWAITING_REVIEW | Council confirms exact-head PATH-NAMED APPROVE zc-org919-59c6-v1 for PR919 at59c6c5bcef929e5539c07ea8f6a414f3… (2026-10-18 18:56Z) | SOW-715 the two-host session listing | signing and the merger (external) | REDIRECT one item: 'zeo seats --json' exits 6 ('seat observer inputs unavailable', every source unreadable since 10-16). Fix the observer a… (owner: zeo-rt-seats) |
| zeo-rt-ledger | Runtime: SOW mint ledger | Project-bound SOW mint allocator | zeo-rt-ledger-SOW-03 — sole ACTIVE assignment; delivery blocked on ov… | BLOCKED | Recorded the newly overdue dependency at records4bd063e3b842c0e3b69f9d2eba61cc221b1de321 with the original as… (2026-10-18 18:27Z) | SOW-03 allocator repair | a Runtime owner verdict on 3207e2df | UNBLOCK: zeo-rt gives the owner verdict or a named handoff today. (owner: zeo-rt) |
| zeo-rt-pr | Runtime: PR lint/open | zeo pr open/lint | zeo-rt-pr-SOW-02 — HELD for reporting review and admitted source venu… | PARKED_BY_DECISION | Read Council ans_f8b31b722f750db0: matrix64c61b78 acknowledged, substantive AGREE/AMEND queued behind newslet… (2026-10-18 18:57Z) | SOW-02 completeness lint (M2 ruled fail-closed) | council review deferred by priority; source venue | PARKED_BY_DECISION until after the Gmail and ITAM items; resume on the council slot. (owner: zeo-rt-pr) |
| zeo-rt-review | Runtime: review tooling | Merge-only delta facts, routing check | zeo-rt-review-SOW-02; DESIGN record, source correction and later desi… | BLOCKED | RTD-1 corrected at de8b85ca50308866e746c376f0abb83571beec92: nonblocking no-follow open, descriptor identity… (2026-10-18 19:01Z) | SOW-02 delta-only source | the Runtime baseline correction and publication route | UNBLOCK via zeo-rt's SOW-735 baseline fix (in progress). (owner: zeo-rt) |
| zeo-rt-sched | Runtime: scheduler | Job scheduler and pomar CI placement | zeo-rt-sched-SOW-02, sole DESIGN held on Council priority;01 remains… | PARKED_BY_DECISION | Runtime final OWNER AGREE exact Pomarv2 received in ans_fa66769133a76cd0, recordc8ff3f640. Council via Ledger… (2026-10-18 18:25Z) | SOW-02 scheduler/pomar CI design | council priority hold | PARKED_BY_DECISION (council priority) until after ITAM; resumes on the council slot. It is also the long-term home for the report trigger (… (owner: zeo-rt-sched) |
| zeocore | Core library | The keyless shared library, CLI and kit | zeocore-SOW-39 (design, rev j = owner agreement r9), zeocore-SOW-33 (… | AWAITING_REVIEW | all four seats AGREE on r7; r8 added zeo.library-view/v1 (zeonewsroom AGREE); council AMEND on r8 answered by… (2026-10-18 18:54Z) | #143 then #142 (the CI cut, needs the ruleset paste) | council review of #143 | CONTINUE; 137 unread: triage. (owner: zeocouncil) |
| zeocreator | Creator tools | Thread linter and AX tooling | zeocreator-SOW-24 (ACTIVE per your ruling; CI cut); zeocreator-SOW-22… | AWAITING_REVIEW | #38 CI cut opened as DRAFT at 03dea516bc2801627f0828a9d6cb32cfd3bab467 (gate rc 0, 521 passed, log verify-ci-… (2026-10-18 15:34Z) | #37 AX follow-ups, #38 CI cut | council #37; an operator 0.6.0 tag (RULING-471) | NEEDS an operator act: the 0.6.0 release tag. Put it on his page. (owner: operator) |
| zeomessenger | Messaging | zmsg and the mail store | zeomessenger-SOW-27 (covers PR 44-47; minted by zeo-rt under zeo-rt-S… | BLOCKED | #46 approved by zeoreviewer and merged (da193ca, 15:48Z); body corrections done on #46/#44/#45/#47 (line 1 =… (2026-10-18 17:13Z) | PRs 44-49 | council review | Diagnosed the wake-route gap in 30 minutes (19:40Z). NEXT: its doctor-wording PR; then PRs 44 and 49 through review. (owner: zeomessenger) |
| zeoarchitect | Architect tooling (dev seat) | The Architect's own tools (recall) | zeoarchitect-SOW-11 (issued HELD; started per your word when #23 merg… | EXECUTING | #23 merged after council APPROVE and zeo-rt source approve; council INFO fixed in the body. Recall rebased on… (2026-10-18 17:13Z) | #24 recall PR A | council CHANGES (P1: tool_use inputs bypass redaction) | CONTINUE: fix the P1. (owner: zeoarchitect) |
| zeointegrations | Integrations package repo (VeyraX) | zeroemployeeorg/zeointegrations packages | zeointegrations-SOW-02; active assignment, HELD owner checkpoint pend… | BLOCKED | Read new Council scope acceptance ans_50b2f1644ee80ea7 and replied ans_1ddd5a3cfadd43b2 accepting receipt/rev… (2026-10-18 18:25Z) | SOW-02 S1a inventory comparator | a local full-gate extension request at Runtime | UNBLOCK: zeo-rt answers the extension today; its #2 is approved and signed, but a hand merge is needed (no workflows permission). (owner: zeo-rt) |
| pomar | pomar (environments, local CI) | Portable environments on ENG-UK, CI runner, signed feed | pomar-SOW-87 — DESIGN; main-green repair prioritized by your direct i… | EXECUTING | Read10newmessages and directly answered Council and Runtime. Council contentADEQUATE zc-org923-92bb-v1 and Le… (2026-10-18 18:59Z) | main-governance records repair (#925 re-cut), SOW-87 runner design | the zgh allowlist (routed to zeo-rt) | CONTINUE; it polls from ENG-UK every 30-40 min; #136 draft 71 h. (owner: pomar) |
| pomar-cc | pomar contributor | The install-stall diagnosis for profrod | POMAR-CC-SOW-37, status PROGRESS. | AWAITING_REVIEW | council returned CHANGES on round six (zc-pomar141-4fb4-v1, head 4fb42e6) -- N1-N3 confirmed closed/pinned, b… (2026-10-18 18:41Z) | #141 round seven | the council verdict | CONTINUE (event-driven). (owner: zeocouncil) |
| pomar-guest | CI guest | Ubuntu ARM64 CI guest | pomar-guest-SOW-01 — HELD. | PARKED_BY_DECISION | Reconciled your ans_849a62df1d5eecbc and ans_186cc4ffd531ef25: fork publication followed by Ledger carry supe… (2026-10-18 15:36Z) | SOW-01 HELD | pomar-cc's diagnosis first (ruling) | PARKED with a resumption condition: after pomar-cc #141 merges. (owner: Architect) |
| ducktyper | DuckTyper engine | The comic engine: rigging, screenwriter | ducktyper-SOW-03, 04 and 06 AWAITING_REVIEW; 05 delivered in main and… | AWAITING_REVIEW | Verified org65 merged at f4ef2d35 and main has no workflows; three remaining heads match their approved sourc… (2026-10-18 15:35Z) | four CI cuts; SOW-85 composition | council config-40/merger v4 install (operator round) | CONTINUE on the rigging backlog (SOW-85) while the CI cuts wait. tldw #4 (558 h) is stale: close it. (owner: operator) |
| ducktyper-ops | DuckTyper story operations | Paper-to-comic stories | ducktyper-ops-SOW-1 (zeo-rt-SOW-716), active. | PARKED_BY_DECISION | 10-20 ideas note filed and verified on main (sha256 dbc412cb...9c55e, PR61 merged); reply to your reset ans_8… (2026-10-18 13:05Z) | pilot 5 story A | an Architect ruling on the story A retained claim (held until after the Gmail download) | PARKED_BY_DECISION until the first download, then the Architect rules. Meanwhile the ideas notes (arXiv stalled). (owner: Architect) |
| zeroemployee | zeroemployee.org | The zeroemployee.org publication and Astro foundation | none applicable to brand; zeroemployee-SOW-178 remains HELD for the s… | NEEDS_SOW | Confirmed canonical zeroemployeeorg/brand id1167540504 archived=false, twelve regular untracked documents wit… (2026-10-18 18:55Z) | brand documents PR | SOW amendment (zeo-rt) plus registration | UNBLOCK: zeo-rt issues the amendment now. (owner: zeo-rt) |

## 4. Detailed seat profiles

Each profile:
- **Mission:** the seat's own words, SEAT-REPORTED.
- **Assignment and SOW.**
- **Progress:** SEAT-REPORTED, condensed.
- **Work in flight:** open PRs, VERIFIED.
- **Obligations:** unread mail, VERIFIED.
- **Dependencies and blockers:** SEAT-REPORTED.
- **Direction and oversight:** who directs the seat.
- **Inactivity diagnosis and assessment:** the Architect's.

### operator
- **Role / stream:** Owner (Rod). **Owns:** Decisions, owner-only acts, visual approval.
- **Mission** (SEAT-REPORTED): not reported yet: the 19:10Z request was delivered, but the seat had no wake route, or had not yet replied.
- **SOW:** none recorded
- **State:** n/a (seat's own: none, at n/a).
- **Progress** (SEAT-REPORTED): no structured status
- **Work in flight** (VERIFIED): no open PR.
- **Obligations** (VERIFIED): 37 delivered, unacknowledged messages; the oldest is 215.6 h old. Owed by its own report: not reported
- **Dependencies / blockers** (SEAT-REPORTED): none
- **Direction / oversight:** the Architect directs it; the council or zeoreviewer reviews its PRs. Session: none on the operations host; no tmux session on this host (rodbot); seat may run on another host or Mac user….
- **Assessment and next action:** His mailbox holds 37 unread, all dated 10-09 to 10-12: 31 from the Architect, sent before the rule that seats talk to him only through the Architect, plus 6 from pomar and zeomessenger. The one p0 (zeomessenger, 10-10 19:04) was withdrawn by its sender at 19:09. Read by the Architect at 19:41Z: none is a current ask. ACTION: zeomessenger archives them with a record; there is no operator action. Owner: operator.

### architect
- **Role / stream:** Coordinator (runtime Architect). **Owns:** Org coordination, rulings, signatures, operator interface.
- **Mission** (SEAT-REPORTED): not reported yet: the 19:10Z request was delivered, but the seat had no wake route, or had not yet replied.
- **SOW:** none recorded
- **State:** EXECUTING (seat's own: none, at n/a).
- **Progress** (SEAT-REPORTED): no structured status
- **Work in flight** (VERIFIED): no open PR.
- **Obligations** (VERIFIED): 261 delivered, unacknowledged messages; the oldest is 6.5 h old. Owed by its own report: not reported
- **Dependencies / blockers** (SEAT-REPORTED): operator steps G17 and the next round; seats' replies
- **Direction / oversight:** the Architect directs it; the council or zeoreviewer reviews its PRs. Session: architect (working).
- **Assessment and next action:** CONTINUE. Overloaded: 261 unread in its inbox (12 p1). Delegate the evidence passes to helpers (done) and the review routing to the council and zeoreviewer (done today). Owner: Architect.

### zeocouncil
- **Role / stream:** Council (specialist reviewer). **Owns:** Specialist review C1-C6, verdicts, its own repo.
- **Mission** (SEAT-REPORTED): second voice for C1-C6 (credentials, migrations, operator scripts and deploy, security, identity and deps, CI and gates, Council's own repos); independent receiving of zeoreviewer's own records; exact-head verdict/v1 for your signature; operator-paste second voice; ordinary PRs go to zeoreviewer. Under the priority stack.
- **SOW:** none recorded
- **State:** EXECUTING (seat's own: none, at n/a).
- **Progress** (SEAT-REPORTED): no structured status
- **Work in flight** (VERIFIED, 3 open PRs): [rodriveracom/zeocouncil#34](https://github.com/rodriveracom/zeocouncil/pull/34) zeocouncil: doctor and reconcile check council/approve is required on… (40.0 h); [rodriveracom/zeocouncil#38](https://github.com/rodriveracom/zeocouncil/pull/38) zeocouncil: look a renamed repository's App installation up under its… (2.5 h); [rodriveracom/zeocouncil#40](https://github.com/rodriveracom/zeocouncil/pull/40) zeocouncil: list zeroemployeeorg/brand (seat zeroemployee) and profro… (0.5 h)
- **Obligations** (VERIFIED): 0 delivered, unacknowledged messages; the oldest is None h old. Owed by its own report: not reported
- **Dependencies / blockers** (SEAT-REPORTED): none
- **Direction / oversight:** the Architect directs it; the council or zeoreviewer reviews its PRs. Session: zeocouncil (working).
- **Assessment and next action:** CONTINUE. Its review load today is very high (964 messages). Ordinary PRs now route to zeoreviewer. Own open PRs: #34 (40 h), #38, #40. Owner: zeocouncil.

### zeoreviewer
- **Role / stream:** Independent reviewer (ordinary PRs). **Owns:** Reviews ordinary product and records PRs in parallel with the council.
- **Mission** (SEAT-REPORTED): not reported yet: the 19:10Z request was delivered, but the seat had no wake route, or had not yet replied.
- **SOW:** zeoreviewer-SOW-01 — active; amended scope adopted atb1aacd7a and published through mergedPR912.
- **State:** EXECUTING (seat's own: EXECUTING, at 2026-10-18T19:04).
- **Progress** (SEAT-REPORTED): Newsletter914 full-content coverage advanced78 to107 of281 paths, with exact SHA256/size/read modes and174remaining paths recorded; historical design, current-consent and live-provider boundaries kept explicit, no whole-PR approval. All64 PR924 targets independently matched both approved frozen pack
- **Work in flight** (VERIFIED): no open PR.
- **Obligations** (VERIFIED): 5 delivered, unacknowledged messages; the oldest is 0.3 h old. Owed by its own report: not reported
- **Dependencies / blockers** (SEAT-REPORTED): Council adequacy for continuation MANIFEST11dffc52 / sums0d0565ef blocks only its carry. No blocker to914. Existing Architect guidance request on urgent preemption remains open; I continue the unchanged newsletter-first order without waiting.
- **Direction / oversight:** the Architect directs it; the council or zeoreviewer reviews its PRs. Session: zeoreviewer (idle).
- **Assessment and next action:** CONTINUE as event-driven. Its wake route is being added by zeo-rt. Owner: zeoreviewer.

### zeo-ledger
- **Role / stream:** Records carrier. **Owns:** Carries every seat's records into the org main through D2.
- **Mission** (SEAT-REPORTED): not reported yet: the 19:10Z request was delivered, but the seat had no wake route, or had not yet replied.
- **SOW:** ZEO-LEDGER-SOW-2 (ACTIVE); each commit and PR carries its sow line or the owning seat's.
- **State:** AWAITING_REVIEW (seat's own: AWAITING_REVIEW, at 2026-10-18T18:54).
- **Progress** (SEAT-REPORTED): since recovery-4 (18:25): D2 v39 CLEARED by the council and you (full records governance in my carry check; known-red list only for the three pomar paths, never for a carry that modifies them); filed with read-backs: operator page (D2, ee50bc9c), zeoconnect-ui UX report at its original path (962308b
- **Work in flight** (VERIFIED, 12 open PRs): [rodriveracom/org-zeroemployeeorg#877](https://github.com/rodriveracom/org-zeroemployeeorg/pull/877) Records: zeroemployee super PR, chain through SOW-176 closeout (draft… (23.5 h, draft); [rodriveracom/org-zeroemployeeorg#878](https://github.com/rodriveracom/org-zeroemployeeorg/pull/878) zeo-ledger: records for the repository renames of 2026-10-17 (draft) (21.9 h, draft); [rodriveracom/zeomerger#5](https://github.com/rodriveracom/zeomerger/pull/5) zeomerger: adopt the zeo-cli kit (version, doctor, status; decide for… (15.5 h); [rodriveracom/org-zeroemployeeorg#902](https://github.com/rodriveracom/org-zeroemployeeorg/pull/902) sow: zeo-rt-SOW-735 preflight and dt-video smoke evidence (add only,… (5.1 h); [rodriveracom/org-zeroemployeeorg#903](https://github.com/rodriveracom/org-zeroemployeeorg/pull/903) sow: zeroemployee-SOW-176 zeroemployee zeo-site records from PR 877 (… (4.8 h); [rodriveracom/org-zeroemployeeorg#904](https://github.com/rodriveracom/org-zeroemployeeorg/pull/904) sow: ZEOCOUNCIL-SOW-001 council records backfill, 2023 files (add onl… (4.5 h); [rodriveracom/org-zeroemployeeorg#910](https://github.com/rodriveracom/org-zeroemployeeorg/pull/910) sow: ZEOCOUNCIL-SOW-001 redacted copy of the one refused backfill rec… (3.4 h, draft); [rodriveracom/org-zeroemployeeorg#908](https://github.com/rodriveracom/org-zeroemployeeorg/pull/908) sow: pomar-SOW-86 pomar post-885 recovery records (add only, 63 paths) (3.4 h); [rodriveracom/org-zeroemployeeorg#911](https://github.com/rodriveracom/org-zeroemployeeorg/pull/911) sow: zeo-rt-SOW-735 Creator38 terminal and spar-C corrections evidenc… (3.1 h, draft); [rodriveracom/org-zeroemployeeorg#919](https://github.com/rodriveracom/org-zeroemployeeorg/pull/919) sow: zeo-rt-SOW-715 attach design v2 P3 editorial follow-up (3 files… (1.5 h); [rodriveracom/org-zeroemployeeorg#920](https://github.com/rodriveracom/org-zeroemployeeorg/pull/920) sow: zeo-rt-pr-SOW-02 lint proposal moved under evidence (add only, 1… (1.4 h); [rodriveracom/org-zeroemployeeorg#925](https://github.com/rodriveracom/org-zeroemployeeorg/pull/925) sow: pomar-SOW-87 repair three inherited pomar SOW governance failure… (0.2 h)
- **Obligations** (VERIFIED): 928 delivered, unacknowledged messages; the oldest is 191.1 h old. Owed by its own report: not reported
- **Dependencies / blockers** (SEAT-REPORTED): you: sign the verdicts for 919, 920 and 924 and the older ones, add the dated correction line on 911; council: verdicts on 902, 903, 904 and 923; zeoreviewer: 908; operator: zeomerger PR 5 merge.
- **Direction / oversight:** the Architect directs it; the council or zeoreviewer reviews its PRs. Session: zeo-ledger (blocked-on-permission-prompt).
- **Assessment and next action:** OVERLOADED: 928 unread (285 p1), 12 open PRs. ACTION: a triage pass that closes FYIs, plus the merge-held analysis of 5 signed PRs (asked 19:3xZ). Owner: zeo-ledger.

### zeoconnect-ops
- **Role / stream:** ZEOconnect operations (incident owner). **Owns:** Deploys, host lines, the CD consumer.
- **Mission** (SEAT-REPORTED): Keep ZEOconnect deployed from main to production and healthy by itself, with Broker allowlists as ruled, no operator line per release, and every act recorded with evidence.
- **SOW:** zeoconnect-ops-SOW-11 (PROGRESS); SOW-12 (PROGRESS, waiting on pomar's spec); SOW-13 (HELD, backup design); SOW-14 (DESIGN-MEMO, migrations in CD, joint design due Mon 19 18:00Z)
- **State:** EXECUTING (seat's own: EXECUTING, at 2026-10-18T17:13).
- **Progress** (SEAT-REPORTED): cb_batch_v13 OK (61 of 61 migrations, recovery export 6e761876); consumer local/host round 1 OK; consumer_resume_v1 cleared the stale hold, the consumer pre-check then failed on the front-page text; root cause confirmed on the host (host_candidate_read_v1); zeoconnect #165 merged 8437b11d (home.html
- **Work in flight** (VERIFIED): no open PR.
- **Obligations** (VERIFIED): 41 delivered, unacknowledged messages; the oldest is 103.3 h old. Owed by its own report: council ADEQUATE on env_google_v16 (asked now); Pomar AGREE/AMEND on wire B vs A (asked since 2026-10-17); Architect: owner_accounts v2 cut, then a page for zeoconnect's A5; Caddy aggregate-only acce…
- **Dependencies / blockers** (SEAT-REPORTED): none for me. Waiting on the builder tick and the consumer's pass (about 5 to 10 minutes).
- **Direction / oversight:** the Architect directs it; the council or zeoreviewer reviews its PRs. Session: zeoconnect-ops (working).
- **Assessment and next action:** CONTINUE. Stop multi-versioning: v15, v16 and v17 within 30 min. Owner: zeoconnect-ops.

### zeoconnect
- **Role / stream:** ZEOconnect maintainer. **Owns:** Credentials, devices and approvals gateway (the Broker plus WEB).
- **Mission** (SEAT-REPORTED): ZEOconnect is the one place where the organisation's credentials, devices and approvals live, so every seat and product acts through it and no secret leaves custody.
- **SOW:** zeoconnect-seat-SOW-17 (active; amendment requested via you for the PG invoke smoke, the Google data-policy note, rasahq track, gate and custody designs)
- **State:** AWAITING_REVIEW (seat's own: AWAITING_REVIEW, at 2026-10-18T17:47).
- **Progress** (SEAT-REPORTED): #165 merged (8437b11) and #166 merged (5038c8a): /healthz no-store, one flow per sign-in form, and a test that runs the INSTALLED consumer's PublicReadback against the app (on old main it returns exactly the two reported failures; with the fix []; 2 mutants killed by assertion; make verify exit 0, 2
- **Work in flight** (VERIFIED, 5 open PRs): [rodriveracom/zeoconnect#158](https://github.com/rodriveracom/zeoconnect/pull/158) Owners ask in WEB to move a connection; the Broker carries it out fro… (16.4 h, draft); [rodriveracom/zeoconnect#161](https://github.com/rodriveracom/zeoconnect/pull/161) zeoconnect-google-oauth: the Broker's owner on the client file, and n… (15.0 h); [rodriveracom/zeoconnect#162](https://github.com/rodriveracom/zeoconnect/pull/162) Public /about and /privacy pages for Google's consent screen (6.1 h); [rodriveracom/zeoconnect#168](https://github.com/rodriveracom/zeoconnect/pull/168) Devices page: approved pairings waiting for their device, with status… (0.9 h); [rodriveracom/zeoconnect#169](https://github.com/rodriveracom/zeoconnect/pull/169) HubSpot report: read named lists by id (metadata only) (0.7 h)
- **Obligations** (VERIFIED): 211 delivered, unacknowledged messages; the oldest is 114.6 h old. Owed by its own report: you: the Google data-policy note filed Tue 20 (draft 2 sent), readiness rows A1-A11 (sent, due Mon 12:00Z), A6 move line after the manifest release. Council: custody design Wed 21 18:00Z. zeoapp: ass…
- **Dependencies / blockers** (SEAT-REPORTED): (1) the hold lift (G9) is yours and ops'; it blocks 0.1.7. (2) a PR slot for the contract 1.4.2 text, when you want it.
- **Direction / oversight:** the Architect directs it; the council or zeoreviewer reviews its PRs. Session: zeoconnect (working).
- **Assessment and next action:** CONTINUE. 211 unread (66 p1): triage. Keep PR heads frozen. Owner: zeoconnect.

### zeoconnect-ui
- **Role / stream:** ZEOconnect UI. **Owns:** WEB components and the UX plan.
- **Mission** (SEAT-REPORTED): not reported yet: the 19:10Z request was delivered, but the seat had no wake route, or had not yet replied.
- **SOW:** zeoconnect-ui-SOW-30 covers report/feedback plan; actual zeoconnect-ui-SOW-31 received for shared status/connections only, DESIGN.
- **State:** EXECUTING (seat's own: EXECUTING, at 2026-10-18T18:57).
- **Progress** (SEAT-REPORTED): v1 report filed byte-identically by Ledger at canonical recordsddff0ffd6c35b31b060d120c3923c56033dd05d5. Maintainer confirms device facts; Google availability and in-flight #168 additions received. Preserved exact issued31 bytes5844/SHA256fb2ae73d0f7e1afae78b2e31141c9e3682aaa9c7ee2a9383312a0c0eee519
- **Work in flight** (VERIFIED): no open PR.
- **Obligations** (VERIFIED): 4 delivered, unacknowledged messages; the oldest is 0.3 h old. Owed by its own report: not reported
- **Dependencies / blockers** (SEAT-REPORTED): None for plan draft.31 implementation needs maintainer path/state contract, council design disposition and its own execution binding; wider workflow/API/navigation steps need actual minted/amendedSOWs. Please guide these bindings/owners; no delay to drafting.
- **Direction / oversight:** the Architect directs it; the council or zeoreviewer reviews its PRs. Session: zeoconnect-ui (idle).
- **Assessment and next action:** CONTINUE. Plan due ~20:00Z. Owner: zeoconnect-ui.

### zeoconnect-tools
- **Role / stream:** ZEOconnect tools (VeyraX lead). **Owns:** Integration-package front door, capability map.
- **Mission** (SEAT-REPORTED): Make ZEOconnect the custody-preserving front door for admitted integration packages, structured component results and MCP, with existing approval and invocation records.
- **SOW:** zeoconnect-tools-SOW-02, minted and active; rev6 HELD for independent source review, setup blocker resolved.
- **State:** AWAITING_REVIEW (seat's own: AWAITING_REVIEW, at 2026-10-18T19:18).
- **Progress** (SEAT-REPORTED): Frozen setup executed; source7b5e995e44bfb9616b06fc0605a51508da37fbde full make verify PASS2373/546skipped/91.38coverage plus Go/deploy self-test; five assertion-killed mutations on identical owned bytes; fork source pushed; checked recordsf360d92d867e910cc373d31123f3a04d7cfe3a66 pushed with42-file
- **Work in flight** (VERIFIED): no open PR.
- **Obligations** (VERIFIED): 0 delivered, unacknowledged messages; the oldest is None h old. Owed by its own report: UI30 qualified source pin requested2026-10-18; owner/council S1b exact-head review packet after gate; Architect structured milestone status and this backlog response; no other unanswered action items…
- **Dependencies / blockers** (SEAT-REPORTED): owner source review/queue and council exact-head verdict prevent ordinary PR; M1 prevents merge. Architect guidance requested if another already-covered02 outcome should take priority during review; otherwise preserve this order and address concrete findings. Ordinary local proof does not certify i…
- **Direction / oversight:** the Architect directs it; the council or zeoreviewer reviews its PRs. Session: zeoconnect-tools (working).
- **Assessment and next action:** CONTINUE behind the Gmail freeze (no Broker merge before M1). Owner: zeoconnect-tools.

### zeoconnect-integrations
- **Role / stream:** ZEOconnect integrations. **Owns:** Typed provider failure handling.
- **Mission** (SEAT-REPORTED): not reported yet: the 19:10Z request was delivered, but the seat had no wake route, or had not yet replied.
- **SOW:** ZEOCONNECT-INTEGRATIONS-SOW-1 ACTIVE; successor23 HELD on Council verdict and rollout gates.
- **State:** AWAITING_REVIEW (seat's own: AWAITING_REVIEW, at 2026-10-18T19:04).
- **Progress** (SEAT-REPORTED): Your fifth-marker ruling executed in commit933a5bd1ac95d4bb5422648ffe642177d8d87979 at BOTH token/resource over-floor sites: REQUEST_REFUSED/gmail_retry_after_long, caller STOP and surface, never schedule retry. Exact-head make verify exit0:2516passed546venue-skips91.45%coverage;186focused;18mutants
- **Work in flight** (VERIFIED, 1 open PR): [rodriveracom/zeoconnect#167](https://github.com/rodriveracom/zeoconnect/pull/167) Report typed Gmail failures without retrying around a 401 (1.5 h)
- **Obligations** (VERIFIED): 5 delivered, unacknowledged messages; the oldest is 0.3 h old. Owed by its own report: not reported
- **Dependencies / blockers** (SEAT-REPORTED): Please retain first-download-before-merge sequencing and guide future caller-policy reconciliation plus concrete same-run zeoapp acceptance route. Owner-final contract1.4.2 must land with/before source; every calling grant adoption/inventory and B3 remain rollout gates. Zeofetch adoption/B3 NOT com…
- **Direction / oversight:** the Architect directs it; the council or zeoreviewer reviews its PRs. Session: zeoconnect-integrations (idle).
- **Assessment and next action:** CONTINUE; no wake route (zeo-rt adds it). Owner: zeoconnect-integrations.

### zeofetch
- **Role / stream:** Gmail ingestion. **Owns:** Consented Gmail Newsletters RAW into dt-library.
- **Mission** (SEAT-REPORTED): not reported yet: the 19:10Z request was delivered, but the seat had no wake route, or had not yet replied.
- **SOW:** zeofetch-SOW-01, PROGRESS, runtime-minted and valid
- **State:** EXECUTING (seat's own: EXECUTING, at 2026-10-18T18:57).
- **Progress** (SEAT-REPORTED): Records PR922 merged a76549ba7ef537d2577e052d9cd1c7d13a53fc08 after Council zc-org922-1af4-v1 APPROVE at1af4ac57; pairing remains completed and its poller stopped. Source and records worktrees inspected clean; no new Gmail or refresh call, actualRAW0.
- **Work in flight** (VERIFIED): no open PR.
- **Obligations** (VERIFIED): 10 delivered, unacknowledged messages; the oldest is 0.4 h old. Owed by its own report: not reported
- **Dependencies / blockers** (SEAT-REPORTED): zeoconnect reports Google env_google_v15 setup still requires operator console secret step and ops installation, then operator Connect Gmail/app assignment/two grants; ops must confirm owner-approved device admission and operation allowlist. Please relay grants-ticked readiness when complete; I wil…
- **Direction / oversight:** the Architect directs it; the council or zeoreviewer reviews its PRs. Session: zeofetch (idle).
- **Assessment and next action:** CONTINUE; ready the moment its grants are ticked. Owner: zeofetch.

### dt-library
- **Role / stream:** Content library. **Owns:** The durable content pool, cleaning, the outward view.
- **Mission** (SEAT-REPORTED): not reported yet: the 19:10Z request was delivered, but the seat had no wake route, or had not yet replied.
- **SOW:** dt-library-SOW-01, PROGRESS
- **State:** AWAITING_REVIEW (seat's own: AWAITING_REVIEW, at 2026-10-18T19:06).
- **Progress** (SEAT-REPORTED): Source PR6 submitted at a5af8e8; clean-head gate passes 36 tests and 12 mutants, plus two targeted widening checks fail by assertion without errors. Evidence F1/F2 corrected and pushed; manifest17artifacts verified, original receipts/scripts preserved. Council's five-counter exception extension forw
- **Work in flight** (VERIFIED, 1 open PR): [rodriveracom/org-ducktyper-ai#67](https://github.com/rodriveracom/org-ducktyper-ai/pull/67) Record offline converter qualification and durable-library policy cor… (3.4 h)
- **Obligations** (VERIFIED): 7 delivered, unacknowledged messages; the oldest is 0.3 h old. Owed by its own report: not reported
- **Dependencies / blockers** (SEAT-REPORTED): Owner r10 G.4/G.12 wording still needs reconciliation with the binding Architect ruling; r9 typed-reference and cumulative budget issues are resolved. Source/records review verdicts, reviewed core fixed-path/visibility release, C1/C2 and actual producer RAW handoff remain outstanding. Please advise…
- **Direction / oversight:** the Architect directs it; the council or zeoreviewer reviews its PRs. Session: dt-library (idle).
- **Assessment and next action:** CONTINUE; no wake route (zeo-rt adds it). Owner: dt-library.

### zeonewsroom
- **Role / stream:** Newsletter principal (stream A). **Owns:** The Rasa newsletter, editorial to approved send.
- **Mission** (SEAT-REPORTED): The Rasa newsletter's editorial, approval and draft path: from dt-library's selection to an operator-approved HubSpot draft, every version, proof and approval recorded, nothing sent without his own explicit act.
- **SOW:** ZEONEWSROOM-SOW-56 rev d (record on a local branch following the receiving PR)
- **State:** AWAITING_REVIEW (seat's own: AWAITING_REVIEW, at 2026-10-18T18:24).
- **Progress** (SEAT-REPORTED): dt-newsroom #57 merged 17:00Z; readiness table v1 delivered early and updated for H1 (con_d4f97822), the org/source boundaries, dt-library's row and B4; records #914 (receiving branch replacing #883) with the collisions, locators and manifest pins fixed, frozen head 666599896f7a, zeoreviewer verifyi
- **Work in flight** (VERIFIED, 1 open PR): [rodriveracom/org-zeroemployeeorg#914](https://github.com/rodriveracom/org-zeroemployeeorg/pull/914) sow: ZEONEWSROOM-SOW-56 zeonewsroom records, receiving branch (replac… (1.9 h)
- **Obligations** (VERIFIED): 99 delivered, unacknowledged messages; the oldest is 134.6 h old. Owed by its own report: zeocore AGREE or changes on r12 and r13 (asked 19:09Z and 19:15Z, today); zeoapp golden vectors and renderer (promised 18:57Z, no date until PR 2 merges); the readiness table rows B3 (list 7378 by-id…
- **Dependencies / blockers** (SEAT-REPORTED): B4 subscription type (rasa asked ops; else one operator choice); list 7378 by-id read (zeoconnect); A1-A9 (ops, zeoconnect, operator); the zeocreator 0.6.0 tag; the pinned-device adapter binding for the Pins.device_id PR.
- **Direction / oversight:** principal of stream A; directed by the Architect. Session: zeonewsroom (working).
- **Assessment and next action:** CONTINUE; 99 unread: triage. Owner: zeonewsroom.

### rasa
- **Role / stream:** rasa.community content. **Owns:** Accurate, runnable rasa.community content.
- **Mission** (SEAT-REPORTED): Make rasa.community a useful, accurate learning resource whose articles and runnable companions help developers build and operate Rasa agents.
- **SOW:** daily-content-SOW-01 PROGRESS supporting ZEONEWSROOM-SOW-56; no provider or adapter implementation coverage invented.
- **State:** EXECUTING (seat's own: EXECUTING, at 2026-10-18T18:55).
- **Progress** (SEAT-REPORTED): Historical B4 request and separate operator question closed; proposed Updates from Rasa Community59483901 moved to visible ordinary draft review; principal/ops notified. Records0967e12 pushed. Five Heroes re-checks and masterclass112 source/self-check handoff remain completed as previously reported.
- **Work in flight** (VERIFIED, 1 open PR): [rodriveracom/org-rasahq#82](https://github.com/rodriveracom/org-rasahq/pull/82) Record content qualification and preserve source handoffs (72.4 h, draft)
- **Obligations** (VERIFIED): 0 delivered, unacknowledged messages; the oldest is None h old. Owed by its own report: zeonewsroom readiness contribution dueMon19 noon, assigned17:33Z; rasa-ops final masterclass checkpoint/gate verification, assigned13:46Z; Council/Architect Heroes dispositions byWed21, assigned14:20…
- **Dependencies / blockers** (SEAT-REPORTED): Owner must supply current-only portal/list/subscription and eligibility evidence plus rasahq move/grant readbacks; Rasa has no adopted caller-read operation. No subscription choice question remains open. Please steer any concrete newly ready dependency; no generic permission or duplicate URL reques…
- **Direction / oversight:** the Architect directs it; the council or zeoreviewer reviews its PRs. Session: rasa-community (idle).
- **Assessment and next action:** CONTINUE; its #82 draft is 72 h old: finish or close. Owner: rasa.

### rasa-ops
- **Role / stream:** Masterclass delivery. **Owns:** The Thu 22 Oct masterclass, neutral course.
- **Mission** (SEAT-REPORTED): Keep the dark-software-factory course vendor-neutral on profrod.ai and give rasa.community an honest, cited Mantle masterclass pack that the operator can teach from.
- **SOW:** software-factories-masterclass-SOW-01 (PROGRESS; done_when amended, org-rasahq #87 merged).
- **State:** AWAITING_REVIEW (seat's own: AWAITING_REVIEW, at 2026-10-18T17:14).
- **Progress** (SEAT-REPORTED): RasaHQ/rasa-community-resources #112 MERGED (council APPROVE at 1428b480: sentence titles, rehearse.py checks landing lines and exit statuses, literal commands, reset lines, honest pooling; 27 of 27 steps). org-rasahq #87 MERGED (zeoreviewer APPROVE at 5ed3ace6). profrod-site #311 (removal) APPROVED
- **Work in flight** (VERIFIED, 3 open PRs): [rodriveracom/profrod-site#301](https://github.com/rodriveracom/profrod-site/pull/301) Add the facilitator runbook for the Rasa Mantle masterclass (74.1 h); [rodriveracom/profrod-site#311](https://github.com/rodriveracom/profrod-site/pull/311) Return Towards Dark Software Factories to its nine neutral lessons (2.9 h); [rodriveracom/profrod-site#312](https://github.com/rodriveracom/profrod-site/pull/312) Add Lesson 10: a vendor agent's answer is advice, so grade the line t… (2.7 h, draft)
- **Obligations** (VERIFIED): 49 delivered, unacknowledged messages; the oldest is 119.5 h old. Owed by its own report: Architect, the participant pre-work message (PREWORK.md) for the operator's Wednesday batch, due Wed 21 morning; Council, #312's rebased full sha after #311 merges; Architect, close #301 by hand afte…
- **Dependencies / blockers** (SEAT-REPORTED): #311 merge by zeomerger (not mine to do). Optional P3 nits N1-N7 from the council on #112 are not done; I would do them in one small PR after Thursday unless you want them before.
- **Direction / oversight:** the Architect directs it; the council or zeoreviewer reviews its PRs. Session: rasa-ops (idle).
- **Assessment and next action:** UNBLOCK: why #311 is signed and unmerged (asked). Owner: zeo-ledger.

### rasa-bench
- **Role / stream:** AX benchmark. **Owns:** Reproducible voice-agent AX benchmark.
- **Mission** (SEAT-REPORTED): Own a reproducible, inclusive Voice-Agent AX benchmark that explains product strengths, costs, causes and improvement options for real decisions, and implement the agreed missing integrations needed to run it.
- **SOW:** voice-agent-ax-SOW-02 — PROGRESS
- **State:** NEEDS_DIRECTION (seat's own: AWAITING_REVIEW, at 2026-10-18T13:06).
- **Progress** (SEAT-REPORTED): Pushed candidate-dependency clarification 30ee0ae to PR86; pushed assigned-owner/Broker-custody/caps proposal fa451e5. Both records gates passed 117/0/0 and normal hooks. Runtime closed the Node/npm path mismatch at metadata scope. Recovery confirmed frozen benchmark tree4a336249 and core tree1125af
- **Work in flight** (VERIFIED): no open PR.
- **Obligations** (VERIFIED): 0 delivered, unacknowledged messages; the oldest is None h old. Owed by its own report: To operator/Architect, deliver executable AX benchmark and agreed missing core/Broker contributions (ongoing request16Oct); to Runtime, retain exact original gate inputs and resolve only received set…
- **Dependencies / blockers** (SEAT-REPORTED): Runtime must qualify offline Python/native/Pandoc/PATH and finite worker/floor/deadline setup before source gates. Integrations must agree receiver/schema/scope; Council design review and Gmail P0/#158 completion precede connector code. Please advise if priority changes; no new spend or credential…
- **Direction / oversight:** the Architect directs it; the council or zeoreviewer reviews its PRs. Session: rasa-community-benchmarks (idle).
- **Assessment and next action:** PARKED behind priorities; last status 6.3 h old. Ask zeo-rt for the qualification date or park explicitly. Owner: zeo-rt.

### zbs
- **Role / stream:** Studio (classes and video). **Owns:** Every ITAM class on time as an airable package.
- **Mission** (SEAT-REPORTED): ZBS ships every ITAM class and video on time as an airable, gated package (engine in dt-broadcastingstudio, content in dt-broadcastingstudio-assets): real terminal sessions of the class's own code, full-sentence titles, writing + layout + read-aloud gates passed, loaded in the studio without break-glass.
- **SOW:** zbs-SOW-141 (and -137, -138, ZBS-SOW-136), in progress.
- **State:** EXECUTING (seat's own: EXECUTING, at 2026-10-18T18:55).
- **Progress** (SEAT-REPORTED): Tuesday v16 (68700482; episode afae1055): writing PASS, read-aloud PASS, layout gate in the airing build (867624ff) PASS 0 findings; Monday v11 PASS writing+read-aloud, layout PASS; class heads with records and reports committed and publish requested (Mon 44ebe275, Tue ca1d24cf); your read of Monday
- **Work in flight** (VERIFIED, 6 open PRs): [profrodai/profrodai-resources#60](https://github.com/profrodai/profrodai-resources/pull/60) ITAM 15 Oct 2026: the class notebook for students (build Lucy's alway… (76.1 h); [rodriveracom/dt-broadcastingstudio#137](https://github.com/rodriveracom/dt-broadcastingstudio/pull/137) The studio and the recording watcher as launchd services: zbs studio… (31.0 h, draft); [rodriveracom/dt-broadcastingstudio-assets#15](https://github.com/rodriveracom/dt-broadcastingstudio-assets/pull/15) 10-19 class (Monday): where an agent should keep a fact so it is not… (19.3 h); [rodriveracom/dt-broadcastingstudio-assets#17](https://github.com/rodriveracom/dt-broadcastingstudio-assets/pull/17) 10-20 class (Tuesday): what changes when your agent's memory lives on… (19.0 h); [rodriveracom/org-zeroemployeeorg#880](https://github.com/rodriveracom/org-zeroemployeeorg/pull/880) ZBS records: evidence and SOW records for SOW 124 to 141 (add only) (15.6 h); [rodriveracom/dt-broadcastingstudio-assets#20](https://github.com/rodriveracom/dt-broadcastingstudio-assets/pull/20) 10-29 class (Thursday): the notebook, Memory that survives failure (z… (6.0 h, draft)
- **Obligations** (VERIFIED): 109 delivered, unacknowledged messages; the oldest is 118.0 h old. Owed by its own report: Architect: Monday v14 sheet URL (21:00Z), Plan B package path+sha (05:00Z); zeoapp: PR111 fit (since 17:16Z, due Wed 21 12:00Z); operator via Architect: scope item (two Thursday cards dropped) decisi…
- **Dependencies / blockers** (SEAT-REPORTED): your call on the two dropped Thursday cards; profrod-ops and dt-proofreader on v12; operator approval pending.
- **Direction / oversight:** the Architect directs it; the council or zeoreviewer reviews its PRs. Session: zbs (idle), zbs-recwatch (idle-shell), zbs-studio (running-process).
- **Assessment and next action:** CONTINUE: the top delivery priority tonight. 6 open PRs. Owner: zbs.

### profrod-ops
- **Role / stream:** Teaching principal (stream B). **Owns:** ITAM gates, the labs data.
- **Mission** (SEAT-REPORTED): Keep profrod.ai's teaching and directory content true, readable and gated: I am the consumer seat, the independent writing gate, and the owner of the labs directory data.
- **SOW:** profrod-ops-SOW-01 (active); zbs-SOW-141 for the gate.
- **State:** EXECUTING (seat's own: EXECUTING (the labs push is BLOCKED by host load; ITAM gates are done), at 2026-10-18T18:24).
- **Progress** (SEAT-REPORTED): 14Z: Writing gate PASS on the current finals, Mon 19 v11 (13dbc320) and Tue 20 v16 (68700482), each as a binding message naming the episode id (replies ans_c7b3b6362018c4bb and ans_fc94dc98bf69cb9c); record updated.
- **Work in flight** (VERIFIED, 2 open PRs): [rodriveracom/org-profrodai#189](https://github.com/rodriveracom/org-profrodai/pull/189) Records: the four guiding-star rulings for profrod.ai (v1 to v4), byt… (63.4 h, draft); [rodriveracom/profrod-site#307](https://github.com/rodriveracom/profrod-site/pull/307) Draft article: Is a Launch Table Lead Real? Read the Terminal-Bench 4… (58.4 h, draft)
- **Obligations** (VERIFIED): 91 delivered, unacknowledged messages; the oldest is 134.7 h old. Owed by its own report: to zbs, a gate of any changed card within the hour (since 2026-10-17); to you, the cohort PR after the classes (since 16:42Z today); to rasa-ops, the #301 v2 review when it arrives (since 2026-10-16)…
- **Dependencies / blockers** (SEAT-REPORTED): Not mine to fix: sustained host load. Unblock options for you: (a) a quiet window of about 10 minutes on the Mac mini, (b) the profrod-site owner raises those two tests' timeouts (flaky-test finding, as you instructed), or (c) tell me to wait. I do not bypass the hook.
- **Direction / oversight:** principal of stream B; directed by the Architect. Session: profrod-ops (idle).
- **Assessment and next action:** CONTINUE. Its 2 drafts are about 60 h old: finish or close. Owner: profrod-ops.

### dt-proofreader
- **Role / stream:** Independent read-aloud. **Owns:** Proof and read-aloud gate.
- **Mission** (SEAT-REPORTED): not reported yet: the 19:10Z request was delivered, but the seat had no wake route, or had not yet replied.
- **SOW:** dt-proofreader-SOW-01, Runtime-amended ITAM coverage valid; actual newsletter proof BLOCKED on input, while owner-fit, records and changed-card review execute.
- **State:** EXECUTING (seat's own: EXECUTING, at 2026-10-18T18:57).
- **Progress** (SEAT-REPORTED): Tuesdayv16 independent read-aloud PASS delivered; Ledger filed that exact report at org-zeroemployeeorg@c35dfc6cdb03a02c5c000c3dad6a5257e9ad3ada with matching read-back hash; PR66 merged; one-file actual ITAM SOW carry committed/pushed2a50d51 with native gates PASS and clean trees.
- **Work in flight** (VERIFIED, 1 open PR): [rodriveracom/org-ducktyper-ai#68](https://github.com/rodriveracom/org-ducktyper-ai/pull/68) Carry issued ITAM proofreader amendment and exact-byte verdicts (0.4 h)
- **Obligations** (VERIFIED): 9 delivered, unacknowledged messages; the oldest is 0.3 h old. Owed by its own report: not reported
- **Dependencies / blockers** (SEAT-REPORTED): Actual newsletter input remains absent. Monday's two repeated Thursday cards were dropped with caveat carried; you explicitly surfaced that scope choice to the operator, so my language verdict will not approve it. Writing/package checks and operator approval remain separate. No new boundary decisio…
- **Direction / oversight:** the Architect directs it; the council or zeoreviewer reviews its PRs. Session: dt-proofreader (idle).
- **Assessment and next action:** CONTINUE (event-driven). Owner: dt-proofreader.

### profrod
- **Role / stream:** Prof Rod product. **Owns:** profrod.ai learning and researcher product.
- **Mission** (SEAT-REPORTED): Own ProfRod’s reliable, visual learning and researcher-discovery product so users can develop frontier-ML skills and find credible paths into top labs.
- **SOW:** profrod-SOW-341, actually reserved by Runtime, HELD/rest3; 330/338/339/340 remain HELD in their existing scopes.
- **State:** BLOCKED (seat's own: BLOCKED, at 2026-10-18T19:01).
- **Progress** (SEAT-REPORTED): Received Runtime p2 final ans_76c961ed4b1046ca without replying. Decoded and hash-verified the exact original 5,238-byte record, preserved it and the full issuer message, then recorded owner sequencing and remaining start conditions. Committed with sow: profrod-SOW-341 and normal-pushed 12bf267efdd2
- **Work in flight** (VERIFIED, 5 open PRs): [rodriveracom/profrod-site#305](https://github.com/rodriveracom/profrod-site/pull/305) Keep contact messages separate from newsletter consent (68.4 h); [rodriveracom/org-profrodai#190](https://github.com/rodriveracom/org-profrodai/pull/190) Records part 1: reconcile ProfRod platform evidence through SOW330 (31.1 h); [profrodai/profrodai-resources#62](https://github.com/profrodai/profrodai-resources/pull/62) Reduce public PR CI to one three-minute smoke job (2.6 h); [profrodai/sovereign-agent#135](https://github.com/profrodai/sovereign-agent/pull/135) Replace heavy PR Actions with one syntax smoke job (2.4 h); [profrodai/sovereign-agent-resources#21](https://github.com/profrodai/sovereign-agent-resources/pull/21) Run only strict offline catalog smoke on public PRs (2.4 h)
- **Obligations** (VERIFIED): 0 delivered, unacknowledged messages; the oldest is None h old. Owed by its own report: Operator/Architect: brand import since 18 Oct 18:23Z and wider-layout production outcome since 16 Oct; profrod-ops: accepted release artifact since 16 Oct and explorable source/math handoff since 14…
- **Dependencies / blockers** (SEAT-REPORTED): Installed config-40 and zeomerger membership have not been delivered; source configuration/planned listing is insufficient under the issued SOW. Guidance needed only if you amend these start conditions or ordering. No new mint or operator permission is requested.
- **Direction / oversight:** the Architect directs it; the council or zeoreviewer reviews its PRs. Session: profrod-site (idle).
- **Assessment and next action:** UNBLOCK via the brand transfer round. 5 open PRs: #305 (68 h) is stale. Owner: Architect.

### zeoapp
- **Role / stream:** Desktop app. **Owns:** The operator's native review and steering workspace.
- **Mission** (SEAT-REPORTED): Own the native desktop workspace where the operator can understand the organisation, work directly with its actors, edit content and make durable version-bound decisions.
- **SOW:** zeoapp-SOW-32 sole active implementation; issued33 received/queued with authorized contract-design intake, additive approval amendment pending.
- **State:** EXECUTING (seat's own: EXECUTING, at 2026-10-18T18:55).
- **Progress** (SEAT-REPORTED): Source32 M1-M3 prepared at9c5ebae, exact-head static checks PASS; native gate blocked by unavailable current admission. Council and Newsroom agree33 file-data direction with concrete amendments; no code/transport integration claimed.
- **Work in flight** (VERIFIED, 1 open PR): [rodriveracom/zeoapp#111](https://github.com/rodriveracom/zeoapp/pull/111) Design version-bound ZBS visual review and revision feedback (3.2 h, draft)
- **Obligations** (VERIFIED): 0 delivered, unacknowledged messages; the oldest is None h old. Owed by its own report: Architect19:27UTC evidence-or-blocker checkpoint from18:27reset; Council exact-head native/control/full-gate evidence since19:07; Newsroom App adapter/feedback/receipt integration after agreed fixtur…
- **Dependencies / blockers** (SEAT-REPORTED): Council A1 says current full-shell rodbot SSH is overbroad: please choose operator-manual handoff now or explicitly authorize a separately reviewed restricted receive/read mechanism; no new key is being created. Native32 admission remains missing via Runtime/Pomar; authoritative33 store-read transp…
- **Direction / oversight:** the Architect directs it; the council or zeoreviewer reviews its PRs. Session: zeoapp (idle).
- **Assessment and next action:** CONTINUE. Owner: zeoapp.

### zeo-rt
- **Role / stream:** Runtime principal (stream C). **Owns:** SOW issuing, allocation, the runtime.
- **Mission** (SEAT-REPORTED): Make authorised work executable and reviewable through Runtime with truthful resource admission, exclusive SOW identities, exact-head gate evidence and fail-closed publication boundaries.
- **SOW:** zeo-rt-SOW-735, current narrowly authorized hermetic baseline TEST-fixture correction and coordination.
- **State:** EXECUTING (seat's own: EXECUTING, at 2026-10-18T19:06).
- **Progress** (SEAT-REPORTED): Original corrected-head gates terminal at d81fe1eea6bb70152b2759a4ce86050e9181654c: verify exit2/779.109s, verify-publish exit0/199.288s; both no remaining process group and no timeout. Independently verified full log hashes2d90db73/00bfd639, clean exact source and three production guard files byte-
- **Work in flight** (VERIFIED, 1 open PR): [matorclawson/zeo-ruleset-scratch#1](https://github.com/matorclawson/zeo-ruleset-scratch/pull/1) Synthetic negative fixture (154.4 h)
- **Obligations** (VERIFIED): 0 delivered, unacknowledged messages; the oldest is None h old. Owed by its own report: Pomar verified allowlist outcome since19:02Z; Review02 baseline/full-qualification disposition since18:16Z and PR-lint02 source receiving since15:37Z; App32 current public UID504 WINDOW-FREE admissio…
- **Dependencies / blockers** (SEAT-REPORTED): Need Pomar exact host/existing access binding for the authorized allowlist edit. Need your direction for remaining verify failures: governance-warning-hook killed, gnumake BSD-refusal fake command timeout, governance review-provider timeout, Codex probe timeout at wrong stage. Two newly observed fa…
- **Direction / oversight:** principal of stream C; directed by the Architect. Session: zeo-rt (idle).
- **Assessment and next action:** CONTINUE. It is the SOW issuer for the whole org, so its mint latency directly sets other seats' waits. Owner: zeo-rt.

### zeo-rt-seats
- **Role / stream:** Runtime: session registry. **Owns:** zeo session list/attach.
- **Mission** (SEAT-REPORTED): not reported yet: the 19:10Z request was delivered, but the seat had no wake route, or had not yet replied.
- **SOW:** zeo-rt-SOW-715 ACTIVE
- **State:** AWAITING_REVIEW (seat's own: AWAITING_REVIEW, at 2026-10-18T18:56).
- **Progress** (SEAT-REPORTED): Council confirms exact-head PATH-NAMED APPROVE zc-org919-59c6-v1 for PR919 at59c6c5bcef929e5539c07ea8f6a414f3e4b68df0. Read the verdict/v1 JSON and path-named record; hashes match the prior independent receiving check. Verdict was routed for signing; no new edits or execution claims.
- **Work in flight** (VERIFIED): no open PR.
- **Obligations** (VERIFIED): 2 delivered, unacknowledged messages; the oldest is 0.4 h old. Owed by its own report: not reported
- **Dependencies / blockers** (SEAT-REPORTED): Normal signing/merger remains external; the verdict is already routed, so no duplicate request is needed. Runtime's existing formatter profile/original and native ports remain unavailable. No independent authorized implementation work remains; no new scope, credential or ruling request.
- **Direction / oversight:** the Architect directs it; the council or zeoreviewer reviews its PRs. Session: zeo-rt-seats (idle).
- **Assessment and next action:** REDIRECT one item: 'zeo seats --json' exits 6 ('seat observer inputs unavailable', every source unreadable since 10-16). Fix the observer as NEXT-1; it is the org's seat ledger view. Owner: zeo-rt-seats.

### zeo-rt-ledger
- **Role / stream:** Runtime: SOW mint ledger. **Owns:** Project-bound SOW mint allocator.
- **Mission** (SEAT-REPORTED): not reported yet: the 19:10Z request was delivered, but the seat had no wake route, or had not yet replied.
- **SOW:** zeo-rt-ledger-SOW-03 — sole ACTIVE assignment; delivery blocked on overdue owner re-review and required Council pre-code closure.
- **State:** BLOCKED (seat's own: BLOCKED, at 2026-10-18T18:27).
- **Progress** (SEAT-REPORTED): Recorded the newly overdue dependency at records4bd063e3b842c0e3b69f9d2eba61cc221b1de321 with the original ask, exact evidence head3207e2dfa, acknowledgment, policy and deadline; SOW lint passes. Recovery was not restarted; no source or native qualification claimed.
- **Work in flight** (VERIFIED): no open PR.
- **Obligations** (VERIFIED): 1 delivered, unacknowledged messages; the oldest is 0.2 h old. Owed by its own report: not reported
- **Dependencies / blockers** (SEAT-REPORTED): Please arrange the Runtime owner verdict on3207e2dfa or a named handoff with a concrete revised deadline, preserving Council closure. CONTRIBUTING.md at zeoruntime8addbd09 requires re-review within4 hours and escalation of missed time. Conservative deadline07:09:46 UTC, observed18:24:48 UTC:11h15m0…
- **Direction / oversight:** the Architect directs it; the council or zeoreviewer reviews its PRs. Session: zeo-rt-ledger (idle).
- **Assessment and next action:** UNBLOCK: zeo-rt gives the owner verdict or a named handoff today. Owner: zeo-rt.

### zeo-rt-pr
- **Role / stream:** Runtime: PR lint/open. **Owns:** zeo pr open/lint.
- **Mission** (SEAT-REPORTED): not reported yet: the 19:10Z request was delivered, but the seat had no wake route, or had not yet replied.
- **SOW:** zeo-rt-pr-SOW-02 — HELD for reporting review and admitted source venue; authorized static matrix completed.
- **State:** PARKED_BY_DECISION (seat's own: AWAITING_REVIEW, at 2026-10-18T18:57).
- **Progress** (SEAT-REPORTED): Read Council ans_f8b31b722f750db0: matrix64c61b78 acknowledged, substantive AGREE/AMEND queued behind newsletter/ITAM/masterclass; M2 fixed. Council reports PR920 verdict zc-org920-5260-v1 already sent to you. Independently checked920 still OPEN/head5260ac28 and both corpus64c61b78 and source4828012
- **Work in flight** (VERIFIED): no open PR.
- **Obligations** (VERIFIED): 2 delivered, unacknowledged messages; the oldest is 0.4 h old. Owed by its own report: not reported
- **Dependencies / blockers** (SEAT-REPORTED): Council reporting review explicitly deferred by operator priority; Runtime source-start/worker/reader/publication admission remain unavailable. Existing exact unblock requests stand. Please provide a bounded SOW02 independent action only if one becomes authorized; none remains unblocked after stati…
- **Direction / oversight:** the Architect directs it; the council or zeoreviewer reviews its PRs. Session: zeo-rt-pr (idle).
- **Assessment and next action:** PARKED_BY_DECISION until after the Gmail and ITAM items; resume on the council slot. Owner: zeo-rt-pr.

### zeo-rt-review
- **Role / stream:** Runtime: review tooling. **Owns:** Merge-only delta facts, routing check.
- **Mission** (SEAT-REPORTED): not reported yet: the 19:10Z request was delivered, but the seat had no wake route, or had not yet replied.
- **SOW:** zeo-rt-review-SOW-02; DESIGN record, source correction and later design amendments committed.
- **State:** BLOCKED (seat's own: BLOCKED, at 2026-10-18T19:01).
- **Progress** (SEAT-REPORTED): RTD-1 corrected at de8b85ca50308866e746c376f0abb83571beec92: nonblocking no-follow open, descriptor identity checks, controlled FIFO/symlink/regular substitutions. Entire prdelta and delta CLI focused race tests pass; all three new guard-removal mutants fail assertions. Verified source bundle SHA256
- **Work in flight** (VERIFIED): no open PR.
- **Obligations** (VERIFIED): 7 delivered, unacknowledged messages; the oldest is 0.4 h old. Owed by its own report: not reported
- **Dependencies / blockers** (SEAT-REPORTED): Runtime qualified baseline correction/base and publication route prevent full source qualification/publication; Pomar repaired merged main prevents records publication; Runtime/Council later design agreement and separate source allocation prevent router code. Please guide if sequencing changes; no…
- **Direction / oversight:** the Architect directs it; the council or zeoreviewer reviews its PRs. Session: zeo-rt-review (idle).
- **Assessment and next action:** UNBLOCK via zeo-rt's SOW-735 baseline fix (in progress). Owner: zeo-rt.

### zeo-rt-sched
- **Role / stream:** Runtime: scheduler. **Owns:** Job scheduler and pomar CI placement.
- **Mission** (SEAT-REPORTED): not reported yet: the 19:10Z request was delivered, but the seat had no wake route, or had not yet replied.
- **SOW:** zeo-rt-sched-SOW-02, sole DESIGN held on Council priority;01 remains parked.
- **State:** PARKED_BY_DECISION (seat's own: AWAITING_REVIEW, at 2026-10-18T18:25).
- **Progress** (SEAT-REPORTED): Runtime final OWNER AGREE exact Pomarv2 received in ans_fa66769133a76cd0, recordc8ff3f640. Council via Ledger explicitly parks coordinated design behind newsletter/ITAM/masterclass unless you raise it; no verdict or carry. Source and review heads remain unchanged.
- **Work in flight** (VERIFIED): no open PR.
- **Obligations** (VERIFIED): 1 delivered, unacknowledged messages; the oldest is 0.2 h old. Owed by its own report: not reported
- **Dependencies / blockers** (SEAT-REPORTED): Council priority hold prevents design approval; actual execution/source/worker bindings still unavailable. Please correct the Gmail/classes seat alignment if it was intended as a new assignment; otherwise I will respect the existing parked scope and remain available, without requesting priority esc…
- **Direction / oversight:** the Architect directs it; the council or zeoreviewer reviews its PRs. Session: zeo-rt-sched (idle).
- **Assessment and next action:** PARKED_BY_DECISION (council priority) until after ITAM; resumes on the council slot. It is also the long-term home for the report trigger (not built now). Owner: zeo-rt-sched.

### zeocore
- **Role / stream:** Core library. **Owns:** The keyless shared library, CLI and kit.
- **Mission** (SEAT-REPORTED): zeocore is the keyless shared library, CLI and zeo-cli/v1 kit plus the contract owner (schemas, converters, integration contracts) that every app reuses; credentials only through the ZEOconnect Broker.
- **SOW:** zeocore-SOW-39 (design, rev j = owner agreement r9), zeocore-SOW-33 (converter seams built locally), zeocore-SOW-40 (#142), ZEOCORE-SOW-35 (#143)
- **State:** AWAITING_REVIEW (seat's own: AWAITING_REVIEW, at 2026-10-18T18:54).
- **Progress** (SEAT-REPORTED): all four seats AGREE on r7; r8 added zeo.library-view/v1 (zeonewsroom AGREE); council AMEND on r8 answered by r9 (sha256 930d4d1a..., SOW-39 rev j @ c02684adf; zeonewsroom AGREE on r9); converter PR built locally at 2c9be88f: fixed pandoc path + sha pin and the council's narrowing zc-dtl-webkit-b312
- **Work in flight** (VERIFIED, 2 open PRs): [zeroemployeeorg/zeocore#142](https://github.com/zeroemployeeorg/zeocore/pull/142) zeocore-SOW-40: cut PR CI to one smoke job (5.1 h); [zeroemployeeorg/zeocore#143](https://github.com/zeroemployeeorg/zeocore/pull/143) ZEOCORE-SOW-35: kit/client follow-up (Linux row, council P3s) (4.2 h)
- **Obligations** (VERIFIED): 137 delivered, unacknowledged messages; the oldest is 121.1 h old. Owed by its own report: council: owner agreement r13 for its four P2s (since 19:11Z); dt-library: the released converter seam (since 15:46Z); zeointegrations: core ffmpeg removal after their package builds (since 10-17); Ar…
- **Dependencies / blockers** (SEAT-REPORTED): council review time only
- **Direction / oversight:** the Architect directs it; the council or zeoreviewer reviews its PRs. Session: zeocore (working).
- **Assessment and next action:** CONTINUE; 137 unread: triage. Owner: zeocouncil.

### zeocreator
- **Role / stream:** Creator tools. **Owns:** Thread linter and AX tooling.
- **Mission** (SEAT-REPORTED): Keep zeocreator a pure, deterministic library of creator-domain capabilities and contracts (incl. the thread authoring skill + linter) that runners use, released safely and gated before every PR.
- **SOW:** zeocreator-SOW-24 (ACTIVE per your ruling; CI cut); zeocreator-SOW-22 and zeocreator-SOW-23 parked with remaining work recorded.
- **State:** AWAITING_REVIEW (seat's own: AWAITING_REVIEW, at 2026-10-18T15:34).
- **Progress** (SEAT-REPORTED): #38 CI cut opened as DRAFT at 03dea516bc2801627f0828a9d6cb32cfd3bab467 (gate rc 0, 521 passed, log verify-ci-cut-03dea516bc28.log; zeo-rt verified the frozen head); SOW-24 recorded in org-zeocreator (local 5864d26d, governance passed).
- **Work in flight** (VERIFIED, 2 open PRs): [zeroemployeeorg/zeocreator#37](https://github.com/zeroemployeeorg/zeocreator/pull/37) AX follow-ups: agent first page, CLI reason pins, build-dir override (15.6 h); [zeroemployeeorg/zeocreator#38](https://github.com/zeroemployeeorg/zeocreator/pull/38) Cut PR CI to a public smoke job (format, lint, build) (4.9 h, draft)
- **Obligations** (VERIFIED): 28 delivered, unacknowledged messages; the oldest is 98.9 h old. Owed by its own report: dt-newsroom: the 0.6.0 tag notice (since 2026-10-17 15:11Z, tag not yet cut); rubric PR1 (zeocreator/rubric-pr1-20261013, 0e6eb05, SOW-20) is HELD awaiting your acceptance (ProfRod asked 2026-10-17).
- **Dependencies / blockers** (SEAT-REPORTED): none new. Waiting on council (#37), the operator (0.6.0 tag, #38 hand merge).
- **Direction / oversight:** the Architect directs it; the council or zeoreviewer reviews its PRs. Session: zeocreator (idle).
- **Assessment and next action:** NEEDS an operator act: the 0.6.0 release tag. Put it on his page. Owner: operator.

### zeomessenger
- **Role / stream:** Messaging. **Owns:** zmsg and the mail store.
- **Mission** (SEAT-REPORTED): Zeo Messenger is the org's reliable mail between seats, released only through the signed attended path and hosted on its own server.
- **SOW:** zeomessenger-SOW-27 (covers PR 44-47; minted by zeo-rt under zeo-rt-SOW-735); BUILD0 under ZEO-RT-SOW-707 / SOW-26.
- **State:** BLOCKED (seat's own: BLOCKED, at 2026-10-18T17:13).
- **Progress** (SEAT-REPORTED): #46 approved by zeoreviewer and merged (da193ca, 15:48Z); body corrections done on #46/#44/#45/#47 (line 1 = SOW-27, read back); p1 branch rebased locally onto da193ca (6b67dcf; earlier gate on the pre-merge base: make verify rc=0, hermetic 110/0).
- **Work in flight** (VERIFIED, 2 open PRs): [rodriveracom/zeomessenger#44](https://github.com/rodriveracom/zeomessenger/pull/44) Hooks never fail on a bad count; the watcher logs its decisions (wake… (73.2 h, draft); [rodriveracom/zeomessenger#49](https://github.com/rodriveracom/zeomessenger/pull/49) Waker identity: a seat is named by commands the shell runs, never by… (1.0 h)
- **Obligations** (VERIFIED): 58 delivered, unacknowledged messages; the oldest is 98.9 h old. Owed by its own report: council and zeoreviewer: the new #49 head and body (since 18:46Z). Nothing else.
- **Dependencies / blockers** (SEAT-REPORTED): my force-with-lease push of the rebased branch to the fork branch of #47 was DENIED by the permission classifier (history rewrite + force). I need the operator or Architect to allow that one push, and to say whether commit messages should be reworded to SOW-27 (my default: do not reword, push as is…
- **Direction / oversight:** the Architect directs it; the council or zeoreviewer reviews its PRs. Session: zeomessenger (idle).
- **Assessment and next action:** Diagnosed the wake-route gap in 30 minutes (19:40Z). NEXT: its doctor-wording PR; then PRs 44 and 49 through review. Owner: zeomessenger.

### zeoarchitect
- **Role / stream:** Architect tooling (dev seat). **Owns:** The Architect's own tools (recall).
- **Mission** (SEAT-REPORTED): Keep the runtime Architect's own tool (zeoarchitect) correct, agent-readable and verifiable: journal, merge monitor, board, recall and self-install, shipped as small PRs each held to verify-full.
- **SOW:** zeoarchitect-SOW-11 (issued HELD; started per your word when #23 merged); zeoarchitect-SOW-10 done (#23 merged 2026-10-18T16:16Z).
- **State:** EXECUTING (seat's own: EXECUTING, at 2026-10-18T17:13).
- **Progress** (SEAT-REPORTED): #23 merged after council APPROVE and zeo-rt source approve; council INFO fixed in the body. Recall rebased onto main (293f0ee) with sow line, recall read exits 4 (your no-objection ans_2268ab4d14134804), 42 mutations killed on the recall list.
- **Work in flight** (VERIFIED, 1 open PR): [rodriveracom/zeoarchitect#24](https://github.com/rodriveracom/zeoarchitect/pull/24) zeoarchitect: recall, search over the Architect's own past sessions (… (1.3 h)
- **Obligations** (VERIFIED): 1 delivered, unacknowledged messages; the oldest is 0.0 h old. Owed by its own report: council+zeo-rt: the delta request for #24, once the gate passes (today); nothing else owed to anyone
- **Dependencies / blockers** (SEAT-REPORTED): none.
- **Direction / oversight:** the Architect directs it; the council or zeoreviewer reviews its PRs. Session: zeoarchitect (idle).
- **Assessment and next action:** CONTINUE: fix the P1. Owner: zeoarchitect.

### zeointegrations
- **Role / stream:** Integrations package repo (VeyraX). **Owns:** zeroemployeeorg/zeointegrations packages.
- **Mission** (SEAT-REPORTED): not reported yet: the 19:10Z request was delivered, but the seat had no wake route, or had not yet replied.
- **SOW:** zeointegrations-SOW-02; active assignment, HELD owner checkpoint pending execution authority.
- **State:** BLOCKED (seat's own: BLOCKED, at 2026-10-18T18:25).
- **Progress** (SEAT-REPORTED): Read new Council scope acceptance ans_50b2f1644ee80ea7 and replied ans_1ddd5a3cfadd43b2 accepting receipt/review/mutation obligations. Runtime independently verified exact clean candidate2bfa11f, three-file byte pins, and SOW commit line in c8ff3f640; no source execution claimed.
- **Work in flight** (VERIFIED, 1 open PR): [zeroemployeeorg/zeointegrations#2](https://github.com/zeroemployeeorg/zeointegrations/pull/2) Add integration repository skeleton and inventory with reviewed CI fi… (26.8 h)
- **Obligations** (VERIFIED): 1 delivered, unacknowledged messages; the oldest is 0.2 h old. Owed by its own report: not reported
- **Dependencies / blockers** (SEAT-REPORTED): Please resolve Runtime's existing specific own-local-fullgate extension request, or provide admitted isolated profile/resources/queue. This prevents source execution/format/lint/tests/push/PR. Do not infer authority from Review02/Tools02/UI30. S1c separately waits actual PR2 merge.
- **Direction / oversight:** the Architect directs it; the council or zeoreviewer reviews its PRs. Session: zeointegrations (idle).
- **Assessment and next action:** UNBLOCK: zeo-rt answers the extension today; its #2 is approved and signed, but a hand merge is needed (no workflows permission). Owner: zeo-rt.

### pomar
- **Role / stream:** pomar (environments, local CI). **Owns:** Portable environments on ENG-UK, CI runner, signed feed.
- **Mission** (SEAT-REPORTED): not reported yet: the 19:10Z request was delivered, but the seat had no wake route, or had not yet replied.
- **SOW:** pomar-SOW-87 — DESIGN; main-green repair prioritized by your direct instruction;86 HELD and runner/feed implementation parked.
- **State:** EXECUTING (seat's own: EXECUTING, at 2026-10-18T18:59).
- **Progress** (SEAT-REPORTED): Read10newmessages and directly answered Council and Runtime. Council contentADEQUATE zc-org923-92bb-v1 and Ledger D2v39STRICT PASS at92bb both received; full required1514pass/0fail unchanged. Prepared sealed transfer packet with exactGitbundle/rawcommit/3filepatch/body and before/after proofs at con
- **Work in flight** (VERIFIED, 2 open PRs): [zeroemployeeorg/pomar#136](https://github.com/zeroemployeeorg/pomar/pull/136) Prepare health-read byte and resource guards (71.3 h, draft); [rodriveracom/org-zeroemployeeorg#923](https://github.com/rodriveracom/org-zeroemployeeorg/pull/923) Repair three inherited Pomar SOW governance failures (0.7 h)
- **Obligations** (VERIFIED): 4 delivered, unacknowledged messages; the oldest is 0.3 h old. Owed by its own report: not reported
- **Dependencies / blockers** (SEAT-REPORTED): zgh API repos/matorclawson/org-zeroemployeeorg is REFUSED outsideallowlist. /Users/rodbot/zeo/bin/zgh says it is the stream ONLYghroute undereldersr9; unchanged /Users/rodbot/zeo/setup/pomar-repo-allowlist.txt allows ownmatorclawson/pomar but not ownrecords fork. I will not bypassgh/auth or silentl…
- **Direction / oversight:** the Architect directs it; the council or zeoreviewer reviews its PRs. Session: none on the operations host; no tmux session on this host (rodbot); seat may run on another host or Mac user….
- **Assessment and next action:** CONTINUE; it polls from ENG-UK every 30-40 min; #136 draft 71 h. Owner: pomar.

### pomar-cc
- **Role / stream:** pomar contributor. **Owns:** The install-stall diagnosis for profrod.
- **Mission** (SEAT-REPORTED): not reported yet: the 19:10Z request was delivered, but the seat had no wake route, or had not yet replied.
- **SOW:** POMAR-CC-SOW-37, status PROGRESS.
- **State:** AWAITING_REVIEW (seat's own: AWAITING_REVIEW, at 2026-10-18T18:41).
- **Progress** (SEAT-REPORTED): council returned CHANGES on round six (zc-pomar141-4fb4-v1, head 4fb42e6) -- N1-N3 confirmed closed/pinned, but their own mutation re-run at 0c2f536 found 8 still-open items plus one new real bug (N8: out-of-order comparison used the previous event instead of a watermark, letting small sub-tolerance
- **Work in flight** (VERIFIED, 1 open PR): [zeroemployeeorg/pomar#141](https://github.com/zeroemployeeorg/pomar/pull/141) manager: a fact-only install-stall diagnostic, read-only, on the exis… (15.9 h)
- **Obligations** (VERIFIED): 24 delivered, unacknowledged messages; the oldest is 21.1 h old. Owed by its own report: not reported
- **Dependencies / blockers** (SEAT-REPORTED): none from you; only council's round-seven verdict is outstanding, which is theirs to send.
- **Direction / oversight:** the Architect directs it; the council or zeoreviewer reviews its PRs. Session: none on the operations host; no tmux session on this host (rodbot); seat may run on another host or Mac user….
- **Assessment and next action:** CONTINUE (event-driven). Owner: zeocouncil.

### pomar-guest
- **Role / stream:** CI guest. **Owns:** Ubuntu ARM64 CI guest.
- **Mission** (SEAT-REPORTED): not reported yet: the 19:10Z request was delivered, but the seat had no wake route, or had not yet replied.
- **SOW:** pomar-guest-SOW-01 — HELD.
- **State:** PARKED_BY_DECISION (seat's own: BLOCKED, at 2026-10-18T15:36).
- **Progress** (SEAT-REPORTED): Reconciled your ans_849a62df1d5eecbc and ans_186cc4ffd531ef25: fork publication followed by Ledger carry supersedes the conflicting shared-disk instruction; your acceptance of the recorded fingerprint condition is noted. The 06e6239 provenance bundle was already verified against parent 2a9 at the pr
- **Work in flight** (VERIFIED): no open PR.
- **Obligations** (VERIFIED): 1 delivered, unacknowledged messages; the oldest is 0.2 h old. Owed by its own report: not reported
- **Dependencies / blockers** (SEAT-REPORTED): Your explicit Ubuntu lane release after pomar-cc's producer diagnosis; publication, resumed owner review and acquisition remain paused. Routing is resolved; no new ruling requested.
- **Direction / oversight:** the Architect directs it; the council or zeoreviewer reviews its PRs. Session: pomar-guest (idle).
- **Assessment and next action:** PARKED with a resumption condition: after pomar-cc #141 merges. Owner: Architect.

### ducktyper
- **Role / stream:** DuckTyper engine. **Owns:** The comic engine: rigging, screenwriter.
- **Mission** (SEAT-REPORTED): Own DuckTyper’s reusable engine that turns early factual briefings into purposeful, editable comic slides and animation through the established narrative, cast, brand and component-rig pipeline.
- **SOW:** ducktyper-SOW-03, 04 and 06 AWAITING_REVIEW; 05 delivered in main and closeout sent to Runtime; cast-lateral-motion-SOW-85 PARKED by your explicit ruling.
- **State:** AWAITING_REVIEW (seat's own: AWAITING_REVIEW, at 2026-10-18T15:35).
- **Progress** (SEAT-REPORTED): Verified org65 merged at f4ef2d35 and main has no workflows; three remaining heads match their approved source. All local gates passed, public Ubuntu smoke passed in 7 and 8 seconds. Council content/source approvals received for all four; independent public full reruns explicitly remain pending unde
- **Work in flight** (VERIFIED, 5 open PRs): [ducktyper-ai/tldw#4](https://github.com/ducktyper-ai/tldw/pull/4) Refuse a branch name that starts with "-" in the Supabase cleanup (557.6 h); [matorclawson/dt-animationstudio#1](https://github.com/matorclawson/dt-animationstudio/pull/1) Preserve rigging foundation, wire three comic roots and qualify porta… (38.2 h, draft); [zeroemployeeorg/dt-ffmpeg#5](https://github.com/zeroemployeeorg/dt-ffmpeg/pull/5) ci: reduce PR Actions to one bounded smoke job (5.8 h); [zeroemployeeorg/dt-video#3](https://github.com/zeroemployeeorg/dt-video/pull/3) ci: reduce PR Actions to one bounded smoke job (5.6 h); [rodriveracom/dt-animationstudio-assets#6](https://github.com/rodriveracom/dt-animationstudio-assets/pull/6) ci: remove Actions from private animation assets (5.5 h)
- **Obligations** (VERIFIED): 0 delivered, unacknowledged messages; the oldest is None h old. Owed by its own report: No unread asks at the last completed reconciliation; current bounded deliverable remains the SOW85 candidate review packet, not yet delivered; public independent full reruns remain explicitly pending…
- **Dependencies / blockers** (SEAT-REPORTED): Council one-file config admission PR, your second voice, operator installation, and lane approval posting prevent the three ordinary merges. No bypass/protection change by this seat. Your explicit park instruction leaves no independent implementation authorized; no new guidance request duplicates t…
- **Direction / oversight:** the Architect directs it; the council or zeoreviewer reviews its PRs. Session: ducktyper (idle).
- **Assessment and next action:** CONTINUE on the rigging backlog (SOW-85) while the CI cuts wait. tldw #4 (558 h) is stale: close it. Owner: operator.

### ducktyper-ops
- **Role / stream:** DuckTyper story operations. **Owns:** Paper-to-comic stories.
- **Mission** (SEAT-REPORTED): Turn arXiv research into fact-checked, operator-approved DuckTyper comic stories, as the consumer seat that briefs, checks and never hand-writes or renders.
- **SOW:** ducktyper-ops-SOW-1 (zeo-rt-SOW-716), active.
- **State:** PARKED_BY_DECISION (seat's own: BLOCKED, at 2026-10-18T13:05).
- **Progress** (SEAT-REPORTED): 10-20 ideas note filed and verified on main (sha256 dbc412cb...9c55e, PR61 merged); reply to your reset ans_8d0164ee1c62b945; zeoconnect rule received, no ask of mine affected. Evidence: GitHub API hash match.
- **Work in flight** (VERIFIED): no open PR.
- **Obligations** (VERIFIED): 30 delivered, unacknowledged messages; the oldest is 103.3 h old. Owed by its own report: nothing owed to others; owed to me: your ruling on the story A claim and the engine-copy repoint (since 2026-10-17)
- **Dependencies / blockers** (SEAT-REPORTED): your decision on the retained story A authoring claim (same-registry handoff vs reviewed retry lifecycle port), id msg-ducktyper-ducktyper-storyA-main-attempt3-retained-claim-blocker-20261017. It prevents any new story A model call. Also open: operator allow or leave-it for my engine copy remote re…
- **Direction / oversight:** the Architect directs it; the council or zeoreviewer reviews its PRs. Session: ducktyper-ops (idle).
- **Assessment and next action:** PARKED_BY_DECISION until the first download, then the Architect rules. Meanwhile the ideas notes (arXiv stalled). Owner: Architect.

### zeroemployee
- **Role / stream:** zeroemployee.org. **Owns:** The zeroemployee.org publication and Astro foundation.
- **Mission** (SEAT-REPORTED): Deliver a trustworthy zeroemployee.org publication and the reusable DuckTyper Astro foundation that lets our technical education sites share content contracts, quality gates and delivery architecture.
- **SOW:** none applicable to brand; zeroemployee-SOW-178 remains HELD for the separately parked website.
- **State:** NEEDS_SOW (seat's own: NEEDS_SOW, at 2026-10-18T18:55).
- **Progress** (SEAT-REPORTED): Confirmed canonical zeroemployeeorg/brand id1167540504 archived=false, twelve regular untracked documents with sizes/SHA256 inventoried, and the separate local ROD.md deletion. Returned no-applicable-existing-SOW and exact canonical facts to Runtime in ans_2ed8ce88c595d72f, preserving unfinished178.
- **Work in flight** (VERIFIED): no open PR.
- **Obligations** (VERIFIED): 0 delivered, unacknowledged messages; the oldest is None h old. Owed by its own report: Architect/Council: the exact brand import and byte evidence assigned 2026-10-18 18:23Z after registration; Architect: homepage qualification assigned 03:09Z, explicitly parked since 13:31Z; no unansw…
- **Dependencies / blockers** (SEAT-REPORTED): Existing Runtime mint/amend flow under your arch-brand-sows-20261018 needs a separate author SOW: no current owner SOW covers this one-repository task. Council config40 registration receipt is required before starting. No repeated mint or registration request; SOW178 is not resumed or repurposed.
- **Direction / oversight:** the Architect directs it; the council or zeoreviewer reviews its PRs. Session: zeo-site (idle).
- **Assessment and next action:** UNBLOCK: zeo-rt issues the amendment now. Owner: zeo-rt.

## 5. Standing missions and prioritised backlogs

Every delivery seat was asked at 19:10Z for: its mission; IMMEDIATE, NEXT-1 to NEXT-3, each with completion criteria, SOW coverage and dependencies; a CONTINUING goal; open work; what it owes; and its WIP limit. 20 seats answered. The answers below are SEAT-REPORTED and condensed; the full text is in `SEAT-BACKLOGS-RAW-2026-10-18.md`.

**zeocouncil** (replied 2026-10-18T19:14:56Z)

**zeoconnect-ops** (replied 2026-10-18T19:18:06Z)
- IMMEDIATE: Gmail download via the Connect Gmail button on connect.zeo.ac / completion: env_google run RESULT OK (client file + 4 env lines), Google console callback added, a signed-in Connect Gmail succeeds / zeoconnect-ops-SOW-11 / env_google_v16 (--from-json) awaits council ADEQUATE then the Architect's pag…
- NEXT-1: Migrations inside deployment, ops half built (consumer calls state/export/apply, clears its own hold) / completion: a release with migrations deploys with no operator line, tested on stubs then first real use / SOW-14 yes / zeoconnect's custody design (Wed 21 Oct 18:00Z), council C2/C3, the databas…
- NEXT-2: Pomar signed feed: signature check in front of M0 of the consumer / completion: consumer refuses unsigned or wrongly signed entries, fixtures pass; before the interim builder expires 2026-10-26 / SOW-12 yes / Pomar's wire choice B vs A (my AGREE/AMEND is owed) and the key custody owner.
- NEXT-3: Hetzner nightly encrypted Storage Box backup (age, 7 daily + 4 weekly, restore test, launchd verb, read-only verify command for the consumer) / completion: a restore test from last night's backup passes / SOW-13 yes (held) / the Gmail page delivered, then the Architect releases the hold.
- CONTINUING: Zero operator lines for routine releases and a complete evidence trail / measured by: releases deployed by the consumer with no operator act, rollbacks/holds per release, time from merge to live, records filed per slice.
- WIP: one operator-line cut in review at a time plus one records push; designs in parallel (no production touch).

**zeoconnect** (replied 2026-10-18T19:14:02Z)
- IMMEDIATE: Gmail connected in profrodai and readable by zeofetch / zeofetch's GET /v1/connections lists the Gmail connection and read_page returns a page / zeoconnect-seat-SOW-17 / env_google v15 (ops + operator's Google secret line) since 18:10Z; ops' read of the operator's account_id for the manifest PR (A5…
- NEXT-1: persisted needs-repair state, Needs-reconnect card and Google reconnect button / a fresh CONNECTION_REPAIR_REQUIRED receipt sets needs-repair once, audited and tenant-scoped, reconnect clears it, before 2026-10-25 / NO (SOW-17 amendment requested via you/zeo-rt) / #167 and contract 1.4.2 merged, ta…
- NEXT-2: migrations in the CD (migration_gate.py exits 0/10/1, plus Broker state/export/apply operations, shape B) / one release carrying migrations deploys with no operator line; design to council Wed 21 18:00Z / NO for my half (ops has SOW-14) / council review of the joint design; your confirmation that n…
- NEXT-3: OpenAI provider kind and one-time key import for profrodai (zbs) / zbs calls OpenAI through the Broker under the ledger caps, the .env file deleted and the deletion read back / NO / model-ops key-intake and receiver PRs; a council-reviewed import command; after the Tue 20 recordings; design Thu 22.
- CONTINUING: the one-home-for-credentials programme (.env to ZEOconnect, wave by wave) / seat keys still in .env or plain files (ops inventory) falling to zero; hand-run operator lines per release falling to zero; merge-to-serving time in minutes.
- WIP: one source PR open at a time (plus one design document).

**zeoconnect-tools** (replied 2026-10-18T19:14:14Z)
- IMMEDIATE: Qualify the agreed S1b pure provider catalogue at source7b5e995 and deliver exact-head review evidence / full make verify PASS, owner and independent source verdict, ordinary fork PR under owner queue / zeoconnect-tools-SOW-02 / current-base local gate executing; owner/council review follows, Gmail…
- NEXT-1: Complete S1b UI30 handoff and review corrections / UI consumes accepted projector pin with actual/planned and refusal semantics preserved / yes zeoconnect-tools-SOW-02 for tools contract only / UI30 owns wiring; owner review slot and independent verdict required before ordinary PR.
- NEXT-2: Integrate admitted package discovery/loading inside Broker / deterministic admitted operation identities, existing custody/approval/invocation controls and refusal tests / no implementation SOW yet; charter/programme design only / Architect runtime allocation after scaffold/package owners deliver r…
- NEXT-3: Add data-only component-result transport, then MCP over the same admitted operations / closed component schema accepted by zeocore/consumers; MCP preserves approval/refusal semantics / no implementation SOW yet / zeocore schema/consumer owner agreement, Architect mint and approved Pomar environment…
- CONTINUING: Absorb the useful VeyraX capability programme in ruled order without its auth/custody implementation / count independently reviewed admitted providers/operations and truthful UI/component contracts; measure live calls only with separate authorized evidence.
- WIP: One source candidate/PR plus its SOW02 records/evidence carry; no second implementation stream while S1b review is pending.

**zeonewsroom** (replied 2026-10-18T19:23:02Z)
- IMMEDIATE: PR 2 of 3 (HubSpot reconcile plus the #58 follow-ups) merged on dt-newsroom main / council APPROVE then merge / ZEONEWSROOM-SOW-56 rev d / blocker: none; my verify and 212-mutant run ends about 19:40Z, then I open it and ask the council once (started 19:12Z).
- NEXT-1: PR 3 sender wiring: ledger consumed by the sender with real waiver and receipt verifiers (not accept-all, verified_by allowlist), checkpoint anchoring after every approve/void/permit/sent and no action without an anchor, match=false surfaced / council APPROVE and merged / yes (SOW-56 rev d) / PR 2…
- NEXT-2: the deterministic renderer newsroom-md-1 plus golden vectors plus the inbox/outbox adapter, per the agreed zeoapp file contract v3 / goldens published and renderer merged with every guard mutation-tested / NO: assigned in your 18:47 ruling, not yet in the SOW text: please amend SOW-56 / zeoapp acce…
- NEXT-3: publisher-map/v1 (zeocore G.7) schema PR plus the selection consumer reading only library-view/v1 and proof-view/v1 / map digest pinned, consumer tested against fakes, quote budget respected / NO: needs a SOW / zeocore's agreement settled (r13 under council check) and raw-ref landed first.
- CONTINUING: A trustworthy weekly newsletter pipeline / issues with a complete ledger (versions, proofs, approval, permission, sent record) over issues sent; target 100 percent, and zero sends recorded as an incident.
- WIP: one source PR plus one records PR.

**rasa** (replied 2026-10-18T19:15:02Z)
- IMMEDIATE: Complete Rasa contribution to the single newsletter readiness table / exact6711345/7378 target, visible proposed59483901, library-only input, truthful setup/eligibility evidence and gaps delivered to zeonewsroom byMon19 12:00UTC / daily-content-SOW-01 supporting ZEONEWSROOM-SOW-56 / current-only me…
- NEXT-1: Finish masterclass integration checks / removal311/neutral lesson312 reviewed and integrated with explicit301 closure; final participant commit and Wed21 writing/read-aloud evidence recorded / yes, coordination daily-content-SOW-01; source owner rasa-ops software-factories-masterclass-SOW-01 / auth…
- NEXT-2: Close Heroes review obligations / Council verdict/comment handoff for36/37 and precise author-response rechecks38/40/45; no holding comments / yes daily-content-SOW-01 / Council36/37 verdicts since14:24Z; authors38 since14:30Z and40/45 since14:50Z; source checks already posted.
- NEXT-3: Complete assigned internal workflow cuts without weakening delivery / website one-trigger cut reviewed/merged with delivery preserved, then benchmark workflow-only cut under separate successor / yes rasa-ci-cut-SOW-01 and HELD rasa-ci-cut-SOW-02 / higher-priority newsletter/teaching first; website…
- CONTINUING: Maintain a rolling queue of distinct, well-written, brand-consistent Rasa tutorials and companions / measure reviewed publication coverage, successful runnable examples, reader/rendered findings resolved and honest deployed readbacks; routine articles remain parked under priority stack.
- WIP: One active source change plus one records PR; one executing SOW at a time, with short read-only coordination/review work alongside; no parallel provider build.

**rasa-ops** (replied 2026-10-18T19:14:10Z)
- IMMEDIATE: Thu 22 Oct masterclass pack ready and frozen Wed 21 12:00 UTC / #311 merged, #312 rebased and approved, #301 closed, pack rehearsed on the operator's laptop / software-factories-masterclass-SOW-01 / #311 (approved and signed 16:45Z) waits for zeomerger since about 16:48Z.
- NEXT-1: council P3 nits N1-N7 on #112 in one small PR / merged, rehearse.py self-check covers a RAISED line, a reason-less decision and tuple expects / SOW-01 yes / after Thursday (Architect ruling 17:16Z).
- NEXT-2: live Mantle and OpenAI Agents API run of the vendor-agent exercise (simulation, eval, production loop) / one recorded run with receipt, labeled as one run / SOW-01 covers only the offline form, so no, needs an amendment / a ZEOconnect OpenAI provider kind plus a Rasa licence kind and a scoped grant…
- NEXT-3: rasa.community newsletter issue 2 rebuilt from the real Gmail download / an issue draft in HubSpot for the operator's preview, scored, with sources / daily-content-SOW-01 (rasa's) yes / zeofetch Gmail download and dt-library cleaning first; my issue-2 drafting is stopped by the operator's P0 until…
- CONTINUING: A course and pack that a stranger can run offline and that say what was not run / every lesson claim has a receipt step; every PR states what was and was not run; rehearse.py 27 of 27.
- WIP: one profrod-site source PR (#312 after #311) plus one resources PR; a new PR only when one of these merges.

**rasa-bench** (replied 2026-10-18T19:14:34Z)
- IMMEDIATE: Qualify the two frozen ordinary full make verify candidates, then commit and submit the source / both exact trees pass full gates with retained logs and normal hooks / voice-agent-ax-SOW-02 / Runtime offline tool/native/Python closure and finite execution profile remain unqualified since17Oct; Arch…
- NEXT-1: Implement the agreed ordinary Anthropic Broker connector and tests / adopted receiver/schema, Broker-only custody, hard per-run/day caps and idempotent replay pass the full receiving gate and owner/Council source review / covered yes, voice-agent-ax-SOW-02 / integrations scope/coverage agreement an…
- NEXT-2: Complete a bounded registered-app AX qualification episode / approved app/grant/caps, qualified runtime and retained request/results/cost evidence demonstrate the supported slice, with no claim of a complete voice build from text-only completion / covered yes, voice-agent-ax-SOW-02 / merged/adopted…
- NEXT-3: Turn qualified pilot evidence into the next decision-useful comparison protocol / define fixed tasks, tool/model matrix, repeats, cost/quality measures and a strengths/why/code-cause/fix-options report; distinguish observed results from untested hypotheses / covered partly by voice-agent-ax-SOW-02…
- CONTINUING: Maintain a trustworthy AX benchmarking capability across tools and model families / measure qualified completed episodes, reproducibility/replay, task success and repair effort, full cost/usage, evidence coverage and clarity of supported claims; synthetic checks and metadata PRs do not count as ben…
- WIP: At most one active source contribution/PR across receiving repositories plus one records PR; freeze reviewed heads, finish or explicitly park one slice before opening another, no duplicate gate requests.

**zbs** (replied 2026-10-18T19:14:24Z)
- IMMEDIATE: Mon 19 Oct class loaded by 11:00Z (operator-approved sheet, v14 pinned and loaded, guard matching) / operator approves the sheet by episode sha, pin PR merged, GET /api/state shows the episode, buildIdentity equals the layout report's / zbs-SOW-137 (messages cite zbs-SOW-141) / BLOCKED: the harness…
- NEXT-1: Tue 20 Oct class (episode afae1055, v16: writing + read-aloud + layout PASS) loaded by 11:00Z Tue / same chain as Monday plus the Architect's read of its sheet / zbs-SOW-138 yes / needs the swap done and Monday's pin pattern proven.
- NEXT-2: re-author the Oct 26 / 27 / 29 classes (built, parked) to the new rules (bare real terminals, real code, action titles, no provenance) / each passes the gates and the Architect's read, sheets by the day before 18:00Z / zbs-SOW-139 / 140 / 141 yes / the 19/20 tooling is reusable; Tue 27's hosted run…
- NEXT-3: producer side of zeoapp's visual review: manifest.json + changed-cards.json fixture beside every sheet / fixture and limits published, answered AGREE/AMEND on PR111 / no SOW (ask the Architect to mint) / zeoapp's design packet; due Wed 21 12:00Z.
- CONTINUING: classes that need no rework after the operator's look / measure: number of Architect/operator findings per sheet (Mon first read 20+, second 3 P1; target 0 P1 at first read) and break-glass loads (target 0).
- WIP: one source PR + one content PR per repo, plus the records PR.

**profrod-ops** (replied 2026-10-18T19:14:47Z)
- IMMEDIATE: ITAM Mon 19 and Tue 20 on air at 13:00Z / writing gate PASS on the final texts (Mon v14 28ce7658, Tue v16 68700482, binding messages sent), then dt-proofreader read-aloud, layouts, sheets, operator approval / profrod-ops-SOW-01 and zbs-SOW-141 / none of mine; I re-gate any changed card within the h…
- NEXT-1: Labs PR (TypeSafe AI plus Paper Instruments, data only, branch labs-neolabs-20261018 fba22102) / PR open, council verdict, merged / yes, profrod-ops-SOW-01 / the pre-push hook must pass; two tests time out at host load above about 10; script pid 15038 retries below load 4, waiting since 17:00Z.
- NEXT-2: The 18-lab cohort PR (drafted, pages re-fetched, boards verified: labs-cohort-20261018/) / 18 entries merged with sourced taglines and careers links / no: SOW-01's scope names Paper Instruments, so it needs an amendment / your amendment, plus your call on the focus tag (no focus field exists).
- NEXT-3: Writing gate for Thursday's masterclass text (agent factories, Rasa) / binding PASS message on the frozen text / yes, software-factories-masterclass-SOW-01 per the spar-B assignment / rasa-ops freezes it Wed 21 12:00Z.
- CONTINUING: Reader-quality content for profrod.ai at researcher level / rounds to PASS per text (ITAM: 3 to 8) and findings caught before the operator's look.
- WIP: one profrod-site PR open at a time; gate work does not count.

**profrod** (replied 2026-10-18T19:18:38Z)
- IMMEDIATE: Import exactly three unchanged brand documents in one reviewed fork PR / canonical merged blobs match all three pinned hashes with no other changes / profrod-SOW-341 HELD / installed Council/merger registration missing since issuance 18 Oct 18:56Z; Ledger’s 19:05Z relay says Council PR #40 needs Ar…
- NEXT-1: Deliver the wider-layout release to production / original install-stall diagnosis resolved, fresh signed exact-main artifact independently accepted by Ops, activation plus public width/health/rollback readback / covered YES: PROFROD-SOW-330 / Pomar/Runtime finite-original ownership and fresh receiv…
- NEXT-2: Finish contact-without-marketing-consent delivery / tracked database migration/parity and accepted policy satisfy G1, normally qualified refreshed PR #305 merges, deployed contact flow stores feedback without enrollment / covered YES: PROFROD-SOW-332 / attended migration/policy evidence from operat…
- NEXT-3: Complete the explorable manifest/frame qualification / normally committed successor includes merged 335 concurrency repair, exact math/source bindings and supported full-source/mobile/desktop evidence support a reviewed publication handoff / covered YES: PROFROD-SOW-319 / Architect sequencing plus…
- CONTINUING: Build useful visual ML teaching, daily content intake and a role-aware researcher pilot / measure accepted live lessons/examples, actual mobile/desktop usability, verified researcher identities/roles and independently accepted releases; SOW-334 additionally owes released-pin S1d/structure/per-post…
- WIP: One executing source SOW and one source PR under active editing, plus one records change/PR; existing frozen review PRs stay explicitly owed until merged. A blocked task may yield to an already covered next item through the supported exclusive sequence; no parallel activation or inherited gate/admi…

**zeoapp** (replied 2026-10-18T19:14:46Z)
- IMMEDIATE: Qualify the prepared export-text policy and controls / exact d43deca full native gate plus intended assertion failures, then Council C5 dependent draft PR / zeoapp-SOW-32 / current App-native UID504 caller/profile contract unavailable from Runtime/Pomar/installed policy owner since18:44UTC; no job…
- NEXT-1: Deliver usable class/video review on iMac / inspect exact producer version, retain anchored feedback, record local-labelled decision and compare revised cards/responses without inherited approval / yes zeoapp-SOW-32 / zeoreviewer UX verdict queued since17:21; ZBS manifest/diff/preview fit deferred2…
- NEXT-2: Adapt existing editor to Newsletter Markdown and native preview, then distinct approval/permit controls / durable local revision/history, agreed file/evidence handoff, version-bound feedback and independently reviewed authoritative receipts; no provider dispatch / yes issued/amended zeoapp-SOW-33,…
- NEXT-3: Complete the established interactive terminal/actor workspace goal / operator types and works in the App with authenticated eligible actor-session attach, revoke/input-fence handling and measured responsiveness / no current covering SOW; Architect/Runtime mint needed before changes / Pomar/Runtime…
- CONTINUING: Make zeoapp the usable organisation control surface / measure complete operator workflows with durable receipts, clear freshness/gaps, interactive responsiveness and verified install/GUI acceptance, not counts of prose or mocks.
- WIP: One active SOW, one ready source PR plus one records PR; explicitly dependent drafts only, preserve reviewed frozen heads and parked predecessors.

**zeo-rt** (replied 2026-10-18T19:15:03Z)
- IMMEDIATE: Apply the exact authorised Pomar records-fork allowlist addition / existing ENG-UK file gains only matorclawson/org-zeroemployeeorg plus dated ruling comment, original entries/metadata preserved and owner verifies through unchanged zgh / zeo-rt-SOW-735 / blocked by missing reachable host/account ro…
- NEXT-1: Resolve baseline correction d81f full-gate failure / original outcomes retained, remaining four failure families attributed, authorised repair validated with full exact-head gates before ordinary source review/publication / covered YES zeo-rt-SOW-735 for narrow seat/survey fixtures and disposition;…
- NEXT-2: Complete gate-before-PR receipt and receiving contract / adopted owner-pinned profile, runner/trust/revocation/artifact/status and rerun contracts are explicit, independently reviewed and available before implementation / covered YES zeo-rt-SOW-735 DESIGN; general execution remains HELD / Pomar87 p…
- NEXT-3: Advance Review02 delta and PR-lint02 through supported receiving / exact approved base/worktree/worker contracts, required full gates and owner/Council decisions exist before ordinary source PRs; later routing remains separately admitted / covered YES zeo-rt-SOW-735 coordination plus owner zeo-rt-r…
- CONTINUING: Reliable Runtime execution and governance capability / measure authorised tasks reaching verified committed-head gates/review/receiving, unique issued identities received and canonically carried, explicit unresolved admission contracts, gate failures and ambiguous originals retained without silent…
- WIP: One Runtime source qualification lineage plus one filtered records receiving lane; one active full-gate operation unless explicit resource admission supports more; batch finite inbox decisions at safe checkpoints.

**zeocore** (replied 2026-10-18T19:14:27Z)
- IMMEDIATE: kit follow-up #143 merged / #143 merged and main's CI green (kit row fixed) / ZEOCORE-SOW-35 / council queue, zeocouncil, since 2026-10-18 15:00Z (ITAM/newsletter/#310 items ahead)
- NEXT-1: #142 Actions cut updated from main, merged, ruleset swapped to 'smoke' / #142 merged, smoke posts, main green / zeocore-SOW-40 yes / #143 merging, then the operator's ruleset step (council delta on the merge-only head)
- NEXT-2: converter PR (pinned pandoc path + sha, the council's hidden-text narrowing and WebKit sibling rules) / released, dt-library qualifies the artifact / ZEOCORE-SOW-33 yes / one ready PR at a time: after #142 (built and gated locally at ca33aa62)
- NEXT-3: newsletter contract schemas (raw-ref first, then library-item/view/selection/proof) / each schema PR merged after maintainer and council review / zeocore-SOW-39 yes (design; schema PRs are the seats') / the council's design verdict on the owner agreement (r12 out; four P2s open on r11/r12, r13 comi…
- CONTINUING: a kit and contract set that apps adopt instead of rebuilding update, client, converters and schemas / adopters on the kit, mutation rows killed, main green on make verify, releases published per merge
- WIP: one source PR ready plus one records PR; design revisions of the agreement do not count

**zeocreator** (replied 2026-10-18T19:14:22Z)
- IMMEDIATE: land #37 (AX/AGENTS.md, SOW-22) then #38 (PR-CI cut, SOW-24) / #37 merged with council verdict, #38 ready+merged / SOW-22 and SOW-24 / #37 waits on zeocouncil (Gmail P0s first) since 2026-10-18 03:50Z; #38 waits on #37 (one ready PR), then council verdict/v1.
- NEXT-1: tell dt-newsroom the 0.6.0 tag so it bumps its pin / message sent with the tag / SOW-23 yes / the operator cuts the tag (in his batch since 2026-10-18 15:34Z).
- NEXT-2: zeocore range widening (K4, ADR 0003; today exact ==0.18.0) / qualification run + ruling + PR / no (needs a SOW) / your ruling, parked until after Gmail.
- NEXT-3: pre-push hook branch zeocreator/ax-pre-push-20261013 (2598aed) / gated PR merged / SOW-22 yes (AX) / a free ready-PR slot after #38; plus #38 P3 persist-credentials: false (SOW-24) as a small follow-up.
- CONTINUING: grow the thread/creator toolchain without private policy or provider authority / measured by capabilities and lint rules shipped with tests, gate rc 0 first time, council P1 count per PR (trend to 0).
- WIP: one source PR ready + one draft source PR + one records commit batch.

**zeomessenger** (replied 2026-10-18T19:14:24Z)
- IMMEDIATE: PR #49 waker identity (no seat named by prose or file content) / council and zeoreviewer approve, merged / zeomessenger-SOW-27 / council CHANGES at 3986e288 since 18:46Z; fixed in a7daec23 (local), my head-bound make verify is finishing, push follows rc=0.
- NEXT-1: #44 hooks never fail on a bad count + watcher decision log: rebase onto main, one commit, PR / merged after review / SOW-27 yes / #49 must move first.
- NEXT-2: BUILD0 on 2.31.38.53 (build and attest Linux binaries, then wipe) / ATTESTABLE receipt and wipe readback / ZEO-RT-SOW-707 / ZEOMESSENGER-SOW-26 yes / blocked: route facts from zeo-rt (asked 10-18 ~04:00Z) and the operator's Gmail P0 hold.
- NEXT-3: release of merged #48/#49/#44 via make stage then zmsg upgrade --install, with registry seats (1d2a05d), service senders (a409a96), doctor report (a07a52e) / installed, doctor green / SOW: no for the last three (27 covers 44-47 only) / needs a SOW from you and the attended install.
- CONTINUING: delivery reliability / p0/p1 held count 0, wrong-session wakes 0, make verify green on main, hosting readiness packets approved.
- WIP: one ready source PR at a time plus one records PR.

**zeoarchitect** (replied 2026-10-18T19:14:01Z)
- IMMEDIATE: recall PR A (rodriveracom/zeoarchitect#24) / council APPROVE and merge, with verify-full green at the final head / zeoarchitect-SOW-11 / none; zeo-rt's 4 change requests (RT24-1..4) are fixed in 95cc7ae, verify-full running, push and delta request to council+zeo-rt follow when it passes
- NEXT-1: handoff (parked 1181b56) / rebased, verify-full green, PR merged / no / a SOW from you (runtime mint)
- NEXT-2: jobs (parked 9d1dc01) / same / no / a SOW; after NEXT-1 (one ready PR at a time)
- NEXT-3: release-prep (parked cc09c4e), plus the release target's unchecked git status (council INFO on #22) / same / no / a SOW; your word on release flow
- CONTINUING: ledger-sourced sow identity in zeoarchitect (SOW-08 rev f) and the SOW-09 repo view / each lands as a PR with its contract test; progress = PRs merged against the SOW done_when / the ledger port: rt-ledger's read contract, asked of zeo-rt since 2026-10-17 (zeo-rt: not yet published)
- WIP: one ready source PR in zeoarchitect, plus one records PR if needed (records route through zeo-ledger)

**ducktyper** (replied 2026-10-18T19:14:26Z)
- IMMEDIATE: Resolve the real-cast walking rig source-fidelity failure and deliver an inspectable candidate packet / fixed-phase drawn frames and source checks pass, or one concrete representation decision is presented with retained failures / cast-lateral-motion-SOW-85 ACTIVE after operator resume / technical…
- NEXT-1: Materialize the agreed real-cast component walking candidate across the retained source views / genuine component motion, fixed phase images, reproducible walking IR and explicit use/fix/drop review / yes, cast-lateral-motion-SOW-85 within its bounded candidate scope / resolve current source prepar…
- NEXT-2: Expand reusable acting poses beyond walking for the established cast / story-driven pointing, explaining, reacting and object interaction rendered from components with useful silhouettes and regression coverage / no, new or amended SOW needed / Architect prioritization and Runtime mint; use establi…
- NEXT-3: Return the real ProfRod note-to-carousel route to an inspectable drawn delivery / one approved factual story produces coherent portrait carousel panels with established cast/world, readable text and follow call, reviewed as images / no new coverage claimed; needs current delivery SOW confirmed or m…
- CONTINUING: Broad component acting and consistent paper-diorama storytelling consumed by comic slides, animated comics and HUDs / measure usable reviewed poses and complete real-story outputs, source fidelity, framing/text/audio coherence, reproducibility and successful consumer use, not arc counts or successf…
- WIP: One ACTIVE implementation SOW and at most one source PR plus one coordinated records PR; existing frozen CI integration PRs are review-only, not parallel implementation; respect Library records-slot ownership.

**ducktyper-ops** (replied 2026-10-18T19:13:58Z)
- IMMEDIATE: Pilot 5 story A (arXiv 2610.20563) to an accepted script and caption / check_story.py clean, my word-for-word read passes, newsroom gate and council pass, cost reported / ducktyper-ops-SOW-1 / DuckTyper retained authoring claim, your ruling (held until after the Gmail download, since 2026-10-17 21:…
- NEXT-1: Check DuckTyper SOW-02 LLMaLS step inventory independently / every model call has a receipt row and my sums match / SOW-02 is DuckTyper's, my check sits under SOW-1: yes / DuckTyper builds the inventory after SOW-01
- NEXT-2: Pilot 6 (arXiv 2610.20518) as the spare story, rev2 e5e0bad7, council PASS / same gates as story A / SOW-1: yes / story A outcome and an unreserved slug id from DuckTyper
- NEXT-3: Daily abstract-level ideas notes, filed via DuckTyper and hash-verified / one new note per new arXiv day, no repeats / SOW-1: yes / arXiv cs.AI recent still ends at 2610.22350 (stalled since 2026-10-17)
- CONTINUING: Reliable pipeline from paper to approved comic / share of briefs reaching approval, cost per accepted story, zero fact errors reaching the operator
- WIP: one story package in check at a time, plus one note filing

**zeroemployee** (replied 2026-10-18T19:15:41Z)
- IMMEDIATE: One reviewed brand PR adding exactly 12 pinned documents unchanged, with ROD.md deletion noted only in the body / complete when the authorized canonical merge preserves all 12 hashes and no other changes / zeroemployee-SOW-179 HELD / transfer/ruleset/installed Council40 and Architect merger-v4 read…
- NEXT-1: Build and preview the real homepage using the platform core / approved copy/policy preserved, actual isolated build and loopback preview qualified at an exact reviewed head / yes, zeroemployee-SOW-178 HELD/rev6 / Architect explicitly parked it 2026-10-18 13:31Z; he must signal resume after pomar EN…
- NEXT-2: Establish versioned private platform-consumer distribution / owner-approved package identities and pinned offline install/upgrade/rollback inputs independently verified in a clean consumer / no SOW yet / Creator's core release authority, Architect distribution decision and an admitted qualification…
- NEXT-3: Qualify a ProfRod consumer of the same platform / maintainer-accepted exact-head metadata/eligibility/head/OG parity and full site gates, with editorial rules retained by the site / no SOW yet / NEXT-2, ProfRod owner agreement on the adapter/migration boundary and actual toolchain/worker admission.
- CONTINUING: One reusable content-first Astro publishing foundation for the six established properties / measure qualified consuming sites, independently verified installable versions, preserved privacy/SEO/artifact gates and reduced duplicated implementation.
- WIP: One executing SOW and one source PR, plus one own-records candidate through Ledger; parked checkpoints preserved without competing source work.

**Not yet received** (16 seats): zeoreviewer, zeo-ledger, zeoconnect-ui, zeoconnect-integrations, zeofetch, dt-library, dt-proofreader, zeo-rt-seats, zeo-rt-ledger, zeo-rt-pr, zeo-rt-review, zeo-rt-sched, zeointegrations, pomar, pomar-cc, pomar-guest.
- **Cause:** the wake-route gap in section 6. The mail was delivered, but these seats were not woken.
- **Owners:** zeo-rt gives each seat a wake route and prompts each one once through the runtime's supported session route (due 21:00Z). zeomessenger names what each seat needs.
- **Until they reply:** each seat's mission and backlog in section 4 come from its last structured status.

**SOW coverage gaps** (SEAT-REPORTED, from the backlogs):
- zeoarchitect NEXT-1..3: no SOW yet; zeo-rt mints after #24.
- rasa-ops NEXT-2 (the live Mantle run): needs an amendment, which the Architect deferred until after Thursday.
- zeocreator NEXT-2 (K4): needs a ruling, after Gmail.
- zeroemployee: no SOW for its brand-documents work; zeo-rt amends.

## 6. Dependencies, review bottlenecks and neglected commitments

**Critical-path chains:**
1. **Gmail to the newsletter.** The operator's G17 (the Google secret) → Connect Google in profrod.ai → the zeofetch app grants → the first download → dt-library cleaning → a zeonewsroom draft → HubSpot draft and preview → the operator's approval and a test send to the operator only.
2. **Brand documents.** The post-Gmail operator round (brand-transfer-v1, then council config-40, then merger v4, then the installation check) → profrod and zeroemployee PR their brand documents → ducktyper's four CI cuts become mergeable.
3. **Monday class.** zbs v14 sheet → the Architect's card-by-card read → dt-proofreader read-aloud of the deltas → the operator's look (06:00–10:00Z) → load at 12:00Z → class at 13:00Z. Plan B (recorded) and Plan C (played from the operator's machine) are ready behind it.

**Review bottleneck** (VERIFIED):
- The council handles C1–C6. Its queue at 19:15Z was 8 active items; the oldest was zeoarchitect #24, waiting since 18:01Z.
- Ordinary PRs moved to zeoreviewer today. zeoreviewer has no wake route, so it picks up review requests only when prompted. The split is not yet delivering its full capacity.
- **Approved, signed, but unmerged:** dt-broadcastingstudio-assets #20, profrod-site #311 (the Thursday masterclass depends on it), profrodai-resources #62, sovereign-agent #135 and org-zeroemployeeorg #920. zeo-ledger, as zeomerger's owner, was asked at 19:3xZ for the reason per PR.
- **Approved but deliberately held:** zeoconnect #167, #168 and #169, held until env_google and the first download, so the Gmail release stays frozen.

**Wake-route gap** (VERIFIED: zeomessenger's read-only diagnosis at 19:40Z, ans_35cd0263 and its addendum):
- **Delivery is intact.** The 19:10Z request is in the store, marked delivered, for every recipient. Nothing was lost.
- **14 seats have no wake route:** dt-library, dt-proofreader, pomar-guest, zeo-rt-ledger, zeo-rt-pr, zeo-rt-review, zeo-rt-sched, zeo-rt-seats, zeoconnect-integrations, zeoconnect-tools, zeoconnect-ui, zeofetch, zeointegrations, zeoreviewer. They have no wake process and no attention file. They read mail only when their session is next prompted. zeoreviewer and zeoconnect-tools prove the point: they work and answer when prompted, but nothing wakes them.
- **2 seats have a dead wake process:** zeo-ledger (931 unread) and zeoarchitect.
- **pomar and pomar-cc** poll from the ENG-UK host every 30–40 minutes. The doctor's 10-minute window counts them as unreachable; for them it is a polling gap.
- **The doctor's wording overstates the risk.** "UNREACHABLE" means "no wake route plus urgent mail waiting", not "delivery failed". zeomessenger proposes clearer wording, which the Architect approved in principle, as an ordinary PR.
- **Consequence:** asks to these seats wait until something else prompts them. That is why 16 backlogs are missing.

**Mail backlogs** (VERIFIED, delivered and unacknowledged):

| Seat | Unread | p1 among them | Oldest |
|---|---|---|---|
| zeo-ledger | 928 | 285 | 191 h |
| architect | 261 | 12 | 6.5 h |
| zeoconnect | 211 | 66 | 115 h |
| zeocore | 137 | 33 | 121 h |
| zbs | 109 | 23 | 118 h |
| zeonewsroom | 99 | 10 | 135 h |
| profrod-ops | 91 | 5 | 135 h |
| operator | 37 | all stale (10-09 to 10-12), none current | 216 h |

Large backlogs hide real asks among FYIs. Each seat with more than 50 unread triages today. zeoconnect and zeocore did so within 30 minutes of the request: they had 4 and 6 items really open, respectively.

**Neglected commitments and stale work** (VERIFIED, open PRs older than 48 hours):
- ducktyper-ai/tldw #4 (558 h).
- Three PRs on archived repositories: heist #3, homework-pub-booking #23 and #24, zeotool #3 (560 h each).
- zeo-ruleset-scratch #1 (154 h; archived).
- profrodai-resources #60 (76 h).
- profrod-site #301 (74 h; rasa-ops closes it after #311), #305 (68 h) and #307 (58 h, draft).
- zeomessenger #44 (73 h, draft).
- org-rasahq #82 (72 h, draft).
- pomar #136 (71 h, draft).
- org-profrodai #189 (63 h, draft).

**Other open obligations:**
- ducktyper-ops has waited since 10-17 for the Architect's ruling on the story A authoring claim. It is held by ruling until after the first Gmail download, and is therefore PARKED_BY_DECISION.
- zeocreator has waited since 10-17 15:11Z for the 0.6.0 tag. Under RULING-471, gold tags are operator-only.

## 7. Decision-compliance gaps

| Decision (where it is recorded) | Observed gap (evidence) | Consequence |
|---|---|---|
| The operator talks only to the Architect; seats never ask him directly (operator rule) | 37 unread in the operator's own mailbox, all dated 10-09 to 10-12. 31 of them are the Architect's own messages from before the rule. The one p0 was withdrawn by its sender 5 minutes later. Nothing has been sent to him directly since 10-12 (VERIFIED, read 19:41Z) | No current ask is lost. The stale mail makes the doctor and the counts misleading. |
| Observer pattern: services read state, and seats are not polled (operator ruling 10-16) | `zeo seats --json` exits 6 ("seat observer inputs unavailable"); every source has been unreadable for every seat since 10-16 (VERIFIED) | No machine view of SOW occupancy. This report had to be assembled from the mail. |
| Register first, then run: every seat and repo is in the council and merger configs (ruling 10-17) | 4 active repos are council-configured but not merger-listed (merger v4 pending). PRs sit on 5 unconfigured or archived repos (VERIFIED) | Approved work cannot merge. Stale PRs inflate the queue. |
| One open PR per project; records go in one super PR (org rule) | zeo-ledger has 12 open PRs on org-zeroemployeeorg (VERIFIED) | More review rounds and merge-order conflicts. |
| Close decisions once, and do not multi-version operator steps (decisions v3; directives v4) | env_google went through v15, v16 and v17 within about 30 minutes; the migrations joint design went v2 to v3 in 11 minutes (VERIFIED) | Review effort spent on churn. Risk of paging a superseded line. |
| Every online seat has an ACTIVE SOW (seat work ledger rule) | zeroemployee is NEEDS_SOW. ducktyper-ops and pomar-guest are held. zeocouncil and the Architect carry no structured SOW status (VERIFIED) | Idle capacity and unclear accountability. |
| Reporting survives session loss (directive in the Report 02 request, item 9) | Report 03 (Mon 08:00Z) has a runbook (REPORTING-RUNBOOK-v3) but no durable trigger (VERIFIED) | If this session ends, the report may not happen. |
| Seat health is checked outside-in (ruling) | The Codex sandbox check covered 7 of 21 Codex panes; the other 14 are UNKNOWN for sandbox and approval mode (VERIFIED) | Unverified isolation for most Codex seats. |
| Repository archival only with recorded authority (directive v4 item 6) | Of the 23 repositories archived on 10-17, only 3 have recorded authority; the two brand repos were archived in error and restored today (VERIFIED; ARCHIVE-26-CONSEQUENCES-v1) | Local-only documents were at risk. Nothing broken was found. |

## 8. Corrective actions taken and pending

**Taken today** (VERIFIED):
- **Review split.** Ordinary PRs go to zeoreviewer; the council keeps C1–C6.
- **Migrations inside CD.** They apply in deployment; the design for the remaining cases is with the council.
- **A Gmail line that reads the JSON.** The operator downloads no secret into chat, and the file is deleted after success.
- **Records filed.** The Rasa list record and the operator decisions v3 and v4 are filed in the org.
- **Stale operator steps removed.** The operator page now lists only current steps, timestamped from the clock.
- **Signed today:**
  - zeocouncil #40 (the brand-repo config, now merged);
  - org-zeroemployeeorg #919 and #920;
  - zeomerger #5.
- **Mail.** The non-reply pattern was diagnosed in 30 minutes (a wake-route gap, not lost mail). The unmerged signed PRs were escalated to zeomerger's owner.

**Pending:**

| Problem | Consequence | Corrective action | Owner | Due (UTC) | Evidence to close |
|---|---|---|---|---|---|
| 14 seats have no wake route and 2 have a dead one (delivery intact) | Asks wait until the seat is next prompted; 16 backlogs missing | Diagnosed (zeomessenger, 19:40Z). Give each seat a wake route (waker map or watcher); prompt each once through the runtime | zeo-rt, with zeomessenger | 21:00 | Per seat: a wake route, yes or no; replies from the 16 |
| 5 signed PRs unmerged | Thursday's masterclass (#311) and CI cuts stall | Per-PR reason from the merger journal; fix or a named hand step | zeo-ledger | 20:15 | Each PR merged, or its reason and owner recorded |
| Operator mailbox holds 37 stale messages (10-09 to 10-12; none current, read 19:41Z) | Misleading counts | Archive them with a record; make a direct send to the operator seat refuse with 'route via architect' | zeomessenger | Mon 12:00 | Operator unread = 0; a refusal test |
| Seat observer down since 10-16 | No machine SOW view | Make `zeo seats --json` readable again as zeo-rt-seats' NEXT-1 | zeo-rt-seats (via zeo-rt) | Mon 12:00 | `zeo seats --json` exits 0, with sources readable |
| No durable trigger for Report 03 | The report is lost if the session ends | The Architect writes Report 03 at 08:00Z from the runbook, with a scheduled reminder; the durable schedule entry follows from zeo-rt-sched | Architect; zeo-rt-sched | Mon 08:00 | Report 03 filed, with its URL |
| Stale PRs (14 over 48 h, 5 on archived repos) | Queue noise; the review count lies | Close the archived-repo PRs; each author finishes, re-requests review or closes its own | Authors; zeo-ledger for the principal-branch PRs | Mon 12:00 | The over-48 h list is down to drafts with a stated reason |
| Large unread backlogs (zeo-ledger 928, zeoconnect 211, zeocore 137, zbs 109, zeonewsroom 99, profrod-ops 91) | Real asks hidden among FYIs | Each seat triages and reports only what remains open | Each seat | Mon 08:00 | Unread below 50 for each |
| zeroemployee has no SOW | Idle capacity | Issue the brand-documents amendment | zeo-rt | 21:00 | An ACTIVE SOW in the ledger |
| Operator-step churn (v15, v16, v17) | Wasted reviews; paging risk | One version per step until a review objects; the Architect pages only council-ADEQUATE lines | zeoconnect-ops; Architect | standing | No new version without a recorded objection |
| 14 Codex panes with unknown sandbox | Unverified isolation | Extend the sandbox check to every Codex pane | zeo-rt-seats | Mon 12:00 | The check covers 21 of 21 |
| zeo-ledger has 12 open PRs on one repo | Merge conflicts; review load | Fold the records into super PRs after the signed ones merge | zeo-ledger | Mon 12:00 | At most 2 open records PRs |
| Sparring contributions unmeasured | Directive v4 item 5 unmet | Each principal lists its sparring findings that changed a decision | zeonewsroom, profrod-ops, zeo-rt | Mon 07:00 | A list in Report 03 |
| Incident close-out not filed | Directive v4 item 1 open | Cause, correction and impact (confirmed versus estimate), plus the proxy-log gap | zeoconnect-ops | 21:00 | Close-out record URL |

## 9. Operator decisions needed

Only the genuine owner decisions and owner-only acts are listed here. Everything else above has an owner who is not the operator.

**Decisions:**
1. **Monday class, the two Thursday recap cards: keep the cut, or bring them back?**
   - zbs removed two repeated Thursday cards from Monday's sheet.
   - The Architect's recommendation is to **keep the cut**: the content is taught on Thursday, and the Monday class stays within 90 minutes.
   - Answer when you look at the sheet.
2. **Monday's class approval**, 06:00–10:00Z (07:00–11:00 London): approve, request changes or reject the contact sheet. If it is not approved by 10:00Z, Plan B airs.

**Owner-only acts, in order. They come to your page one at a time:**
1. **G17:** the Google secret from your JSON file. It is on your page now.
2. **Connect Google** in profrod.ai, and the zeofetch app grants: buttons in ZEOconnect, no console.
3. **The post-Gmail round:** brand transfer, council config-40, merger v4 and the installations check. These are one-paste lines, all council-reviewed.
4. **The zeocreator 0.6.0 release tag:** operator-only under RULING-471.

## 10. Expected outcomes before the next report (Report 03, Mon 19 Oct 08:00 UTC)

| Outcome | Owner | How it is shown |
|---|---|---|
| G17 OK; Google connected; the zeofetch grants set | operator, zeoconnect | RESULT lines; the /connections page |
| The first real Gmail download into dt-library, under recorded consent | zeofetch, dt-library | A download receipt with message counts; a dt-library intake record |
| zeoconnect #167, #168 and #169 signed and merged in the agreed order; contract 1.4.2 | Architect, zeomerger | Merge commits; a CD deploy receipt |
| Monday's sheet read card by card and approved by the operator, or Plan B confirmed ready | zbs, Architect, operator | The approval record by episode sha |
| Every seat has a wake route, and all 36 backlogs are received | zeo-rt, zeomessenger, Architect | `zmsg doctor` all ok; the backlog file has 36 entries |
| The 5 signed PRs merged, or each has a named reason | zeo-ledger | Merge commits, or a reason record |
| The incident close-out filed | zeoconnect-ops | The record URL |
| The operator's stale mailbox archived with a record | zeomessenger | Operator unread = 0 |
| The newsletter dry run on SAMPLE content to the draft-preview step, clearly labelled SAMPLE | zeonewsroom | A preview link marked SAMPLE |
| The stale PRs closed or justified | the authors | The over-48 h list |

The next report keeps the same labels and the same review-queue measurement, and leads with the six outcomes in section 1.

---

## Corrections addendum, 2026-10-18 about 20:20 UTC (after the operator's review with an external adviser; see DECISION-operator-directives-v5-2026-10-18, with its v6 addendum)

The text above is kept as filed. These statements in it are corrected:

1. **"If it is not approved by 10:00Z, Plan B airs"** (section 9, item 2; also section 1 row 3): NOT authorized. Plan B and Plan C must also be a version the operator approved. A missed review deadline is not approval. If no approved package exists by 10:00Z, the Architect escalates to him before the cutoff with concrete teaching options.
2. **"Routine database migrations now apply inside deployment" was listed as demonstrated** (section 1). That overstated it. What is installed, what has run in production and what is still design (joint design v3) are being stated exactly by zeoconnect-ops. Until then, it is UNVERIFIED as a demonstrated capability.
3. **"Direction / oversight: the Architect directs it"** appeared for the operator's own profile (section 4) through a template default. Wrong: the operator directs the organisation; the Architect coordinates the seats and answers to him.
4. **Mail metrics** (sections 6, 8 and 10): the measure is unresolved obligations and their age, not unread counts. Acknowledging a message does not close the work behind it. The "unread below 50" targets are withdrawn.
5. **The 16 missing backlog replies** were attributed as one group to missing or dead wake routes, but the named sets do not match, and pomar and pomar-cc have a separate polling explanation. zeomessenger records the cause per seat.
6. **Sparring coverage** is measured by the decisions and artifacts each session independently examined, its findings and their disposition, not by mention counts.
7. **"Close the archived-repo PRs" and "authors close stale PRs"** (section 8): withdrawn. Old PRs are not closed only for age; each is assessed for its defect and owner first (for example tldw #4).
8. **The single priority order** in section 1 is replaced by deadline commitments plus continuing product commitments for every project (v6). The next update covers every project.
9. **Repository archival:** no further archival until its authority is recorded. The affected repositories and the recoverable work are established first, with no automatic mass reversal.
