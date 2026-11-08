# SOW schema Rev 18: proposal v2

**Created:** 2026-11-07 · **Last-updated:** 2026-11-07 · **Status:** DRAFT, awaiting the operator's approval (Decide 329)

**Changed from v1** (SOW-SCHEMA-REV18-PROPOSAL-v1-2026-11-07.md, kept): the operator's direction of about 22:55Z: "the lastenheft must request interfaces, perhaps we can consider even simulate them with arazzo or openapi or similar even before they get implemented ahead such that instead of just having here pure descriptive text we work with some form of pseudocode that is more binding and precise". Added: §3.9, the `interfaces` module; the `interface` requirement kind; lint rules R18-IF-*; interface rows in §3.10; contract tests in §6; and the candidate tools in §9.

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

- `kind` is one of `functional`, `interface`, `quality`, `constraint` or `must-not`.
- **An `interface` requirement names what must be offered or consumed and by whom,** for example: "zeoapp reads a task by task_id from zeoruntime". The Pflichtenheft must answer it with a spec in the `interfaces` module (§3.9), never with prose alone.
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

### 3.9 `interfaces`: binding, machine-checkable specs, simulated before they are built

Instead of describing an interface in prose, the Pflichtenheft commits to a spec file, in the standard that fits the kind of interface:

