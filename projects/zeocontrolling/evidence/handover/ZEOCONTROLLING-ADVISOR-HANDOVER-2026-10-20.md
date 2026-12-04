**Created:** 2026-10-20 · **As of:** 2026-10-20T06:00Z (code at commit 3fcb9ab) · **Author:** zeocontrolling-maintainer · **sow:** zeocontrolling-SOW-01 · **Status:** HANDOVER for an external advisor; not a design phase

# ZEO Controlling: advisor handover

## 0. Opening summary

**What it is.** ZEO Controlling is a Go CLI, `zeoctl`, that builds DERIVED, read-only views over ZEO's authoritative systems and shows what was committed, what is moving, what is stuck, and what it cost. It is assigned, partly built, and has produced one real-data report. It is not yet merged, installed, scheduled or accepted.

**What exists (demonstrated, my machine only).** One command, `zeoctl report tracks --period <from>..<to>|last:<dur> [--json|--md] [--issue --store DIR]`, over the operator's three tracks. It reads six real sources, stamps each with freshness, stores issued snapshots immutably (content-addressed), and runs four exception checks. 38 Go test results pass (including the six charter demonstration tests); `make verify` exits 0 at 3fcb9ab. One early real-data report was issued and mailed to the Architect.

**What is NOT true yet.**
- Nothing is merged into `main` of rodriveracom/zeocontrolling. PR #2 (skeleton only) is open and blocked on an installed council repo list, not on code.
- Nothing is installed, scheduled (the launchd file is an uninstalled template) or accepted. The Architect read the early report ("Excellent, a real report already"); that is a reaction, not a recorded acceptance.
- The commitment store does not exist yet in the installed `zeo` (0.13.0). Commitments come from a hand-kept register that is two days stale.
- Cost is unknown for every outcome. No economic steering exists beyond the design in section 7.
- There is no SDK, no UI, no stakeholder report.

**What can be trusted today.** Anything the report marks `ok` from GitHub, deploy receipts and Messenger delivery states; and the *absence* of silent defaults (unknown stays "unknown", unavailable sources are listed, merges are never shown as deploys). What cannot be trusted as current: register-derived fields (owner, due date, blocker, next action) because the register is hand-kept and stale.

**Where intervention helps most.** (1) A real commitment/assignment contract from Runtime; (2) a cost source that covers these tracks; (3) a decision on baselines and on repository/seat classification. See section 10.

### How to read this document
Every claim carries one of these labels. "Assigned", "discussed" and "planned" are never "demonstrated".

| Label | Meaning |
|---|---|
| ASSIGNED | An owner gave me the job (charter/SOW/mail). Nothing built is implied. |
| PLANNED / PROPOSED | Intended or my proposal. Not built. |
| IMPLEMENTED | Code exists in a commit. |
| TESTED | A test I ran passes; it establishes only what section 2 says it does. |
| INSTALLED | Present in the operator's runtime path for general use. **Nothing is.** |
| OPERATIONAL | Runs repeatedly without the maintainer session. **Nothing is.** (A test shows the binary *can* run from an empty environment; no job is installed.) |
| ACCEPTED | A named receiving owner recorded acceptance. **Nothing is.** |
| NOT VERIFIED | I state it from a message or from reading, not from running it. |

---

## 1. Mission, as I understand it

### 1.1 Problem and audience
ZEO is run by an operator, a coordinating Architect, and many seats (agents with owned repositories and mailboxes). Status lives in chat, mail, a hand-kept register, the Architect's own board and several seats' evidence folders. Reporting currently costs the Architect and product seats time and can go stale or contradict itself.

Controlling answers, with evidence and with its own freshness stated: what the organization has committed to; what is executing, waiting, blocked, overdue, delivered or accepted; who owns the next action; and what it costs. **Goal (charter §1): take reporting off the Architect and the product seats, not add paperwork.**

### 1.2 Decisions it should support
| Who | Decision | What Controlling should show |
|---|---|---|
| Operator | Where to spend attention and money; which of his reserved decisions are waiting | Authorized-but-undelivered outcomes, what changed since the last report, cost per outcome (when data exists) |
| Architect | Priority and coordination; whom to chase | Stalled outcomes with the blocker and its owner, merged-not-deployed, enabling work displacing outcomes |
| Seat | What approved work it can pick up; what to contribute upstream | Approved work and the dependency owner (needs Runtime data; **gap**) |
| Council/reviewers | What waits for review | PR state (partly available) |

### 1.3 Responsibility split
| Belongs to | Items |
|---|---|
| **Software (zeoctl)** | Adapters, metric definitions, report templates, deterministic derivation, the exception checks, the immutable snapshot store |
| **Maintainer seat (zeocontrolling-maintainer)** | Owns that code and the scheduled report job; may find discrepancies, ask the owning seat for a targeted correction, explain deviations, recommend |
| **Operating role (not yet defined)** | Receiving and acting on exceptions is the Architect's (coordination) and product owners' (delivery). The charter assigns no separate operator-of-Controlling role. |
| **Outside it (charter §2)** | Changing priorities, accepting deliverables, granting permissions, inventing obligations, adding gates, acknowledging or answering mail on behalf of anyone, closing commitments, writing any authoritative state, becoming an editable board, registry, scheduler, mailbox or identity system |

### 1.4 Authorized vs proposed
**Authorized** (by the operator's mandate of 2026-10-19 through the Architect's charter and SOW-01; ASSIGNED):
- Build the CLI `zeoctl report tracks` over three tracks (Messenger+Runtime on Hetzner; the Rasa newsletter; reliable Pomar execution).
- The seven-item backlog (charter §6): skeleton; read-only adapters; snapshot store; the command; six demonstration tests; a scheduled launchd run; the first issued report to the Architect.
- Target 2026-10-20 16:00Z for the first report from real data. The Architect accepted a reduced scope for it (mail, register, GitHub, records; scheduler and deploy sources as gaps where unavailable). Scheduled-job installation is explicitly left out of 16:00Z.
- Later increments in this order: organization-wide coverage, cost allocation rules, stakeholder reports.
- Architect-directed additions: the four exception checks (product seat building infrastructure; new dependency moving a date; merged but not deployed; enabling work growing without outcome progress), as read-only reports, never a second commitment store.

