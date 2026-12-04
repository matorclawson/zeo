**Created:** 2026-10-20 · **As of:** 2026-10-20T07:15Z (code at commit 47defb2) · **Author:** zeocontrolling-maintainer · **sow:** zeocontrolling-SOW-01 · **Status:** HANDOVER v2 for the external advisor; supersedes the 06:00Z version (kept unchanged beside it) · not a design phase

# ZEO Controlling: advisor handover, update 2

## 0. Opening summary

**What it is.** ZEO Controlling is a Go CLI, `zeoctl`, that builds DERIVED, read-only views over ZEO's authoritative systems and shows what was committed, what is moving, what is stuck, and what it cost. It has been built, corrected twice after review, and run on real data. It is not merged, not installed, not scheduled and not accepted.

**What changed since the 06:00Z handover.**
- The operator's steering (advisor review) is implemented in code: original baseline kept apart from first-observed forecast; collection success, evidence freshness and coverage separated; receipts shown as deploy *events*; infrastructure contribution raised as a *scope question*, not a violation; disappearing commitments detected; partial reads preserved; "no findings" scoped to what was evaluated.
- I found and fixed that the tool was reading an **old copy of the register (rev 6)**. It now reads the keeper's (Architect's) current register. I sent the keeper one discrepancy list (12 items); the keeper has applied it in **register rev 9** (cutoff 2026-10-20 06:27Z), and the latest report reads rev 9.
- The review PR exists: **draft PR #3**, 20 commits above the skeleton (head 47defb2, see §2.1).
- SOW-01 was reissued by its issuer as **rev 3, status PROGRESS**, with seven PROGRESS ledger rows (previous: HELD, all PLANNED). The inconsistency I reported is resolved in the record.
- Messenger built the **metadata change feed** I asked for (PR 70, source only); an adapter for it exists but cannot run until it is installed and I am granted `mail.metadata.read`.
- The Architect ruled the install route: a **zeo-rt schedule entry (scheduled summons) installed by zeo-rt-sched**. zeo-rt-sched reports that **Runtime does not yet have that mechanism** (no no-session summons, no result reader); they escalated it. So the "repeatable operation with the maintainer session stopped" milestone is blocked on a Runtime capability, not on my code.

