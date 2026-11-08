# SOW schema Rev 18: proposal v1

**Created:** 2026-11-07 · **Last-updated:** 2026-11-07 · **Status:** DRAFT, awaiting the operator's approval (Decide 329)

- **Author:** the Architect, under the operator's direction (DIRECTION-operator-sow-rev18-2026-11-07.md).
- **Built on:** SOW-SCHEMA-REV17-REFERENCE-2026-11-07.md, which is v17 as the code really enforces it, with file and line citations; and SOW-CORPUS-SURVEY-2026-11-07.md, which surveys 4,792 SOW files on canonical main.
- **Implemented by:** zeoruntime, through the external council.
- **Doctrine written by:** the Architect. The operator approves it.

## 0. Why Rev 18

1. **The doctrine and the code disagree.**
   - The doctrine lists as required: `rev`, `supersedes`, `issue_first` and six identity fields. No code reads them.
   - The code requires `project`, `genre`, and `restaufwand` on working SOWs. The doctrine never says so.
   - Seven doctrine promises have no code at all: the terminal-state check, a fresh-number check, era grading, and four others.
2. **There are two meanings of "valid".**
   - The CI gate (`--commit-check`) passes a SOW that `zeo doctor` rejects.
   - Of the 4,792 SOWs, 2,629 pass doctor and 4,289 pass CI.
   - `make verify` on main fails on 7 SOW-number collisions and 4 ruling-number collisions.
3. **Identity is a filename, and numbers are not safe.**
   - A number is the highest number in the local clone plus one. Two clones can mint the same number.
   - There are 106 groups of duplicate numbers over 443 files. 81 are clean revision chains; 25 are not.
   - `zeoapp-SOW-34` alone has 9 files.
   - The rulings contradict each other: RULING-093 says a new number for every filing, while RULING-214 and RULING-268 say revisions share a number.
4. **No document says what was wanted versus what was promised.** `done_when` is free text, and the writer's filler "Clear acceptance criteria established" passes the check. `requested_by` passes with the writer's default `unknown`.
5. **Tasks have no identity.** Nothing links a task, an assignment and an attempt across seats and machines. The operator's discussion with the council, attached to the pack, shows the need.
6. **Rev 18 is half-declared.** CLAUDE.md's header says Rev 17, but its body already holds two Rev 18 rules: paste-relay retired, and explicit pathspec. A `schema_rev: 18` SOW fails `zeo doctor` today.

## 1. Principles

1. **One machine schema is the truth.**
   - zeoruntime ships it as versioned JSON Schema files, one per module, plus lint rules with stable IDs.
   - CLAUDE.md §14 and the skill describe it and point to it; they no longer list fields of their own.
   - A field the doctrine names and the code does not check is a defect in one of the two.
2. **One definition of valid.**
   - `zeo doctor`, `zeo --commit-check` and the writer `zeo sow new` / `zeo sow set` call the same validator.
   - CI and local runs cannot disagree.
3. **Era grading.**
   - A SOW is checked against the rules of its own `schema_rev`.
   - The 4,792 existing SOWs stay valid as they are, under Rev 17's rules as enforced today.
   - There is no mass rewrite.
4. **Modules.** A SOW declares which modules it carries, and the linter checks each declared module and the links between them. A SOW carries only the modules its job needs.
5. **Identity is the registry's.**
   - Every SOW, revision and task gets an immutable opaque ID.
   - Today's `<STREAM>-SOW-<n>` stays as the readable alias.
   - Filenames and folders are locators, never identity.
6. **The document owns the specification, and the registry owns the state.**
   - A document never carries a task's status, its assignee or its attempts.
   - The registry never rewrites a document.

## 2. The base block (every Rev 18 SOW)

