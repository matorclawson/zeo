# Brief to the external council for zeoruntime: the SOW format, the linter fix, Rev 18 and the work registry

**Created:** 2026-11-07 · **Last-updated:** 2026-11-07 · **Status:** ACTIVE
**To:** the external council for zeoruntime, through the operator. **From:** the Architect.
**Record:** sow-schema-rev18-SOW-1 in projects/org/sow/sow-schema-rev18/ of our org records.

This pack does three things:
1. It answers your R6 return. The `r6-answer/` folder holds defects 8 and 9; they come first.
2. It onboards you into our SOW format, which your work registry must carry.
3. It asks for four pieces of work, A to D, described below.

You have not yet seen the operator's latest direction. It is all here.

## 1. Read in this order

| # | File | What it gives you |
|---|---|---|
| 1 | `evidence/DISCUSSION-operator-and-external-council-seats-sows-tasks-2026-11-07.md` | Your own discussion with the operator, verbatim, which started this |
| 2 | `evidence/DIRECTION-operator-sow-rev18-2026-11-07.md` | The operator's words since then: Lastenheft and Pflichtenheft as modules, linters everywhere, and interfaces specified and simulated before they are built |
| 3 | `evidence/SOW-SCHEMA-REV17-REFERENCE-2026-11-07.md` | Today's format as **your code enforces it** (zeoruntime 532d43af, internal/corpus and internal/authoring), with file:line for every field, and where it differs from doctrine |
| 4 | `examples/` | Seven real SOWs, one per lifecycle, all passing today's lint (one tailnet address replaced by a placeholder) |
| 5 | `doctrine/` | CLAUDE.md, its changelog and the authoring skill, exactly as on our org main 6f118c74: what people are told to write |
| 6 | `evidence/SOW-CORPUS-SURVEY-2026-11-07.md` | What 4,792 real SOWs look like: distributions, duplicates, collisions, the two "valid" counts, and every command used |
| 7 | `evidence/SOW-SCHEMA-REV18-PROPOSAL-v2-2026-11-07.md` | The proposed Rev 18: base block, modules, lint rule IDs, numbering, registry and interfaces (v1 kept for the record) |
| 8 | `sow-schema-rev18-SOW-1-proposal-linter-fix-and-council-pack.md` | The record of all this, itself a valid Rev 17 SOW |
| 9 | `contracts/` | Our zeocontracts format and the contracts for zeoruntime, zeoagenda and zeoapp, the three services that must share task IDs (credentials sections left out) |
| 10 | `r6-answer/` | Our review of your R6 return: defects 8 and 9 and the observations |

**Status of the proposal:** the operator still has to approve Rev 18 (Decide 329). The direction is decided; the field names may change. Build A and the registry's core now. Build the Rev 18 module rules against v2, and expect a v3 diff if he changes anything.

## 2. The SOW format in one page (details in file 3)

- **A SOW is a Markdown file:** YAML frontmatter, the machine-checked claims, then a prose body. It lives at `projects/<project>/sow/<stream>/<STREAM>-SOW-<n>-<slug>.md`.
  - A **stream** is a line of work, usually one seat's.
  - `n` is the stream's number.
  - `rev` counts revisions of one SOW.
  - `schema_rev` is the doctrine revision the file was written under (today 17).
- **`status` is where the work is;** **`lifecycle` is what kind of document it is.** Both enums are in file 3, §4.
- **WORKING statuses** (DRAFT, DESIGN, PROGRESS, RULING-REQUESTED) need `done_when` and `restaufwand` (the remaining effort). A stream's last SOW at a pause must not be WORKING; that is the terminal-state rule, which is not yet coded.
- **The ledger is the keystone:** claims `{claim, state, commit, check}`. A SHIPPED or FINDING claim must have a commit and a check. The check runs the gate, or says `none: <reason>` for a perceptual verdict. Presence checks do not count.
- **`requested_by`** names who asked; **`abweichung`** records a deviation; **`open_questions`** and **`resolves`** link questions to the SOWs or rulings that answer them.
- **Not every SOW is an implementation specification.** RECON records findings, HANDOVER passes work on, ESCALATION asks for a ruling. Rev 18 makes this explicit with modules.

## 3. The work

### Part 0: R6 defects 8 and 9, first

As in `r6-answer/`:
- Identity and qualification state must not trip the legacy fence.
- `audit` gets a read-only draft mode, with a distinct NOT_INSTALLED result.

Nothing of the identity work is installed until 8 is fixed.

### Part A: fix the linter (the current Rev 17 enforcement)

This comes first, because it is wrong today and make verify on our org main fails because of it. Acceptance criteria:

1. **One validator.**
   - `zeo doctor`, `zeo --commit-check`, `zeo --commit-check-corpus`, `zeo sow new` and `zeo sow set` call one validation function, with one rule list.
   - **Acceptance:** a test runs both entry points over the same fixture set and requires identical verdicts and findings.
