**Created:** 2026-10-23 · **Last-updated:** 2026-10-23 · **Status:** ACTIVE (plan; only the items marked DONE have happened) · **Supersedes:** ORG-CONSOLIDATION-PLAN-v1-2026-10-23.md (same folder) · **Owner:** the Architect · **Answers:** the operator's directive (about 12:15Z) and his addition after reading v1

# Organization consolidation, v2: product ownership, integrity first, workflows in the software

## What changed from v1

- **Operational integrity now comes first** (§1). The two `zbs` writers and the ZeoWork folders were investigated before any renaming. The v1 recommendation on which `zbs` copy to stop is **reversed**.
- **A product-boundary assessment** (§3) covers zeofetch, zeocreator and every other product. It keeps four layers apart: product name; repo, package and CLI; seat display name; stable seat identity.
- **Organizational authority is kept separate from product maintenance** (council versus zeocouncil, org-ledger versus zeomerger), with a no-self-review rule (§4).
- **The registry holds desired configuration; Runtime holds observed state** (§5). The registry is also the base for the Runtime-managed, isolated seat environments in Pomar.
- **The exact steps that need Messenger are named** (§6). Everything else proceeds now.
- **The implementation order is revised** (§7).
- **Each workflow is marked** as covered by standing authority or needing a new decision (§8).

**Evidence**, all read-only and in the same folder:
- `session-inventory-2026-10-23.md`;
- `integrity-zbs-and-zeowork-2026-10-23.md`;
- `product-boundary-zeofetch-zeocreator-2026-10-23.md`;
- `product-boundary-sweep-2026-10-23.md`;
- `intervention-census-replies-2026-10-23.txt`.

## 1. Operational integrity (first)

### 1a. The two `zbs` writers

**Verified:**
- Both processes resume conversation d7fc6540 and append to one file: `~/.claude/projects/-Volumes-AIPEMedia1-code-zeroemployeeorg-zeobroacastingstudio-zbs/d7fc6540-….jsonl`, 907 MB and 111,564 lines.
- **No line fails to parse.**
- The conversation **forked** at entry `829b2208` on 10-20 at 03:58Z. Since then the two branches interleave in the file and never see each other.

| Copy | Process | What its branch holds | Notes |
|---|---|---|---|
| default socket `zbs` | pid 48341, Claude 2.1.304, `ZMAIL_INSTANCE=zbs` | 404 Bash, 4 Write and 3 Edit calls; about 790k tokens of context | last entry at 23:38:53Z on 10-22 |
| zeo2 `zbs` | pid 71702, Claude 2.1.302, no `ZMAIL_INSTANCE` | 161 Bash calls, no edits; mail on zbs-SOW-141, ZBS-SOW-136 rev3 and zeo-rt-SOW-735 | wrote the newest entry; its "forks" are frozen with no process; two stale shells from 10-19; runs its own extra wake loop; **signed in under a different organization** |

**Risk:** a later resume would probably continue from the newest entry, which is the zeo2 branch, and silently drop the default branch's work from 10-20 to 10-22.

**Recommendation (D3, reversed from v1):**
1. Keep the **default** copy, 48341, which holds the edits.
2. Before stopping anything, give 48341 a summary of the zeo2 branch's SOW-141 and SOW-136 mail and its approvals, so nothing is lost.
3. Then stop **zeo2/zbs**, 71702, while it is idle. This removes the second wake loop and the two stale shells.
4. The file and both branches stay on disk.
5. Record the fork point in the seat's handover.

The zbs work stays PARKED. The worktree is at `e05c64b` with only 13 untracked backup folders.

### 1b. Seats whose start folder is on ZeoWork

**Verified:**
- For all 16 Codex seats, the working directory the process started in no longer exists, because ZeoWork remounted after the outage of about 06:20Z to 11:20Z. The processes see "No such file or directory".
- **All 16 conversation files are intact** (on the boot disk, 0 parse failures).
- The seats address files by absolute path, and those paths work on the new mount. Seven seats ran turns after the remount with no failures, and zeoreviewer committed twice.