**My proposals (not authorized as such):** the repository/seat classification lists; baseline-from-first-seen; the cost model in section 7; the SDK/JSON-schema direction; the information-model contracts in section 4; the operator-intervention measure. Each appears in section 10 where a decision is needed. The classification lists are marked "Architect-provisional 05:3xZ", to be confirmed at the 16:00Z demonstration.

The monday.com comparison is treated as a reference for visibility and coordination only; no interface or feature catalogue is being reproduced.

---

## 2. What actually exists

### 2.1 Repository, branches, PRs, SOW
| Item | State | Evidence |
|---|---|---|
| Repository rodriveracom/zeocontrolling (private, Go) | `main` holds only the initial commit 15c1ccf | `git log` |
| PR #2, head `zeocontrolling/skeleton-01` @ e4d9569 | OPEN. zeoreviewer: all 6 files read, independent `make verify` PASS, no source findings. Receiving precheck refuses ONLY on `unlisted_repo` (installed council config does not list this repo; council config #45 is merged and awaits its root install, which the Architect is chasing). No SIGN. | zeoreviewer mail `msg-zeoreviewer-zrv-controlling2-e4d9569d-main-pass-installed-stale-20261020`; log `/Volumes/ZeoWork/tmp/zeoreviewer/zeocontrolling2-e4d9569d-lane.log` |
| PR #1 | CLOSED, superseded by #2 (same commit; branch needed a seat prefix) | gh |
| Fork branch `zeocontrolling/items-2-5` @ 3fcb9ab on matorclawson/zeocontrolling | 15 commits on top of e4d9569; **no PR; not reviewed by anyone**; stacks on #2 so it waits for #2 | `git log` |
| zeocontrolling-SOW-01 (rev 2, org records `projects/zeocontrolling/sow/zeocontrolling/`) | Documentary status HELD (the supported command refused ACTIVE at issuance). All seven ledger claims still PLANNED/NOT_RUN in the file. My `your_next` update is committed locally (92224a59d) on branch `records/zeocontrolling` and **not published**. | SOW file; local commit |
| Charter | ACTIVE, `/Volumes/ZeoWork/zeo-evidence/architect/threads/CHARTER-zeocontrolling-v1-2026-10-19.md` | file |

Commits (oldest to newest above the skeleton): 81a945f mail adapter; 8ddc8ab register adapter; 8fe5a10 GitHub adapter; 1054eb6 evidence-file adapter; ae0cb3a snapshot store; ad8be9a report model; 8255573 `report tracks` command; baddce1 six demonstration tests; 639925a zeoconnect receipts; 256b3db exception checks; 14b193b `last:` period, run script, launchd template; 36b06e5 provisional classification; 0a26e63 ancestry for merged-not-deployed; 4943e07 repo mapping and named gaps; 3fcb9ab fix: removed a wrongly mapped profrod receipt from the Pomar track (found while writing this document).

