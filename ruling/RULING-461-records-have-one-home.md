---
ruling: 461
legacy_name: R-30          # issue-717 elder series; R-17..R-29 land under the same scheme (R-30g step 3)
genre: ruling
title: "Records have one home and one writer per path: the org repo, the canonical schema, a single integrator"
authority: master          # the elders act as Master for the zeo org; operator-directed
scope: org
binds: [all-streams, master]
status: AMENDED            # complete text as of amendment 3; history at the end
supersedes: "R-25 section 2 (the ops ledger layout); the rest of R-25 stands"
requested_by: "operator directives 2026-09-23: records land in random places and not in the org; the zeo org is Go-only; the org main is protected against multi-writer races, so who writes what must be designed; operator 2026-09-23 evening: 'there is no zeo ledger, we have zeo rt, ducktyper, and pomar running, nothing else'"
created: 2026-09-23
updated: 2026-09-23
landing_commit: self
conformance: "the zeo org's Go schema validator exits 0 over the org corpus; every commit on main was made by the integrator identity; the stray-record scan lists zero records created after the cutover outside the org repo"
source_text: R-30 amendment 3
source: "the elders' file RULING-NNN-records-have-one-home-R30-amendment-3-2026-09-23.md, delivered to ZEO-LEDGER's inbox by the operator"
source_posted_by: operator
source_posted_at: 2026-09-23T22:22:55Z
source_sha256: d0a1122b8104918440235d9bf4cea7bc34d495140efb8cf8836abf513d31370a
binds-class: role
numbered_by: "zeo-ledger, the integrator (R-30d), charter rev 3 section 3"
integrator_fields: [ruling, landing_commit, source_text, source, source_posted_by, source_posted_at, source_sha256, binds-class, numbered_by]
---

# Records have one home and one writer per path

*This is the complete text of R-30 as of amendment 3. It replaces every earlier delivery of R-30 in full. The history at the end says what changed and why; it is not a diff.*

## The fork, as the operator posed it

ZEO-RT filed its copy of R-29 at `~/.local/share/zeo-independent/claude-resume-20260922/r29/R-29-as-received.md`. That directory holds about 70 files (step reports, evidence, patches, JSON readbacks, ruling copies) beside 23 other directories on the Mac mini's internal disk. None of it is in git, none of it follows the org's schema, and none of it survives a disk failure.

The operator named three constraints on the fix:

- the record must survive the machine and follow the org's schema;
- the zeo org is Go-only, with no Python and its dependency problems;
- the org repo's `main` is protected for a reason. Many projects pushing to it at once caused races and collisions, so each works in its own worktree and none may endanger `main`. A single writer that posts on everyone's behalf would change that, but it does not exist yet.

So the question is not only where records live, but **who writes what, how, and why that is safe**.

## The bytes

- **The record is spread over at least six places:**
  - `~/.local/share/zeo-independent/` (24 directories);
  - `~/.local/share/zeo/`;
  - `ops/zeo-runtime/` on the org repo's `ops` branch;
  - GitHub issue comments;
  - the elder's claude.ai project;
  - `/private/tmp/claude-501` and `/Volumes/ZeoWork/tmp`.

  Only the `ops` branch is in git.
- **The org already has a canonical record system**, which the zeo runtime work bypassed:
  - the SOW schema (CLAUDE.md §14/§15);
  - the authoring skills;
  - `roles/` boot docs;
  - `ruling/RULING-NNN-<slug>.md`;
  - `projects/<project>/sow/<stream>/<STREAM>-SOW-<NN>-<slug>.md`;
  - a generated `STATE.md` board;
  - a validator, `sow-lint`.