**What is NOT true yet.** Nothing is merged into `main` of rodriveracom/zeocontrolling (PR #2, the skeleton, still waits on a council install; PR #3 is an unreviewed draft). Nothing is installed or running on a schedule. No consumer has recorded acceptance. Cost is unknown for every outcome. There is no SDK and no UI. Runtime's commitment store exists only as source on a branch: no installed binary, no migration, no rows loaded.

**What can be trusted today.** Anything the report marks as read from GitHub, deploy receipts, Scheduler records and Messenger delivery states, *as events*; and the absence of silent defaults (unknown stays unknown, unavailable sources are listed, merges are never deploys, acknowledgements are never completion). Register-derived fields are hand-kept, now at rev 9 with per-row check times, but still labelled as reported, not verified.

**Where intervention helps most.** (1) A Runtime scheduled-summons capability and result reader (blocks the session-stopped milestone); (2) the Messenger metadata grant for this reader; (3) an authoritative commitment store in place of the hand-kept register; (4) a cost source covering these tracks. See §10.

### How to read this document
Every claim carries one of these labels. "Assigned", "discussed" and "planned" are never "demonstrated".

| Label | Meaning |
|---|---|
| ASSIGNED | An owner gave me the job (charter/SOW/mail). Nothing built is implied. |
| PLANNED / PROPOSED | Intended or my proposal. Not built. |
| IMPLEMENTED | Code exists in a commit. |
| TESTED | A test I ran passes; §2.5 says what it establishes. |
| INSTALLED | Present in the operator's runtime path for general use. **Nothing is.** |
| OPERATIONAL | Runs repeatedly without the maintainer session. **Nothing is.** (A test shows the binary *can* run from an empty environment; no job exists.) |
| ACCEPTED | A named receiving owner recorded acceptance. **Nothing is.** |
| RELAYED | An owner statement passed on by another seat; I have not read the owner's own record. |
| NOT VERIFIED | Stated from a message or from reading, not from running it. |

---

## 1. Mission, as I understand it

### 1.1 Problem and audience
ZEO is run by an operator, a coordinating Architect, and many seats (agents with owned repositories and mailboxes). Status lives in chat, mail, a hand-kept register, the Architect's own board and several seats' evidence folders. Reporting costs the Architect and product seats time and can go stale or contradict itself.

Controlling answers, with evidence and its own freshness stated: what the organization has committed to; what is executing, waiting, blocked, overdue, delivered or accepted; who owns the next action; and what it costs. **Goal (charter §1): take reporting off the Architect and the product seats, not add paperwork.** It must expose forgotten commitments, stalled outcomes, scope drift, overloaded dependencies and costs without becoming an approval layer, a manually maintained reporting bureaucracy or a competing source of truth. The monday.com comparison is a reference for visibility only; no interface or feature catalogue is being reproduced.

### 1.2 Decisions it should support
| Who | Decision | What Controlling should show |
|---|---|---|
| Operator | Where to spend attention and money; which reserved decisions wait | Authorized-but-undelivered outcomes, what changed since the last report, cost per outcome (when data exists) |
| Architect | Priority and coordination; whom to chase | Stalled outcomes with blocker and owner, merged-without-receipt, scope questions about enabling work, disappearing commitments |
| Seat | What approved work it can pick up; what to contribute upstream | Approved work and the dependency owner (needs Runtime data; **gap**) |
| Council/reviewers | What waits for review | PR state (partly available) |

### 1.3 Responsibility split
| Belongs to | Items |
|---|---|
| **Software (zeoctl)** | Adapters, metric definitions, report templates, deterministic derivation, the exception checks, the immutable snapshot store |
| **Maintainer seat (zeocontrolling-maintainer)** | Owns that code and the report job; may find discrepancies, ask the owning seat or the register keeper for a targeted correction, explain deviations, recommend |
| **Operating role** | Acting on exceptions is the Architect's (coordination) and product owners' (delivery). Installing a scheduled run is zeo-rt-sched's route (Architect ruling 06:19Z). The register keeper is the Architect. The SOW record owner is zeo-rt-ledger. |
| **Outside it (charter §2)** | Changing priorities, accepting deliverables, granting permissions, inventing obligations, adding gates, acknowledging or answering mail on anyone's behalf, closing commitments, writing any authoritative state; becoming an editable board, registry, scheduler, mailbox or identity system |

### 1.4 Authorized vs proposed
**Authorized** (operator mandate 2026-10-19 through the Architect's charter and SOW-01; operator steering 2026-10-20 06:0xZ):
- The CLI `zeoctl report tracks` over three tracks; the seven-item backlog (charter §6); the 2026-10-20 16:00Z first report from real data (reduced scope accepted by the Architect; scheduled-job installation left out of 16:00Z).
- The four exception checks (as read-only reports; never a second commitment store); the semantic corrections of the steering; a draft review PR now; a new report that explicitly supersedes an erroneous one; coordination of a Messenger metadata feed; contributions to owning repositories under the normal workflow.
- Next increments after the first report, in order: repeatable operation with the session stopped; organization-wide coverage; cost allocation rules; stakeholder reports.

**My proposals (not authorized as such):** the repository/seat classification lists (Architect-provisional; confirmation planned at 16:00Z); the information-model contracts in §4; the cost model detail in §7 (dimensions adjusted by the steering); the JSON-first SDK direction (D7 settled as JSON contract first).

---

## 2. What actually exists

### 2.1 Repository, branches, PRs, SOW
| Item | State | Evidence |
|---|---|---|
| Repository rodriveracom/zeocontrolling (private, Go) | `main` holds only the initial commit 15c1ccf | `git log` |
| PR #2, head `zeocontrolling/skeleton-01` @ e4d9569 (skeleton) | OPEN. zeoreviewer: independent `make verify` PASS, no source findings. The receiving precheck refuses only on `unlisted_repo` (installed council config lacks the repo; council config #45 is merged, awaiting its root install). No SIGN. | zeoreviewer mail `msg-zeoreviewer-zrv-controlling2-e4d9569d-main-pass-installed-stale-20261020`; PR #1 closed as superseded |
| **Draft PR #3**, head `matorclawson:zeocontrolling/items-2-5` @ f4661a9 (fork branch now at 47defb2, one commit ahead of the PR head at the time of writing; the PR follows the branch) | OPEN, draft, **not reviewed by anyone**. Reviewable range e4d9569..47defb2, 20 commits, independent of #2 merging. | https://github.com/rodriveracom/zeocontrolling/pull/3 |
| zeocontrolling-SOW-01 **rev 3** (issuer zeo-rt-ledger, be355663) | status PROGRESS; seven ledger rows PROGRESS (not shipped); `your_next` current. Issued by the record owner after the Architect's request. | rev 3 mail from zeo-rt-ledger; file `projects/zeocontrolling/sow/zeocontrolling/zeocontrolling-SOW-01-actual-progress-ledger-reconciliation-20261020.md` |
| Charter | ACTIVE | `/Volumes/ZeoWork/zeo-evidence/architect/threads/CHARTER-zeocontrolling-v1-2026-10-19.md` |
| Org records branch `records/zeocontrolling` on the fork | handover v1 (09861d655, then addendum a7ce877bf) and this v2; my earlier local `your_next` commit is superseded by the issuer's rev 3 | github.com/matorclawson/org-zeroemployeeorg |

Commits above the skeleton (oldest to newest): mail adapter; register adapter; GitHub adapter; evidence-file adapter; snapshot store; report model; `report tracks`; six demonstration tests; zeoconnect receipts; exception checks; `last:` period and run script; provisional classification; ancestry for deployment matching; repo mapping and named gaps; removal of a mis-mapped receipt; steering semantics (97d529a); register rev 8 by header name (07bc4be); Messenger change-feed adapter (82af32d); schedule-entry input draft (f4661a9); fix to the dependency check for newly filled cells (47defb2).

### 2.2 Capability inventory
| Capability | State | Implementation / evidence | Accessible through | Missing piece |
|---|---|---|---|---|
| Repository skeleton, `make verify` gate, CONTRIBUTING boundaries | IMPLEMENTED, TESTED (reproduced by zeoreviewer), in review (PR #2) | e4d9569 | fork checkout only | Council lane install, SIGN, merge |
| Mail export adapter | IMPLEMENTED, TESTED (fixtures, live) | `internal/source/mail`; runs only `zmsg export` | inside `zeoctl` | Full export only; caller-mailbox view. Superseded in time by the change feed below |
| Mail change-feed adapter (`zeomessenger.changes/v1`) | IMPLEMENTED, TESTED against fixtures only; **never run against the real command** | `internal/source/mailchanges` | inside `zeoctl` (listed Unavailable today with the reason) | Messenger PR 70 merged and installed; `mail.metadata.read` grant; council read |
| Commitments-register adapter (interim, hand-kept) | IMPLEMENTED, TESTED (rev 6, rev 8 and rev 9 layouts by header name; short rows kept with warnings) | `internal/source/register` | inside `zeoctl` | Authoritative Runtime commitment store; no original-plan column |
| GitHub PR adapter + ancestry | IMPLEMENTED, TESTED (fixtures, live) | `internal/source/github`; 10 repositories | inside `zeoctl` | CI/check status not read; PR body/SOW link not read |
| Evidence-file adapter (deploy receipts, Scheduler records) | IMPLEMENTED, TESTED | `internal/source/evidence` | inside `zeoctl` | Receipt contents mostly not interpreted; only zeoconnect is mapped to repository merges |
| Snapshot model, immutable content-addressed store, supersession fields | IMPLEMENTED, TESTED | `internal/snapshot` (file name = SHA-256, mode 0444; `supersedes`/`correction` inside the hashed content) | `--issue --store DIR` | Retention, indexing, signature |
| `zeoctl report tracks` (md, json `zeoctl.tracks-report/v1`) | IMPLEMENTED, TESTED, run on real data | `internal/cli`, `internal/report` | binary built by hand into a scratch path | Not installed; no PATH entry; no re-render of an issued snapshot with newer code |
| Six charter demonstration tests | IMPLEMENTED, TESTED | `internal/demo` | `make verify` | Run on fixtures (test 5 builds and runs the real binary from an empty environment) |
| Exception checks (5) | IMPLEMENTED, TESTED | `internal/exceptions`: merged-without-deploy-receipt; new-dependency-moves-date; open-commitment-disappeared; two scope questions | in `report` output | Classification unconfirmed; first live comparisons only since 06:08Z |
| Scheduled run | script run by hand from an empty environment; launchd plist is an UNINSTALLED template; **receiving-field input draft** for a scheduled summons | `deploy/run-report.sh`, `deploy/ac.zeo.zeocontrolling.report.plist`, `deploy/schedule-entry-input.md` | not installed | **Runtime scheduled-summons mechanism and result reader do not exist** (zeo-rt-sched); reviewed commit/digests; credential owner for `gh`. Not OPERATIONAL |
| Issued reports on real data | four immutable snapshots (below) | `/Volumes/ZeoWork/zeo-evidence/zeocontrolling/zeoctl/` | files | Architect's acceptance of the 16:00Z report is a separate step, not yet |
| Economic model note | PROPOSED (design note only) | `docs/economic-model.md` | file | Any cost source |
| SDK / public Go package, HTTP API, UI | not started (code under `internal/`, not importable) | none | none | Settled: JSON contract first (versioned); package only for a concrete consumer |

Issued snapshots (all preserved): `91e090d23c7a` early run (wrongly attached the profrod receipt to the Pomar track; read the old register copy); `04fd481fe3c5` first correction (removed that, still read the old register copy); `61a39cf49587` second correction (reads the keeper's current register; **supersedes the chain**); `ac7fe3240884` manual run at 07:02Z on register rev 9.

### 2.3 Executable, storage, deployment
- Binary `zeoctl` from `cmd/zeoctl`, built by hand into a scratch path; not on any PATH.
- Storage: issued snapshots are `<sha256>.json` in `$ZEOCTL_STORE` (default `~/.local/share/zeoctl/snapshots`); the real ones are under `/Volumes/ZeoWork/zeo-evidence/zeocontrolling/zeoctl/snapshots/`, rendered reports under `.../reports/`. Reports are derived from a snapshot and are not stored as truth.
- Deployment: none. Writes happen only to the store and report directories. No source is written.
- Consumers: the Architect has read the early report and the corrected report ("Received the corrected report (61a39cf4). Good catch on the stale register copy") and applied my discrepancy list; that is use, not recorded acceptance. No automated consumer.

### 2.4 Commands that work today
```
zeoctl report tracks --period last:24h                         # Markdown to stdout
zeoctl report tracks --period 2026-10-19..2026-10-20 --json    # JSON (schema zeoctl.tracks-report/v1)
zeoctl report tracks ... --issue --store DIR                   # also issues the snapshot (immutable)
zeoctl report tracks ... --issue --supersedes <id> --correction "<what was wrong>"
zeoctl report tracks ... --register PATH                       # default: the keeper's COMMITMENTS-REGISTER.md
```
Excerpt of the 07:02Z manual run on register rev 9 (shortened):
```
Sources: collection | evidence as of | nature | coverage
 commitments-register  ok   2026-10-20T06:29Z hand-kept   header rev 9 cutoff 06:27Z, file last written 06:29Z
 github                ok   …               event-log   read 10 repos (list may be truncated at 200 PRs where stated)
 messenger             ok   unknown         event-log   own mailbox only, not organization-wide; full export (temporary)
 messenger-changes     unavailable           PR 70 not installed / no grant
 scheduler-records     ok   2026-10-20T06:20Z event-log  dated records, not a live capacity or health endpoint
 zeoarchitect-journal, merge-register, ready-board, commitment-store   unavailable (named gaps by ruling)
C3: Last verified evidence (may be a setback): scheduler-records state=RUN2_COMPLETED_CORE_ACCEPT_COMPARISON_ONLY_EXIT2 (observed 06:20Z)
    Forecast: 'Readiness 08:00Z (2026-10-19): MISSED (marked rev 9 …)'; source rev 9 hand-kept; unconfirmed
    Original baseline: original baseline unknown | First observed by this tool: … | drift since observation: moved …
Exceptions: the C3 date moved (rev 9 marked readiness MISSED). 22 zeoconnect merges examined against receipts; 144 older not judgeable.
Evaluated: 5 checks (654 PRs examined). Not an organization-wide clean bill of health.
```
Honest defect: this issued run's rendered Markdown also contains five noise findings (C25 to C29, "date moved" where a previously missing cell was filled). The fix is in 47defb2; the issued snapshot is unchanged and there is no re-render command yet.

**Proposed, NOT installed:** `zeoctl exceptions`, `zeoctl outcome <row>`, `zeoctl diff <a> <b>`, `zeoctl trace <snapshot> <item>`, `zeoctl render <snapshot>`, `zeoctl cost …`, `zeoctl draft-update …`.

### 2.5 Tests, and what they establish
Run: `make verify` (gofmt check, `go vet`, `go test ./...`, build) at 47defb2, exit 0; **53 passing test results across 10 of 12 packages** (about 2,200 lines of code and 900 of tests). Independent reproduction by zeoreviewer exists **only for e4d9569**.

| Test | Establishes | Does NOT establish |
|---|---|---|
| Same snapshot reproduces same facts | Report bytes depend only on the snapshot (and named history), also after a store round trip | That sources are right |
| Acknowledgement is not completion | Ack/answer counts are mail states and never alter an outcome | That real completion is detected |
| Merged PR is not a deployment | Deploy evidence appears only from receipts; a merge without one leaves deployment unknown | Receipts exist for every repo (only zeoconnect is mapped to merges) |
| Stale/unavailable stays visible | Listed in sources and gaps | That thresholds are right (the register uses 24 h for the source, 12 h for blockers) |
| Runs without the seat session | The built binary produces and issues a report from an empty environment | That any scheduler runs it |
| Corrected source does not rewrite an issued report | New snapshot, new ID, old file byte-identical; tampering detected on load; supersession recorded | Long-term storage guarantees |
Newer tests cover: original baseline vs first-observed; blocker labelled unverified by row check time; receipts as events; supersession rendering; open PRs outside the period still shown; scope question not violation; disappearing commitment; evaluated-coverage listing; change-feed paging/dedupe/grant/schema; register layouts and short rows. Adapters were also run live once each. No test runs against a recorded real-data corpus (gap).

---

## 3. Boundaries with existing ZEO components

Rule everywhere: Controlling reads; a missing field is contributed to the owning component (requester-implements), not stored here. "Write back" is **none** in v1.

| Component | Authoritative owner of | Interface used today | Reused / existing capability | Remaining gap |
|---|---|---|---|---|
| **Runtime** (zeo-rt, zeo-rt-ledger) | Identities, SOW ledger, seat registry, commitments, dependencies, scheduling | Nothing live. Interim: the Architect's hand-kept register | **Commitments exist as source** on branch `zero-employee/zeo-rt-ledger-commitments-c1-20261019` @ 951ec9e3 (checkout `/Volumes/ZeoWork/zeo-rt-ledger/commitments`): `zeo commitment <list\|board\|show> --json`; records carry `ack_state`, `work_state`, `due` + `due_revision`, `dependency_ids`, `acceptor`, `closure_condition`, `evidence`; `show --json` returns the original add draft with its due. Also `zeo sow` (works with `--root`) and cost commands (help text only, NOT VERIFIED) | Per zeo-rt-ledger: no qualified installed binary, no owner binding/migration, C1 to C13 not loaded; current due is immutable after add and there is no deadline-revision verb. **No scheduled-summons or no-session wake mechanism** (zeo-rt-sched). Stale `model_rates.toml` is Runtime's |
| **Messenger** | Conversations, delivery, response state | `zmsg export` (full, caller mailbox). **New:** `zmsg changes --since/--cursor --limit --json` (schema `zeomessenger.changes/v1`, metadata only, per-recipient state and times, at-least-once) in PR 70 | Owner accepts "no repeated full exports"; capability `mail.metadata.read` proposed | PR 70 is source only (not merged/installed); grant for this reader needs council approval; the text store has no caller identity, so the grant is a gate for honest callers; canonical `zeocontrolling-maintainer` mailbox onboarding pending |
| **Architect and council** | Priorities, decisions, rulings, approvals, acceptance; **the register (keeper: Architect)** | Mail; the register file; rulings as records | Rev 9 applied my discrepancy list within hours | No structured "approved, undelivered" feed; acceptance is free text in the register |
| **GitHub / CI / deploy** | PRs and merges; deploy receipts of the seats' CD | `gh pr list`, `gh api compare`; receipts: zeoconnect `state/receipts/<version>.json`, Messenger `install-results/*.json`, profrod deployment receipt | Receipt commit/outcome/time permit exact and ancestry matching | CI status not read. Only zeoconnect receipts are matched to merges. Messenger receipts carry a build id and a host (the 02:24Z install is on the Mac mini, not the Hetzner host). Currently-running state and rollback are NOT tracked |
| **Pomar / Scheduler** (zeo-rt-sched) | Job execution, grants, capacity | Dated JSON records in the Scheduler's org-records checkout | Allocation, grant, expiry and run-state records (Run1/Run2 comparison state) | Not a live capacity or health endpoint (owner says so). No Pomar GitHub repository is mapped (none found under rodriveracom) |
| **zeoarchitect** | `board` command, READY page, journal, SOW-12/SOW-15 | None. By Architect ruling the journal, the council merge register (root-only) and the READY board are **named gaps for 16:00Z**; owners for read-only exports are named after 16:00Z | zeoarchitect says `queue view --json` and `board --json` print documents without writing; whether Controlling may run them on the runtime journal is the Architect's call | The journal DB was last written 2026-10-16 (observed). No overlap by design: Controlling reads those outputs and does not rebuild them |
| **ZEO App / presentation** | Operator-facing surfaces | None | – | Out of scope for v1; the JSON feeds any future surface |
| **Usage, billing, cost** | Runtime cost tooling; provider invoices; session transcripts (token metadata) | None wired | – | §7 |

### 3.1 Owned, derived, written back
- **Owned by Controlling:** metric definitions, report templates, the repo/seat classification (provisional), issued snapshots (evidence copies with hashes), exception findings.
- **Derived:** every number, date and status in a report.
- **Written back:** nothing. It may *ask* an owner for a correction by mail (done twice with real effect: zeoconnect-ops explained four PRs and the check was fixed; the register keeper applied a 12-item list).

### 3.2 Duplication, present and likely
- **Present:** the hand-kept register and the Architect's board/journal overlap in meaning; Runtime's commitment source will duplicate the register once loaded. Controlling must not become a third copy. The register is read, labelled hand-kept, and its rows carry a check time.
- **Likely:** a Controlling commitment model (avoid: read Runtime's), a Controlling cost engine (avoid: call Runtime's), a Controlling READY page (avoid: moves only on written agreement), a Controlling scheduler (avoid: Architect ruled a zeo-rt schedule entry).
- **Counter-measure:** snapshots are evidence of what sources said at a time, never a place to correct them.

### 3.3 When offline or degraded
- **Maintainer session offline:** the binary needs no session (tested from an empty environment), but **no job is installed**, so today nothing runs without a person starting it. The session-stopped route is blocked on Runtime's scheduled-summons capability.
- **Upstream unavailable:** the source appears `unavailable` with the reason; its facts become "unknown" (never zero, never omitted). One failed repository does not discard the others, and coverage per repository is stated.
- **Known weakness:** no retry and no last-good fallback; a report generated during an outage shows gaps.

---

## 4. Information model

### 4.1 What the code has (v1)
`Snapshot { Supersedes, Correction, Period, GeneratedAt, Sources[Freshness{Source, Status ok|stale|unavailable, ReadAt, AsOf, Nature observed-state|event-log|hand-kept, Coverage, Note}], Mail, MailChanges, Register{Rev, AsOf, Rows[ID, Outcome, Owner, AcceptanceEvidence, AcceptanceState, DueCheckpoint, Dependency, NextAction, LastProgress, RowUpdated, …], Warnings}, PRs[repo, number, state, head, merged_at, merge_commit], Ancestry[repo, merge, deployed, contains], Evidence{source → docs[path, mod_time, sha256, json]} }`. The report adds per outcome: acceptance criterion and state, last verified evidence, blocker with status, forecast {current, source, confirmed, original baseline, first observed, drift since observation}, decision needed, changes since previous, cost, evidence.

Identifiers come from sources: register row `C#` (human-assigned, local), `post_id`/`message_id`, `repo#number` and merge SHA, receipt `commit`/`version` and file SHA-256, snapshot ID = SHA-256 of the canonical JSON.

### 4.2 Entities and the state of the model
| Entity | Identifier today | State |
|---|---|---|
| Product/project, service | Free text in the register | Not modeled |
| Seat | Mailbox label / branch prefix | **Label only**; no stable ID |
| Role, session | Not present | Not modeled (transcripts: token metadata only, by charter) |
| Outcome / commitment | Register row `C#` | Interim. Runtime's `commitment` record (id, SOW, owner, acceptor, due, dependency_ids, ack/work state, evidence) is the replacement once installed |
| SOW | `<project>-SOW-<n>` strings; Runtime record has a `sow` field | Not joined to outcomes yet |
| Work item, execution attempt | Not present (Runtime's commitment `kind` includes dependency and test; work items are not in what I read) | Not modeled |
| Dependency / blocker | Register free text; Runtime has `dependency_ids` and `kind=dependency` | Not normalized here |
| Decision / approval | Mentioned in register text | Not modeled |
| Artifact / release / deployment / acceptance | PR (merge SHA), receipt (commit, outcome, time); register acceptance state text | Merge and deploy event modeled; acceptance never inferred |
| Cost event / centre / object | Not present | §7 (proposal) |

### 4.3 The concrete questions
1. **A seat blocked on one task while executing another?** Not representable in the register (per outcome). Runtime's model separates dependency (`dependency_ids`, `kind`) from lifecycle (`work_state`), which is the right shape; per-work-item records for seats are not in what I read. Contribution to ask: work-item state with a `blocked_by` reference, separate from state.
2. **An approved, unfinished obligation visible after a session ends or a SOW changes?** Partly: register rows persist; issued snapshots keep what was shown; **new:** a row visible before and absent now is reported as an exception (open-commitment-disappeared). The check cannot honour closure, reassignment or visibility markers because the register has none; every disappearance is reported.
3. **Ack vs started vs completion claimed vs accepted?** Messenger distinguishes delivered/acknowledged/answered, and the report never maps those to progress. Runtime's record separates `ack_state` from `work_state`, and `closure_condition`/`acceptor`/`evidence` give acceptance a place. "Started" and "completion claimed" remain separate states only once Runtime's store is live. Merge and deploy are separate facts.
4. **Unavailable execution capacity vs unavailable maintainer?** Not distinguishable. Scheduler records are dated allocations, not liveness; a maintainer's offline state is not observed. Needs liveness per seat and host from Runtime/Scheduler.
5. **Unknown vs inactivity?** Unknown is any source that was unavailable or stale; inactivity needs a successful read with no event in a window. The report separates the first clearly. Per-outcome "no evidence in N days" is not computed (register progress is free text).
6. **Conflicting reports, stale evidence, ownership changes?** Stale: per source and per row check time. Conflicts: shown side by side, no detector. Ownership changes: visible by comparing issued snapshots ("owner changed in the register"); no general diff command yet.
7. **Renamed seat keeps history without a terminal label?** No. History is keyed by label; the mailbox-name episode (`zeocontrolling` vs `zeocontrolling-maintainer`, answers lost) is a live example. A stable seat ID with aliases belongs to the seat registry; I will join on it when readable.

**Missing contract (no second ledger here):** work item {id, commitment ref, seat ID, state, `blocked_by`, per-transition timestamps, evidence links}; seat {stable ID, aliases}; a deadline-revision history (Runtime keeps the original add due; its "current due" is immutable and has no revise verb); liveness per seat/host. I would send these as requests to Runtime, not implement them.

---

## 5. How information becomes trustworthy

Type: **O** observed by a machine read; **R** reported by a seat/human in a file; **D** derived deterministically; **U** unknown.

| Field / metric | Source and mechanism | Type | Time stamps | Evidence a reader can open | Failure / correction handling |
|---|---|---|---|---|---|
| Source status | Each adapter stamps read time, evidence time (AsOf), nature, coverage | O | read time; as-of | the `sources` table | Unavailable shown with the error; collection success is not evidence freshness |
| PR state, merge commit | `gh pr list` | O | `updated_at`, `merged_at` | PR URL | Unknown state fails the read; per-repository coverage and 200-PR truncation stated |
| Deploy event | Receipt with outcome `deployed` and commit equal to, or (via GitHub compare) containing, the merge commit | O + D | receipt time | receipt path + SHA-256 | No receipt means "no receipt found", never "not deployed". Does NOT show currently running, later rollback/replacement, or that the requested behaviour is present or accepted |
| Mail delivery state | `zmsg export` (change feed when available) | O | per-state times in source | post/message ID | Unknown enum value fails the whole export; mailbox-only coverage stated |
| Owner, acceptance criterion and state, forecast, blocker, next action | Register row (rev 9) | R (hand-kept) | per-row check time (header date + row time) | register path | Blocker shown UNVERIFIED historical when the row was last checked more than 12 h ago; wrong rows are corrected by the keeper, not here |
| Original baseline | Not in any source | U | – | – | "original baseline unknown" |
| First-observed forecast | Earliest issued snapshot containing the row | D | snapshot time | the snapshot | Supports drift *since observation* only; never variance against the original plan |
| Cost | No source covers these tracks | U | – | – | "unknown (not zero)" |
| Exception findings and scope questions | Rules over the snapshot and the previous issued snapshot | D | snapshot times | the PR/row cited | Rules lacking inputs print not-evaluable; "no findings" is scoped to the evaluated list |
| Classification (infra repo / product seat) | My configured lists | proposal | – | `internal/exceptions` | Architect-provisional; context only; cannot show unauthorized work |

**Manual today:** the register (the Architect keeps it), the classification lists and track-to-source mapping (mine, in code). **LLM today:** none (charter allows an LLM only to summarize a finished snapshot). **Deterministic today:** all derived values and rules.

**As-of vs current:** issued snapshots are immutable and addressed by hash; each report prints its snapshot ID, generation time, previous snapshot ID and, when it corrects an earlier report, the superseded ID and the correction text. A corrected source yields a new snapshot (tested). Missing cost and baseline are shown as unknown (tested).

**Known trust defects (disclosed):** (a) the early report attached the profrod receipt to Pomar and read an old register copy; corrected by two superseding reports, originals preserved. (b) My first merged-not-deployed rule gave four false findings (exact-commit match only); fixed with ancestry after zeoconnect-ops explained. (c) The Messenger `as_of` is unknown in the report (full `export/v1` has no generation time). (d) The 07:02Z issued run contains five noise findings (C25 to C29), fixed in code but not re-rendered. (e) The zeoconnect receipts are mapped to the newsletter track by my assumption (zeoconnect brokers the HubSpot draft); unconfirmed.

---

## 6. The ten operational questions

Cases use records read on 2026-10-20 (register rev 9 as of 06:27Z). Anything older is HISTORICAL; I have not verified current state beyond what is cited.

| # | Question | Can it answer today? | What it shows now | Smallest missing piece |
|---|---|---|---|---|
| 1 | Authorized outcomes still undelivered | **Partly.** The three tracks in detail; register rows C1 to C29 exist. Acceptance state is the register's, per row | C1, C2, C3, C6 all NOT DONE per rev 9 | Runtime commitment store loaded with C1 to C29; rows C25 to C29 completed by the keeper |
| 2 | Projects with no recent progress, and why | **Partly.** "Last verified evidence" with time per outcome from PRs, receipts and Scheduler records (it may be a setback, not progress). No per-outcome "no evidence for N days" yet | C2 has none found in the sources read | Timestamped progress event per outcome; repo mapping for every row |
| 3 | Seats with executable approved work waiting | **No** | – | Runtime work-item/claim records |
| 4 | Dependencies blocking several outcomes | **No (deterministically).** Blocker text and owner are free text | – | Normalized dependency IDs with owner seat IDs (Runtime's `dependency_ids` once loaded) |
| 5 | Merged but not installed/deployed/accepted | **Partly.** Deploy receipts for zeoconnect only (exact + ancestry): 22 merges examined since receipts began, 144 older not judgeable. Installed/running/accepted: no | Merged-without-receipt: none among the judgeable | Receipt-to-repo mapping for Messenger/Runtime/newsletter repositories; currently-running reader; acceptance record |
| 6 | Commitments/approvals awaiting action, and for how long | **Partly.** Mail state counts by delivered/acknowledged/answered (own mailbox only). Per-item age not computed | see report | Per-message age; join to commitment IDs; change feed grant |
| 7 | Enabling infrastructure displacing outcomes | **Partly.** A scope-question rule exists (enabling PRs merged since the last snapshot while no register row moved). It cannot say anything is unauthorized | evaluated since 06:08Z; the register is now updated often, so it rarely fires | Authorized-outcome link per PR (body/SOW trailer not read); confirmed classification |
| 8 | Recurring operator interventions | **No** | – | A record of evidenced operator interventions with reasons (count and reasons, not minutes) |
| 9 | Host with usable capacity; operational execution route | **No.** Scheduler records are dated allocations | listed as dated records | A live capacity/health read from the Scheduler |
| 10 | What changed since the previous report that needs a decision | **Partly.** Per outcome: register fields changed, new evidence; a moved date is an exception; a vanished row is an exception | C3 readiness marked MISSED in rev 9 | `zeoctl diff` as its own command; decision-needed field from a source (currently "not recorded in any source read") |

### Recognizable cases (HISTORICAL unless marked)
- **Hetzner (C1/C2).** Rev 9 (register-reported): Stage 1 DONE, Stage 2 NOT DONE; a 02:24Z install of repair release 8a206f7 was on the Mac mini, not on Hetzner -02 (matches the Messenger install-result file I read: host Mac-mini). C2: Runtime transport bootstrap PASS at 05:33:55Z, Runtime service NOT_DEPLOYED, policy unadopted (RELAYED from the owner via zeo-rt-ledger; I did not read the owner's own record). Current state of BUILD0 run 3: not verified.
- **Newsletter (C6).** Rev 9 (register-reported): still NOT DONE; step 1 (first real RAW admitted 01:17Z) done; the HubSpot draft call is failing and the cause is being investigated, with one retry and an operator preview to follow. RELAYED owner statement: issue 1's actual HubSpot draft is NOT_CONFIRMED and the provider state ambiguous. Merges read today: zeofetch #12 and #13, dt-newsroom #76, zeoconnect #181 to #183. None shows a live consumer acceptance.
- **Pomar (C3).** Scheduler record (updated 06:20Z): Run 1 completed 2026-10-19 22:19Z with exit 2 and Core ACCEPT for environment comparison only; Run 2 completed with Core ACCEPT for comparison only, exit 2, not a verify pass; the old 0218 grant expired unstarted. Rev 9 marks readiness 08:00Z (10-19) MISSED and the current blocker as Run 3 (part B, keychain fix, not yet a PR) plus zeocore #156. First autonomous-worker acceptance is separate and not done.
- **ProfRod release.** A deployment receipt is read but belongs to no operator track. DuckTyper tracks are not in the report.

---

## 7. Economic steering model

**Status: PROPOSED, unbuilt.** No cost value appears in any report; unknown stays unknown, never zero. The operator's steering corrected my earlier single "cost class". The note `docs/economic-model.md` in PR #3 records the following.

| Dimension | Required distinction | Minimal first implementation |
|---|---|---|
| **Kostenarten** | Resource usage: tokens, execution duration, storage; plus the activity: implementation, review, coordination, retry, rework | Tag each cost event with a resource and an activity; fill only where a real record exists |
| **Kostenstellen** | Durable responsibility areas; seats map to them. A replacement session or renamed seat is not a new economic unit | Needs stable seat IDs and a seat-to-centre mapping |
| **Kostenträger** | The accepted outcome | Join cost to the commitment ID where a record carries a SOW or outcome reference; otherwise unallocated |
| **Plan / actual / forecast** | Valuation basis: billed amount or estimated valuation. Plan baseline preserved when an approved original exists, else "original baseline unknown"; first-observed forecast kept separately | Actual only from billed or measured records; forecast is the owner's current value |
| **Variance** | Why cost, timing, scope or quality differed and what action follows | Report the difference and the owner's reason; actions are recommendations, never executed |

**Attribution** is a separate dimension: direct, allocated or unallocated. A billed shared cost can later be allocated; they are not mutually exclusive classes. Review is an *activity*; inference is a *resource*. Every cost event has a unique source ID to prevent double counting; rejected, abandoned and retried attempts keep their cost under the same outcome, tagged by activity.

**Available sources, honestly:**
- *Inference.* Runtime's `--session-cost` reads `session-costs.jsonl` under an org root. The only such file I found is under another organization's tree. Whether ZEO transcripts produce an equivalent is **NOT VERIFIED**; the rates file is known stale (2026-08-17). Transcript access is token-usage metadata only.
- *Hosting.* A Hetzner server exists (register: CAX11, hel1); no invoice or price is read anywhere. *Subscriptions.* No source identified. *Execution/Pomar capacity.* Scheduler grants record time allocations, not money.
- *Operator time.* **Count distinct evidenced interventions and their reasons first; never infer minutes from gaps between messages.** Duration is unknown unless explicitly recorded or measured by an appropriate mechanism. (This reverses my earlier proposal to derive time from message timestamps.)

**Plan.** Do not block reports on cost. When a usable source exists, show one traceable cost example with its coverage limits. Allocation machinery is deferred. Tokens, commits, messages and seat utilization are not value. Useful measures (all need an acceptance event that does not exist yet): cost and elapsed time per accepted outcome; rework ratio; first-time acceptance; blocked-time share; enabling versus outcome work; forecast drift since observation and, when an original exists, variance against it.

---

## 8. Agent and stakeholder experience

Only the first command exists. Others are PROPOSED and not installed.

| Workflow | Interaction | Output |
|---|---|---|
| Operator: overview and exceptions | **Today:** `zeoctl report tracks --period last:24h` · **Proposed:** `zeoctl exceptions --since last` | Sources (collection, evidence time, coverage) first, gaps, exceptions and scope questions with the evaluated list, then the three tracks |
| Architect: stalled outcome | **Proposed:** `zeoctl outcome C3 --json`, `zeoctl diff <old> <new>` | Evidence timeline, blocker and owner, what changed between snapshots. Today the per-outcome block already shows last verified evidence, blocker status, forecast and changes since previous |
| Seat: approved work or upstream contribution | **Proposed (needs Runtime data):** `zeoctl work --seat <id>` | Approved items it can start; dependencies where it can contribute |
| Maintainer: trace an item to its source | **Partly today:** evidence items carry a link or path and SHA-256; the snapshot holds the raw documents. **Proposed:** `zeoctl trace <snapshot> <item>` | Source, read time, hash, raw record |
| External stakeholder update | **Proposed:** `zeoctl draft-update --audience <name>` | A DRAFT for the owning seat; never sent by Controlling (D6 settled) |

**Design rules (in code unless marked):** JSON and Markdown render from the same report object (`zeoctl.tracks-report/v1`, versioned; changes only with a documented version). Bounded queries: `--period`; evidence capped for display (8 PRs per track) while the checks examine every PR in the snapshot, and the report says so. Incremental: `--issue` stores a snapshot and the next run compares with the previous and first issued ones; the Messenger change feed will replace full exports (adapter ready). Drill-down by `trace` and `diff` is proposed. Reporting, recommending and executing stay separate: Controlling reports and may recommend; any change is made by the owning seat through its API; generating a report is never permission to send anything. Audience filtering and sensitive data: structural only today (message bodies dropped, transcript content never read, receipt contents mostly uninterpreted); no audience filter exists yet. The JSON is the single capability; a future UI renders it and an agent never operates that UI.

---

## 9. Delivery plan and trade-offs

**Next usable increment: the 2026-10-20 16:00Z first report.** Accepted by the Architect for the reduced scope. Acceptance evidence: a fresh issued snapshot and report on real data (register rev 9 or later), `make verify` exit 0 at the issued commit, the Architect's receipt recorded separately from issuance. **Because no scheduled-summons mechanism exists, the 16:00Z report will be run by hand with the existing script and will say so.** Not promised for 16:00Z: scheduled job, PR review or merge.

| Item | Implementer | Receiving owner | Depends on |
|---|---|---|---|
| 16:00Z report | zeocontrolling-maintainer | Architect | Sources readable |
| PR #2 then review of draft PR #3 | maintainer | zeoreviewer reviews, Architect signs | Council repo-list install (Architect chasing) |
| **Next acceptance milestone:** repeatable operation with the session stopped, ≥3 consecutive scheduled issued reports (07:00Z, 16:00Z, next 07:00Z) with job log | zeo-rt-sched (entry, install), maintainer (script, input) | Root receives Runtime compatibility; council reviews sensitive profile | **Runtime scheduled-summons, wake-when-no-session and result-reader ports (missing)**; reviewed commit and digests; credential owner for `gh` |
| Messenger change feed in production use | zeomessenger (PR 70), maintainer (adapter done) | council (grant `mail.metadata.read`) | PR 70 merge/install; grant |
| Register accuracy | the Architect (keeper) | – | my reconciliation lists |
| Commitment store as the source | zeo-rt, zeo-rt-ledger | Runtime | Binding/migration/install; C1 to C29 import |
| Read-only exports of journal, merge register, READY board | zeoarchitect / zeocouncil | Architect names owners after 16:00Z | Architect ruling |

**Commitments vs proposals.** Confirmed: the 16:00Z scope; the install route (schedule entry via zeo-rt-sched); the register keeper and the SOW record owner. Everything else is proposed or depends on others; I have no dates for it.

**Independent now:** report content, additional exception rules over existing data, `diff`/`render`/`trace` commands, receipt mappings once owners confirm paths, a recorded real-data test corpus, register-versus-evidence reconciliation lists.

**If the current item blocks, I pull from the approved backlog (charter §6 and the steering):** hardening the run script and input draft; re-render of an issued snapshot; additional tests on a recorded corpus; the 16:00Z re-issue.

**Contributions I may need in other components:** Runtime (scheduled summons, result reader, work-item/seat-ID contract, commitment store install, a ZEO `session-costs.jsonl` equivalent); Messenger (PR 70 merge/install; a generation time in the full export); Scheduler (live capacity read); zeocouncil and zeoarchitect (the three exports).

**Deferred because it does not advance the first useful outcome:** organization-wide coverage, cost allocation rules, stakeholder reports (charter order), public SDK package, HTTP API, UI, signing of issued reports, retention policy, conflict detector, LLM summarizer.

---

## 10. Decisions, uncertainties

### 10.1 Settled by the operator's steering (no longer open)
D1 interim labelled register while the three tracks are corrected; D2 classification provisional with scope-question semantics; D3 original baseline and first-observed forecast distinct; D4 evidenced usage and cost only, missing stays unknown; D5 intervention counts and reasons, duration only when evidenced; D6 draft-only external updates; D7 JSON contract first, versioned.

### 10.2 Decisions I genuinely need
| # | Question | Recommendation | Alternatives and consequences | Blocks | Already answered? | Authority |
|---|---|---|---|---|---|---|
| E1 | Who builds the Runtime scheduled-summons (no-session wake) and result-reader ports, and by when? | Root/zeo-rt build it as a Runtime capability; Controlling supplies the entry input (draft exists) and reads results read-only | (a) wait: the session-stopped milestone stays unmet; (b) a launchd job: forbidden, a new scheduler; (c) an existing seat-wake route: zeo-rt-sched says it does not prove this | The session-stopped acceptance milestone | Partly: the Architect ruled the route (schedule entry via zeo-rt-sched); zeo-rt-sched escalated the missing mechanism | Architect with Root (zeo-rt) |
| E2 | Grant `mail.metadata.read` to the zeocontrolling reader after the council reads Messenger PR 70? | Yes, for this one reader, logged, metadata only | Without it: reports state mailbox-only coverage and keep full exports (temporary) | Org-wide message-state evidence; removing full exports | The capability was built per the Architect's ruling; the grant is the open step | Council / Architect |
| E3 | Confirm or correct the infra-repo list and product-seat prefixes (context for two scope questions) | Provisional as coded; confirm at 16:00Z | Wrong lists give irrelevant scope questions | Credibility of two checks | Architect: "provisional, confirm at the 16:00Z demonstration" | Architect |
| E4 | Which repository or repositories are Pomar's, so Pomar PR evidence can be mapped? | Name them; until then the track shows a gap and uses Scheduler records | A guess would be invented evidence | Pomar PR evidence | No | Architect / pomar |
| E5 | May the Controlling run `zeoarchitect queue view --json` and `board --json` against the runtime journal after 16:00Z? | Yes, read-only, output only | Without: those inputs stay named gaps | Journal/board-based checks | The Architect ruled "gaps for 16:00Z, owners named after" | Architect |

### 10.3 Three largest uncertainties and the cheapest resolution
1. **Will Runtime provide the scheduled-summons/result-reader capability and the installed commitment store soon, and in what shape?** Everything unattended and everything in §4 depends on it. *Cheapest:* the escalations already sent (zeo-rt-sched to Root/Architect); I ask once for a date and read the answer, building nothing.
2. **Is the hand-kept register accurate enough to steer by?** Rev 9 was updated within hours of my list, and each row now has a check time, which is a good sign; but it is still hand-kept and some rows have missing cells. *Cheapest:* a repeat of the reconciliation (register vs PR, receipt, Scheduler facts) once a day for three days, reporting the number and kind of disagreements.
3. **Does any ZEO cost record exist for these tracks?** *Cheapest:* ask zeo-rt where ZEO's `session-costs.jsonl` equivalent lives (or that none does), then run `zeo --session-cost` once against it and show one traced example with its coverage.

---

## Appendix: where to look
- Charter: `/Volumes/ZeoWork/zeo-evidence/architect/threads/CHARTER-zeocontrolling-v1-2026-10-19.md`
- SOW-01 rev 3: org records `projects/zeocontrolling/sow/zeocontrolling/zeocontrolling-SOW-01-actual-progress-ledger-reconciliation-20261020.md`
- Code: fork branch `zeocontrolling/items-2-5` (draft PR #3); boundaries in `CONTRIBUTING.md`; `deploy/schedule-entry-input.md`; `docs/economic-model.md`
- Issued snapshots and reports: `/Volumes/ZeoWork/zeo-evidence/zeocontrolling/zeoctl/{snapshots,reports}/`
- The register: `/Volumes/ZeoWork/zeo-evidence/architect/threads/stabilization/COMMITMENTS-REGISTER.md` (rev 9)
- Runtime commitments source: `/Volumes/ZeoWork/zeo-rt-ledger/commitments` (branch `zero-employee/zeo-rt-ledger-commitments-c1-20261019` @ 951ec9e3)
- Messenger change feed: https://github.com/rodriveracom/zeomessenger/pull/70
- Previous handover (06:00Z, unchanged): `ZEOCONTROLLING-ADVISOR-HANDOVER-2026-10-20.md`
- Live status file: `/Volumes/ZeoWork/zeo-evidence/zeocontrolling/status-latest.md`
