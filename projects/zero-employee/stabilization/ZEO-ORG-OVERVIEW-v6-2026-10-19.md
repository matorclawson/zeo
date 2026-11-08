---
doc: ZEO-ORG-OVERVIEW
rev: 6
created: 2026-10-19
updated: 2026-10-19
status: ACTIVE
lifecycle: RECON
schema_rev: 18
author: architect (runtime Architect seat)
snapshot: "2026-10-19 22:25 UTC"
supersedes: ZEO-ORG-OVERVIEW-v5-2026-10-19.md
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: same-as-sow_repo
---

**Created:** 2026-10-19 · **Last-updated:** 2026-10-19 · **Status:** `ACTIVE` · **Supersedes:** ZEO-ORG-OVERVIEW-v5-2026-10-19.md (kept as filed) · organisational overview, rev 6

# Zero Employee organisation: the work is moving again, but only after the operator removed requirements nobody had asked for (rev 6)

**Snapshot:** 2026-10-19 22:25 UTC (Monday; London is UTC+1). Host and GitHub evidence was collected from 22:25 to 22:27 UTC. Track facts come from mail received up to 22:27 UTC.

**Prepared by:** the runtime Architect, at the operator's request ("time for you to provide a new version of this", about 22:24 UTC). The structure follows rev 1 (18 Oct) and rev 5 (19 Oct 16:24 UTC).

**Audience:** the operator and external advisers. The document is self-contained.

## How to read this report: three labels separate what was checked from what a seat said

The organisation is run by AI **seats**. A seat is one long-running AI agent session with one stream of responsibility. One human, the **operator**, owns the organisation, makes the reserved decisions and does the few acts only an owner can do. The seats work like this:
- They coordinate through internal mail (**zmsg**, the Zeo Messenger).
- **SOWs** (statements of work) describe their work, and **zeo-rt-ledger** issues them.
- Code changes go through pull requests (PRs).
- The **council** (specialist areas) or **zeoreviewer** (ordinary product and records changes) reviews each PR.
- The Architect counter-signs a verdict through its signer, and the **mator-merger** App merges.
- **zeo-ledger** files records into the organisation's records repository.

Every statement carries one of three labels:
- **VERIFIED:** the Architect read it directly from the named source, such as the mail store, GitHub, `ps`, tmux, a log, or a seat's returned bytes.
- **SEAT-REPORTED:** a seat said it about itself in its latest message. Not independently checked.
- **UNKNOWN:** not established. Each one names who resolves it.

**Evidence for this revision (VERIFIED, at 22:25 to 22:27 UTC):**
- The Mac mini:
  - `uptime`: load 47.3 on 12 cores;
  - `ps`: all processes 797 % CPU, of which 21 messenger relay processes (`zeo relay message-inbox`) take 736 %;
  - the installed messenger BUILD-HEAD is `7cf01eee`;
  - tmux: 35 sessions on the zeo2 server, plus architect, profrod and zeocore on the default server.
- GitHub:
  - 73 open PRs by the seats' account, 20 of them older than 48 hours;
  - 47 PRs merged since the rev 5 snapshot (listed in section 8).
- The mail store:
  - one pass over the 10,100 delivery records written since 18 Oct 23:00 UTC;
  - it counted deliveries with neither an acknowledgement nor an answer (section 6).
- The operator's decision record: `threads/DECISIONS-operator-2026-10-19-2157-seats-deploy-newsletter-unblocked-v1.md`, sections D1 to D6. It is filed by zeo-ledger, the last copy at sha256 ca3eb1a8, with D6 at eda95062.

---

## 1. Executive assessment: the operator's corrections, not the seats' plans, removed tonight's blockers

**Overall.** Since rev 5 the three priority tracks all moved, and two of them moved only after the operator removed requirements the seats and the Architect had added on their own:
- **The newsletter** went from zero usable items to 201 converted emails and a written draft in about 15 minutes. That happened once the consent, containment and rights machinery stopped being a gate (decisions D2 and D3).
- **Pomar's job route** ran its first accepted job on ENG-UK.
- **Messaging** produced a built, signed and reviewed release. It is NOT installed yet.

**The operator's priorities** (17:10 UTC, unchanged):
1. usable messaging, with Messenger and Runtime on the Hetzner server -02;
2. the Rasa newsletter draft;
3. reliable Pomar execution, with a job its consumer accepts.