- **`sow-lint` is Python.** The zeo runtime was migrated to pure Go (the go-only migration of 2026-09-11), with every trace of Python removed. Nobody present knows what that migration did with the linter, the skills, the board or the inbox.
- **The races the operator describes had two sources.** Several writers updated the same branch (non-fast-forward pushes and rebases of other people's work), and several writers edited the same files (counters, index pages, hand-kept state). The work-ledger design (SOW-01, claim `single-writer-kills-collisions`) already names the cure, but none of it is built.
- **Self-correction (the elders).** R-25 §2 invented a parallel layout instead of pointing at the canonical corpus, and R-17 to R-29 were never landed. The drift started in a ruling, so a ruling ends it.

## The ruling

**R-30a: one home.** The zeo org's record is the org repo `rodriveracom/org-zeroemployeeorg`.

- A record is **durable** once it is on origin, on any `records/*` branch or on `main`.
- It is **canonical** once it is on `main`.
- A record that is only on a machine does not exist.

The test is the crash test: if matormini died now, a fresh actor on another machine with only a clone of the org repo must be able to resume every stream.

**R-30b: one schema, the canonical one.** The org repo carries the canonical corpus:

- `claude-md/`, `authoring/` and `roles/`, inherited from the upstream corpus at a named commit, plus a short zeo annex;
- `ruling/`;
- `projects/<project>/sow/<stream>/`;
- `learnings/`;
- `STATE.md`, generated and never edited by hand.

There are no parallel layouts. R-25 §2 is superseded:

- `ops/*/STATE.md` becomes the generated board;
- `ops/*/log/` entries become SOWs of the stream that wrote them;
- `rulings/R-NN` become `ruling/RULING-NNN` carrying `legacy_name`.

**R-30c: the validator is Go.** The zeo org adds no Python, and Python `sow-lint` is not installed on matormini, not even as a stopgap.

- **If a Go port exists** (found by R-30g step 1), it is the validator. Its parity with `sow-lint` is measured by running both over the same corpus and diffing the verdicts. `sow-lint` runs where it already lives, off matormini. Each difference is either a documented deliberate change or a bug.
- **If no port exists**, it is built first as `zeo records lint | board`, in the `zeo` binary in `zero-employee`, through the CI gate and qualification. Its spec is `sow-lint`'s check set, its tests and the authoring skills. First slice:
  - frontmatter, required fields and enums;
  - filename and `n:` identity;
  - a non-empty `check:` on `SHIPPED` and `FINDING` entries;
  - ruling fields;
  - board generation.

Until it exists, records are still written in canonical form against the skills' checklists, since the skills are plain markdown, and the validator's first run grades them all. Pre-schema files get frontmatter proposed by the migrating session and gated by the validator. Bodies are never regenerated.

**R-30d: who writes what.** Two rules remove both sources of the old races:

1. **One writer per path.** Each stream writes only new files, and only inside its own directories: `projects/<p>/sow/<stream>/`, `projects/<p>/evidence/<stream>/` and `learnings/<stream>/`. No seat edits a shared file.
2. **One writer per ref.** Only the integrator writes to `main`. Each stream pushes only to its own branch, `records/<stream>`.

Identity is assigned in exactly one place. The integrator gives rulings their `NNN` and marks supersessions, using only the mutable fields. A stream numbers its own SOWs inside its own directory, which is safe because it is the only writer there. Generated files (`STATE.md`, indexes) are written only by the integrator, after each integration, and never by a seat.

| Record | Written by | Pushed to | Lands on `main` by |
|---|---|---|---|
| SOW, finding, handoff, ruling request, learnings, evidence of stream X | stream X's single seat | `records/X` | integrator |
| Ruling, charter | elders or operator (`authority:`), delivered as a file | `records/rulings`, by ZEO-LEDGER | integrator, which assigns `NNN` |
| Supersession marks on landed rulings | integrator only | — | integrator |
| `STATE.md` board and any index | generated only | — | integrator, after each integration |
| Doctrine (`claude-md/`, `authoring/`, `roles/`) | upstream resync, plus a zeo annex set by ruling | `records/doctrine`, by ZEO-LEDGER | integrator |
| Runtime-state digests (policy, plan, binding, plist, binary) | the stream that installs or changes the artifact, in that act's SOW | `records/X` | integrator |
| Tools and code | the work repo's normal PR path | work repo | not in the org corpus |
| Secrets | nobody, nowhere | — | — |

A stream has exactly one writing seat at a time. A multi-seat stream uses `seat:` in its frontmatter, and its seats write in turn, never at once.

**The integrator, in two stages.**

- **ZEO-LEDGER was never launched.** Until the elders deliver its complete launch kit and the operator starts it, these hold:
  - **Records wait on their branches.** Every record is durable the moment its stream pushes `records/<stream>`. No daily integration PR is opened, and nothing is lost by the wait.
  - **Rulings and charters** stay in the elders' project, and each stream cites the ones it received by file name and sha256 (R-32b).
  - **ZEO-RT is the acting integrator for the org repo's open PR queue only.** It triages the queue into one SOW. After the operator answers that SOW, it brings `main` into the PRs he marked for merge. It merges a PR only when the operator has approved its exact head and its required check is green. It writes nothing else to `main`, and it does not integrate `records/*` branches.
  - **The launch kit comes after the ITAM class of 2026-09-24:** a charter, a boot prompt, the checkout commands and the first message, in the shape given to ZBS.
- **Once ZEO-LEDGER is running, it is the interim integrator, until the service exists.** Once a day, or sooner on request, it opens **one** PR that merges every `records/*` branch into `main`. The PR is validated by the Go validator where it exists, and by the skills' checklists until then, with the regenerated board included. The operator approves that one PR a day. Durability does not wait for it, because each record is on origin the moment its stream pushes. Nothing about `main`'s protection changes.
- **Target: the runtime is the integrator.** This means the `zeo` program, operated by ZEO-RT, and not any Claude session. That is work-ledger slice 1. A seat runs `zeo records submit <file>`, and the runtime:
  - checks the seat's lane (its charter names its stream);
  - validates the record;
  - assigns identity;
  - commits into its own org worktree, one commit per record, with the seat named in a trailer;
  - pushes to `main` through a single serialized queue.

  If GitHub is unreachable, it keeps the queue and retries with backoff (the R-28 rule), and the board shows the lag. Only then does the operator change the ruleset, so that the runtime's identity alone may push to `main` without a PR. Everyone else still cannot touch `main`, which is the protection the operator wants, kept. `records/*` branches and the daily PR then retire.

**R-30e: every kind of information has exactly one home.**

| What | Home | Rule |
|---|---|---|
| Ruling | `ruling/RULING-NNN-<slug>.md` (org) or `projects/<p>/ruling/` | ruling skill |
| Charter, SOW, finding, handoff, ruling request | `projects/<p>/sow/<stream>/<STREAM>-SOW-<NN>-<slug>.md` | sow skill; append-only |
| Learnings | `learnings/<stream>/` | teaches, binds nothing |
| Board | `STATE.md` | generated only |
| Evidence, text, up to 1 MB per file | `projects/<p>/evidence/<stream>/<STREAM>-SOW-<NN>/` + `SHA256SUMS` | cited by the SOW's `check:` by path |
| Evidence, larger or binary | `/Volumes/<vol>/zeo-evidence/<p>/<stream>/…` | listed in the SOW's manifest by path, size and sha256; these roots are in the RodNAS backup |
| Runtime state | where the runtime reads it | each install or change records the artifact's digest and source commit in its SOW |
| Tools and stream instruments | `tools/stream-instruments/` in the org, or the work repo | never only in `~/.local/share` |
| Scratch | `/Volumes/ZeoWork/tmp/<actor>/` | never cited by a record; deletable at any time |
| Chat, claude.ai project copies, GitHub comments | not records | the project is the elder's mirror; comments are projections |

**R-30f: enforcement is mechanical, not remembered.**

1. The Go validator runs as a pre-commit hook in every org worktree, and as a check on the integration PR (later, in the service before every push).
2. **Lane check.** A commit on `records/X` that touches anything outside stream X's directories is refused by the hook and flagged by the integrator.
3. **Stray-record scan.** A daily runtime job lists record-like files created after the cutover under `~/.local/share/zeo*`, `/private/tmp/claude-*` and `/Volumes/ZeoWork/tmp` that no manifest references. Each hit is a finding on the board against the stream that wrote it.
4. **Durability check at boot.** Every seat's first boot block confirms its stream's last SOW is on origin (the §15 durability tripwire).

**R-30g: migration, owned by ZEO-LEDGER.** ZEO-RT complies from its next filing and keeps its CI work.

1. **Recon**, a `FINDING` SOW. It covers:
   - the org repo's layout on `main` and on `ops`;
   - which canonical corpus it inherits, and at what commit;
   - what the go-only migration did with `sow-lint`, `tools/zeo-lint.py`, the skills, the board and the inbox, and whether a Go port exists;
   - where `sow-lint` still lives, for the parity run;
   - the ruleset on `main` and who can push there;
   - stray records, counted by location and writer. Paths and counts only; no contents that could hold credentials.
2. **Validator decision** per R-30c. If a port must be built, that is ZEO-LEDGER's first code, in `zero-employee`.
3. **Land R-17 to R-30** through `records/rulings`: body verbatim, frontmatter added, `legacy_name`, and the sha256 of the elder's original recorded. R-25 is marked superseded in part.
4. **Convert ZEO-RT's STEPS reports and `ops/*/log`** into `zeo-rt` SOWs, with evidence manifests.
5. **Classify every file** in the stray locations as record, evidence, runtime-state, tool, scratch or unknown. Land records, evidence and tools; index runtime-state; list scratch and unknown for the operator. **No actor deletes anything.**
6. **Enforcement on** (R-30f). Then build the record service (work-ledger slice 1) and retire the interim integrator.
7. **Done when the crash test passes.** A fresh session on a machine other than matormini, holding only a clone of the org repo, writes the current state: streams, rulings in force, what is installed on matormini and from which commit and digest, open questions, and next acts. The operator judges it against reality.

**R-30h: from now on.** Every new record goes in canonical form, in its stream's directory, on its stream's `records/<stream>` branch. The elders deliver rulings as complete canonical files. An amendment is delivered as the complete new text, never as a diff or an add-on.

## Why

- **Disjoint paths and a single ref writer make races impossible by construction**, instead of unlikely by care. Nobody edits a shared file, and only one actor moves `main`.
- **One identity assigner makes numbers collision-free.**
- **Generated files never cause merge conflicts**, because nobody commits them by hand.
- **Durability comes first:** a record is on origin within minutes, before any human looks at it.
- **Protection stays:** in the interim `main` is guarded as today, and in the target only the runtime can move it.
- **The target is a program, not a Claude session**, so the record path does not depend on a session's context, permissions or presence.

## What this does not rule

- The work ledger's wider design (work-ledger SOW-01) stands. The record service is its slice 1, and its schema is this schema.
- Non-record documentation (specs, guides, runbooks) stays in each code repo's `docs/`.
- Retention and deletion of scratch and runtime state stay operator acts.
- The ruleset change for the target stage is the operator's, made when the service exists and not before.

## Execution order

1. **Operator:** adopt this ruling. No ruleset change now.
2. **Until ZEO-LEDGER exists:** records stay durable on `records/*`, and ZEO-RT handles only the org PR queue, as R-30d says.
3. **Elders, after 2026-09-24:** the ZEO-LEDGER launch kit, complete. Boot prompts v1 to v4 were drafts that never launched; the kit replaces them.
4. **ZEO-LEDGER, once launched:** R-30g step 1, reviewed by the elders before step 2.
5. **ZEO-RT:** from its next filing, canonical records on `records/zeo-rt` only, with nothing written under `~/.local/share` except runtime state. It keeps PR 142 and the re-pin moving.

## Amendment history

- **Original (2026-09-23):** one home, canonical schema, `sow-lint`, and direct pushes to `main` after dropping approval.
- **Amendment 1 (same day):** the validator must be Go, because the zeo org is Go-only. `sow-lint` became the parity reference only.
- **Amendment 2 (same day):** the operator's constraint that `main` is protected against multi-writer races. The approval-drop recommendation is withdrawn, and replaced by one writer per path and one writer per ref: `records/<stream>` branches, a single integrator (ZEO-LEDGER now, the runtime later), and one identity assigner. Durability is redefined as "on origin". The full text is re-issued, per the operator's rule that amendments carry the complete ruling.
- **Amendment 3 (same day, evening):** the operator pointed out that ZEO-LEDGER does not exist. Only ZEO-RT, DuckTyper and POMAR are running. The elders had written rulings that assigned it work without ever delivering what was needed to start it.
  - Until it launches, records wait durably on their branches, and ZEO-RT is the acting integrator for the org repo's PR queue only.
  - Its complete launch kit is due after the ITAM class.
  - **The elders' error:** a ruling that assigns work to a stream must name who launches it and with what. A stream that exists only in a ruling does no work.