**The other nine have not run a turn since,** so "they will work" is inferred, not observed. They are dt-animated-comics, dt-comic-slides, dt-hud, dt-library, dt-proofreader, pomar-guest, zeo-rt-pr, zeoconnect-integrations and zeoconnect-ui. Each is checked by its first real turn, a command that touches its working tree, and not by `whoami`.

**No restarts are needed.** No background jobs are alive in these seats. If a restart is ever needed, the seat resumes the same session id in the same folder, at a committed pause.

**Uncommitted work, for its owners to commit or stash:**
- profrod-site-designer: 14 staged files;
- dt-animated-comics sibling worktrees: 112 and 6 changed files;
- dt-hud: 1 file;
- zeoagenda-maintainer: 1 untracked SOW draft.

The three dt-animationstudio start folders show 4,090 "deleted" files only because they are bare clones with no checkout; the seats work in sibling folders.

**Broken:** the zbs-recwatch log, which gives an Input/output error since 05:59Z, and the zbs-studio log. The fix is a restart by the zbs owner, which is parked, so it waits.

### 1c. The lesson for the architecture

A ZeoWork outage took down the mail store, five hours of mail, the council's records and my own session, whose temporary folder lives there. This is the strongest argument for §5's isolated, Runtime-placed environments, and for the mail store leaving the Mac mini's external drive (the Hetzner work).

## 2. Inventory and mapping

The v1 table stands (`ORG-CONSOLIDATION-PLAN-v1`, §1), with these changes:
- `zbs`: keep the default copy and stop the zeo2 copy, per §1a.
- `zeofetch` and `zeocreator`: their display names become `dt-fetch-maintainer` and `dt-creator-maintainer`, per §3.
- `zeoreviewer`: a seat with no repo, an org role named `org-reviewer`.

## 3. Product boundaries

**Rule applied:**
- ZEO covers organization-wide execution, identity, credentials, messaging, scheduling, governance and accounting.
- DuckTyper (`dt-`) covers content discovery and acquisition, authoring, media production, editorial review and publishing workflows.
- Shared libraries hold reusable clients, parsers, conversion primitives and connectors, in an existing product.
- Use by several brands does not make something infrastructure.

### 3a. zeofetch → **dt-fetch** (recommend; needs your word, since it reverses your 10-17 "zeo layer" approval)

- **What it does:** it collects editorial sources:
  - a newsletter-scoped Gmail caller through the Broker;
  - a fixed arXiv collector;
  - the X List and Reddit adapters, which are off.
- **Editorial policy in the code:**
  - the arXiv categories (`arxiv_atom.py:15`, `arxiv_scan.py:16`);
  - the subreddit allowlist (`social_offline.py:19`);
  - your curated X Lists;
  - the newsletter label scope (`gmail.py:645`);
  - "for Rasa newsletter issue 2" (README).
- **Consumers:** only dt-library, and dt-library's feedback sets its priorities.
- **General parts:** the RAW store, pacing, the attempt journal and the transport have no unrelated consumer. Their named future home is zeocore, but they move only when a second, non-editorial consumer appears. It uses zeocore's existing ZEOconnect pairing client instead of its own copy. Provider access stays in ZEOconnect.
- **Migration, layer by layer:**
  - product name: dt-fetch;
  - repo: rename to `rodriveracom/dt-fetch` (private; GitHub redirects);
  - module and CLI: rename, with the old module kept as an alias for one release;
  - **kept as is:**
    - the saved-data format names (`zeofetch-raw-store/v1` and the others), because existing stores refuse unknown names;
    - the arXiv pacing folder, because a second folder would mean two independent arXiv downloaders;
    - the ZEOconnect device name `zeofetch`, so the grant needs no new pairing;
  - seat display name: `dt-fetch-maintainer`;
  - stable seat id and mailbox: stays `zeofetch` until Messenger aliases land (§6).

### 3b. zeocreator → **dt-creator** (already decided on 10-17, never carried out)