| Interface kind | Spec standard |
|---|---|
| HTTP API | OpenAPI 3.1 |
| Messages and events (zeomessenger mail, queues) | AsyncAPI 3.0 |
| A flow across several calls or services | Arazzo 1.0 (OpenAPI Initiative's workflow spec) |
| File formats, payloads, records, CLI `--json` output | JSON Schema 2020-12 |
| CLI verbs and flags | a JSON Schema of the command's `help --json` |

```yaml
interfaces:
  - id: I1
    answers: [R4]                       # the interface requirement(s) of the Lastenheft
    role: provides                      # provides | consumes
    service: zeoruntime                 # a zeocontracts service name
    spec: zeocontracts:specs/zeoruntime/work-registry.openapi.yaml
    spec_sha256: "<digest of the exact spec committed to>"
    operations: [getTask, createTask]   # operationIds (OpenAPI), channels (AsyncAPI) or workflowIds (Arazzo)
    status: proposed                    # proposed | mocked | implemented | verified
  - id: I2
    answers: [R5]
    role: provides
    service: zeoruntime
    spec: zeocontracts:specs/zeoruntime/task-lifecycle.arazzo.yaml
    spec_sha256: "<digest>"
    operations: [createAssignCompleteTask]
    status: mocked
```

- **The home of every spec is zeocontracts**, under `specs/<service>/`, next to that service's contract. A SOW references a spec by path and digest. It never pastes a copy, so there is one source and all reviewers read the same bytes.
- **Acceptance criteria can name operations and workflow steps** instead of prose, for example `{id: A3, criterion: "I2 workflow createAssignCompleteTask passes", check: "arazzo run against the mock, then against the build"}`. That is the binding pseudocode: the expected calls, inputs, outputs and their order, as data.
- **Lifecycle of an interface:**
  1. `proposed`: the spec exists and lints.
  2. `mocked`: a mock server generated from the spec answers it, and the Arazzo workflows run green against the mock. This is the simulation before implementation. Consumers can build against the mock at the same time as the provider builds the real service.
  3. `implemented`: the real service exists.
  4. `verified`: contract tests run the same spec and workflows against the real service and pass. Only `verified` counts as evidence for an interface commitment.
- **A change to a spec that a SOW has committed to** needs a new revision of that SOW, with the new digest and an `abweichung` row. A breaking change is detected mechanically against the zeocontracts version (R18-IF-BREAKING), never by reading.

### 3.10 Which lifecycle needs which modules

| `lifecycle` | Required modules | Allowed besides |
|---|---|---|
| DESIGN-MEMO (a Pflichtenheft) | `pflichtenheft`, plus `lastenheft` or `lastenheft_ref`; plus `interfaces` whenever the Lastenheft has an `interface` requirement | `tasks`, `ledger`, `questions` |
| RECON | `recon`, `ledger` | `questions` |
| HANDOVER | `handover` | `ledger`, `questions`, `tasks` (read-only reference) |
| ESCALATION | `ruling_request` | `ledger`, `questions` |
| DECISION-RECORD | `ledger` | `lastenheft`, `pflichtenheft` |
| CLOSEOUT-RECORD | `ledger`, plus coverage closed for every commitment | `handover` |
| SELF-CORRECTION | none | `ledger` |
| (new) REQUEST, a standalone Lastenheft | `lastenheft` | `questions`, `interfaces` (as `proposed`, the requester's sketch) |

## 4. Lint rules (stable IDs, every one in both doctor and CI)

**Base**
- `R18-BASE-REQUIRED`: a missing base field.
- `R18-REQUESTED-BY-SHAPE`: `requested_by` is not structured, or is `unknown`.
- `R18-REPO-CANONICAL`: a repo spelling is not canonical.
- `R18-REV-CHAIN`: `rev` and `supersedes` disagree with the files of the same `sow_id`, or with the same stream and `n` before the registry exists.
- `R18-MODULES-FOR-LIFECYCLE`: the §3.10 table is not satisfied.
- `R18-UNKNOWN-KEY`: a top-level key that is neither a base field nor a declared module. This is a WARN in Rev 18 and an ERROR in Rev 19.
- `R18-TERMINAL-STATE`: a chain's last revision at a commit is WORKING. This is the doctrine's OPEN-TAIL check, finally implemented.

**Lastenheft**
- `R18-LH-IDS`: R ids are unique and every field is set.
- `R18-LH-ENUMS`.

**Pflichtenheft**
- `R18-PH-COVERAGE`: every R of the answered Lastenheft is covered by a commitment or decided as `rejected` or `deferred`, with a reason. A dropped requirement is an ERROR.
- `R18-PH-ACCEPTANCE`: every commitment has at least one acceptance criterion; every `check` is runnable or `none: <reason>`. The writer's filler text is an ERROR.
- `R18-PH-ABWEICHUNG`: the enum, and `against` names real ids.

**Interfaces**
- `R18-IF-REQUIRED`: every `interface` requirement is answered by an `interfaces` entry, or rejected or deferred with a reason. Prose does not count.
- `R18-IF-SPEC-VALID`: the spec file exists at the referenced path, its sha256 equals `spec_sha256`, and it validates against its standard (OpenAPI 3.1, AsyncAPI 3.0, Arazzo 1.0 or JSON Schema 2020-12).
- `R18-IF-OPERATIONS`: every listed operation, channel or workflow exists in the spec, and every Arazzo step references an operation that exists in a referenced OpenAPI description.
- `R18-IF-STATUS-EVIDENCE`: `mocked` needs a ledger row with a green workflow run against the mock; `verified` needs one against the real service. Status never moves without evidence.
- `R18-IF-BREAKING`: a spec change that breaks the version committed in zeocontracts needs an `abweichung` row and a new SOW revision.
- `R18-IF-HOME`: the spec lives in zeocontracts `specs/<service>/`, and `service` is a zeocontracts service.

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
- **Contract tests:** the registry's own API is the first user of §3.9. Its OpenAPI spec and an Arazzo workflow (create, assign, start an attempt, complete with evidence) are written and mocked first, in zeocontracts. Then they are built, and verified against the real service.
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
4. Should every interface between our own services be specified this way, or only new and changed ones? **Proposal:** new and changed ones from Rev 18 on. Existing interfaces get specs as their contracts in zeocontracts are next touched. The six problems in zeocontracts SERVICE-BUS.md (no payload schemas, hard-coded addresses, and so on) are fixed by exactly this.

## 9. Tools: candidates only, each needs the new-dependency check first

Nothing is installed. Each candidate goes through the org's dependency checkpoint (name, registry link, age and downloads, reviewed before install), and the Go-first rule for zeoruntime applies.

| Need | Candidates | Note |
|---|---|---|
| Validate OpenAPI 3.1 in Go | `getkin/kin-openapi` (Go library) | Can live inside `zeo` itself |
| Detect breaking API changes | `oasdiff` (Go) | Feeds R18-IF-BREAKING |
| Lint OpenAPI, AsyncAPI and Arazzo with rules | Spectral (Stoplight, Node.js); Redocly CLI (Node.js) | Node.js: CI only, or an equivalent in Go |
| Mock server from an OpenAPI spec | Prism (Stoplight, Node.js); or a small Go mock generated from kin-openapi | The Go route avoids a Node runtime |
| Run Arazzo workflows | Few mature runners exist yet; a small Go runner in zeoruntime is likely needed | The council confirms what exists before building one |
| JSON Schema 2020-12 in Go | `santhosh-tekuri/jsonschema` (Go) | Also for the machine schema in §1 |