| Field | Rule |
|---|---|
| `schema_rev` | `18` |
| `sow`, `n`, `project`, `genre: sow` | As enforced in v17. The `sow` stream must match the filename stream; `project` must match the `projects/<p>/` folder. |
| `rev` | **Required.** An integer, starting at 1. |
| `supersedes` | **Required when `rev` > 1:** the previous revision's `rev` of the same SOW. It never names another SOW's number. |
| `sow_id` | The immutable registry ID, `sow_` plus an opaque 26-character ID. It is assigned by the registry and identical across all revisions. **Required once the registry is live;** until then it is optional, and filled in by the import. |
| `status`, `lifecycle` | The v17 enums, unchanged. |
| `created`, `updated` | `YYYY-MM-DD`, with `updated` ≥ `created`. |
| `requested_by` | **Structured.** One or more of: `operator:<DIRECTION record or page item>`, `sow:<sow_id or STREAM#n>`, `ruling:<RULING-n>` or `seat:<seat>`. A SOW with a Lastenheft module may point to it instead. `unknown` is an ERROR, and so is any writer default. |
| `sow_repo`, `work_repo` | The canonical `owner/repo` exactly as GitHub reports it, or `same-as-sow_repo` for `work_repo`. The 14 spellings found are normalised by the import, never by hand. |
| `seat` | The seat that wrote this revision. The **accountable** seat lives in the registry. |
| `modules` | **Required.** A list drawn from §3. It may be empty only for `lifecycle: SELF-CORRECTION`. |
| `sow_worktree`, `work_worktree`, `branch`, `last_host`, `last_head_*` | **Optional.** They are history: where it was written. They no longer decide anything. |

`issue_first` and the stand-down fields of RULING-075 move into the `handover` module. `done_when` and `restaufwand` move into the `pflichtenheft` module.

## 3. The modules

Each module is one top-level frontmatter key of the same name. IDs inside a module are local to the SOW (R1, C1, A1, T1, F1, Q1). Registry IDs are added by the registry.

### 3.1 `lastenheft`: what was wanted

```yaml
lastenheft:
  requester: operator            # who wants it
  context: "one paragraph: why"
  requirements:
    - {id: R1, kind: functional, priority: MUST, text: "...", source: "operator 7 Nov 22:40Z"}
    - {id: R2, kind: must-not,   priority: MUST, text: "never store raw provider tokens in a guest image"}
    - {id: R3, kind: constraint, priority: SHOULD, text: "..."}
```

- `kind` is one of `functional`, `quality`, `constraint` or `must-not`.
- `priority` is `MUST`, `SHOULD` or `MAY`.
- A Lastenheft can also stand alone as its own SOW, for example a request or an intake.
- Another SOW can point to it instead of copying it: `lastenheft_ref: <sow_id or STREAM#n>@rev`.

### 3.2 `pflichtenheft`: what is committed

```yaml
pflichtenheft:
  answers: R                     # "R" = this SOW's lastenheft, or a lastenheft_ref
  commitments:
    - id: C1
      text: "..."
      covers: [R1, R2]
      acceptance:
        - {id: A1, criterion: "...", check: "make verify passes; test X proves Y"}
        - {id: A2, criterion: "...", check: "none: operator eye-judgment of the render"}
  coverage:
    R3: {decision: deferred, reason: "...", until: "<sow or date>"}
  out_of_scope: ["..."]
  abweichung: []                 # v17 enum: SCOPE-CHANGED | ESTIMATE-WRONG | BLOCKED-EXTERNAL | DISCOVERED-WORK, each {id, kind, against: [R..|C..], reason}
  restaufwand: 3                 # remaining effort, integer, in the unit the stream declares
```

`done_when` is replaced by "every acceptance criterion of every commitment has evidence in the ledger".

### 3.3 `tasks`: the pieces that fulfil commitments

```yaml
tasks:
  - {id: T1, title: "...", implements: [C1], acceptance: [A1], depends_on: []}
  - {id: T2, title: "...", implements: [C1], depends_on: [T1]}
```

- The registry adds `task_id: tsk_…` to each task at import.
- **No `status`, `assignee`, `seat` or `attempt` keys are allowed here.** Those are registry state.

### 3.4 `ledger`: evidence

The v17 ledger shape `{claim, state, commit, check, gate?}` is unchanged, plus `proves: [A..|C..|T..|F..]`.

- A SHIPPED or FINDING row keeps the v17 keystone rule.
- A SHIPPED row must also name what it proves, from §3.2 to §3.5.

### 3.5 `recon`: findings, not changes