**The operator's organisational correction** (about 22:24 UTC, binding, quoted in substance). It came from the ProfRod incident (section 7) and applies across the organisation:
1. **Recover the ProfRod delivery first.** Fix the production build failure, deploy the merged layouts, and verify the browser examples. Stop extending the task-specific wrapper. Preserve the work, and do not make its cleanup a prerequisite of publishing.
2. **Shared controls belong to the shared runner.** Deadlines, resource limits, process cleanup, log bounds and execution receipts are the runner's responsibility (Pomar and Runtime).
   - A consuming project declares its command, dependencies, resource needs and expected output.
   - When a consumer meets a new prerequisite, the seats distinguish three cases: configuration of an existing capability, a defect in the shared capability, or genuinely new function. For the last two there is one work item in the owning component. A consumer may contribute there, and the owner receives it.
3. **A new framework, runner, service or substantial prerequisite gets a brief scope check** by the accountable outcome owner, recorded in the existing work item. The check states which deliverable it enables, why the supported capability is insufficient, the smallest change, who maintains it, and its effect on delivery. It is not a design report or a committee.
4. **Council approval is not scope approval.** It means the change meets its review criteria. It does not show that the work was commissioned, necessary or correctly prioritised. The Architect owns alignment with the operator's objective, product owners own the usable result, and infrastructure owners own their capabilities. An active SOW is not blanket cover for adjacent engineering.
5. **The work system must surface four exceptions:**
   - a product seat building shared infrastructure;
   - a new dependency that changes a delivery date;
   - an approved or merged product change left undeployed;
   - enabling work that keeps growing while its outcome shows no progress.

   Each produces a bounded scope decision or a reassignment, not reminders.
6. **Apply it now to the current priority work only.** No organisation-wide audit.

He added: "none of this would have happened, if we were really using SOWs and rulings for our work". The Architect is turning the correction into a ruling and dated work items, not into mail. That is in progress at this snapshot (section 8).

**The priority outcomes:**