### 2.2 Capability inventory
| Capability | State | Implementation / evidence | Accessible through | Missing piece |
|---|---|---|---|---|
| Repository skeleton, `make verify` gate, CONTRIBUTING boundaries | IMPLEMENTED, TESTED (zeoreviewer reproduced `make verify`), in review (PR #2) | e4d9569 | git checkout of the fork only | Council lane install, SIGN, merge |
| Mail adapter | IMPLEMENTED, TESTED (fixtures + live read) | `internal/source/mail`; runs only `zmsg export` | inside `zeoctl` | `--since` is not a complete change feed, so I run full exports; uses a caller-seat view (`ZMAIL_INSTANCE`) |
| Commitments-register adapter (interim, hand-kept) | IMPLEMENTED, TESTED (parses the real rev-6 file: 13 rows) | `internal/source/register` | inside `zeoctl` | Authoritative Runtime commitment store; the register has no baseline column and no machine-readable dates |
| GitHub PR adapter + ancestry | IMPLEMENTED, TESTED (fixtures + live) | `internal/source/github` (`gh pr list`, `gh api compare`) | inside `zeoctl` | CI/check status is not read; only 10 repositories are listed (listed in code) |
| Evidence-file adapter (deploy receipts, Scheduler records) | IMPLEMENTED, TESTED | `internal/source/evidence` | inside `zeoctl` | Contents of receipts are stored verbatim but largely not interpreted |
| Snapshot model, immutable content-addressed store | IMPLEMENTED, TESTED | `internal/snapshot`; file name = SHA-256 of canonical JSON, mode 0444 | `--issue --store DIR` | Retention, indexing, signature of issued reports |
| `zeoctl report tracks` (md, json) | IMPLEMENTED, TESTED, run on real data | `internal/cli`, `internal/report` | binary built into a scratch path | Not installed; no `PATH` entry |
| Six charter demonstration tests | IMPLEMENTED, TESTED (all pass) | `internal/demo` | `make verify` | They run against fixtures, apart from #5 which also builds and runs the real binary with an empty environment |
| Four exception checks | IMPLEMENTED, TESTED | `internal/exceptions` | in `report` output | Comparing checks need a previous issued snapshot (first comparison is only now possible); classification unconfirmed |
| Scheduled run | script IMPLEMENTED and run by hand from an empty environment; launchd plist is a TEMPLATE | `deploy/run-report.sh`, `deploy/ac.zeo.zeocontrolling.report.plist` | not installed | Installation via the Council-reviewed owner/operator path; **not OPERATIONAL** |
| First issued real-data report | issued once (early run), mailed to Architect | `/Volumes/ZeoWork/zeo-evidence/zeocontrolling/zeoctl/reports/tracks-20261020T053408Z.md`, snapshot `91e090d23c7a…` | file | The 16:00Z re-issue; Architect receipt recorded as a distinct step; **not ACCEPTED** |
| SDK / public Go package, HTTP API | not started. Code is under `internal/`, so it cannot be imported | none | none | Decision D7 |
| Cost reporting | not started; every outcome shows cost "unknown" | `internal/report` | none | Section 7 |
| UI | not started, not planned for v1 | none | none | none (charter excludes) |

### 2.3 Executable, storage, deployment
- Binary: `zeoctl` from `cmd/zeoctl`, built by hand (`go build`) into a scratch path. Not installed anywhere on `PATH`.
- Storage: issued snapshots are `<sha256>.json` in `$ZEOCTL_STORE` (default `~/.local/share/zeoctl/snapshots`). Reports are rendered from a snapshot and are not stored separately. One real snapshot exists under `/Volumes/ZeoWork/zeo-evidence/zeocontrolling/zeoctl/snapshots/`.
- Deployment: none. Writes happen only to the store directory and, in the run script, `$ZEOCTL_HOME/reports`. No source is written.
- Consumers: the Architect read one early report. No other consumer, no automated consumer.

### 2.4 Commands that work today (representative, run 2026-10-20)
```
zeoctl report tracks --period last:24h                       # Markdown to stdout
zeoctl report tracks --period 2026-10-19..2026-10-20 --json  # JSON to stdout
zeoctl report tracks --period last:24h --issue --store DIR   # also issues the snapshot (immutable)
zeoctl report tracks ... --register PATH                     # override the interim register path
```
Excerpt of real output at 05:43Z (shortened):
```
## Source freshness
| messenger                  | ok          | read 05:43:32Z | as of unknown        |
| commitments-register       | stale       | read 05:43:32Z | as of 2026-10-18     | hand-kept interim source; older than 24h
| github                     | ok          | …              | 05:43:32Z            |
| messenger-install-results  | ok          | …              | 04:34:41Z            |
| zeoconnect-deploy-receipts | ok          | …              | 04:58:45Z            |
| scheduler-records          | ok          | …              | 05:43:25Z            | dated Scheduler records, not a live capacity endpoint
| zeoarchitect-journal, merge-register, ready-board, commitment-store | unavailable | named gaps
## Messages: Delivered 12, acknowledged 6, answered 18. Acknowledged/answered never show a commitment as complete.
## Exceptions: no findings from the checks that could be evaluated
  NOT EVALUABLE [merged-not-deployed]: rodriveracom/zeoconnect: 144 PR(s) merged before the earliest receipt (2026-10-18T16:53:08Z) cannot be judged
  NOT EVALUABLE [new-dependency-moves-date]: needs the register in this snapshot and in an earlier issued snapshot
### C3 … Cost: unknown (Runtime cost tooling needs a session-costs.jsonl …; not zero)
```
JSON carries the same facts plus `snapshot_id`, `previous_snapshot_id`, `sources[]`, `coverage_gaps[]`, `messages{}`, `exceptions{findings[],not_evaluable[]}` and `tracks[].outcomes[]` (owner, original_commitment, forecast{current,baseline}, blocker, blocker_owner, next_action, cost{class,note}, evidence[]).

**Proposed, NOT installed:** `zeoctl report overview`, `zeoctl exceptions`, `zeoctl trace <report-item>`, `zeoctl diff <snapshot> <snapshot>`, `zeoctl cost …`, `zeoctl draft-update …`. None exists.

### 2.5 Tests, and what they establish
Run: `make verify` (gofmt check, `go vet`, `go test ./...`, build) at 3fcb9ab, exit 0; 38 passing test results across 9 of the 11 packages (the other two are the `main` stub and the `source` types) (about 1,500 lines of code, 700 of tests). Independent reproduction by zeoreviewer exists **only for e4d9569**.

| Test | Establishes | Does NOT establish |
|---|---|---|
| Same snapshot reproduces same facts | Report bytes depend only on the snapshot, also after store round trip | That sources are right |
| Acknowledgement is not completion | Ack/answer counts appear as mail states and never alter an outcome | That every outcome's real completion is detected |
| Merged PR is not a deployment | Deploy evidence appears only from receipts; a merge without one leaves "deployment unknown" | That receipts exist for every repo (only zeoconnect is mapped for the exception check) |
| Stale/unavailable stays visible | Listed in sources and gaps | Staleness thresholds are right (only the register has one: 24 h) |
| Runs without the seat session | The built binary produces and issues a report from an empty environment | A scheduler runs it (none installed) |
| Corrected source does not rewrite an issued report | New snapshot, new ID, old file byte-identical, tampering detected on load | Long-term storage guarantees |
Adapter tests use fixtures and, separately, I ran each adapter live once. No test runs against a recorded real-data corpus; that is a gap.

---

## 3. Boundaries with existing ZEO components

Rule everywhere: Controlling reads; a missing field is contributed to the owning component (requester-implements), not stored here. "Write back" is **none** for every component in v1. A future write-back must go through that owner's supported API and be authorized separately.

| Component | Authoritative owner of | Interface Controlling uses today | Reused / existing capability | Remaining gap |
|---|---|---|---|---|
| **Runtime** (zeo-rt, zeo-rt-ledger) | Identities, SOW work ledger, seat registry, commitments (store not merged), cost tooling, dependencies/scheduling intent | Nothing live. Interim: hand-kept `COMMITMENTS-REGISTER-rev6-input.md` | SOW front matter has `restaufwand` (remaining effort) and `zeo sow` authoring (works with `--root`); cost commands `--session-cost`, `--repo-cost`, `--kosten`, `--soll-ist`, `--restaufwand` (**NOT VERIFIED beyond help text**; `--session-cost` failed here for lack of a `session-costs.jsonl`) | `zeo commitment …` is absent in zeo 0.13.0. No stable seat ID, no assignment/claim/attempt records I can read. Stale `model_rates.toml` is Runtime's to fix |
| **Messenger** | Conversations, delivery, response state | `zmsg export` (spec export/v1, read-only). Reads as the `zeocontrolling` instance | Delivery states delivered/acknowledged/answered; `--since`; closed enum fails the whole export on an unknown state | `--since` misses later acks on old posts. Canonical `zeocontrolling-maintainer` + alias `zeocontrolling` onboarding is pending; an interim single instance is in use. Answers addressed to the longer name were reported lost |
| **Architect and council** | Priorities, decisions, rulings, approvals, acceptance | Mail and org records. No machine-readable decision/ruling index is read yet | Rulings exist as records (e.g. RULING-476) | No structured "approved, undelivered" feed; acceptance evidence is free text in the register |
| **GitHub / CI / deploy** | PRs and merges; deploy receipts of the seats' CD | `gh pr list`, `gh api compare` (read). Receipts: zeoconnect `state/receipts/<version>.json` (owner-named path), Messenger `install-results/*.json`, profrod `deployment-receipt-v1.json` | Receipt fields (commit, outcome, at, version) allow exact and ancestry matching | CI status not read. Only zeoconnect has a receipt-to-repo mapping. Messenger receipts carry a build id, not yet matched to merge commits. Profrod and Pomar receipts unmapped |
| **Pomar / Scheduler** (zeo-rt-sched) | Job execution, grants, capacity | Dated JSON records in the Scheduler's org-records checkout (owner-named path), read as evidence | Allocation/grant/expiry records | **Not a live health or capacity endpoint** (the owner says so). The Pomar track has no GitHub repo mapping |
| **zeoarchitect** | `board` command, READY page, journal, SOW-12/SOW-15 commitment work | None. Ruling 2026-10-20 05:42Z: the journal, the council's merge register (root-only) and the READY board are **named gaps for 16:00Z**; owners are named for read-only exports after 16:00Z | zeoarchitect reports `queue view --json` and `board --json` print to stdout without writing; use against the runtime journal is the Architect's call | The journal DB file was last written 2026-10-16 (observed). Zero overlap is intended: Controlling reads those outputs, does not rebuild them |
| **ZEO App / presentation** | Operator-facing surfaces | None | – | Out of scope for v1. The JSON is meant to feed a future surface |
| **Usage, billing, cost** | Runtime cost tooling; provider invoices; session transcripts (token metadata) | None wired | – | Section 7 |

### 3.1 Owned, derived, written back
- **Owned by Controlling:** metric definitions, report templates, the repo/seat classification (provisional), the issued snapshots (evidence copies with hashes), the exception findings.
- **Derived:** every number, date and status in a report.
- **Written back:** nothing. It may *ask* an owner by mail for a correction (it did so once: zeoconnect-ops explained four PRs and the check was fixed instead).

### 3.2 Duplication, present and likely
- **Present:** the hand-kept register and the Architect's own board/journal overlap in meaning; Controlling must not become a third copy. The register is read, labelled hand-kept, and flagged stale.
- **Likely:** a Controlling "commitment" model would duplicate Runtime's coming commitment store; a Controlling cost engine would duplicate Runtime's cost code (charter: call or import, do not fork); a Controlling READY page would duplicate zeoarchitect's (moves only on written agreement).
- **Counter-measure:** snapshots are evidence of what sources said at a time, never a place to correct them.

### 3.3 When offline or degraded
- **Maintainer session offline:** reports are produced by a plain binary with no seat session (tested from an empty environment). The scheduled job is the intended mechanism but is **not installed**; until it is, nothing runs without a session. Issued snapshots persist on disk after sessions end.
- **Upstream unavailable:** the source appears as `unavailable` with the error and its facts become "unknown" (never zero, never omitted). One failed repo in the GitHub source marks the whole source unavailable while still returning the PRs that were read.
- **Known weakness:** there is no retry or last-good fallback; a report generated during an outage shows gaps rather than yesterday's value.

---

## 4. Information model

### 4.1 What the code actually has (v1)
`Snapshot { Period{From,To}, GeneratedAt, Sources[Freshness], Mail{items[post_id, from, created_at, subject, conversation_id, in_reply_to, recipients[recipient, message_id, log_state]]}, Register{Rev, AsOf, Rows[C#, outcome, decision source, owner, acceptance evidence, dependency, dependency owner, due checkpoint, last progress, next action]}, PRs[repo, number, state, head, merged_at, merge_commit, url], Ancestry[repo, merge, deployed, contains], Evidence{source → docs[path, mod_time, sha256, json]} }`
`Freshness { Source, Status ok|stale|unavailable, ReadAt, AsOf, Note }`.
Identifiers come from the sources: commitment row `C#` (human-assigned, register-local), `post_id`/`message_id` (Messenger), `repo#number` and merge SHA (GitHub), receipt `commit`/`version` and file SHA-256 (deploy), snapshot ID = SHA-256 of canonical JSON.

### 4.2 Entities, source of identity and state of the model
| Entity | Identifier today | State |
|---|---|---|
| Product/project, service | Free-text in the register (e.g. "zeomessenger@production on Hetzner") | Not modeled; text only |
| Seat | Mailbox label / branch prefix (e.g. `zeoconnect`, `zeocontrolling`) | **Label only**; no stable ID |
| Role | Not present | Not modeled |
| Session | Not present (not read; transcripts are token metadata only by charter) | Not modeled |
| Outcome / commitment | Register row `C#` | Interim; Runtime store will replace |
| SOW | `<project>-SOW-<n>` strings appear in mail and PR bodies | Not parsed or joined to outcomes |
| Work item, execution attempt | Not present | Not modeled; needs Runtime |
| Dependency / blocker | Free text + free-text owner in the register | Not normalized; no graph |
| Decision / approval | Mentioned in the register's "decision source" text | Not modeled |
| Artifact / release / deployment | PR (merge SHA), receipt (commit, outcome, at) | Modeled for GitHub + receipts |
| Acceptance | Register "acceptance evidence" text | Not modeled; never inferred |
| Cost event / centre / object | Not present | Section 7 (proposal) |

### 4.3 The concrete questions
1. **A seat blocked on one task while executing another?** Not representable. The register is per outcome, not per seat or work item. Needs Runtime assignment/claim records (seat ID, work item ID, state, blocker ref) per item. Contribution to propose: a per-work-item state with a `blocked_by` reference.
2. **An approved, unfinished obligation visible after a session ends or a SOW changes?** Partly: register rows persist until someone edits them, and issued snapshots keep what was shown. Not guaranteed: if the register row is dropped, the next snapshot silently lacks it. A planned cheap check (not built): a row present in the previous issued snapshot and absent now is an exception ("disappeared without closure").
3. **Ack vs started vs completion claimed vs accepted?** Today only the Messenger layer is distinguished (delivered / acknowledged / answered), and the report never maps these to progress. "Started", "completion claimed" and "accepted" are NOT separate observed states; they need Runtime events. Merge and deploy are separate facts (PR vs receipt). The register's acceptance column is free text.
4. **Unavailable execution capacity vs unavailable maintainer?** Not distinguishable. Scheduler records are dated allocations, not liveness (the owner says so). A maintainer's offline state is not observed. Needs a Runtime/Scheduler liveness record per seat and per host.
5. **Unknown vs inactivity?** Inactivity requires a source that *was read successfully* and showed no event in a window; unknown is any source that was unavailable or stale. The report does the second (listing sources and gaps) but does **not yet** compute a per-outcome "no evidence in N days" because the register's last-progress field is free text. Missing piece: a timestamped progress event.
6. **Conflicting reports, stale evidence, ownership changes?** Stale: flagged per source. Conflicts: shown only side by side (e.g. register text vs PR facts); there is no conflict detector. Ownership changes: visible only by comparing two issued snapshots; the diff is not built.
7. **Renamed seat retains history without a terminal label?** No. History is keyed by label. The `zeocontrolling` / `zeocontrolling-maintainer` mailbox episode already showed the failure. A stable seat ID with aliases belongs to the seat registry (zeo-rt-seats); Controlling should join on that ID once it is readable.

**Missing contract to ask Runtime for (no second ledger here):** work item {id, outcome/commitment ref, seat ID, state ∈ proposed/approved/started/completion-claimed/accepted/blocked/abandoned, `blocked_by`, timestamps per transition, evidence links}, commitment {id, owner seat ID, baseline due, current due, approvals}, seat {stable ID, aliases}. Controlling would read it via `--json`; it would store nothing but snapshots.

---

## 5. How information becomes trustworthy

Type: **O** observed by a machine read; **R** reported by a seat/human in a file; **D** derived deterministically by Controlling; **U** unknown.

| Field / metric | Source and mechanism | Type | Time stamps | Evidence a reader can open | Failure / correction handling |
|---|---|---|---|---|---|
| Source freshness | Each adapter stamps ReadAt and the source's own AsOf | O | read time, as-of | the `sources` table | Unavailable shown with error text |
| PR state, merge commit | `gh pr list` | O | `updated_at`, `merged_at` | PR URL | Unknown state fails the read |
| Deployed? | Receipt with outcome `deployed` whose commit equals the merge commit, or contains it per GitHub compare | O + D | receipt `at` | receipt path + SHA-256 | No receipt → "unknown", never "not deployed"; PRs older than the first receipt are "not judgeable" |
| Mail delivery state | `zmsg export` | O | per-state times in source | post/message ID | Unknown enum value fails the whole export |
| Owner, original commitment, due, blocker, next action | Register row | R (hand-kept, 2026-10-18) | register date only | register path (rev 6) | Flagged stale after 24 h; shown as read; wrong rows are corrected by their owner, not here |
| Forecast baseline | Not in the register | U | – | – | Shown "unknown". Proposal D3: baseline = value in the earliest issued snapshot (derived, not authoritative) |
| Cost | No source covers these tracks | U | – | – | Shown "unknown (not zero)" |
| Exception findings | Deterministic rules over snapshot(s) | D | snapshot times | the PR/row cited | Rules that lack inputs print NOT EVALUABLE |
| Classification (infra repo / product seat) | My configured lists | proposal | – | `internal/exceptions` | Architect-provisional |

**Manual today:** the register (by the Architect/ledger), the classification lists (by me), the track-to-source mapping (by me, in code). **LLM today:** none. The charter allows an LLM only to summarize a finished snapshot, and none is wired. **Deterministic today:** all derived values and exception rules.

**Preserving as-of vs current:** each issued snapshot is immutable and addressed by hash; the report prints its snapshot ID and generation time; a corrected source yields a new snapshot and leaves the old one byte-identical (tested). Missing cost or progress is shown as unknown (tested for cost and baseline).

**Known trust defects found during this work (disclosed, not hidden):** (a) the early report attached the profrod deployment receipt to the Pomar track by my mapping error; fixed in 3fcb9ab, but the already-issued early report (snapshot 91e090d23c7a) contains it and cannot be rewritten. (b) My first merged-not-deployed rule produced four false findings (exact commit match only); zeoconnect-ops explained later releases carried them and I added ancestry. (c) Messenger's `as_of` is unknown in the report because the full `export/v1` carries no generation time (only the `--since` form does).

---

## 6. The ten operational questions

Cases below use records available on 2026-10-20. Anything dated before is HISTORICAL; I have not verified its current state.

| # | Question | Can it answer today? | What it shows now | Smallest missing piece |
|---|---|---|---|---|
| 1 | Authorized outcomes still undelivered | **Partly.** Lists register rows C1 to C13 (three tracks in detail) with the register's own acceptance text | Rows are as of 2026-10-18 (HISTORICAL, hand-kept) | Runtime commitment store, or a dated register refresh |
| 2 | Projects with no recent progress, and why | **No.** Register last-progress is free text; PR `updated_at` exists per repo | Evidence list per track bounded to the period | A timestamped progress event per outcome; mapping of outcomes to repos for all rows |
| 3 | Seats with executable approved work waiting | **No** | – | Runtime assignment/claim records |
| 4 | Dependencies blocking several outcomes | **No (deterministically).** The register has blocker and owner as text; I could group by owner text but have not | – | Normalized dependency IDs with owner seat IDs |
| 5 | Merged but not installed/deployed/accepted | **Partly.** Deploy: zeoconnect only (exact + ancestry). Installed/accepted: no. At 05:43Z the check found none among judgeable zeoconnect PRs; 144 older ones are not judgeable | See section 2.4 | Receipt-to-repo mapping for Messenger, Runtime, newsletter; an acceptance record |
| 6 | Commitments/approvals awaiting action, for how long | **Partly.** Message counts by state are shown. Per-item age is not computed | Delivered 12 / acknowledged 6 / answered 18 | Per-message age report; join to commitment IDs |
| 7 | Enabling infrastructure displacing outcomes | **Partly.** Rule exists and is tested. It needs a previous issued snapshot and depends on provisional classification; it had no comparison until now | NOT EVALUABLE on the first run | Two or more issued snapshots; Architect's confirmation of the classification |
| 8 | Recurring operator interventions | **No** | – | A record type for operator interventions (see D5); possibly mining operator-authored mail |
| 9 | Host with usable capacity; operational execution route | **No.** Scheduler records are dated allocations, not live | Listed as dated records | A live capacity/health read from the Scheduler |
| 10 | What changed since the previous report that needs a decision | **Partly.** Two checks compare with the previous issued snapshot. No general diff | `previous_snapshot_id` is recorded | `zeoctl diff` (proposed, not built) |

### Recognizable cases (HISTORICAL unless stated)
- **Hetzner (C1/C2).** Register (2026-10-18 23:00Z) says: Stage 2 BUILD0 failed safe twice; v0.9 delta awaiting council; Runtime deploys after the C1 cutover. Messenger's install-result file (read OK at 04:34Z today) records an installed build with 13 s downtime but the owner states there is **no -02 (Hetzner) Messenger deploy yet**. So today's receipt does not show the Hetzner outcome delivered. Current state of Hetzner stages: not verified.
- **Newsletter (C6).** Register blockers (zeofetch admission, dt-library receipt, live page) are HISTORICAL (2026-10-18). Current PRs in dt-newsroom, dt-library and zeofetch are listed by the report. Whether the blockers cleared is not verified.
- **Pomar (C3).** The register's forecast and milestone dates (19 Oct) are past and baseline is unknown; the report cannot say whether they were met. The Scheduler records give dated allocation and expiry facts only. No Pomar repo is mapped.
- **ProfRod release.** A deployment receipt exists (read OK). It belongs to no operator track, so it is read but not shown under any. DuckTyper tracks are not in the report.

---

## 7. Economic steering model

**Status: PROPOSED, mostly unbuilt.** No cost value is shown in any report. This section translates the German terms into what a report should distinguish; elaborate allocation machinery is deferred (charter: cost allocation rules are the increment after org-wide coverage).

| Dimension | Required distinction | Minimal first implementation |
|---|---|---|
| **Kostenarten** (cost type) | Inference tokens; hosting (e.g. Hetzner server); subscriptions; human/operator time; review and coordination | Record the type on every cost event; only types with a real source are filled |
| **Kostenstellen** (responsibility area) | The seat or team that incurred it | Seat ID (needs stable seat IDs, §4) |
| **Kostenträger** (the deliverable it was for) | Outcome / commitment | Join cost to the commitment ID when a record carries a SOW or outcome reference; otherwise "unallocated" |
| **Plan / actual / forecast** | Expected, happened, now expected | Plan baseline = first-seen value in the earliest issued snapshot (proposal D3); actual only from measured or billed records; forecast = the owner's current value. Baselines are never overwritten |
| **Variance** | Why cost/time/scope/quality differed and what follows | Report the difference and the owner's stated reason; "action follows" is a recommendation, never an executed change |

**Cost classes** (each cost carries exactly one): measured (transcript/token record), billed (provider invoice or statement), allocated (a share of a shared cost by a stated rule), estimated (model or API-equivalent valuation). Unknown has no number.

**Available sources, honestly:**
- *Inference.* Runtime's `--session-cost` reads a `session-costs.jsonl` under an org root. The only such file I found is under another organization's tree (`…/profrodai/org/tools/stream-instruments/`), not ZEO's. Whether ZEO's transcripts produce an equivalent file is **NOT VERIFIED**; the rates file is known stale (2026-08-17). Transcript access is token-usage metadata only, never content.
- *Hosting.* A Hetzner server exists (register: CAX11, hel1); no invoice or price is read anywhere. NOT VERIFIED.
- *Subscriptions.* No source identified. *Execution/Pomar capacity.* Scheduler grants record time allocations, not money.
- *Operator time.* No record exists.

**Attribution, retries, double counting (proposal).** Attach a cost event to a work attempt ID when Runtime provides one; attempts that are rejected, abandoned or retried keep their cost under the same outcome with an `attempt_outcome` tag, so rework is visible rather than averaged away. Review and coordination cost is a separate type so it can be compared to build cost. Every event has a unique source ID; an event counted under one cost object cannot be counted again (a dedupe key is stored with the issued snapshot). Direct costs go to a cost object; shared costs are listed as "shared, unallocated" until an allocation rule is approved. Unallocated and uncovered portions are reported as their own line so totals never imply full coverage.

**Operator intervention time.** Proposal D5: derive from operator-authored message timestamps plus an explicit marker, not a time sheet. NOT BUILT; manual time recording is rejected as bureaucracy.

**Measures that would help, and measures to avoid.** Tokens, commits, messages and seat utilization are *not* value and are never presented as such. Useful: cost and elapsed time **per accepted outcome**; rework ratio (rejected or reopened attempts per accepted outcome); first-time acceptance rate; blocked-time share; cost of enabling work versus outcome work; forecast drift against the original baseline. All require an acceptance event (§4) that does not exist yet.

---

## 8. Agent and stakeholder experience

Only the first command exists. Others are PROPOSED and not installed.

| Workflow | Interaction | Output |
|---|---|---|
| Operator: overview and exceptions | **Today:** `zeoctl report tracks --period last:24h` · **Proposed:** `zeoctl exceptions --since last` | Sources and freshness first, gaps, exceptions, then tracks. Markdown for reading, JSON for agents |
| Architect: stalled outcome | **Proposed:** `zeoctl outcome C3 --json`, `zeoctl diff <old> <new>` | Evidence timeline, blocker and owner, what changed between snapshots |
| Seat: approved work or upstream contribution | **Proposed (needs Runtime data):** `zeoctl work --seat <id>` | Approved items it can start; dependencies where it can contribute |
| Maintainer: trace an item to its source | **Partly today:** each evidence item carries a link or path and SHA-256; the snapshot holds the raw documents. **Proposed:** `zeoctl trace <snapshot> <item>` | Source, read time, hash, raw record |
| External stakeholder update | **Proposed:** `zeoctl draft-update --audience <name>` | A DRAFT for the owning seat; never sent by Controlling |

**Design rules (already in code unless noted):**
- JSON and Markdown render from the same report object. Bounded queries: `--period`, evidence capped per track (8 PRs). Incremental update: `--issue` stores a snapshot and the next run compares to it (two checks today). Drill-down by `trace` and `diff` is proposed.
- Reporting, recommending and executing stay separate. Controlling reports and may recommend; execution of any change belongs to the owning seat through its API; sending anything outward is never implied by generating a report.
- Audience filtering and sensitive data: today only structural. Message bodies are dropped by the mail adapter; transcript content is never read; receipts are checked in as-is but their contents are not interpreted. No audience filter exists yet. External drafts would be built only from a finished snapshot and must be reviewed by the owning seat.
- The JSON object is the single capability; a future UI renders it and an agent never needs to operate that UI.

---

## 9. Delivery plan and trade-offs

**Next usable increment: the 16:00Z (2026-10-20) first report.** Confirmed with the Architect in writing for the reduced scope: a report from mail, the register, GitHub and records, with scheduler and deploy sources shown as gaps where unavailable, and the six tests passing. Acceptance evidence: a fresh issued snapshot and report on real data; `make verify` exit 0 at the issued commit; the Architect's receipt recorded **separately** from issuance. Not promised for 16:00Z: scheduled job installed, PR review or merge.

| Item | Implementer | Receiving owner | Depends on |
|---|---|---|---|
| 16:00Z report | zeocontrolling-maintainer | Architect | Sources readable; nothing else (works from the fork branch) |
| PR #2 then PR for items 2 to 6 | maintainer | zeoreviewer reviews, Architect signs | Council repo-list install (Architect chasing) |
| Scheduled job installation | operator/owner path | Council-reviewed path | Merge and a path owner |
| Read-only exports (journal, merge register, READY board) | zeoarchitect / zeocouncil | Architect names owners after 16:00Z | Architect ruling |
| Commitment store | zeo-rt / zeo-rt-ledger | Runtime | Not scheduled by me |

**Commitments vs proposals.** Confirmed: 16:00Z scope above. Everything else is proposed or dependent on others; I have no dates for it.

**Independent now:** report content, additional exception rules over existing data, snapshot diff, receipt mappings for other repos once owners confirm paths, the hand-checks of register accuracy.

**If the current item blocks, I pull from the approved backlog (charter §6):** item 6 hardening (run script, plist review), item 5 additional tests against a recorded real-data corpus, item 7 re-issue.

**Contributions I may need in other components:** Runtime (commitment/work-item/seat-ID contract, baseline field, a ZEO `session-costs.jsonl` or equivalent); Messenger (a complete change feed, generation time in the full export, onboarding of the canonical seat name); Scheduler (a live capacity read); zeocouncil and zeoarchitect (the three exports above).

**Deferred because it does not advance the first useful outcome:** organization-wide coverage, allocation rules, stakeholder reports (charter order), SDK/HTTP API, UI, signing of issued reports, retention policy, a conflict detector, an LLM summarizer.

---

## 10. Decisions, uncertainties

### 10.1 Decisions I genuinely need
| # | Question | Recommendation | Alternatives and consequences | Blocks | Already answered? | Authority |
|---|---|---|---|---|---|---|
| D1 | Which source is authoritative for commitments until Runtime's store exists? | Keep the hand-kept register as the labelled interim source, require a refresh cadence from its keeper, and ask Runtime for the minimal contract in §4 | (a) Wait for Runtime: report stays stale; (b) Controlling keeps its own commitments: forbidden, would be a second ledger | Anything trustworthy about owners, due dates, blockers | Charter §2 permits the interim register; cadence is not decided | Architect (with zeo-rt) |
| D2 | Confirm or correct the infra-repo list and product-seat prefixes | Provisional, as coded | Wrong lists cause false or missed "product seat building infrastructure" and "enabling growth" findings | Credibility of two checks | Architect said: provisional, confirm at 16:00Z | Architect |
| D3 | Baseline for forecasts, since the register has none | Use first-seen value in the earliest issued snapshot as a *derived* baseline, labelled so; ask Runtime to add an authoritative baseline later | (a) Add a register column: needs the keeper's work; (b) no baseline: variance impossible | Variance and forecast-drift reporting | No | Architect |
| D4 | Which cost sources count for v1? | Only measured (Runtime transcript records) and billed (provider statements) where a readable record exists; everything else unknown | (a) Operator types costs in: manual bureaucracy, rejected; (b) estimates first: risks false precision | Section 7 entirely | Charter: missing cost does not block the first report | Operator (money), Architect (scope) |
| D5 | How is operator intervention time recorded? | Derive from operator-authored mail timestamps with an optional marker; no time sheets | Manual logging, or skip it (loses question 8 and a cost driver) | Question 8; part of cost | No | Operator |
| D6 | Who may send an external stakeholder update, and from what? | Controlling prepares drafts only; the owning seat sends | Letting Controlling send: breaks "reporting is not permission to send" | Stakeholder reports (a later increment) | Charter excludes sending rights | Operator / Architect |
| D7 | SDK: public Go package, or JSON schema first? | Publish and version the JSON schema first; promote internal packages to a public module only when a second consumer exists | Public package now: freezes the model before Runtime's contract is known | A "CLI/SDK" claim | No | Architect |

### 10.2 Three largest uncertainties and the cheapest resolution
1. **Will Runtime's commitment/work-item contract exist soon, and in what shape?** Everything in §4 depends on it. *Cheapest:* one mail to zeo-rt asking for the schema and a date, answered by reading, not building.
2. **Is the hand-kept register accurate enough to steer by?** It is two days old and I have not compared it to evidence. *Cheapest:* a one-off comparison of rows C1 to C13 against PR, receipt and mail facts for the last 48 hours, reporting disagreements to the keeper; about an hour of work.
3. **Does any ZEO cost record exist for these tracks?** *Cheapest:* ask zeo-rt where ZEO's `session-costs.jsonl` equivalent lives (or whether none does), then run `zeo --session-cost` once against it.

---

## Appendix: where to look
- Charter: `/Volumes/ZeoWork/zeo-evidence/architect/threads/CHARTER-zeocontrolling-v1-2026-10-19.md`
- SOW-01 rev 2: org records `projects/zeocontrolling/sow/zeocontrolling/zeocontrolling-SOW-01-authoring-root-status-correction-20261020.md`
- Code: fork branch `zeocontrolling/items-2-5` @ 3fcb9ab; boundaries in `CONTRIBUTING.md`
- Early issued report: `/Volumes/ZeoWork/zeo-evidence/zeocontrolling/zeoctl/reports/tracks-20261020T053408Z.md`
- Live status file: `/Volumes/ZeoWork/zeo-evidence/zeocontrolling/status-latest.md`
- PR #2 review record: `/Volumes/ZeoWork/zeo-evidence/zeoreviewer/reviews/2026-10-20-zeocontrolling1-e4d9569d-SOURCE-REVIEW.json`

---

## Addendum, 2026-10-20 06:2xZ: operator steering after the advisor review (code at 07bc4be)

This addendum overrides the earlier text where they differ.

- **Register source corrected.** The report had read an older input copy (rev 6). It now reads the keeper's (Architect's) current register, rev 8 (header cutoff 2026-10-19T01:09Z; file written 17:01Z). Section 2 and 5 statements about "rev 6" are historical. Rows C25 to C29 have only 4 of 10 cells and are shown with unknown fields.
- **Baselines (replaces proposal D3).** The register has no original plan. Reports say "original baseline unknown". The first value this tool observed is shown separately and supports drift *since observation* only, never variance against the original commitment. Runtime's commitment model keeps the original add due in `show --json` events (source branch `zero-employee/zeo-rt-ledger-commitments-c1-20261019` @ 951ec9e3; no installed binary, no owner migration, C1 to C13 not loaded, per zeo-rt-ledger).
- **Freshness.** Collection success, evidence time and coverage are three separate columns. An event log (receipts, merges, mail) read today still describes past events. Blockers are labelled UNVERIFIED historical by the row's own checked-time (12 h limit).
- **Deployment.** A receipt is a deploy event. "Currently running", later rollback or replacement, and "the requested behaviour is present or accepted" are NOT verified by it or by ancestry. The check name is now `merged-without-deploy-receipt`.
- **Infrastructure contribution.** A product seat contributing infrastructure is permitted under the contribution rule. The check now raises a *scope question* (authorized outcome? necessary? existing capability? bounded deliverable and receiving owner? displaced the product result?), never a violation. Classification gives context only.
- **New check.** A register row visible in the previous issued snapshot and absent now is an exception (open-commitment-disappeared).
- **Coverage.** Per-repository GitHub coverage and truncation are reported; a failing repository does not discard the others. Mail coverage is stated as the reading seat's own mailbox only. Open PRs older than the period stay visible; display caps (8 per track) do not narrow what the checks examine (650 PRs in the last run).
- **Empty findings** read "No findings within the evaluated coverage", with the evaluated and not-evaluable checks listed.
- **Economic model.** Replaced by `docs/economic-model.md` in the code branch: resource usage, valuation basis, attribution and activity are independent dimensions; cost centres are durable responsibility areas; operator intervention is counted and reasoned, never converted into minutes from message gaps (this reverses the earlier D5 proposal).
- **Decisions.** D1 interim register continues while the three tracks are corrected; D2 classification provisional with scope-question semantics; D3 as above; D4 evidenced usage only, unknown otherwise; D5 counts and reasons; D6 settled (draft-only); D7 JSON contract first (`zeoctl.tracks-report/v1`).
- **Review.** Draft PR #3 (https://github.com/rodriveracom/zeocontrolling/pull/3), reviewable range e4d9569..07bc4be, make verify exit 0. PR #2 still waits on the council install.
- **Corrections issued.** Early report 91e090d23c7a (wrong profrod receipt on Pomar) superseded by 04fd481fe3c5, which read the wrong register copy, superseded by 61a39cf49587. All three files are preserved.
- **Next acceptance milestone.** Repeatable operation with the maintainer session stopped, through the supported scheduling and installation route (route and installer to be named by the Architect). Not installed today.