- **What it is:** a public library of editorial contracts and capabilities: stories, agendas, briefs, newsletters, commentary, corrections. House policy lives in dt-newsroom.
- **Consumers:**
  - dt-newsroom pins `zeocreator==0.5.4`;
  - dt-animationstudio has an adapter;
  - dt-broadcastingstudio has a Node port;
  - zeoconnect uses its canonical-JSON test vectors.
- **Splits:**
  - `packages/publication-core` (TypeScript website publishing) goes to **dt-publication-platform**, which settles your 10-16 rule and conflict C15;
  - the canonical-JSON vectors go to **zeocore**, which already has that capability.
- **Migration, layer by layer:**
  - repo: rename `zeroemployeeorg/zeocreator` to `dt-creator`. It's public, so PyPI publishing must be re-bound before the next release, about 26 internal references change, and the docs site URL may not redirect (to be checked);
  - **kept as is:** the PyPI name `zeocreator`, the import `zeo_creator`, the CLI `zeo-creator` and the frozen schema names, so nobody's install breaks;
  - seat display name: `dt-creator-maintainer`;
  - mailbox: stays `zeocreator` until aliases land;
  - moving it to the `ducktyper-ai` org instead of renaming in place is D8.

### 3c. Every other product

**Correctly placed:**
- **ZEO:** zeoconnect, zeoapp, zeomessenger, zeoruntime, zeocouncil, zeomerger, zeoarchitect, zeoagenda, zeocontrolling, pomar, zeorecorder.
- **Shared libraries:** zeocore, zeointegrations.
- **DuckTyper:** dt-library, dt-proofreader, dt-newsroom, dt-animationstudio, dt-broadcastingstudio, dt-video, dt-publication-platform.
- **Brand applications** (consumers, not infrastructure): profrod-site, rasa-community, rasa-community-benchmarks, zeo-site.

**Names that misstate their domain or lag behind a rename** (repo, package and README fixes, owned by each maintainer):
1. **dt-ffmpeg** is a shared conversion library (its PyPI name is still `ffmpeg-zeo`). Recommend folding it into **zeointegrations**.
2. dt-newsroom still uses `zeo-newsroom` for its package, module, CLI, image and README title.
3. dt-broadcastingstudio's README says "ZEO Broadcasting Studio" and gives the clone URL `zeobroadcastingstudio`.
4. zeoruntime's Go module is still `github.com/zeroemployeeorg/zero-employee`.
5. zeo-site's description says "sovereign agents website".
6. dt-publication-platform uses the npm scope `@zeroemployeeorg/*`.
7. dt-animationstudio `packages/llm` claims to be org-wide shared code.

**Overlaps that need one owner** (recommendation; existing products only):

| Overlap | Recommended owner | The other side |
|---|---|---|
| Merging: zeomerger (Go) and `zeo_core.merger` | zeomerger | remove the merger from zeocore |
| Provider connectors: zeocore integrations, zeointegrations (empty), zeoconnect `app/connectors` | zeointegrations holds the connector code | ZEOconnect keeps credential custody and approvals, and runs the packages |
| Durable commitments: zeoruntime `zeo commitment` and zeoagenda | zeoruntime (commitments) | zeoagenda reminds about them only; settle now, while zeoagenda's main branch is empty |
| Accounting: zeocontrolling and zeoruntime `money` / `accountprep` | zeocontrolling (budgets, accounting) | Runtime reports usage events |
| Seat registry: two registries | zeoruntime-seats (§5) | the other becomes a generated view |
| Release signing: zeocore `release` and zeoruntime `releasesupport` | zeoruntime (the signing release job) | zeocore keeps only the client library |
| Native app tree: zeoruntime `app/` and the zeoapp repo | zeoapp | delete it from zeoruntime once it is confirmed unbuilt |
| Editorial contracts: `library-item`, `selection`, `proof-report` recorded as zeocore's | DuckTyper: dt-library and dt-proofreader | `raw-ref` and the converters stay in zeocore |
| MIME parsing in both dt-library and dt-newsroom | one parser in zeocore | both consume it |
| Site discovery and scheduled publishing in profrod-site and rasa-community | dt-publication-platform | both sites adopt it |
| Recurrence and scheduling | Runtime scheduler | zeoarchitect and zeocontrolling stop installing their own launchd jobs |