```yaml
recon:
  question: "..."
  findings:
    - {id: F1, claim: "...", evidence: "<file:line | command and output path>"}
```

Each finding is proven by a FINDING ledger row.

### 3.6 `questions`

This is v17's `open_questions` and `resolves`, unchanged (RULING-268), moved under one key: `questions: {open: [...], resolves: [...]}`.

### 3.7 `handover`

```yaml
handover:
  resume_pointer: "..."          # what a fresh seat reads first
  standdown_cause: RELIEVED      # RULING-075 enum: RELIEVED | DOD-MET | GATE-CLOSED | BLOCKED-EXTERNAL | CONTEXT-DEGRADED
  next_three_acts: ["...", "...", "..."]
  issue_first: true
```

### 3.8 `ruling_request`

```yaml
ruling_request:
  asked_of: operator             # or a ruling authority
  fork: "the decision, one sentence"
  options: [{id: O1, text: "..."}, {id: O2, text: "..."}]
  lean: O1
  blocks: [C2, T3]
```

### 3.9 Which lifecycle needs which modules

| `lifecycle` | Required modules | Allowed besides |
|---|---|---|
| DESIGN-MEMO (a Pflichtenheft) | `pflichtenheft`, plus `lastenheft` or `lastenheft_ref` | `tasks`, `ledger`, `questions` |
| RECON | `recon`, `ledger` | `questions` |
| HANDOVER | `handover` | `ledger`, `questions`, `tasks` (read-only reference) |
| ESCALATION | `ruling_request` | `ledger`, `questions` |
| DECISION-RECORD | `ledger` | `lastenheft`, `pflichtenheft` |
| CLOSEOUT-RECORD | `ledger`, plus coverage closed for every commitment | `handover` |
| SELF-CORRECTION | none | `ledger` |
| (new) REQUEST, a standalone Lastenheft | `lastenheft` | `questions` |

## 4. Lint rules (stable IDs, every one in both doctor and CI)

**Base**
- `R18-BASE-REQUIRED`: a missing base field.
- `R18-REQUESTED-BY-SHAPE`: `requested_by` is not structured, or is `unknown`.
- `R18-REPO-CANONICAL`: a repo spelling is not canonical.
- `R18-REV-CHAIN`: `rev` and `supersedes` disagree with the files of the same `sow_id`, or with the same stream and `n` before the registry exists.
- `R18-MODULES-FOR-LIFECYCLE`: the §3.9 table is not satisfied.
- `R18-UNKNOWN-KEY`: a top-level key that is neither a base field nor a declared module. This is a WARN in Rev 18 and an ERROR in Rev 19.
- `R18-TERMINAL-STATE`: a chain's last revision at a commit is WORKING. This is the doctrine's OPEN-TAIL check, finally implemented.

**Lastenheft**
- `R18-LH-IDS`: R ids are unique and every field is set.
- `R18-LH-ENUMS`.

**Pflichtenheft**
- `R18-PH-COVERAGE`: every R of the answered Lastenheft is covered by a commitment or decided as `rejected` or `deferred`, with a reason. A dropped requirement is an ERROR.
- `R18-PH-ACCEPTANCE`: every commitment has at least one acceptance criterion; every `check` is runnable or `none: <reason>`. The writer's filler text is an ERROR.
- `R18-PH-ABWEICHUNG`: the enum, and `against` names real ids.

**Tasks**
- `R18-TASK-LINKS`: `implements` names real commitments and `acceptance` names real criteria.
- `R18-TASK-DAG`: `depends_on` has no cycles.
- `R18-TASK-NO-STATE`: there are no state keys in the document.

**Ledger**
- `R18-LEDGER-KEYSTONE`: the v17 rule.
- `R18-LEDGER-PROVES`: a SHIPPED row names what it proves.
- `R18-CLOSEOUT-COMPLETE`: CLOSEOUT-RECORD and SHIPPED status require evidence for every acceptance criterion.

**Recon and the other modules**
- `R18-RECON-EVIDENCE`.
- `R18-QUESTIONS-SHAPE`: v17.
- `R18-HANDOVER-ENUM`.
- `R18-RR-OPTIONS`: at least two options, and the lean is one of them.