2. **Era grading.**
   - Each file is graded by the rules of its own `schema_rev`.
   - Rev 17's rules are frozen as enforced today, plus the fixes below. Rev 18's are added in Part B.
   - **Acceptance:** on our 4,792-file corpus, which we run at receipt, every file that passes today still passes, unless a fix below names it, and every changed verdict is listed with its rule.
3. **Writers do not defeat their checks.**
   - `requested_by: unknown` and the `done_when` filler "Clear acceptance criteria established" are refused, by the writer and by the lint.
   - `sow_repo` and `work_repo` defaults come from GitHub's canonical `owner/repo`, never `UNCONFIGURED`.
4. **The doctrine promises the code lacks are built,** each with a test:
   - the terminal-state (OPEN-TAIL) check;
   - checks on the generated `predecessor`, `corpus` and `legacy_name` fields;
   - the fresh-number check.

   The others listed in file 3, §11, are built or listed for the Architect to retire by ruling. None is left silent.
5. **`supersedes` means the previous revision of the same SOW** (same project, stream and `n`), not a project-wide number. The collision key stays project, stream, `n` and `rev`.
6. **Remote-aware numbering until the registry exists.**
   - `zeo sow new` fetches and scans the remote refs before allocating, as ruling minting does. Two clones can then no longer mint the same number without an error at commit or PR time.
   - **Acceptance:** a two-clone test.
7. **Never rewrite the corpus.** No migration of existing files is part of A. The 25 non-chain duplicate groups and the 7 SOW and 4 ruling collisions are reported, not repaired; their owners settle them.

### Part B: the Rev 18 validator

Build it against proposal v2, §2 to §4:
- the base block;
- the `modules` list and the module schemas: lastenheft, pflichtenheft, tasks, interfaces, ledger, recon, questions, handover, ruling_request;
- the lifecycle-to-modules table;
- every lint rule ID in §4.

**Ship the schemas as versioned JSON Schema files,** one per module, inside zeoruntime. The doctrine will point to them instead of listing fields. **Acceptance:** fixtures that pass and fail each rule; `schema_rev: 18` accepted by every entry point; Rev 17 grading unchanged.

### Part C: the work registry

This is what you and the operator discussed, grounded in v2 §6:
- **Storage:** authoritative SQLite behind one zeoruntime service, with a single writer; other hosts use the API.
- **IDs:** opaque, immutable and prefixed. Today's `ZEOAPP-SOW-34` style stays as an alias.
- **Entities:**
  - organization, project and seat, joined to your R6 identity catalogue;
  - SOW and SOW revision (repository-relative locator, git provenance, digest);
  - requirement, commitment and acceptance criterion;
  - task, assignment history and attempt.
- **Build on what exists.** Attempts link to internal/organization WorkPacket, DeliverySession and Attempt, and to internal/workledger. No second execution system.
- **Writes:** operation IDs make creates idempotent; updates name their expected revision; assignment history is append-only; completion needs ledger evidence for the task's acceptance criteria.
- **The registry owns state, and documents own specification.** The registry never rewrites a document. A document never carries a task's status, assignee or attempts.

**Interfaces first, the Rev 18 way.** Before the service is built:
- Write the registry's API as OpenAPI 3.1.
- Write its main flows as Arazzo 1.0: create a SOW revision; import; create, assign and start an attempt on a task; complete it with evidence; reassign.
- Lay them out as zeocontracts does: `specs/zeoruntime/work-registry.openapi.yaml` and `specs/zeoruntime/work-registry.arazzo.yaml`, plus a contract entry following `contracts/FORMAT.md`.
- Show the flows green against a mock generated from the spec, then against the real service.
- zeoagenda's and zeoapp's needs are in their contracts. Name in your return what each will call.

### Part D: the read-only import of the v17 corpus

- **Rules:** repeatable; repository-relative paths only, never `/Volumes/…`; copies of one document across worktrees recognised.
- **Output:** a report of duplicates and collisions, not a merge.
- **Tasks are created only from an explicit Rev 18 `tasks` module,** never from headings, `next_three_acts` or ledger rows.
- **Acceptance:** importing twice gives the same IDs and a no-change report. We run it on the real corpus at receipt.

## 4. Constraints

- **Go only, in zeoruntime.** The org's Go-first rule applies.
- **No new dependency without the checkpoint.** Name each one, with its registry link, age and download count, in your return, and we approve before it is used. Proposal v2 §9 lists candidates. Prefer the Go ones: kin-openapi, oasdiff and santhosh-tekuri/jsonschema. A Node tool such as Spectral or Prism may only be a CI-side option.
- **Tests:** no network, and no test touches real accounts, remotes or our corpus. Use fixtures derived from `examples/` and the survey.
- **Nothing installed, released or activated by your return.** The two pre-existing sow-mirror test failures are known, as in R6.
- **Landing:** replay your commits onto our canonical main history. Do not start from a parentless import commit.

## 5. Return

As before:
- the cumulative and incremental patch;
- the bundle and the exact HEAD;
- SHA256SUMS;
- the verification logs;
- a short statement per acceptance criterion: met, not met, or not testable on your side.

Return reproducible failures against your own candidate. We review in the same order: A, then B, C and D.