## 4. Vocabulary, roles, and authority versus maintenance

The v1 table stands: product, instance (`<product>@<environment>`), seat, agent session, execution environment, operator interface, utility (`util-<purpose>`). **"Operator" means only you.**

**Role suffixes:** `-maintainer`, `-ops`, `-editor`, `-designer`, `-reviewer` and `-contributor`, as in v1.

**Authority roles are separate seats, even when one agent covers both temporarily:**
- `council` is the independent review authority. `zeocouncil-maintainer` maintains the zeocouncil software.
- `org-ledger` files records. `zeomerger-maintainer` maintains the merger.
- **No self-review:** a change to zeocouncil can't be approved by the council lane of the agent that wrote it. The Architect is the second voice there, as it is today, and the registry records which seat authored and which approved. The same applies to the merger and the records lane.
- A seat's name never grants permissions. Permissions attach to the stable seat id, in the registry and the issuing configs. Renaming a seat changes neither its identity nor its permissions.

## 5. Desired configuration versus observed state, and the path to Pomar

**Desired configuration** is the seat registry, owned by **zeoruntime-seats**: one versioned file in the zeoruntime repo, changed by reviewed PR. Per seat it holds:
- stable seat id and aliases;
- mandate (a link to the charter);
- product and role;
- mailbox id;
- the authority roles held;
- desired execution host and environment class;
- launch spec: the agent kind (Claude or Codex), the working folder, environment variables including `ZMAIL_INSTANCE`, the tmux socket and session name, and the resume policy;
- the access path for the operator: local, or a portal for remote seats.

**Observed state** is owned by the **Runtime observer**, never written into the registry:
- the current session id;
- process alive;
- agent responsive (whoami plus a ping);
- assignment acknowledged;
- the last completed record;
- the actual host and folder;
- health, such as a frozen dialog or an unread backlog.

These are distinct states. One owner writes each, and the operator view joins them.

**Generated from the registry:** the waker map (Messenger), tmux names and status lines, the `zeo seats` view, and the merger and council seat lists. Nothing else is hand-maintained.

**Path to Pomar:**
1. **Today:** "launch" means a tmux session on the Mac mini or ENG-UK.
2. **Next:** the same launch spec, with the environment class `pomar:<profile>`. Runtime asks Pomar for an isolated environment, through the existing placement and admission by capacity, and the agent runs inside it.
3. **What changes, and what doesn't:** the operator still reaches the seat through the generated portal in `zeo2`, and the seat's id, mailbox and permissions don't change. Moving a seat into Pomar is a reseat (Runtime's handover process), not a rename.
4. **Why the order matters:** consolidating tmux now is a usability step that already uses the target model, so nothing is rebuilt later.

## 6. Exactly what needs Messenger, and what doesn't

**Needs zeomessenger** (after the -02 installer, PR 82, which is its current top item):
- **M1.** Identity from `ZMAIL_INSTANCE` or the registry, never from the tmux name. Fifteen seats depend on the tmux name today.
- **M2.** Seat aliases: the old id and the new name reach one inbox.
- **M3.** The waker map generated from the registry, including the missing zeoagenda-maintainer entry and the ENG-UK waker (being installed now).

**Needs zeoruntime-seats:**
- **R1.** The registry file and its schema.
- **R2.** The observer, which writes observed state.
- **R3.** The portal sessions for ENG-UK.

**Proceeds now, independent of both:**
- the integrity actions (§1);
- the product-boundary records (§3) and the README and package fixes by each maintainer;
- the overlap rulings;
- committing the uncommitted work;
- closing the empty shell `93` and one keychain shell;
- removing the two dead socket files;
- the intervention work in §8 owned by zeoconnect, dt-newsroom, zeocore and zeomerger.

## 7. Implementation order