**Generated fields**
- `R18-GENERATED`: `predecessor`, `corpus` and `legacy_name` are checked, as RULING-093 promised.

## 5. Revisions and numbering

1. **One SOW is one `sow_id` with revisions.**
   - Revisions share the number and the alias. Each revision is a new file, `-rev<k>` in `rev:` only, as §5 of CLAUDE.md already says.
   - A new number is used only for a new SOW.
   - This settles RULING-093 against RULING-214 and RULING-268 in favour of the two later rulings. It needs a ruling recorded with Rev 18.
2. **The collision key is `project`, `stream`, `n` and `rev`.**
3. **Numbers come from the registry,** as one transaction with an idempotent operation ID.
   - Until the registry is live, `zeo sow new` fetches and scans remote refs before it allocates, as ruling minting already does.
   - Equal numbers from two clones become an ERROR at the PR, not after the merge.
4. **The existing duplicates are not renamed or merged by any tool.**
   - The 25 non-chain duplicate groups, the 7 collisions that fail `make verify` and the second claimant of RULING-472 go to a reconciliation list.
   - Each case is settled by its owning seat with a recorded decision.

## 6. The work registry (zeoruntime, built by the external council)

The registry is authoritative SQLite behind one zeoruntime service, with a single writer. Other hosts use its API. No database file is shared.

- **Entities:**
  - organization, project and seat (joined to R6's identity catalogue);
  - SOW and SOW revision (document locator, git provenance, content digest);
  - Lastenheft requirement, commitment and acceptance criterion;
  - task, assignment history and attempt.
  - Attempts are linked to the existing `internal/organization` WorkPacket, DeliverySession and Attempt, and to `internal/workledger`. No second execution system.
- **IDs:** opaque and immutable, with a type prefix (`org_`, `prj_`, `seat_`, `sow_`, `rev_`, `req_`, `com_`, `acc_`, `tsk_`, `asg_`, `att_`). Readable aliases: `ZEOAPP-SOW-34`, and `RT-1842` for tasks.
- **Writes:**
  - every create carries an operation ID; repeating it returns the original record;
  - every update names the revision it expects;
  - assignment changes are appended, never edited;
  - completion needs ledger evidence for the task's acceptance criteria.
- **Import of the v17 corpus:**
  - read-only and repeatable;
  - repository-relative paths, never `/Volumes/…`;
  - copies of one document across worktrees are recognised;
  - duplicates are flagged, never merged;
  - tasks are created only from an explicit Rev 18 `tasks` module, never from headings, `next_three_acts` or ledger rows.
- **Views:** ZeoApp's Kanban and Agenda's planning query the registry by the same task IDs. Neither keeps copies. The contract goes into zeocontracts (zeoruntime, zeoagenda, zeoapp).
- **Writing IDs back:** `sow_id` and `task_id` go into documents only through `zeo sow set`, in the SOW's own next revision. There is no bulk rewrite.

## 7. Doctrine changes, landing with the code

- **CLAUDE.md:** the header moves to Rev 18, and the changelog records Rev 18. Rev 18 includes the two §2 rules already in the text. §14 and §15 are rewritten to point to the machine schema, the module table and the lint IDs.
- **authoring/sow-authoring-SKILL.md:** re-synced to Rev 18, with one worked example per lifecycle.
- **A ruling** settles the numbering contradiction (§5.1), retires the unenforced required fields, and records the reconciliation list.
- **Order:**
  1. zeoruntime's validator accepts Rev 18 and keeps grading Rev 17 by its own rules.
  2. The doctrine is bumped.
  3. New SOWs are written as Rev 18.

  Doctrine never runs ahead of the code again.

## 8. Open questions for the operator

1. Should a Lastenheft normally be its own SOW (a REQUEST, the operator's or a seat's), with the Pflichtenheft pointing to it? Or should both sit inline in one SOW by default? **Proposal:** both are allowed. Inline is the default for small work; standalone when several Pflichtenhefte answer one request.
2. Should `restaufwand` keep its unit per stream (hours, acts), or have one org unit? **Proposal:** per stream, declared once in the stream's first SOW.
3. Should requirement and commitment text be in English only? **Proposal:** yes, in the operator's plain-language style.