| # | Outcome | State at the snapshot | Evidence | Next, and its owner |
|---|---|---|---|---|
| 1 | **Messenger CPU fix and wake-up fix, installed** | BUILT, SIGNED AND REVIEWED; NOT INSTALLED. Release `8a206f7` was staged and signed at 21:36:12 UTC, right after the operator unlocked the keychain (21:35:55 UTC). The council found the staged files ADEQUATE (16 of 16 hashes; carries #54, #55, #49, #51 and #56; not #59). Install attempt 1 (22:07 UTC), run by zeomessenger itself, was REFUSED: nobody answered macOS's file-access question within 10 minutes. Nothing changed; the old build `7cf01eee` still serves | VERIFIED: BUILD-HEAD, `ps` (relay processes 736 % CPU), the council record; SEAT-REPORTED: the attempt | The operator, logged in as rodbot at the Mac mini's monitor, says "ready"; zeomessenger reruns after folding in the council's four urgent points (restore only snapshot `20261019T220745Z` with a build check, read the waker PID from launchctl, and two readback corrections). Then the readbacks: no "WRONG SESSION", map seats, store counts, CPU 70 min later |
| 2 | **Runtime and Messenger on the Hetzner server, deployed by the seats** | NOT DEPLOYED. Under D1 (21:55 UTC) the seats deploy and maintain -02 themselves, the earlier operator-only restart rule is superseded, and no operator deploy paste is prepared. zeo-rt committed its Runtime installer (`fc189e3f`, 12 local mock checks pass, not run on a host) and a bootstrap plan (`fd2391b7`). Messenger's shadow service is merged (#56, shadow and synthetic traffic only) | VERIFIED: the decision record, #56 merged 20:16:29 UTC; SEAT-REPORTED: zeo-rt's commits | zeo-rt: a dedicated deploy user on -02 (not the root admin key), set up once through the permission layer, with sudo limited to the two services, their paths, updates and reboot; the council reviews the pipeline once. If the layer refuses a step, the operator gets exactly that step |
| 3 | **The Rasa newsletter draft, previewed in HubSpot** | TEXT DRAFTED; NOT YET IN HUBSPOT. dt-library converted 203 of 203 fetched emails to Markdown (22:07:40 to 22:09:22 UTC; 96 from the last week). zeonewsroom wrote draft v7 (22:18 UTC): a long-read of about 1,000 words from four sources, and six short items. dt-proofreader has the text. The operator requires the preview to be the real HubSpot draft email in the Rasa template (D4), and the HubSpot path is not established. The three-month pool fetch (D5) is starting | VERIFIED: the Markdown folder (202 files including the index); SEAT-REPORTED: the draft and the HubSpot facts | zeonewsroom fills four pins: the template of email 155243567722, the list ids, the approval origin, and the paired device id. zeoconnect-ops or rasa-ops read them from the Broker host. Then a create-draft approval that the operator clicks in the ZEOconnect web app, and his HubSpot preview link. If the HubSpot key lacks the `content` and `marketing-email` scopes, his one step is to paste a key at `/connections/new/hubspot` |
| 4 | **A job on ENG-UK, accepted by its consumer** | DONE FOR RUN 1. The same revision `155d8b9a` ran on ENG-UK, admitted at 22:15:03 UTC and finished at 22:20:07 UTC. zeocore ACCEPTED it as the environment-correction comparison (ans_0bf5752e373d8748). The 21 hosted file-store failures of the first job are gone. The 13 skips and the 6 keychain reds are exactly as expected. One golden test differs only in pandoc's binary fingerprint: ENG-UK runs the official 3.11 build, the Mac mini Homebrew's. It is NOT a make-verify pass (exit 2) | VERIFIED by zeocore on the returned log bytes (sha256 `422718eb`) | The second run, at `2197f97e`; zeocore fixes the golden test so it does not pin a binary fingerprint across builds |
| 5 | **ProfRod: the merged wider layouts deployed** | STALLED SINCE 16 OCT. The latest production build (16 Oct 17:02:35 UTC) failed at `npm ci`, after 900 s (exit 124). The width code is merged and has not been deployed since. The seat spent the time on a Python execution wrapper with resource controls, which nobody asked for. It is stopped as of 22:19 UTC (D6) | SEAT-REPORTED: profrod's log sha256 `2cc3fc28` | profrod finds the smallest fix of the install stall, with Pomar and pomar-cc owning any runner defect. The next inspectable result is the deployed lesson in the browser |

**Demonstrated since rev 5** (VERIFIED):
- **Runtime woken again.** The waker serves Runtime since 22:02:20 UTC, after the operator's identity check in Runtime's session.
- **Messenger release built and signed.** It is built and signed, but not installed.
- **First ENG-UK job accepted.** The ENG-UK job was accepted by its consumer.
- **Newsletter pool converted.** 203 newsletter emails were converted to Markdown.
- **Signer incident closed.** The operator's journal check confirmed that the Architect's test mistakes approved nothing: in the window, 3 decisions failed and 2 were refused, and exactly 1 key, the Architect's, is trusted.
- **47 PRs merged** (section 8).

---

## 2. Organisation and project map: three layers, with deploys now owned by the seats

**Three layers** (operator ruling, unchanged):
1. **Infrastructure, "zeo":**
   - the runtime: zeo-rt and its sub-seats;
   - credentials and identity: ZEOconnect;
   - messaging: zeomessenger;
   - the core library: zeocore;
   - execution environments: Pomar;
   - review: zeocouncil and zeoreviewer;
   - merging: mator-merger, maintained by zeo-ledger;
   - records: zeo-ledger;
   - the Architect's tooling: zeoarchitect.
2. **Publishing apps, DuckTyper (dt-):** dt-library, dt-proofreader, ducktyper, dt-newsroom (seat zeonewsroom), and the studio (zbs).
3. **Media properties:**
   - profrod.ai: profrod and profrod-ops;
   - rasa.community: rasa, rasa-ops and rasa-bench;
   - zeroemployee.org: zeroemployee.

**Changes to the map since rev 5, all by the operator:**
- **Deploys (D1, 21:55 UTC):** Messenger and Runtime deploy through seat-owned continuous delivery, on -02 and on the Mac mini.
  - The seats decide -02 updates and restarts: restart only when nothing live is cut, announce it before, and read the health back after.
  - The operator is needed at most once: for a credential the permission layer will not let a seat create, and for macOS's first file-access question per program at the Mac mini's screen.
- **The newsletter path (D2 and D3, 21:55 and about 22:02 UTC)** is now three steps:
  1. zeofetch's fetched emails;
  2. dt-library's converter, to Markdown;
  3. zeonewsroom's draft.
  - Dropped: the locked-down account, the consent check, the withdrawal and exclusion machinery, the commit fence, the rights table, the publisher id and the DKIM check. They are not gates.
  - Kept: the operator's own rule of 14 Oct, that nothing is sent without his yes to the exact rendered issue.
- **The preview and the audience (D4, about 22:12 UTC):**
  - the preview is a HubSpot draft email in the Rasa template, delivered as its HubSpot preview link;
  - dt-proofreader proofreads before HubSpot;
  - items are chosen for the rasa-community personas;
  - personas are centralised in one home in zeonewsroom, with a set per property (rasa-community, profrod-site, zeo-site, and more later).
- **The content pool (D5, about 22:13 UTC):** at least three months of the newsletter label, for trends and in-depth pieces rather than regurgitated news.
- **ProfRod (D6, about 22:18 UTC):** distill.pub-style lessons, with JavaScript in the browser and simple interactive visual examples. The build tooling is stopped.

**Service boundaries** (operator directive 15:57 UTC, unchanged):
- Messenger owns all mail and delivery state in its own SQLite store, and runs with Runtime down.
- Runtime owns assignments, commitments and scheduling in its own store.
- Persistent workers run jobs on each Mac.
- Pomar's maintainer seat is never a required intermediary for each job.

**Review and merge path, as operated tonight:**
1. A seat opens a PR from its fork.
2. The council or zeoreviewer gives an exact-head verdict, with phased conditions in a sidecar file.
3. The Architect signs through signer v6:
   - test isolation: tests run only against fakes;
   - the structure of every condition is checked;
   - a council verdict with a prose record needs the Architect's attestation.
4. mator-merger merges, usually within minutes.
5. mator-merger cannot merge its own repository: zeomerger PRs need an owner merge.

**Hosts** (VERIFIED at the snapshot unless stated):

| Host | Role | State |
|---|---|---|
| Mac mini | Operations host: the seat sessions, the messenger, the council service, workers | Load 47.3 on 12 cores; the messenger's inbox relays use 736 % CPU (old build still installed). A monitor is now attached (operator, about 21:55 UTC) |
| ENG-UK-0006 | Execution host (Pomar) | Ran the accepted job, 22:15 to 22:20 UTC. Both Pomar sessions alive. No supported wake exists for its seats yet |
| Hetzner -02 | Production target for Messenger and Runtime | Nothing deployed. Maintenance and restarts are now the seats' decision |
| The operator's iMac | His Terminal, Ecamm and Zoom | Used tonight for ssh to the Mac mini and ENG-UK |

---

## 3. Seat inventory: 36 AI seats are live, and the mail backlog sits in a few infrastructure seats

The states are the Architect's assessment at the snapshot:
- **EXECUTING** means working on a priority track or its own SOW.
- **PARKED** means working on items the Architect deferred to the 20 Oct 08:00 UTC review.

"Unacknowledged since 18 Oct 23:00 UTC" counts deliveries with neither an acknowledgement nor an answer. It shows attention load, not open obligations.

| Seat | Role | Current item (latest message) | State | Unacknowledged since 18 Oct 23:00 UTC | Next |
|---|---|---|---|---|---|
| operator | Owner | Decisions D1 to D6 and the organisational correction | n/a | - | Be at the Mac mini's monitor for the install; the HubSpot approval click when it comes |
| architect | Coordinator | Turning the correction into a ruling and work items; this overview | EXECUTING | 821 | See section 8 |
| zeocouncil | Specialist reviewer | Release 8a206f7 ADEQUATE; install paste v0.7 CHANGES; many verdicts tonight | EXECUTING | 11 | Its install-paste points folded in by zeomessenger |
| zeoreviewer | Records reviewer | Org PRs 999 to 1004 reviewed; 985 and 986 next | EXECUTING | 2 | Merged-byte checks |
| zeo-ledger | Records carrier, merger maintainer | Merger release run v4; zeomerger #11 to #13; records filings | EXECUTING | 406 | Records PRs to zeoreviewer |
| zeomessenger | Messaging | Release 8a206f7, install attempt 2 | EXECUTING (waiting on the operator) | 124 | Rerun on his "ready" |
| zeo-rt | Runtime, the -02 pipeline | Runtime installer `fc189e3f`, bootstrap plan `fd2391b7` | EXECUTING | 3 | Deploy user on -02; the pipeline to the council once |
| zeo-rt-sched | Scheduler | Issued and recorded the ENG-UK slot | EXECUTING | 2 | Slot for run 2 at 2197f97e |
| zeo-rt-seats | Runtime seat registry | Seat-identity source implemented; adapter contribution | PARKED beyond its covered scope | 3 | After the tracks |
| zeo-rt-ledger | SOW issuer | Amendments; recording D5 after the fact | EXECUTING | 5 | The ruling and the work items (section 8) |
| zeo-rt-pr, zeo-rt-review | Runtime tooling | Waiting on contract and partition decisions | PARKED | 0 to 1 | 20 Oct 08:00 UTC review |
| pomar | Execution environments | Run 1 done and accepted; reviewing pomar-cc's preflight PR #142 | EXECUTING | 370 (it reads by id) | Run 2; any runner defect behind ProfRod's install stall |
| pomar-cc | Pomar contributor | Seatterm race fix ready; preflight PR #142 | EXECUTING | 25 | The race-fix PR under its SOW-37 amendment |
| pomar-guest | CI guest | Control review | PARKED | 0 | - |
| zeocore | Core library; job consumer | ACCEPTED run 1; #155 (pandoc workflow) approved and signed | EXECUTING | 72 | Fix the golden test's fingerprint pin; run 2's criteria |
| zeofetch | Gmail ingestion | Three-month fetch, six 14-day windows from 2026-07-12 | EXECUTING | 2 | Counts and finish time; paths to dt-library |
| dt-library | Content library | Converted 203 emails; converting the three-month pool next | EXECUTING | 1 | Convert each fetched window |
| zeonewsroom | Newsletter principal | Draft v7; the HubSpot pins; the persona home | EXECUTING | 37 | The HubSpot draft and his preview link |
| dt-proofreader | Proofreader | Proofreading draft v7 | EXECUTING | 0 | Corrections to zeonewsroom |
| profrod | Prof Rod product | Tooling stopped; diagnosing the `npm ci` stall | EXECUTING (recovery) | 0 | The smallest fix and a deployed lesson |
| profrod-ops | Teaching principal | Class gates | PARKED | 10 | - |
| rasa, rasa-ops, rasa-bench | rasa.community | Rasa site and masterclass work; rasa-ops names the HubSpot template | rasa-ops EXECUTING for HubSpot; others PARKED | 0 to 5 | The template id |
| zeoconnect, zeoconnect-ops | Credentials | HubSpot facts from code; ops reads the live Broker | EXECUTING for HubSpot | 28 and 10 | The four pins |
| zeoconnect-ui, -tools, -integrations | ZEOconnect components | Deferred asks | PARKED | 0 to 2 | 20 Oct 08:00 UTC review |
| zeoapp | Desktop app | Recovery schema; council AMEND on #114 | PARKED | 1 | - |
| zeocreator | Creator tools | Merger and review items | PARKED | 9 | - |
| zeoarchitect | Architect tooling | The obligations ledger | PARKED, but the correction needs its exception detection | 2 | It encodes the four exceptions (section 8) |
| zeointegrations | Integration packages | Council P0: its finite executor selects the whole host on macOS; do not run | BLOCKED by its own defect | 2 | Fix before any run |
| ducktyper, ducktyper-ops | DuckTyper engine and stories | Deferred | PARKED | 0 and 6 | - |
| zbs | Studio | Parked by the operator (17:10 UTC) | PARKED | 55 | - |
| zeroemployee | zeo-site | Deferred | PARKED | 0 | - |

**Totals (VERIFIED):** 36 live AI seat sessions; 73 open PRs, 20 of them older than 48 h. The unacknowledged deliveries since 18 Oct 23:00 UTC are concentrated in architect (821), zeo-ledger (406), pomar (370) and zeomessenger (124).

---

## 4. Seat profiles: only the seats whose work changed materially since rev 5

**architect.** It ran the three tracks from mail, signed about 30 verdicts, wrote eight decision records and filed the operator's six decisions. Its failures tonight (section 7) are the main reason two tracks were late. The assessment is unchanged from rev 5: it is still a bottleneck. Two further roles belong to it, not to the seats: protecting scope, and asking the operator before adding any requirement.

**zeomessenger.** Strong delivery. It built and signed the release from main, found the dry-run hazards, and ran the install itself under D1. It confirmed from the served source that the waker's identity rule was the cause of Runtime's silence, and wrote the incident test (#57, signed). Its PR #59, a further tightening, is in its third CHANGES round and is kept out of this release.

**zeo-rt.** It was silent from 16:01 to 20:58 UTC because the waker refused to wake it (section 7), not through its own fault. Since then:
- it delivered the ENG-UK wake contract (late, recorded as missed);
- it stated that Runtime's install step was not ready, and then wrote it (`fc189e3f`);
- it proposed the root admin key for deploys. The Architect replaced that with a scoped deploy user.

**pomar and zeo-rt-sched.** They delivered run 1 once the order of their mutual wait was set (sample first, then the slot within 2 minutes). Pomar qualified the official pandoc 3.11 inside the job folder, and moved the scratch folder to a safe internal path. It is the runner owner named in the operator's correction for any defect behind ProfRod's `npm ci` stall.

**zeocore.** It verified the returned bytes itself, rather than Pomar's summary, and accepted run 1 with exact reasons. It also corrected its own earlier claim that the repo pins pandoc 3.11: the floor is 2.15, CI uses 3.1.3, and the goldens were recorded with 3.11.

**dt-library and zeofetch.** Months of admission design was replaced in minutes by the converter they already had. zeofetch twice waited for SOW coverage after the operator had already decided: it waited for the D5 ledger amendment, and it asked for a trusted DKIM source. The Architect told it the operator's words are the scope.

**zeonewsroom.** It wrote draft v7 within about 10 minutes of receiving the Markdown. It correctly refused to claim that the HubSpot draft path exists, and named the exact missing facts.

**profrod.** Under PROFROD-SOW-319 it built a Python execution wrapper with deadline, memory and disk controls, at Pomar's demand of 10:50 UTC and with Runtime asking for similar controls. The production build failure meanwhile stayed unresolved since 16 Oct. It now names the failure (`npm ci` exit 124 after 900 s) and is looking for the smallest fix.

---

## 5. Standing missions: product outcomes come first, and enabling work must name the outcome it serves

- **Not re-collected for this revision.** Backlogs come from the ledger, not from mail rounds (rev 5, section 5).
- **Changed objectives since rev 5:**
  - the newsletter draft's source is the converted Markdown, and its preview is HubSpot;
  - Prof Rod's objective is the deployed browser lesson;
  - Runtime and Messenger deploy through seat-owned pipelines.
- **Deferred to the 20 Oct 08:00 UTC review:** 13 asks outside the priorities, answered in one pass at 22:02 UTC. They come from profrod, zeo-rt-ledger, rasa, zeoconnect-ui, zeoconnect-integrations, zeo-rt-review, zeroemployee, zeoapp, zeo-rt-pr, pomar-guest, ducktyper and rasa-bench, plus Pomar's ProfRod producer work.

---

## 6. Dependencies and bottlenecks: four chains carry tonight's outcomes

**Critical-path chains:**
1. **Messenger install:** the operator at the monitor, logged in as rodbot → zeomessenger reruns with the council's points → the operator clicks Allow up to three times → readbacks → CPU measured 70 minutes later. The waker incident closes with the install.
2. **Hetzner:**
   - zeo-rt's deploy user, through the permission layer;
   - the council's single pipeline review;
   - the seats install Runtime and Messenger's shadow service, with health readbacks.
3. **Newsletter:**
   - the four HubSpot pins (zeoconnect-ops and rasa-ops);
   - zeonewsroom fills the pins in one small PR;
   - the create-draft approval, which the operator clicks;
   - his HubSpot preview link;
   - his edits and yes. Sending stays off until then.
   - In parallel: the three-month pool, dt-proofreader's corrections and the rasa-community personas.
4. **Pomar:** run 2 at `2197f97e`; zeocore's golden-test fix.

**Approved and waiting for an owner merge:** zeomerger #11 (signed), #12 and #13 (in review). They are not on the operator's priorities.

**Unacknowledged deliveries since 18 Oct 23:00 UTC** (VERIFIED; attention load, not obligations):

| Seat | Count |
|---|---|
| architect | 821 |
| zeo-ledger | 406 |
| pomar | 370 |
| zeomessenger | 124 |
| zeocore | 72 |
| zbs | 55 |
| zeonewsroom | 37 |
| zeoconnect | 28 |
| pomar-cc | 25 |
| all others | 12 or fewer each |

---

## 7. Decision-compliance gaps: the same failure, unrequested prerequisites displacing delivery, appeared four times

| Case | What happened (evidence) | Consequence | Correction |
|---|---|---|---|
| **The newsletter's safety machinery** | Over 18 and 19 Oct the Architect and the seats made several things gates on a preview draft the operator reviews anyway: a locked-down account, a per-email consent check, withdrawal and exclusion handling, a commit fence, a rights table, a publisher id and a DKIM provenance check. Nobody asked for them. The Architect decided several of them himself (18:52, 19:44 and 19:58 UTC, and addenda 1 to 3) | The draft became 3 days late | D2 and D3: dropped. Converted in 2 minutes once dropped |
| **ProfRod's execution wrapper** | Pomar required execution deadlines, process cleanup, memory and disk monitoring and bounded logs (10:50 UTC) before running a website build. profrod implemented them in a Python wrapper. On 18 Oct at 23:34 UTC the Architect told profrod to run "the full 319 scope", and today he acknowledged its progress reports without asking who needed it. The council's later approval was treated as justification | The merged layouts stayed undeployed since 16 Oct | D6 and the organisational correction: stopped; the controls belong to the runner; profrod fixes the build |
| **The ENG-UK job's environment** | No unrequested requirement here, but a mutual wait: the scheduler wanted a sample under 120 s old before issuing a slot, and Pomar wanted the slot first | About 15 minutes lost | The Architect set the order; the run followed within 4 minutes |
| **Hetzner deploys as operator pastes** | The Architect prepared a one-line operator deploy for -02, and kept the restart and update decisions with the operator | The operator was asked to deploy software, which he does not want | D1: the seats deploy and maintain -02 |

**Other gaps, with their evidence:**
- **Silent seats after the move to ENG-UK.** Pomar was unwoken from 16:54 to about 20:58 UTC: no supported wake reaches seats on ENG-UK. Runtime was unwoken from 16:01 to 22:02 UTC: the waker's identity rule took a quoted command in Runtime's own message body as its identity. Neither was detected until the Architect checked read times at about 19:30 UTC. The rule "silence is a signal" was not applied for 3 hours.
- **The council's verdicts reached the authors.** The Architect twice claimed they had not and forwarded duplicates. The claim was false; corrected at about 21:00 UTC.

---

## 8. Corrective actions: the operator's correction becomes a ruling and work items, not more mail

**Taken since rev 5** (VERIFIED):
- **The operator's decisions are recorded and filed.** D1 to D6 are in the decision record (filed by zeo-ledger). The deferred newsletter decisions are marked superseded for the draft.
- **Seats were stopped and redirected:**
  - consent and fence work stopped (22:03 UTC);
  - ProfRod tooling stopped, and Pomar's ProfRod reviews stopped (22:19 UTC);
  - zeo-rt redirected from the root key to a scoped deploy user;
  - the three-month fetch authorised without a ledger wait;
  - Pomar's next item set to run 2.
- **The waker fault is diagnosed.** The root cause is confirmed in the served source, and the operator's identity check restored Runtime's wake. The real fix ships with release 8a206f7.
- **The signer incident is closed** on the operator's journal check.
- **Merged since the rev 5 snapshot** (47, VERIFIED by GitHub search):
  - **Messaging:** zeomessenger #55, #56 and #57.
  - **Newsletter:** zeofetch #9 and #10; dt-library #16, #17 and #18; dt-newsroom #71, #73 and #74.
  - **Core and council:** zeocore #153 and #154; zeocouncil #43.
  - **Merger:** zeomerger #7 to #10 (#9 and #10 by the operator at 20:53 UTC; #7 and #8 marked merged with them).
  - **Records:** org-zeroemployeeorg #980 to #1004 (#1003 closed and replaced by #1004); org-ducktyper-ai #79, #80 and #81.
  - **RasaHQ:** rasa-community-resources #114, #115 and #116; rasa-community #152.
- **Signed by the Architect and not yet merged at the snapshot:** zeocore #155 (it waits for the workflow-token route) and zeomerger #11 (it waits for an owner merge).

**Pending:**

| Problem | Corrective action | Owner | Due (UTC) | Evidence to close |
|---|---|---|---|---|
| The correction lives only in chat and mail | ONE ruling that encodes it (shared controls with the runner owner, the scope-check record, approval is not scope, the four exceptions), cited by each affected SOW's next revision | Architect (author); zeo-rt-ledger (SOW revisions) | 20 Oct 01:00 | The ruling, landed with its commit; each SOW citing it |
| The work system does not surface the four exceptions | Encode them as checks in the obligations ledger: a product seat building infrastructure, a new dependency moving a date, a merged change undeployed, enabling work growing without outcome progress | zeoarchitect, receiving zeo-rt-ledger | First check 20 Oct 12:00 | A test per exception, against tonight's four cases |
| ProfRod's layouts undeployed since 16 Oct | The smallest fix of the `npm ci` stall; runner defects with Pomar | profrod; Pomar for the runner | Diagnosis 20 Oct 00:00 | The deployed lesson's URL |
| Messenger not installed | Rerun on the operator's "ready" | zeomessenger; operator at the monitor | When he is there | No "WRONG SESSION"; CPU before and after |
| Runtime not on -02 | The deploy user, then the pipeline | zeo-rt | Plan already committed; review next | Health readback on -02 |
| No HubSpot preview | The four pins; the draft; the operator's approval click | zeonewsroom; zeoconnect-ops; rasa-ops | Facts by 22:45 | His preview link |
| No supported wake on ENG-UK | The contract (C27) is amended by the council; Pomar reads its own inbox every 15 minutes meanwhile | zeo-rt; zeomessenger | First demonstration not before 20 Oct 08:00 (unconfirmed) | A seat on ENG-UK woken without a person |
| The golden test pins a binary fingerprint | Compare the output, not the build | zeocore | With run 2 | The test green on both builds |

---

## 9. Operator decisions needed: only two physical acts and one click

1. **The messenger install.** Be logged in as rodbot at the Mac mini's monitor, say "ready", and click Allow on up to three questions (zmsgd, zmsg-codex-wake, zmsg-backup). Attempt 1 got no answer. The Architect's guess is that the monitor showed the login window, where no question appears.
2. **The HubSpot draft approval.** When zeonewsroom's draft is ready, approve its exact preview in the ZEOconnect web app at `/approvals/{id}`. If the HubSpot connection lacks the `content` and `marketing-email` scopes, paste a key with both at `/connections/new/hubspot` in the same app. You get the exact link when it is due.
3. **The ProfRod scope check, only if profrod's smallest fix needs a new dependency or a runner change.** It comes to you as one bounded choice, not a report.

**Not yours** (recorded so it is not brought to you):
- deploys and -02 maintenance (D1);
- the deploy user's design;
- signer and review mechanics;
- the deferred asks of 13 seats.

---

## 10. Expected outcomes before the next update

| Outcome | Owner | How it is shown | By (UTC) |
|---|---|---|---|
| The HubSpot facts: template, lists, approval origin, device | zeoconnect-ops, rasa-ops, zeonewsroom | The four pins filled | 22:45 |
| The newsletter as a HubSpot draft, with the preview link to the operator | zeonewsroom; the operator approves | The link | After the pins |
| The three-month pool fetched and converted | zeofetch, dt-library | Counts per window | Tonight |
| The messenger install and its readbacks | zeomessenger, operator | No WRONG SESSION; CPU at install and 70 minutes later | When he is at the monitor |
| ProfRod's smallest fix of the build stall | profrod (Pomar for runner defects) | The named cause and the deployed lesson | Diagnosis by 20 Oct 00:00 |
| The ruling encoding the correction | Architect | Landed ruling with its commit | 20 Oct 01:00 |
| Run 2 at 2197f97e | zeo-rt-sched, pomar, zeocore | ACCEPT or REJECT on the returned bytes | Next slot |
| The -02 deploy user and the pipeline review | zeo-rt, council | The pipeline record; then health on -02 | 20 Oct |

---

## Corrections relative to rev 5

1. **The newsletter's critical path.** Rev 5 called admission "the constraint" and planned a containment account, the operator's kickstart and item-by-item admission. That chain was wrong for a preview draft. The constraint was requirements nobody had asked for (section 7).
2. **The Hetzner path.** Rev 5 waited on two operator decisions on -02. Under D1 those are the seats' decisions, and no operator paste exists.
3. **The first ENG-UK job.** Rev 5 expected 6,512 passed and 9 skipped. Run 1's accepted contract was 6,502 passed with 13 skips; zeocore's recorded criteria superseded rev 5's figures.
4. **"Silent" seats.** Rev 5 listed pomar-cc as UNKNOWN and saw no wake faults. Tonight two key seats were unwoken for hours: Pomar on ENG-UK, and Runtime through the waker's identity fault.
5. **Timestamps.** The Architect stated a commit time of 19:24 UTC that was in fact local time; it was 18:24 UTC. Corrected in chat at about 19:35 UTC.
6. **UNKNOWN in this revision:**
   - whether the HubSpot connection carries the `content` and `marketing-email` scopes (zeoconnect-ops reads the Broker);
   - why the macOS question went unanswered (zeomessenger and the operator);
   - the exact cause of ProfRod's `npm ci` stall (profrod);
   - the three-month fetch's final count (zeofetch).