| # | Step | Owner | Waits on |
|---|---|---|---|
| 1 | Brief zbs 48341 on the zeo2 branch, then stop zbs 71702 | Architect with the zbs owner | D3 |
| 2 | The owners commit or stash the uncommitted work listed in §1b; the nine untested seats prove a working-tree command on their next turn | each seat | none |
| 3 | Close `93` and one keychain shell; remove the dead socket files | Architect | none (reversible) |
| 4 | Overlap rulings recorded (§3c) | Architect (you, where flagged) | D7 |
| 5 | Registry schema and the first file, from this inventory (R1) | zeoruntime-seats | none |
| 6 | Identity from the registry plus aliases (M1, M2), then the waker map generated from it (M3) | zeomessenger | PR 82 approved |
| 7 | Live tmux renames to the seat names, with each seat's first real turn as the check | Architect with each seat | 6 |
| 8 | Move the default-socket seats into zeo2 by resuming at a pause (profrod, zeocore, then the Architect last) | each seat; Runtime | 7 |
| 9 | ENG-UK portals (R3) and the observer view (R2) | zeoruntime-seats | 5 |
| 10 | Product renames: dt-fetch first (private, few consumers), then dt-creator (public, re-bind PyPI first) | each maintainer | D5, D8 |
| 11 | Seats into Pomar environments, one at a time by reseat | Runtime with Pomar | 5, 9 |

**Rollback:** every rename has an alias or a rename back. Every move resumes the same session id. Nothing is closed before its replacement passes its check.

## 8. Workflows into the software: standing authority versus a new decision

| Workflow | Owner | Initiator | Covered by standing authority | Needs a new decision |
|---|---|---|---|---|
| Database migrations | ZEOconnect Broker `supabase.migrations.apply` | event: a release with migrations | the gate (PR 223 and 225) plus a council record per exact sha; your 10-18 rule that migrations run in CD | once: placing the custody token (option T) |
| Approval progression | ZEOconnect Broker | event: you approve | your approval is the authority; the Broker executes the stored request at once and notifies the requester (PR 220 and 222) | none |
| Newsletter issue | dt-newsroom (policy), using ZEOconnect HubSpot ops | `newsroom issue <id>` with durable states | the council verdict covers review; your approval covers each external write | sending stays off until you decide |
| Deploy notices | each product's CD | event: a deploy | none needed (read-only) | none |
| Record filing and carrier PRs | org-ledger, via `zeo record file` | command or event | the reviewer verdict plus my signature | none |
| PR merges, including workflow files and stacks | zeomerger | event: approval, or main moving | council plus my signature | once: the App permission for workflow files, plus the merger upgrade as a product verb |
| Decision relay | a council docket fanning out events; Agenda reminders | event: a verdict or decision recorded | the existing verdict and decision authority | none |
| Seat liveness and waking | Messenger waker plus the Runtime observer | event or schedule | none needed | none |
| Release signing | Runtime signing job | request file | RULING-471's standing rule per target | once per new target (Pomar is open now) |
| Push guard | zeocore pre-push hook | event: a push | none needed | none |

**Principle:** you approve the decision (for example a migration sha, a send or a new target) once. Every routine transition after it is executed and recorded by the owning software, and no seat or message has to remember it.

## 9. Decisions I need from you

| # | Decision | Recommendation |
|---|---|---|
| D1 | "Operator" means only you; use `-ops` and `-editor` instead of `-operator` | Yes |
| D2 | `org-ledger` (records authority) and `zeomerger-maintainer` as two seats, temporarily held by one agent, with no self-review | Yes |
| D3 | **Reversed:** keep the default `zbs` copy; brief it, then stop the zeo2 copy | Yes |
| D4 | `council` (authority) and `zeocouncil-maintainer` as two seats, with no self-review | Yes |
| D5 | **zeofetch → dt-fetch** (reverses your 10-17 approval); keep the data-format, pacing and device names | Yes |
| D6 | ENG-UK and Pomar seats are reached by generated portals; the work stays where it runs | Yes |
| D7 | The overlap owners in §3c, especially commitments to zeoruntime with Agenda reminders only | Yes |
| D8 | dt-creator: rename in place in zeroemployeeorg, or move to the ducktyper-ai org | Rename in place now; consider an org move only together with the other public dt- repos |
| D9 | Fold dt-ffmpeg into zeointegrations | Yes |
