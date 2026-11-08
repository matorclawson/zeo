# SOW schema Rev 18: proposal v4, the candidate rule release

**Created:** 2026-11-08 · **Last-updated:** 2026-11-08 · **Status:** DRAFT, proposed to the operator as the basis for the candidate implementation and pilot (Decide 329)

**Changed from v3** (SOW-SCHEMA-REV18-PROPOSAL-v3-2026-11-08.md, kept unchanged, with v2 and v1 before it): v4 absorbs the second external review, REVIEW-external-sow-rev18-on-v3-2026-11-08.md, received through the operator at about 03:00Z on 8 Nov.
- **The review's verdict:** v3 addresses the main concerns. Approve building the candidate against it once a short list of contradictions is corrected, but not yet as the binding format.
- **Self-contained.** The reviewer's main structural ask is a self-contained release. v4 states every binding rule in full. Nothing in it says "unchanged from v2" or "as in v3"; an implementer needs only this file and the zeocontracts packages it names.

v4 also absorbs what the R7 receiving review found in the council's candidate code, where that touches the format. The sources are ABSORPTION-zeoruntime-r7-2026-11-08.md §3 to §5 and the legacy-baseline decision in RESPONSE-to-external-council-zeoruntime-r7-2026-11-08.md §3.

**The main changes from v3:**
- **Each acceptance criterion declares what it must establish, by which method, in which environment.** Mock evidence is enough for some criteria and never for provider conformance, integration or deployment (§11).
- **No mutable status in documents.** Interfaces declare the verifications they require; the registry holds the attestations (§12).
- **No work-state snapshot in Rev 18 documents.** Rev 18 can be published only into a registry at or above a declared schema version, so a transitional snapshot is never needed (§3.5).
- **Every replacement needs an authorised decision,** and changed text under a kept ID needs a recorded review (§7.3, §8).
- **An exhaustive transition table for tasks, assignments and attempts.** The pause rule applies to an attempt, not to the whole SOW, and a handover needs the successor's acknowledgement (§10).
- **Approvals are verifiable records:** an authenticated actor, an exact subject, a delegation, a timestamp. Delegated scope and approved automated acceptance policies replace "the Architect decides a seat's MUST" (§8).
- **The reviewer's eight schema contradictions are resolved** (§1, rows 7a to 7h).
- **Dependencies are evaluated at the phase that needs them.** NOT_CHECKED blocks completion only for an applicable, required check, and closeout accounts for every requirement (§9, §13, §6.12).
- **Executable conformance scenarios** are added beside the static fixtures. Old validity counts are kept as historical measurements and explained, not reproduced (§15, §17).

- **Author:** the Architect, under the operator's direction (DIRECTION-operator-sow-rev18-2026-11-07.md) and the two reviews.
- **Built on:**
  - SOW-SCHEMA-REV17-REFERENCE-2026-11-07.md;
  - SOW-CORPUS-SURVEY-2026-11-07.md;
  - service-contracts SOW-1 and DECISION-relay-mail-store-belongs-to-messenger-2026-11-08.md;
  - the R7 review.
- **Implemented by:** zeoruntime, through the external council. **Published by:** zeocontracts as a rule release (§2). **Approved by:** the operator.

## 0. Why Rev 18

1. **The doctrine and the code disagree.**
   - The doctrine lists as required: `rev`, `supersedes`, `issue_first` and six identity fields. The Rev 17 code reads none of them.
   - The code requires `project`, `genre`, and `restaufwand` on working SOWs. The doctrine never says so.
   - Seven doctrine promises had no code: the terminal-state check, a fresh-number check, era grading, and four others.
2. **There were two meanings of "valid".** On canonical main 532d43af:
   - `zeo --commit-check` failed SOWs that the whole-corpus lint passed;
   - 2,629 of 4,792 SOWs passed `zeo doctor`, while lint gave 4,289 pass, 134 fail and 369 skip;
   - `make verify` failed on 7 SOW-number and 4 ruling-number collisions.
3. **Identity is a filename, and numbers are not safe.**
   - A number is the highest in the local clone plus one, so two clones can mint the same number.
   - There are 106 groups of duplicate numbers over 443 files; 81 are clean revision chains and 25 are not. `zeoapp-SOW-34` alone has 9 files.
   - RULING-093 says a new number for every filing; RULING-214 and RULING-268 say revisions share a number.
4. **No document separates what was wanted from what was promised.** `done_when` is free text, and the writer's filler "Clear acceptance criteria established" passed. `requested_by` passed with the writer's default `unknown`.
5. **Tasks have no identity.** Nothing links a task, an assignment and an attempt across seats and machines.
6. **Rev 18 was half-declared.** The CLAUDE.md header says Rev 17, but its body holds two Rev 18 rules: paste-relay physics retired, and explicit pathspec.
7. **A format that cannot say who may reduce scope, or what proves completion, still lets work disappear politely.** That is the first review's point.

## 1. Resolution record: the second review, and the R7 findings

| Row | Problem | Resolution | Where |
|---|---|---|---|
| 1 | v3's "a mock run never satisfies a completion criterion" is too broad: an adapter or a mock can legitimately finish on mocks | Each criterion declares `establishes`, `method` and allowed `environments`. Evidence satisfies a criterion only if it meets all three. Mock evidence is allowed only for `establishes: behaviour`, never for `provider-conformance`, `integration` or `deployment`. The reviewer's example table is adopted as a fixture set. | §6.2, §11.2, §11.5, §17.1 |
| 2 | `interfaces[].status` is mutable state inside an immutable document, and the ladder is not really ordered | `status` is removed. An interface declares `required_verifications`, each tied to an acceptance criterion. The registry holds the achieved verifications as evidence records, each bound to the contract digest, the consumer and provider artifacts, the procedure and the environment. There is no ladder; ZeoApp derives a summary. | §6.5, §11.4, §12.3 |
| 3 | R18-STATE-SNAPSHOT makes a valid historical snapshot fail as work progresses, and "once the registry is live" is imprecise | No work-state snapshot exists in Rev 18 documents. Publishing a Rev 18 document needs a registry whose schema version is at least the rule release's `requires_registry_schema`, and an organization switched over by a deployment setting. Before that, Rev 18 runs only against a pilot registry, and production work stays Rev 17, where status is in the document as before. R18-STATE-SNAPSHOT is retired. | §3.4, §3.5 |
| 4 | `replaced` escapes the authority rule, and a kept ID cannot prove kept meaning | Every disposition, `replaced` included, needs an approval decision. Changed text under a kept ID needs an `equivalence-review` decision. The validator detects the change by normalised-text digest; it does not judge meaning. | §6.3, §7.3, §8 |
| 5 | The transition table is incomplete, the pause rule acts on the whole SOW, and a named successor is not an accepting one | An exhaustive table for task, assignment and attempt (§10.5), with actors and preconditions. The pause rule becomes a transition check on the end of an attempt: a durable checkpoint plus a continuation disposition. The SOW's state is derived. A handover moves responsibility only on the successor's acknowledgement. Defect after completion: **reopen** the same task (justified in §10.6). Cancelled is terminal; resuming needs a new task in a new revision. | §10 |
| 6 | Authority is named, not verifiable; "Architect for a seat's MUST" confuses priority with authority; routine acceptance would queue on the operator | A decision record binds the authenticated actor, the exact subject and revision, the decided content's digest, the delegation or policy, and the time. The validator checks the scope. Authority comes from delegations, not from MUST. Approved automated acceptance policies may accept routine work; they can never authorise a reduction. | §8, §19 Q5 |
| 7a | Dependencies and dispositions both used `D1` | One namespace per document, with a distinct prefix per entity kind: dependencies `N`, dispositions `D`, deviations `W`. A prefix that does not match its module is an error. | §5 |
| 7b | `evidence_carry` put an authority decision in the document | It is removed from documents. Carrying evidence over is a registry decision of type `evidence-carry`, with an exact schema. | §8.2, §11.6 |
| 7c | Evidence reuse looked only at changed criteria | Applicability is checked against every relevant digest: criterion text, artifact, contract, procedure version, counterpart artifact, environment. | §11.6 |
| 7d | Every evidence record needed a criterion, but investigations prove findings | A typed subject: `criterion`, `finding` or `artifact`. | §11.3 |
| 7e | Legacy `none: <reason>` was mapped to a manual review | It stays `legacy-unclassified` and never counts as verified or accepted. No review decision is manufactured. | §11.8 |
| 7f | `predecessor`, `corpus` and `legacy_name` were checked but not declared | They are Rev 17 `zeo --promote` fields, not Rev 18 fields. Their checks belong to the Rev 17 rule release (the council's `generated-*` rules), with the R7 defect 10 fix. In a Rev 18 document they are unknown keys; legacy names live in the registry's alias table. R18-GENERATED is retired from Rev 18. | §4, §15.4 |
| 7g | Four stages were declared, but `pause` acted as a fifth | Pause is a **transition check** (`trn`), not a validation stage. There are four document validation stages, plus transition checks run by the registry. | §9 |
| 7h | Drafts must pass the document stage, yet unfinished work must always save | **Saving** a draft needs only the save profile (it parses, `schema_rev`, `kind`, `doc_state: draft`, the draft filename), and other findings are advisory. **Publishing** needs the document and reference stages with no ERROR. | §3.3, §9.2 |
| 8a | "Dependencies available or declared" cannot make an execution dependency ready | Each dependency is evaluated at the phase that needs it. Only an `execution` dependency named in a task's `needed_by` gates that task's start. | §13.2 |
| 8b | "Any NOT_CHECKED prevents completion" blocks on unrelated services | Only an applicable, required completion check that is NOT_CHECKED blocks completion. | §9.3 |
| 8c | SHOULD and MAY counted as undelivered even when fulfilled | Closeout accounts for every requirement. A satisfied SHOULD or MAY is satisfied. Only unfulfilled ones need a disposition. | §6.12 |
| 9a | Static fixtures cannot test sequences | Executable scenarios are added: the reviewer's eight, plus five more. | §17.2 |
| 9b | One validator cannot reproduce two conflicting old counts | The old counts and the R7 unified count are kept as historical measurements. The baseline explains each difference by rule ID, against both old implementations. | §15.3 |
| R7-1 | The council built R18-GENERATED as `generated-*` and R18-TERMINAL-STATE as `OPEN-TAIL` behind `--pause` | Both are Rev 17 rules now (§15.4). Rev 18 has R18-ATTEMPT-END instead. | §15.4, §16 |
| R7-2 | 14 of the candidate's 27 rule IDs had no test | A release gate: every rule ID needs at least one passing and one failing fixture or scenario, or the release is not published. | §17.3 |
| R7-3 | The candidate's base requires `genre` and `n`; v3 dropped both | `genre: sow` stays required. `n` is required on a published revision and absent on a draft; the registry allocates it. | §4 |
| R7-4 | 653 SOWs change from pass to fail under one validator | Accepted as the single definition of valid, with the baseline: legacy-accepted and needs-reconciliation are recorded, and the gate fails only on new findings. | §15 |
| Rec | Authorise the candidate and the pilot now; gate the doctrine and production on results | Proposed to the operator. | §18 |

## 2. Principles, ownership and authority

| Owner | Responsibility |
|---|---|
| **Operator** | Approves the format, policy, delegations and automated acceptance policies. Decides obligations he requested, or delegates that in writing (§8) |
| **Architect** | Writes and maintains the specification and its intended meaning; rules on ambiguities; decides within the scope delegated to it |
| **zeocontracts** | Publishes immutable **rule releases** at `specs/sow-format/rev<N>/`: JSON Schemas, normative semantic rules (each with a rule ID and a stage), static fixtures, executable scenarios, a version identifier with its digest, and `requires_registry_schema`. A release becomes binding only through council approval and the operator's merge. |
| **zeoruntime** | The one implementation: validation in all stages, the registry, transition enforcement. It pins the rule releases it implements in a lockfile and embeds their digests in the binary. |
| **Authoring tools and skills** (`zeo sow new`, `zeo sow set`, `zeo sow revise`, the authoring skill) | Generate documents and explain findings. They call the same validator and carry no rules of their own. |
| **ZeoApp, Agenda and seats** | Display, plan and request changes through the registry API. None keeps its own copy of state, and none has its own validator. |
| **zeoconnect** | Authenticates every actor that writes to the registry. A claimed name never grants authority. |

**The principles:**
1. **One rule release, one implementation.** `zeo doctor`, `zeo --commit-check`, `zeo --commit-check-corpus`, `zeo sow new`, `zeo sow set` and `zeo sow revise` call one validator. The same input, rule release and stage give identical findings.
2. **No implementation dependencies** (service-contracts SOW-1). zeoruntime builds and validates using pinned zeocontracts releases and their fixtures only.
3. **The document owns the specification; the registry owns the state.** Documents never carry work state, assignments, attempts, remaining effort, decisions or evidence records. The registry never rewrites a document.
4. **Modules.** A SOW declares the modules it carries, and only those its job needs.
5. **Legacy is graded honestly.** History is never relabelled as validated to make a migration green (§15).
6. **Mechanical checks detect; authorities decide.** The validator detects change, absence and mismatch. It never judges meaning or sufficiency; those are decisions by an authority (§8).

## 3. Document kind, specification revision, work state, acceptance

### 3.1 Four concepts, four homes

| Concept | Meaning | Home |
|---|---|---|
| **Document kind** | What the document is | The document's `kind` |
| **Specification revision** | The exact requirements and commitments agreed at a point in time | One published document revision, with its `revision_id` |
| **Work state** | Where the work is | The registry: tasks, assignments and attempts (§10) |
| **Decision** | Who decided what, about which subject, under which authority | The registry: decision records (§8) |

### 3.2 `kind`

| `kind` | v17 `lifecycle` it replaces | Is |
|---|---|---|
| `request` | (none) | A standalone Lastenheft |
| `specification` | DESIGN-MEMO | A Pflichtenheft, with an inline Lastenheft or a reference to one |
| `investigation` | RECON | Findings, not changes |
| `decision` | DECISION-RECORD | A recorded decision, with its evidence |
| `escalation` | ESCALATION | A ruling request |
| `handover` | HANDOVER | Passes work on, for an exact specification revision |
| `closeout` | CLOSEOUT-RECORD | Closes the coverage of an exact specification revision |
| `self-correction` | SELF-CORRECTION | A seat naming its own overclaim |

v17 files keep `lifecycle` and `status` and are graded by Rev 17 rules (§15).

### 3.3 Document states, saving and publishing

- **`doc_state`** in the file is `draft` or `published`.
- **`superseded` and `withdrawn`** are registry facts about a published revision. They are never written into the old file.
- **Saving** is any git commit of a draft. It needs only the **save profile**: the file parses as YAML frontmatter plus Markdown; `schema_rev: 18`; a known `kind`; `doc_state: draft`; the draft filename form (§4, `R18-PACKAGING`). Every other finding is reported as advisory and blocks nothing. Unfinished work can always be saved and resumed.
- **Publishing** is registration of a revision in the registry. It needs the document and reference stages with no ERROR, and the expected-revision check (§7.1). On success, the registry assigns `sow_id`, `revision_id` and `n`, and the author commits the published file with them, by `zeo sow set`. A published file is never edited again.

### 3.4 No work state in documents

A Rev 18 document has no `status`, `restaufwand`, `done_when`, assignee, attempt, blocker or acceptance field (`R18-NO-WORK-STATE`). There is no transitional snapshot. §3.5 is why none is needed.

### 3.5 The transition: when Rev 18 may be published

The transition does not end "once the registry is live". It ends by three explicit, versioned facts:
1. **The rule release declares** `requires_registry_schema: <integer>`: the lowest registry schema version that implements it.
2. **The registry reports its schema version.** It is the database migration version, already kept in SQLite `user_version` by the candidate.
3. **Each organization has a deployment setting,** `sow_format.publish: 17 | 18`, in zeoruntime's protected configuration. It changes only by an operator-approved decision (§8).

A zeo binary on any host allows publishing a Rev 18 document only when all three hold for that organization:
- the binary embeds the rule release;
- the registry it reaches reports a schema version of at least `requires_registry_schema`;
- the organization's setting is `18`.

If the registry cannot be reached, publishing reports NOT_CHECKED and is refused; saving drafts still works. Hosts running different releases therefore cannot publish against a registry that does not implement their release.

**Before the switch:**
- production SOWs stay Rev 17, with their status in the document, exactly as today;
- Rev 18 is published only into a **pilot registry**, a separate registry instance with its own organization setting (§17.4).

**After the switch:**
- `zeo sow new` writes Rev 18 for that organization;
- a new Rev 17 file there is an ERROR (`R18-ERA-CUTOVER`);
- existing Rev 17 files stay Rev 17 under the baseline (§15).

## 4. The base block

Every Rev 18 document carries these frontmatter keys. Any other top-level key is an ERROR unless it is a declared module or sits under `extensions` (`R18-UNKNOWN-KEY`).

| Field | Type | Required | Meaning and rule |
|---|---|---|---|
| `schema_rev` | integer | yes | `18` |
| `rule_release` | string | yes | The zeocontracts release written against, e.g. `sow-format@18.0.0`. Findings report the release used. |
| `genre` | string | yes | `sow` |
| `kind` | enum | yes | §3.2 |
| `doc_state` | enum | yes | `draft` or `published` (§3.3) |
| `project` | string | yes | Matches the `projects/<project>/` folder: a packaging rule, not identity |
| `sow` | string | yes | The stream, matching the filename stream: a packaging rule |
| `sow_id` | string | published: yes; draft: no | Immutable `sow_<26 chars>`, the same for every revision. A draft may carry `draft_<26 chars>` instead. |
| `revision_id` | string | published: yes; draft: no | Immutable `rev_<26 chars>` for this revision |
| `rev` | integer ≥ 1 | yes | The readable revision number of this SOW |
| `n` | integer ≥ 1 | published: yes; draft: absent | The readable SOW number, allocated by the registry at first publication; the alias is `<STREAM>-SOW-<n>` |
| `supersedes` | string | yes when `rev` > 1 | The previous revision's `revision_id`. A draft of a new revision may name the expected one; publication checks it (§7.1). |
| `created` | date | yes | `YYYY-MM-DD` |
| `updated` | date | yes | `YYYY-MM-DD`, not earlier than `created` |
| `requested_by` | object | yes | `{actor, sources, approved_by}`: `actor` is `operator` or `seat:<seat_id or name>`; `sources` is a non-empty list of durable references (a DIRECTION record path, `sow_…@rev_…`, `RULING-<n>`, `dec_…`); `approved_by` is a `dec_…` or `null`. `unknown`, writer defaults and empty sources are ERRORs. |
| `repos` | object | yes | `{sow: {id, locator}, work: {id, locator} or "same-as-sow"}`. `id` is GitHub's numeric repository ID, which survives renames; `locator` is `owner/repo` for reading. |
| `seat` | string | yes | The seat that wrote this revision. The accountable seat is registry state. |
| `modules` | list | yes | The modules present, from §6. Empty only for `self-correction`. |
| `estimate` | object | no | The original estimate, `{value: number > 0, unit: hours or acts}`. Remaining effort is registry state. |
| `language` | string | no | BCP 47 tag; default `en`. Canonical requirement and commitment text is English; `source_quote` keeps original words in their language. |
| `extensions` | object | no | `{<owner>: {...}}` for deliberate additions. Nothing in it is validated except that it parses. |
| `history` | object | no | Optional, decides nothing: `{sow_worktree, work_worktree, branch, last_host, last_head_sow_repo, last_head_work_repo}` |

**Filenames** (`R18-PACKAGING`):
- published: `projects/<project>/sow/<sow>/<SOW>-SOW-<n>-<slug>.md`, with `rev` in the frontmatter, never in the filename;
- draft: `projects/<project>/sow/<sow>/<SOW>-SOW-draft-<slug>.md`.

`predecessor`, `corpus`, `legacy_name`, `lifecycle`, `status`, `done_when`, `restaufwand`, `issue_first` at the top level, and `ledger` are not Rev 18 base fields. In a Rev 18 document they are unknown keys or work state. `issue_first` lives in `handover` (§6.11).

## 5. Identifiers and references

- **One namespace per document.** Every local ID is unique within the document, across all modules. Its prefix names its kind:

| Prefix | Kind | Module |
|---|---|---|
| `R` | requirement | `lastenheft` |
| `C` | commitment | `pflichtenheft` |
| `A` | acceptance criterion | `pflichtenheft` |
| `D` | disposition | `dispositions` |
| `W` | deviation (Abweichung) | `pflichtenheft` |
| `T` | task | `tasks` |
| `I` | interface | `interfaces` |
| `N` | dependency (need) | `dependencies` |
| `F` | finding | `recon` |
| `Q` | question | `questions` |
| `O` | option | `ruling_request` |

- A prefix used in the wrong module, or a duplicate ID, is an ERROR (`R18-ID-NAMESPACE`). The form is the prefix followed by a positive integer, e.g. `R12`.
- **References:** `ID` names the entity in this revision. `ID@rev_…` names it in a given revision. `sow_…@rev_…` names a revision of another SOW, and `sow_…@rev_…#ID` an entity in it.
- **Registry IDs** are opaque, immutable and typed:

| Prefix | Entity |
|---|---|
| `org_`, `prj_` | organization, project |
| `seat_` | seat |
| `sow_`, `rev_` | SOW, revision |
| `req_`, `com_`, `acc_` | requirement, commitment, criterion |
| `tsk_`, `asg_`, `att_` | task, assignment, attempt |
| `chk_` | checkpoint |
| `hnd_` | handover |
| `blk_` | blocker |
| `evd_` | evidence record |
| `dec_` | decision |
| `dlg_` | delegation |
| `pol_` | automated policy |

  Each is the prefix plus 26 characters. The registry maps every local ID of a published revision to its registry ID.

## 6. The modules

Unless a table says otherwise, every listed field is required and every text field is a non-empty string.

### 6.1 `lastenheft`: what is needed and why

| Field | Type | Required | Meaning |
|---|---|---|---|
| `context` | string | yes | Why, in one paragraph |
| `requirements` | list | yes, non-empty | Each item below |
| `requirements[].id` | `R<n>` | yes | §5 |
| `requirements[].kind` | enum | yes | `functional`, `capability`, `quality`, `constraint` or `must-not` |
| `requirements[].priority` | enum | yes | `MUST`, `SHOULD` or `MAY`: priority only, never authority (§8) |
| `requirements[].text` | string | yes | Canonical English |
| `requirements[].source` | string | no | A durable reference for where it came from |
| `requirements[].source_quote` | string | no | The original words, in their original language |
| `requirements[].requires_contract` | string | no | `<service>/<contract>@<major>` when the requester requires a specific contract; otherwise the Pflichtenheft chooses |

A Lastenheft is inline by default. It is a separate `kind: request` document when several specifications answer it; they then reference it with `lastenheft_ref: sow_…@rev_…` instead of carrying the module.

### 6.2 `pflichtenheft`: what is committed

| Field | Type | Required | Meaning |
|---|---|---|---|
| `answers` | string | yes | `lastenheft` (this document's module) or the `lastenheft_ref` value |
| `commitments` | list | yes, non-empty | Each item below |
| `commitments[].id` | `C<n>` | yes | §5 |
| `commitments[].text` | string | yes | What is committed |
| `commitments[].covers` | list of R refs | yes, non-empty | The requirements it fulfils |
| `commitments[].acceptance` | list | yes, non-empty | Criteria, below |
| `acceptance[].id` | `A<n>` | yes | §5 |
| `acceptance[].criterion` | string | yes | What must be true; the writer's filler text is an ERROR |
| `acceptance[].verification.establishes` | enum | yes | `behaviour`, `provider-conformance`, `integration` or `deployment` (§11.2) |
| `acceptance[].verification.method` | enum | yes | `automated-test`, `contract-verification`, `manual-review` or `operational-observation` (§11.1) |
| `acceptance[].verification.environments` | list of enum | yes, except for `manual-review` | Allowed: `mock`, `real`, `deployed` (§11.2) |
| `acceptance[].verification.procedure` | string | yes | The test, check, rubric or observation to run |
| `acceptance[].verification.procedure_version` | string | no | A commit or digest. When present, evidence must match it (§11.6). |
| `acceptance[].verification.side` | enum | for `contract-verification` | `consumer` or `provider` |
| `acceptance[].verification.interface` | I ref | for `contract-verification` and `integration` | The interface it verifies |
| `acceptance[].verification.reviewer_role` | string | for `manual-review` | Who reviews, e.g. `operator` or `seat:architect` |
| `out_of_scope` | list of strings | no | Explicit exclusions |
| `abweichung` | list | no | Deviations: `{id: W<n>, kind, against: [R/C/A/I refs], reason}`, `kind` one of `SCOPE-CHANGED`, `ESTIMATE-WRONG`, `BLOCKED-EXTERNAL`, `DISCOVERED-WORK`, `CONTRACT-CHANGED` |

Every requirement of the answered Lastenheft is covered by a commitment or has a disposition (`R18-PH-COVERAGE`).

### 6.3 `dispositions`: an obligation reduced or changed

Allowed in `specification` and `closeout`.

| Field | Type | Required | Meaning |
|---|---|---|---|
| `id` | `D<n>` | yes | §5 |
| `subject` | ref | yes | The exact obligation: `R<n>@rev_…`, `C<n>@rev_…` or `A<n>@rev_…` (`@rev_…` may be omitted for this revision) |
| `disposition` | enum | yes | `rejected`, `deferred`, `waived`, `withdrawn` or `replaced` |
| `replaced_by` | ref | for `replaced` | The new entity in this revision |
| `reason` | string | yes | Why |
| `decision` | `dec_…` | yes | The approval decision (§8). The validator checks that it exists, is type `disposition`, and binds exactly this subject, disposition, `replaced_by` and the digests of both texts. |
| `follow_up` | string | for `deferred` | `sow_…`, `tsk_…` or a date |

Every disposition needs a decision, `replaced` included. A replacement is by definition a material change, because an unchanged obligation keeps its ID (§7.2). The implementer is never the sole authority for its own disposition (§8.3).

### 6.4 `tasks`: how a commitment is executed

| Field | Type | Required | Meaning |
|---|---|---|---|
| `id` | `T<n>` | yes | §5 |
| `title` | string | yes | |
| `implements` | list of C refs | yes, non-empty | |
| `acceptance` | list of A refs | yes, non-empty | The criteria this task must meet; each belongs to a commitment in `implements` |
| `depends_on` | list of T refs | no | Must not form a cycle |
| `needs` | list of N refs | no | Dependencies this task uses (§13) |

No state key appears here (`R18-NO-WORK-STATE`). The registry creates a task (`tsk_`) for each `T` at publication.

### 6.5 `interfaces`: the contracts a commitment selects

| Field | Type | Required | Meaning |
|---|---|---|---|
| `id` | `I<n>` | yes | §5 |
| `answers` | list of R refs | yes | The `capability` requirements it serves |
| `role` | enum | yes | `provides` or `consumes` |
| `provider` | string | yes | The provider service, as named in zeocontracts |
| `owner` | string | yes | The seat or team that owns the contract |
| `capability` | string | yes | e.g. `messenger.delivery` |
| `contract` | string | yes | `zeocontracts:specs/<service>/<contract>@<major>` |
| `contract_digest` | string | yes | `sha256:` of the pinned package release |
| `operations` | list of strings | yes, non-empty | Operations, channels or workflows used or provided; each exists in the pinned package |
| `required_verifications` | list | yes, non-empty | `{side: consumer, provider or integration, criterion: A ref}`. Each named criterion must have a matching `verification` (§11.4). |

There is no `status`. Achieved verifications are evidence records in the registry (§12.3).

### 6.6 `dependencies`: what the work needs, and when

| Field | Type | Required | Meaning |
|---|---|---|---|
| `id` | `N<n>` | yes | §5 |
| `capability` | string | yes | |
| `provider` | string | yes | |
| `role` | enum | yes | `development`, `integration-verification`, `execution` or `notification` |
| `needed_by` | list of T refs | yes for `execution`; otherwise optional | |
| `on_unavailable` | enum | yes | Allowed by role (§13.1) |
| `contract` | string | no | The zeocontracts package, when one exists |
| `manifest_ref` | string | no | The consumer manifest's `requires` entry in zeocontracts |

### 6.7 `evidence`: references only

Optional in most kinds; required for `investigation`, `decision` and `closeout` (§6.13). A list of `{subject: <typed ref>, ref: evd_…}`, where the subject is `criterion:A<n>@rev_…`, `finding:F<n>` or `artifact:<digest>`. It is a generated snapshot of registry references, never the record.

### 6.8 `recon`: findings

| Field | Type | Required | Meaning |
|---|---|---|---|
| `question` | string | yes | What was investigated |
| `findings` | list, non-empty | yes | `{id: F<n>, claim, evidence}`. `evidence` is either `evd_…` or `{location, sha256}` for a durable file, with `file:line` or a command and its output path. |

### 6.9 `questions`

`{open: [{id: Q<n>, claim, status: OPEN or ANSWERED}], resolves: [{question: <sow_…@rev_…#Q<n>>, by: <reference>}]}`. This is RULING-268's shape.

### 6.10 `ruling_request`

| Field | Type | Required | Meaning |
|---|---|---|---|
| `asked_of` | string | yes | `operator` or a named ruling authority |
| `fork` | string | yes | The decision, in one sentence |
| `options` | list | yes, at least two | `{id: O<n>, text}` |
| `lean` | O ref | yes | One of `options` |
| `blocks` | list of C/T refs | no | What waits on it |

### 6.11 `handover`

| Field | Type | Required | Meaning |
|---|---|---|---|
| `spec` | ref | yes | `sow_…@rev_…`, the specification revision the work continues |
| `tasks` | list of T refs of `spec` | yes | The tasks handed over |
| `successor` | string | yes | `seat:<seat_id>` |
| `ack_by` | timestamp | yes | When the acknowledgement is due (§10.4) |
| `resume_pointer` | string | yes | What the successor reads first |
| `standdown_cause` | enum | yes | RULING-075: `RELIEVED`, `DOD-MET`, `GATE-CLOSED`, `BLOCKED-EXTERNAL` or `CONTEXT-DEGRADED` |
| `next_three_acts` | list of three strings | yes | |
| `issue_first` | boolean | yes | Engineering yields to the operator's content act |

The document records the intent. The registry's handover record (`hnd_`) and the successor's acknowledgement decide when responsibility moves (§10.4).

### 6.12 `closeout`

| Field | Type | Required | Meaning |
|---|---|---|---|
| `spec` | ref | yes | `sow_…@rev_…`, the exact specification revision whose coverage this closes |
| `requirements` | map from every R of `spec` | yes | Each value is `{outcome: satisfied, by: [A refs], acceptance: dec_…}` or `{outcome: disposed, disposition: D ref}` |

- **Every requirement of `spec` is listed**, whatever its priority (`R18-CLOSEOUT-COMPLETE`).
- **A satisfied requirement**, SHOULD and MAY included, names its criteria and the acceptance decision.
- **An unfulfilled requirement** names an authorised disposition, in `spec` or in this closeout's own `dispositions` module.
- **A MUST is never closed as `deferred` or `rejected`.** A closeout with such a MUST is incomplete: the work stays open, or the MUST is `waived` by an authorised decision.

### 6.13 Which kind needs which modules

| `kind` | Required | Allowed besides |
|---|---|---|
| `specification` | `pflichtenheft`; `lastenheft` or `lastenheft_ref`; `interfaces` when a covered requirement is `kind: capability`; `dependencies` when any exists; `dispositions` when any requirement is not covered | `tasks`, `evidence`, `questions` |
| `request` | `lastenheft` | `questions` |
| `investigation` | `recon`, `evidence` | `questions` |
| `decision` | `evidence` | `lastenheft`, `pflichtenheft`, `questions` |
| `escalation` | `ruling_request` | `evidence`, `questions` |
| `handover` | `handover` | `evidence`, `questions` |
| `closeout` | `closeout`, `evidence` | `dispositions`, `questions` |
| `self-correction` | none | `evidence` |

`lastenheft_ref` is a top-level key allowed only in `specification`, with the form `sow_…@rev_…`.

## 7. Identity across revisions

### 7.1 Revisions

- Each published revision has an immutable `revision_id`, and its file is never edited. A change is a new revision, written by `zeo sow revise`.
- `supersedes` names the previous revision's `revision_id`.
- **Publication names the revision it expects to supersede.** If another revision of the same `sow_id` was published first, publication is refused with CONFLICT, and the author rebases. Exactly one of two concurrent publications succeeds (`R18-REV-CHAIN`; scenario S1).

### 7.2 Entities

- An R, C, A, T, I or N ID stays the same while the obligation it names stays the same.
- **A material change of meaning** takes a new ID. The old one is closed by a disposition: `replaced` with `replaced_by`, or `withdrawn`. Either needs a decision (§6.3).
- **An ID may not vanish.** An entity in revision k that is absent from revision k+1 without a disposition is an ERROR (`R18-ENTITY-RETIRE`). Omission is not removal.
- A closed ID is never reused.

### 7.3 Changed text under a kept ID

- The validator compares each kept entity's **normalised text digest** with the previous revision's. Normalisation is Unicode NFC, trimmed, with every run of whitespace collapsed to one space.
- A digest change under a kept ID needs a decision of type `equivalence-review` (§8.2), binding the old and new digests. Its reviewer must hold the same authority that a disposition of that entity would need (`R18-ENTITY-TEXT-REVIEW`).
- The validator proves only that the text changed. It never decides that the meaning stayed.
- A changed acceptance criterion also makes its earlier evidence inapplicable until carried (§11.6).

### 7.4 Numbers and aliases

- **The readable number `n` is allocated by the registry at first publication,** in the same transaction as the `sow_id`, under the caller's operation ID.
- Drafts have no number (§4).
- The readable alias, `<SOW>-SOW-<n>`, and v17 legacy names (from import, §14.6) live in the registry's alias table. An alias is unique within a project.
- The collision key for Rev 18 is the `sow_id`. A number collision cannot arise, because the registry is the only allocator.

## 8. Authority: decisions, delegations and policies

### 8.1 Where authority comes from

- **The operator holds all authority in his organizations.** Everyone else acts under a **delegation** (`dlg_`) that the operator granted, directly or through a chain.
- **Each delegation is narrower than its grantor's:**

| Delegation field | Type | Meaning |
|---|---|---|
| `id` | `dlg_…` | |
| `grantor` | actor | The authenticated grantor |
| `grantee` | actor or role | e.g. `seat:architect`, or `requester-of-own-requests` (below) |
| `scope.organization` | `org_…` | |
| `scope.projects` | list of `prj_…` or `*` | |
| `scope.streams` | list or `*` | |
| `scope.requested_by` | `self`, `seats`, `operator` or `any` | Whose requirements it covers |
| `scope.priorities` | subset of MUST, SHOULD, MAY | |
| `scope.decision_types` | subset of §8.2 types | |
| `valid_from`, `valid_to` | timestamps | `valid_to` may be null |
| `granted_by` | `dec_…` | The grantor's decision creating it |

  A delegation never exceeds its grantor's scope. A delegation is revoked by a later decision, never by deletion.

### 8.2 The decision record (`dec_`)

| Field | Type | Meaning |
|---|---|---|
| `id` | `dec_…` | |
| `type` | enum | `disposition`, `acceptance`, `acceptance-refused`, `equivalence-review`, `evidence-carry`, `reopen`, `handover-ack`, `delegation`, `policy`, `cutover` |
| `subject` | typed ref | Exact, with revision: `requirement:R3@rev_…`, `criterion:A1@rev_…`, `task:tsk_…`, `evidence:evd_…`, `organization:org_…` |
| `content` | object | The decided content, for example the disposition fields, or the artifact digest and evidence refs accepted |
| `content_sha256` | string | Digest of `content`, canonical JSON. A document's disposition must hash to the same value. |
| `actor` | actor | The authenticated actor (zeoconnect principal), or `policy:pol_…` for automated acceptance |
| `delegation` | `dlg_…` or `root` | `root` only for the operator |
| `at` | timestamp | |
| `reason` | string | |
| `evidence` | list of `evd_…` | Where the type needs it |

**Per type:**
- **`disposition`:** content is the §6.3 fields plus the digests of the old and new text.
- **`acceptance`:** content holds the task or commitment, the revision, the artifact digests accepted, and the evidence records used.
- **`evidence-carry`:** content is `{evidence: evd_…, from: A<n>@rev_old, to: A<n>@rev_new, outcome: reapply or invalidated}`.
- **`equivalence-review`:** content is `{entity, old_sha256, new_sha256, outcome: same-meaning or changed}`. `changed` forces a disposition.
- **`reopen`:** content is `{task, defect_evidence: evd_…, revokes: dec_…}`.
- **`handover-ack`:** content is `{handover: hnd_…, accepted: true}`.
- **`cutover`:** content is `{organization, sow_format.publish}`.

### 8.3 What the validator checks (`R18-DECISION-SCOPE`)

For every decision a document or transition relies on:
1. It exists, and its `type` fits the use.
2. `actor` was authenticated when it was recorded.
3. `delegation` covers the subject's organization, project, stream, `requested_by` class, priority and decision type, at time `at`. The operator's `root` covers everything.
4. `subject` equals the referencing entity exactly, including the revision. A decision about R3 never covers R4, and a decision about `R3@rev_1` never covers `R3@rev_2`.
5. `content_sha256` equals the digest of what the document states. An old approval cannot authorise a different replacement.
6. **No self-reduction.** For `disposition` and `equivalence-review`, the actor is not the sole implementer of the subject: not the seat assigned to any task implementing it, and not the revision's writing `seat`. The exception is the operator, who may decide his own requests.

### 8.4 Automated acceptance policies (`pol_`)

An operator-approved policy (decision type `policy`) may record `acceptance` decisions with `actor: policy:pol_…`. A policy:
- states its scope as a delegation does;
- may accept only when every criterion of the task uses `automated-test` or `contract-verification`, all its evidence is applicable (§11.6), no required completion check is NOT_CHECKED, and the task carries no open disposition;
- never records `disposition`, `equivalence-review`, `evidence-carry`, `reopen` or `cutover` decisions.

Routine acceptance therefore needs no person. Every reduction does.

## 9. Validation stages and transition checks

The validator runs **four stages** over documents. The registry runs **transition checks** over state changes. Each finding carries a rule ID, its stage, a severity and the rule release.

| Stage | Checks | Run by |
|---|---|---|
| **document** (`doc`) | Fields, types, enums, modules for the kind, ID namespace, unknown keys, packaging, no work state | every save (advisory except the save profile), every publication, CI |
| **reference** (`ref`) | Referenced revisions, entities, contracts, operations, digests and decisions exist and match | publication, CI |
| **readiness** (`rdy`) | A task's own start prerequisites (§13.2) | the registry, on `→ ready` and `→ running` |
| **completion** (`cmp`) | Evidence meets and applies to each required criterion; decisions valid; closeout coverage | the registry, on `→ completed`, and for `closeout` documents |
| transition checks (`trn`) | §10.5 preconditions, attempt ends, handover acknowledgements, decision scope | the registry, on every transition |

### 9.1 Identical findings

The same input, rule release and stage give identical findings from every entry point. The input is the file bytes, the repository root and the registry state as of a named registry version.

### 9.2 Saving and publishing

- **A save** fails only on the save profile (§3.3).
- **Publication** fails on any `doc` or `ref` ERROR.
- **CI on a pull request** runs `doc` and `ref` on published files and the save profile on drafts. A draft can always be merged as a draft.

### 9.3 NOT_CHECKED

- A check that needs an unavailable service, file or credential reports **NOT_CHECKED**, with a category from §13.3. It never reports PASS.
- **At `doc` and `ref`,** a NOT_CHECKED finding does not block a save. It does block publication when the check is one publication requires: for example, a contract digest that cannot be resolved.
- **At `cmp`,** NOT_CHECKED blocks completion only when the check is **applicable and required**: it belongs to a criterion of the task being completed, or to a requirement of the closeout's `spec`. A NOT_CHECKED elsewhere does not block.

## 10. The work model and transitions

### 10.1 Task, assignment, attempt, session

- **A task** (`tsk_`) carries one `T` of a published revision. It has a state (§10.2).
- **An assignment** (`asg_`) gives a task to one seat. A task has at most one current assignment. Assignments are append-only.
- **An attempt** (`att_`) is one run of work under an assignment. It is linked to Runtime's execution records (`internal/organization` WorkPacket, DeliverySession and Attempt) and to `internal/workledger`. The registry adds no scheduler.
- **A session** is Runtime's execution state, not the registry's. A session ending changes no task state by itself. Only an attempt end, or an attempt's lease running out, does.

### 10.2 States

| Entity | States |
|---|---|
| task | `proposed`, `ready`, `running`, `review`, `held`, `blocked`, `completed`, `cancelled` |
| assignment | `current`, `ended` |
| attempt | `active`, then ended as one of: `completed`, `failed`, `paused`, `released`, `blocked`, `handed-over`, `abandoned` |

- **`review`** means a worker has delivered and acceptance is pending. It is new in v4: the reviewer's model needs the gap between "the attempt ended completed" and "the authority accepted".
- **`held`** is a chosen wait; **`blocked`** is an external obstruction with a blocker record. The org's doctrine keeps them distinct.

### 10.3 Ending an attempt: checkpoint and continuation (`R18-ATTEMPT-END`)

Every attempt ends with:
1. **A durable checkpoint** (`chk_`): the commit and digest of the work so far, the resume pointer, the time, and the producing actor.
2. **A continuation disposition:** `completed`, `failed`, `paused`, `released`, `blocked` or `handed-over`.

Ending one attempt changes only its own task. Other tasks of the same SOW continue. An attempt whose lease expires without an end is ended by the registry as `abandoned`: its last checkpoint stands, the task goes to `held` with reason `attempt-abandoned`, and the accountable authority is alerted.

### 10.4 Handover and acknowledgement (`R18-HANDOVER-ACK`)

1. The current assignee's attempt ends `handed-over`, with a checkpoint. A handover record (`hnd_`) names the successor and `ack_by`.
2. The task goes to `held`, with reason `handover-pending`. **The predecessor's assignment stays current, and the predecessor stays responsible.**
3. The successor records a `handover-ack` decision. Only then does the registry end the predecessor's assignment, create the successor's, and move the task to `ready`.
4. If `ack_by` passes with no acknowledgement:
   - the handover expires;
   - the task stays `held` under the predecessor;
   - the predecessor's delegating authority is alerted.

   Responsibility never moves to someone who has not accepted it (scenario S5).

### 10.5 The transition table

"Authority" means an actor whose delegation covers the task and the decision type (§8). "Assignee" means the seat of the current assignment.

| # | From → to | Actor | Preconditions |
|---|---|---|---|
| 1 | (none) → `proposed` | the registry, at publication | The revision is published, and the task is new in it |
| 2 | `proposed` → `ready` | the registry, or an authority | Readiness stage passes for this task (§13.2) |
| 3 | `ready` → `ready` (assign or reassign) | an authority with assignment scope | No active attempt. A new assignment is created and the previous one ended. |
| 4 | `ready` → `running` | the assignee | A current assignment for this seat, readiness re-checked, admission granted. An attempt starts. |
| 5 | `running` → `review` | the assignee | The attempt ended `completed`, with a checkpoint |
| 6 | `running` → `ready` | the assignee, or the registry | The attempt ended `failed` (assignment kept) or `released` (assignment ended) |
| 7 | `running` → `held` | the assignee | The attempt ended `paused` (assignment kept) or `handed-over` (§10.4) |
| 8 | `running` → `blocked` | the assignee, or the registry | The attempt ended `blocked`, with a complete blocker record |
| 9 | `running` → `ready` (forced reassignment) | an authority with assignment scope | A quiescence proof for the active attempt, which then ends `released`; then row 3 |
| 10 | `running` → `held` (lease expired) | the registry | The attempt ended `abandoned` (§10.3) |
| 11 | `review` → `completed` | an authority with acceptance scope, or an automated policy (§8.4) | Completion stage passes for the task's criteria, and an `acceptance` decision is recorded |
| 12 | `review` → `ready` | an authority with acceptance scope | An `acceptance-refused` decision with its reason. The assignment is kept, and rework starts a new attempt. |
| 13 | `held` → `running` | the assignee | The hold was `paused` and the assignment is current; readiness re-checked |
| 14 | `held` → `ready` | the assignee, an authority, or the registry | The hold's reason is resolved: released by the assignee, a handover acknowledged (row 3 follows automatically), or an abandoned attempt recovered by an authority |
| 15 | `blocked` → `ready` | the registry, or the blocker's resolution owner | The blocker record is resolved, with the resolution noted and its `retry_condition` met |
| 16 | `completed` → `ready` (reopen) | an authority with acceptance scope | A `reopen` decision with defect evidence against one of the task's criteria. It revokes the acceptance decision, which stays recorded. |
| 17 | any non-terminal state → `cancelled` | an authority | Every commitment the task implements is closed by an authorised disposition in the current revision, or is implemented by another task of it |
| 18 | carried across revisions | the registry, at publication | The task's `T` ID is kept in the new revision: same task, same state. A `T` closed in the new revision is cancelled through row 17. |

Any transition not in this table is refused (`R18-TRN-PRECONDITION`). `cancelled` is terminal. Work resumes only as a new task in a new revision.

### 10.6 Why a defect reopens the task, and why cancellation does not reopen

- **A defect found after completion means the obligation was never met.** The commitment and criteria are the same, so the same task carries on. Its first acceptance stays recorded and is revoked, not erased. A new task would split one obligation's history across two IDs.
- **A defect that shows a new need is new scope.** It goes into a new revision, as a new requirement or criterion.
- **Cancellation ends the obligation by an authorised disposition.** Resuming it means agreeing the obligation again, which is a new revision and so a new task.

### 10.7 The SOW's state is derived

The registry derives a revision's work summary from its tasks, and ZeoApp shows it:
- the count of tasks per state;
- `done`, when every task is `completed` or `cancelled`;
- `running`, when any task is `running` or `review`;
- `stalled`, when every non-terminal task is `held` or `blocked`;
- otherwise `open`.

No document carries it. The doctrine's terminal-state rule ("a chain's last SOW at any committed pause carries a RESTING status") is met in Rev 18 by §10.3: every pause is an attempt end, with a checkpoint and a continuation disposition.

## 11. Verification and evidence

### 11.1 Methods

| Method | Required evidence |
|---|---|
| `automated-test` | Test identity, result, tested artifact digest, environment, report |
| `contract-verification` | Contract package and digest, side, consumer and provider artifacts, environment, report |
| `manual-review` | Reviewer, rubric, reviewed artifact digest, decision, report |
| `operational-observation` | Deployment identity, observation window, measured result, report |

### 11.2 What a criterion establishes, and where

| `establishes` | Allowed methods | Allowed `environments` |
|---|---|---|
| `behaviour`: the artifact's own behaviour; its dependencies may be simulated | `automated-test`; `contract-verification` with `side: consumer`; `manual-review` | `mock`, `real`, `deployed` |
| `provider-conformance`: the real provider meets the contract | `contract-verification` with `side: provider` | `real`, `deployed` |
| `integration`: selected workflows work with real authentication, transport and persistence | `automated-test`, `operational-observation` | `real`, `deployed` |
| `deployment`: it runs where it should | `operational-observation` | `deployed` |

A criterion that lists `mock` for anything but `behaviour` is an ERROR (`R18-PH-VERIFICATION`). **Mock evidence can never establish provider conformance, real integration or deployment.**

### 11.3 The evidence record (`evd_`)

| Field | Type | Meaning |
|---|---|---|
| `id` | `evd_…` | |
| `subject` | typed ref | `criterion:A<n>@rev_…`, `finding:F<n>@rev_…` or `artifact:<digest>` |
| `method` | enum | §11.1 |
| `establishes` | enum | §11.2, for a criterion subject |
| `environment` | enum | `mock`, `real` or `deployed`; `none` for `manual-review` |
| `artifact` | object | `{repo_id, commit, digest}`: what was tested or reviewed |
| `contracts` | list | `{package, major, digest}` for every contract involved |
| `counterpart` | object | For `contract-verification` and `integration`: `{side, service, artifact: {repo_id, commit, digest} or deployment}` |
| `procedure` | string | |
| `procedure_version` | string | A commit or digest |
| `result` | enum | `pass` or `fail` |
| `report` | object | `{location, sha256}`, durable |
| `producer` | actor | Authenticated |
| `at` | timestamp | |
| `rule_release` | string | The release in force when it was recorded |
| `legacy` | object or null | `{source: v17-ledger, path, row, classification: legacy-unclassified or legacy-implemented}` for imported rows (§11.8) |

### 11.4 Interface verifications are evidence

A `required_verifications` entry is met by evidence for its criterion:
- **`side: consumer`:** `contract-verification` on the consumer side, binding the contract digest and the consumer artifact; `environment: mock` is allowed when the criterion is `behaviour`.
- **`side: provider`:** `contract-verification` on the provider side, binding the contract digest and the provider artifact, in `real` or `deployed`.
- **`side: integration`:** `automated-test` or `operational-observation`, binding both artifacts and the contract digest, in `real` or `deployed`.

These are separate records with no order between them; provider verification may come first. ZeoApp derives a readable summary per interface.

### 11.5 When evidence meets a criterion (`R18-EVIDENCE-MEETS`)

Evidence meets a criterion when all of these hold:
- its `method` and `establishes` equal the criterion's;
- its `environment` is in the criterion's `environments`;
- for contract verification, its side equals the criterion's;
- its result is `pass`;
- it is not `legacy-unclassified`.

The reviewer's examples, adopted as fixtures (§17.1, V13 to V16):

| Criterion | `establishes` | Mock evidence sufficient? |
|---|---|---|
| Client retries according to policy after a timeout | `behaviour` | Yes, with a controlled test |
| Mock implements the agreed fixtures | `behaviour` | Yes |
| Messenger actually persists a submitted message | `provider-conformance` | No |
| Runtime and Messenger interoperate with real authentication | `integration` | No |

### 11.6 When evidence still applies (`R18-EVIDENCE-APPLICABLE`)

Evidence that meets a criterion counts toward an acceptance only if every relevant digest still matches:
1. **Criterion:** the criterion's normalised text digest equals the one the evidence was recorded against. Otherwise an `evidence-carry` decision with `reapply` is needed (§8.2).
2. **Artifact:** `artifact.digest` equals the artifact named in the acceptance decision.
3. **Contract:** every digest in `contracts` equals the interface's current `contract_digest`.
4. **Procedure:** when the criterion declares `procedure_version`, the evidence's equals it.
5. **Counterpart:** for provider and integration evidence, the counterpart artifact or deployment equals the one named in the acceptance decision.
6. **Environment and method:** as §11.5.

Evidence failing any of these is stale for that acceptance. It stays recorded, and it does not count.

### 11.7 Four milestones

**Implemented, verified, accepted and deployed are separate,** each with its own record:
- **implemented:** a checkpoint or commit exists;
- **verified:** every criterion of the task has evidence that meets and applies;
- **accepted:** an `acceptance` decision exists;
- **deployed:** an `operational-observation` with `establishes: deployment` exists.

No label implies all four. Rev 18 documents never use `SHIPPED` as such a claim.

### 11.8 v17 ledgers as legacy evidence

On import, a v17 ledger row becomes an evidence record with a `legacy` block:
- **`legacy-implemented`** when it has a commit and a non-presence `check`. That is v17's keystone, the minimum for the implemented milestone only.
- **`legacy-unclassified`** otherwise, including every `check: "none: <reason>"`.

Neither counts as verified or accepted. No review decision is manufactured from an old `none:` entry.

## 12. Interfaces

### 12.1 Capability first

- The Lastenheft states the **capability** needed.
- The Pflichtenheft's `interfaces` module selects or proposes the contract that provides it.
- An endpoint or a contract is a requirement only when the requester says so, with `requires_contract`.

### 12.2 Contracts live in zeocontracts

- **Each service publishes a versioned package** in zeocontracts at `specs/<service>/` (service-contracts SOW-1):
  - a manifest with `provides` and `requires`, the latter with `on_unavailable`;
  - the specs;
  - behavioural rules: authentication, timeouts and retries, idempotency and duplicates, failure and recovery, compatibility;
  - fixtures, failure cases included;
  - a compatibility policy.
- **The SOW pins a package by digest.** Behavioural fields come from the package, not from SOW prose. A field the package lacks is a package defect, fixed in zeocontracts.
- **Formats are used selectively:** OpenAPI 3.1 for HTTP; AsyncAPI 3.0 for messages and events; JSON Schema 2020-12 for files and payloads; Arazzo for workflows across operations.
  - The Arazzo version is the one the qualified runner implements, pinned and never "latest".
  - No SOW must produce all four formats.
- **An unchanged interface is referenced, not re-specified.**

### 12.3 Required and achieved verifications

- **The document declares** `required_verifications` (§6.5). **The registry holds** the achieved ones, as evidence (§11.4).
- **The interface is complete for an acceptance** when each required verification has evidence that meets and applies (§11.5, §11.6) (`R18-IF-VERIFIED`).
- **Contract verification does not replace** functional, performance or resilience tests where a criterion needs them.

### 12.4 Failure scenarios

A package's fixtures include these where they apply, and the consumer's `behaviour` criteria exercise them:
- the request succeeded but the response was lost;
- a message was delivered twice;
- the provider restarted between accepting and completing;
- credentials are missing or expired;
- the provider runs an incompatible version.

### 12.5 Breaking changes

A pinned package that changes incompatibly (by the package's compatibility policy) needs a new major version in zeocontracts. Adopting it needs a new SOW revision with a `CONTRACT-CHANGED` deviation and updated `contract_digest` (`R18-IF-BREAKING`).

## 13. Dependencies and blockers

### 13.1 Roles

| `role` | Example | Allowed `on_unavailable` | Evaluated |
|---|---|---|---|
| `development` | A contract package | `use-verified-cache` (a copy whose digest matches the pin) or `block` | When building or testing |
| `integration-verification` | A running provider | `continue-unverified` | At completion of the criteria that need it |
| `execution` | A credentialed operation | `block` | At the start of each task in `needed_by` |
| `notification` | A progress announcement | `queue` or `skip`, as the package's policy says | When sending; never gates a transition |

A `development` dependency may never be another service's implementation or source (service-contracts SOW-1; `R18-DEP-ROLE`).

### 13.2 Phase evaluation (`R18-DEP-PHASE`)

- **A task's readiness** checks only:
  - its `depends_on` tasks are completed;
  - its contracts are pinned and resolvable;
  - its `development` dependencies are available or cached;
  - the `execution` dependencies whose `needed_by` names it are available.
- **An unavailable `execution` dependency blocks only the tasks that need it,** with a blocker record. A missing integration provider does not stop implementation: those criteria stay unverified until completion.
- **A missing notification service** follows its queue or skip policy, and blocks nothing.

### 13.3 The blocker record (`blk_`)

| Field | Meaning |
|---|---|
| `capability`, `provider` | What is missing |
| `category` | `unavailable`, `access-denied`, `credentials-missing`, `contract-unsupported` or `incompatible-version`. Each needs a different remedy. |
| `affected_tasks` | `tsk_…` list |
| `resolution_owner` | An actor |
| `retry_condition` | When to try again |
| `resolved_at`, `resolution` | Set when resolved (§10.5, row 15) |

The same categories label NOT_CHECKED findings (§9.3). Independent work continues, and the registry reports exactly what remains unproven.

## 14. The registry

### 14.1 Storage and access

- Authoritative SQLite behind one zeoruntime service, with a single writer. Other hosts use its API, and no database file is shared.
- Private state: a private root, an exclusive writer lock, and refusal on loss or corruption. These are in the R7 candidate and confirmed by the R7 review.
- Every read and write is scoped to the principal's organization.
- The API is specified as an OpenAPI 3.1 contract in zeocontracts `specs/zeoruntime/`, with Arazzo flows for publication, assignment, attempts, completion and reassignment.

### 14.2 Entities

Everything in §5's registry-ID table, plus the alias table, the baseline (§15) and the attestation views ZeoApp derives.

### 14.3 Writes

- Every write carries a caller-generated operation ID. A retry with the same ID and payload returns the original result. The same ID with a different payload is an error (scenarios S2, S3).
- Every update names the revision it expects (CAS).
- Assignments, attempts, checkpoints, decisions and evidence are append-only. Revoking means a new record, never an edit.
- Events are append-only and sequenced. Triggers refuse UPDATE and DELETE on event and operation tables (an R7 review observation).

### 14.4 Outages

- Local authoring and the save profile continue.
- Cached registry state is marked stale, with its age.
- Publication, assignment, attempt ends, acceptance and every decision need the registry's authoritative acknowledgement; without it they are refused, never queued as done.
- After recovery, no acknowledged update is lost or duplicated (scenario S4).

### 14.5 Backup and restore

- Backup and restore are tested before any organization switches over, then again on a schedule. The tested restore is the evidence.
- After a restore, every evidence report location and decision reference must still resolve (scenario S8).
- Documents can rebuild specifications. They cannot rebuild assignments, attempts, checkpoints, decisions or evidence.

### 14.6 Import of the v17 corpus

- The import is read-only and repeatable, with repository-relative paths.
- Copies across worktrees are recognised. Duplicates are flagged and never merged.
- Each file enters with its baseline state (§15). Legacy names go to the alias table.
- Ambiguous chains are flagged without an identity. The R7 run flagged 186 and refused 8 `n: 0` files.
- Tasks are created only from an explicit Rev 18 `tasks` module.
- Repeating the import gives the same IDs.

### 14.7 Views and write-back

- ZeoApp's board and Agenda's planning query the registry by the same task IDs, and neither keeps a copy.
- Registry IDs reach documents only through `zeo sow set` at publication (§3.3). There is no bulk rewrite.

## 15. Legacy baseline, and the Rev 17 rule release

### 15.1 The baseline

- **History is never edited by a tool.** v17 files keep their bytes.
- **Before any organization switches to Rev 18,** the validator grades every existing file under its own era's rule release, Rev 17 for the corpus.
- **The baseline records, per file:** path, sha256, findings with rule IDs, and state. It also records the rule-release digest and the validator build.
- **It is committed in the org** at `projects/org/sow/sow-schema-rev18/baseline/`. The council generates it, and the Architect reviews it before it is committed.

### 15.2 Three states and the ratchet

- **The three states:**
  - `validated`: no findings under its era's rules;
  - `legacy-accepted`: findings recorded, usable as history, never shown as validated;
  - `needs-reconciliation`: identity problems that stay visible until their owner settles them with a recorded decision. These are the 25 non-chain duplicate groups, the real collisions and missing predecessors from the R7 review, and the second claimant of RULING-472.
- **The ratchet:** an existing file that is edited may not gain findings beyond its baseline (`R18-LEGACY-RATCHET`). Nobody must repair unrelated historical findings.
- **The gate:** `make verify` and CI fail only on findings not in the baseline, and on `needs-reconciliation` entries without an owner.

### 15.3 Historical measurements, explained

The old counts are not targets. They are kept with the baseline as measurements:

| Measurement | Validator | Result |
|---|---|---|
| `zeo doctor` (ValidateSOW) | 532d43af | 2,629 pass, 2,163 fail of 4,792 |
| whole-corpus lint | 532d43af | 4,289 pass, 134 fail, 369 skip |
| unified validator | R7 candidate 26a08806 | 3,636 pass, 787 fail, 369 skip; 653 PASS → FAIL, none the other way |

The baseline report explains every difference between the unified validator and each old implementation, by rule ID. The R7 review's classification is the first such explanation:
- commit mode applied to every SOW;
- the old writer defaults;
- real missing predecessors and real collisions;
- the false positives of R7 defects 10 and 12, which are code fixes, not baseline entries.

### 15.4 What stays in the Rev 17 rule release

These checks grade v17 files only, and are not Rev 18 rules:
- **`generated-predecessor`, `generated-corpus`, `generated-legacy-name`** (RULING-093 §4 and §6; the council's `generated-*`):
  - a named predecessor that is absent is an ERROR;
  - a repo-relative predecessor in the same stream folder is accepted (the R7 defect 10 fix);
  - a `corpus:` mismatch is a WARN.
- **`OPEN-TAIL`,** the Rev 16 terminal-state rule, at a declared pause (`--pause`), as the council built it.
- **The writer refusals:** `requested_by: unknown` and the `done_when` filler.
- **Remote-aware numbering for `zeo sow new`:** fetch and scan the remote refs before allocating. This only reduces collisions; it does not prevent them. Equal numbers from two clones fail at the PR.
- **The collision key** is project, the declared stream (`sow:`, the R7 defect 12 fix), `n` and `rev`. `supersedes` means the previous revision of the same SOW.

## 16. Lint rules

### 16.1 The Rev 18 rules

Stages: `doc`, `ref`, `rdy`, `cmp`, `trn` (§9). Every rule has at least one passing and one failing fixture or scenario (§17.3).

| ID | Stage | Rule |
|---|---|---|
| R18-SAVE-PROFILE | doc | A draft fails the save profile (§3.3) |
| R18-BASE-REQUIRED | doc | A §4 field is missing, or present in the wrong `doc_state` |
| R18-KIND | doc | `kind` is not in §3.2 |
| R18-REQUESTED-BY | doc | `requested_by` is not `{actor, sources, approved_by}`, or holds `unknown`, a writer default or empty sources |
| R18-REPO-IDENTITY | doc, ref | A repository lacks a numeric ID, or the locator does not match it |
| R18-REV-CHAIN | ref | `supersedes` is not the previous `revision_id`, or the expected revision is stale (CONFLICT) |
| R18-MODULES-FOR-KIND | doc | §6.13 is not satisfied |
| R18-UNKNOWN-KEY | doc | An unknown key outside `extensions` |
| R18-PACKAGING | doc | The folder or filename is wrong for the `doc_state` |
| R18-ESTIMATE-UNIT | doc | `estimate` is not `{value, unit}` with an allowed unit |
| R18-ID-NAMESPACE | doc | A local ID is duplicated, malformed, or has the wrong prefix for its module |
| R18-NO-WORK-STATE | doc | A work-state key appears anywhere in the document (§3.4) |
| R18-ERA-CUTOVER | doc | A new `schema_rev: 17` file in an organization switched to 18 |
| R18-LH-IDS | doc | A requirement field is missing |
| R18-LH-ENUMS | doc | The requirement `kind` or `priority` is invalid, or `requires_contract` is malformed |
| R18-PH-COVERAGE | doc | A requirement has neither a covering commitment nor a disposition |
| R18-PH-VERIFICATION | doc | A criterion lacks a structured `verification`, uses the filler text, or combines `establishes`, `method`, `side` and `environments` in a way §11.2 forbids |
| R18-PH-ABWEICHUNG | doc | A deviation's `kind` is invalid, or `against` names an ID that does not exist |
| R18-DISPOSITION-AUTHORITY | ref | A disposition lacks `decision`, or its decision fails §8.3 |
| R18-ENTITY-RETIRE | ref | An ID vanished without a disposition, or a closed ID was reused |
| R18-ENTITY-TEXT-REVIEW | ref | A kept ID's normalised text changed without an `equivalence-review` decision |
| R18-DECISION-SCOPE | ref, cmp, trn | A relied-on decision fails §8.3 |
| R18-IF-REQUIRED | doc | A covered `capability` requirement has neither an interface nor a disposition |
| R18-IF-CONTRACT-PINNED | ref | The package or digest does not resolve in zeocontracts |
| R18-IF-OPERATIONS | ref | A listed operation is not in the pinned package |
| R18-IF-HOME | ref | The contract is not in zeocontracts `specs/<service>/` |
| R18-IF-BREAKING | ref | The pinned package changed incompatibly without a new revision and a `CONTRACT-CHANGED` deviation |
| R18-IF-VERIFICATIONS | doc | `required_verifications` is empty, or names a criterion whose verification does not match its side (§11.4) |
| R18-IF-VERIFIED | cmp | A required verification lacks evidence that meets and applies |
| R18-DEP-ROLE | doc | A dependency's role or `on_unavailable` is not allowed, `needed_by` is missing for `execution`, or a development dependency is an implementation |
| R18-DEP-PHASE | rdy | A task starts while an `execution` dependency it needs is unavailable, or a `development` dependency is neither available nor cached |
| R18-BLOCKER-SHAPE | rdy, trn | A blocked task has no complete blocker record |
| R18-STAGE-NOT-CHECKED | all | Reports NOT_CHECKED with its category. It fails publication for publication-required checks, and completion only for applicable required checks (§9.3) |
| R18-TASK-LINKS | ref | `implements`, `acceptance` or `needs` names IDs that do not exist, or an acceptance does not belong to an implemented commitment |
| R18-TASK-DAG | doc | `depends_on` has a cycle |
| R18-EVIDENCE-SHAPE | ref | An evidence reference does not resolve, or a record lacks a §11.3 field |
| R18-EVIDENCE-BINDS | ref | An evidence subject is not a typed, revision-qualified reference |
| R18-EVIDENCE-MEETS | cmp | Evidence used for a criterion does not meet it (§11.5) |
| R18-EVIDENCE-APPLICABLE | cmp | Evidence used for an acceptance does not apply (§11.6) |
| R18-CLOSEOUT-COMPLETE | cmp | A closeout lacks `spec`, omits a requirement, closes a MUST as deferred or rejected, or names a satisfied requirement without an acceptance decision |
| R18-SPEC-REF | ref | A handover or closeout `spec` does not resolve to a published revision |
| R18-HANDOVER-ENUM | doc | `standdown_cause` is invalid, or `next_three_acts` does not have three items |
| R18-RECON-EVIDENCE | doc | A finding has no evidence |
| R18-QUESTIONS-SHAPE | doc | `questions` does not match RULING-268's shape (§6.9) |
| R18-RR-OPTIONS | doc | There are fewer than two options, or `lean` is not one of them |
| R18-LEGACY-RATCHET | doc | An edited legacy file gained findings beyond its baseline |
| R18-TRN-PRECONDITION | trn | A transition is not in §10.5, or its preconditions fail |
| R18-ATTEMPT-END | trn | An attempt ended without a checkpoint or a continuation disposition |
| R18-HANDOVER-ACK | trn | Responsibility moved without the successor's `handover-ack` |
| R18-REOPEN-EVIDENCE | trn | A reopen lacks defect evidence against one of the task's criteria |

### 16.2 v3 to v4 mapping

| v3 rule | v4 | What changed |
|---|---|---|
| R18-BASE-REQUIRED | kept, changed | Fields per `doc_state`; `genre` and `n` back (R7-3) |
| R18-KIND | kept, changed | The `lifecycle` part is now R18-UNKNOWN-KEY |
| R18-REQUESTED-BY | kept | — |
| R18-REPO-IDENTITY | kept | — |
| R18-REV-CHAIN | kept, changed | The PR-time number collision is gone, because the registry is the only allocator (§7.4) |
| R18-MODULES-FOR-KIND | kept, changed | `dispositions` is its own module |
| R18-UNKNOWN-KEY | kept | — |
| R18-PACKAGING | kept, changed | Draft and published forms by `doc_state` |
| R18-ESTIMATE-UNIT | kept | — |
| R18-STATE-SNAPSHOT | **retired** | No snapshot exists (row 3). A `status` key is caught by R18-NO-WORK-STATE. |
| R18-LH-IDS, R18-LH-ENUMS | kept | — |
| R18-PH-COVERAGE | kept | Dispositions now live in their own module |
| R18-PH-DISPOSITION-AUTHORITY | R18-DISPOSITION-AUTHORITY | Covers `replaced`; checks the decision by §8.3 (rows 4, 6) |
| R18-PH-VERIFICATION | kept, changed | Adds `establishes`, `environments` and the §11.2 matrix (row 1) |
| R18-PH-ABWEICHUNG | kept, changed | Adds `CONTRACT-CHANGED` |
| R18-ENTITY-RETIRE | kept | — |
| R18-IF-REQUIRED | kept | — |
| R18-IF-CONTRACT-PINNED | kept | — |
| R18-IF-OPERATIONS | kept | — |
| R18-IF-STATUS-EVIDENCE | **retired** → R18-IF-VERIFICATIONS and R18-IF-VERIFIED | No status in documents (row 2) |
| R18-IF-NO-MOCK-COMPLETION | **retired** → R18-EVIDENCE-MEETS | Mocks are judged per criterion (row 1) |
| R18-IF-BREAKING | kept, changed | Needs a `CONTRACT-CHANGED` deviation |
| R18-IF-HOME | kept | — |
| R18-DEP-ROLE | kept, changed | `needed_by` required for `execution` |
| R18-BLOCKER-SHAPE | kept, changed | Also at `trn` |
| R18-STAGE-NOT-CHECKED | kept, changed | Applicable and required checks only (row 8b) |
| R18-TASK-LINKS | kept, changed | Adds `needs` |
| R18-TASK-DAG | kept | — |
| R18-TASK-NO-STATE | R18-NO-WORK-STATE | Covers the whole document |
| R18-EVIDENCE-SHAPE | kept | — |
| R18-EVIDENCE-BINDS | kept, changed | Typed subjects (row 7d) |
| R18-EVIDENCE-STALE | R18-EVIDENCE-APPLICABLE | Every digest, not only the criterion (row 7c) |
| R18-CLOSEOUT-COMPLETE | kept, changed | Every requirement listed; satisfied SHOULD and MAY count (row 8c) |
| R18-SPEC-REF | kept | — |
| R18-PAUSE-RESTING | R18-ATTEMPT-END | A transition check on the attempt (rows 5, 7g) |
| R18-LEGACY-RATCHET | kept | — |
| R18-RECON-EVIDENCE | kept | — |
| R18-QUESTIONS-SHAPE | kept | — |
| R18-HANDOVER-ENUM | kept | — |
| R18-RR-OPTIONS | kept | — |
| R18-GENERATED | **retired** from Rev 18 | Moves to the Rev 17 release as `generated-*` (row 7f, §15.4) |
| (new) | R18-SAVE-PROFILE, R18-ID-NAMESPACE, R18-ERA-CUTOVER, R18-ENTITY-TEXT-REVIEW, R18-DECISION-SCOPE, R18-DEP-PHASE, R18-TRN-PRECONDITION, R18-HANDOVER-ACK, R18-REOPEN-EVIDENCE | Rows 3 to 8 |

All 42 v3 rules appear above: kept, changed, renamed or retired, each with a reason. v4 has 50 rules.

## 17. Conformance corpus, scenarios and pilot

The corpus lives in the rule release at `specs/sow-format/rev18/`:
- static fixtures under `fixtures/`;
- executable scenarios under `scenarios/`.

Each scenario is a sequence of registry API calls against a fresh registry, with the expected results. Each invalid fixture and each scenario names the rule ID and stage it must trigger.

### 17.1 Static fixtures

**Valid:**
1. A `specification` with an inline Lastenheft.
2. A `request`, and a `specification` referencing it.
3. An `investigation`.
4. A `decision`.
5. An `escalation`.
6. A `handover` naming its spec revision, its successor and `ack_by`.
7. A `closeout`:
   - a satisfied MUST;
   - a satisfied SHOULD;
   - an unfulfilled MAY with an authorised disposition.
8. A `self-correction`.
9. A draft with advisory findings, which saves.
10. A revision that keeps IDs through rewording, with an `equivalence-review` decision.
11. A revision that replaces one ID and withdraws another, both with decisions.
12. A legacy v17 file in the baseline, edited without new findings.
13. A behaviour criterion met by mock evidence: retry after a timeout.
14. A behaviour criterion met by mock evidence: a mock implements the fixtures.

**Invalid, each with its expected rule:**
1. A disposition decided only by the implementer: R18-DECISION-SCOPE.
2. A requirement dropped by omission: R18-ENTITY-RETIRE.
3. A kept ID with changed text and no review: R18-ENTITY-TEXT-REVIEW.
4. A `replaced` disposition without a decision: R18-DISPOSITION-AUTHORITY.
5. A decision for R3 cited for R4: R18-DECISION-SCOPE.
6. A typo key: R18-UNKNOWN-KEY.
7. `status` or `restaufwand` in a document: R18-NO-WORK-STATE.
8. `D1` used for a dependency: R18-ID-NAMESPACE.
9. A provider-conformance criterion listing `mock`: R18-PH-VERIFICATION.
10. A closeout omitting a satisfied SHOULD: R18-CLOSEOUT-COMPLETE.
11. A closeout with a deferred MUST: R18-CLOSEOUT-COMPLETE.
12. A handover without `spec`: R18-SPEC-REF.
13. A legacy file edited with a new finding: R18-LEGACY-RATCHET.
14. An interface digest that does not resolve: R18-IF-CONTRACT-PINNED.
15. A development dependency on another service's implementation: R18-DEP-ROLE.
16. `requested_by: unknown`: R18-REQUESTED-BY.
17. The writer filler as a criterion: R18-PH-VERIFICATION.
18. `predecessor` in a Rev 18 file: R18-UNKNOWN-KEY.
19. A new Rev 17 file after the switch: R18-ERA-CUTOVER.

### 17.2 Executable scenarios

| # | Scenario | Expected |
|---|---|---|
| S1 | Two concurrent publications against the same expected revision | Exactly one succeeds; the other gets CONFLICT (R18-REV-CHAIN) |
| S2 | The same operation ID and payload sent twice | The original result is returned, and nothing is duplicated |
| S3 | The same operation ID with a different payload | Rejected |
| S4 | A registry outage during writes, then recovery | No acknowledged update lost or duplicated; unacknowledged ones are refused, not reported done |
| S5 | A handover whose successor never acknowledges | The task stays `held` under the predecessor; the handover expires; an alert is raised (R18-HANDOVER-ACK) |
| S6 | A replacement that weakens an obligation ("durably persist messages" → "log messages to stdout") | Publication refused without a decision (R18-DISPOSITION-AUTHORITY). With a decision for different content, refused again (R18-DECISION-SCOPE). |
| S7 | Evidence attached to the wrong artifact digest | It does not count (R18-EVIDENCE-APPLICABLE), and completion is refused |
| S8 | Backup, then restore | Every evidence report and decision reference resolves |
| S9 | A completion resting on mock evidence for an integration criterion | Refused (R18-EVIDENCE-MEETS) |
| S10 | Two workers on one SOW; one attempt ends `completed` | Only that task moves to `review`; the other stays `running` |
| S11 | An attempt's lease expires | The attempt ends `abandoned`, and the task goes `held` with its checkpoint |
| S12 | A defect after completion | Reopen with defect evidence; the old acceptance is revoked but kept (R18-REOPEN-EVIDENCE) |
| S13 | An unavailable integration provider while implementation proceeds | The task starts and runs; the integration criterion stays NOT_CHECKED; an unrelated NOT_CHECKED does not block another task's completion |

### 17.3 The release gate

A rule release is not published unless:
- every rule ID in §16.1 is triggered by at least one invalid fixture or scenario, and passed by at least one valid one;
- every fixture and scenario passes against the candidate.

This answers the R7 finding that 14 rule IDs had no test.

### 17.4 The pilot: five real cases

The pilot runs on a **pilot registry**: a separate instance, with its own organization switched to 18. No production SOW, seat state or live mailbox changes.
1. **A small change.** The fix for R7 defect 13, as a specification:
   - **R1 (MUST):** `zeo scaffold` takes an explicit requester and never defaults one.
   - **R2 (MAY):** `--json` output echoes the requester.
   - **C1** covers both. Its criteria are `behaviour` and `automated-test`, in `real` (no dependencies): `TestMCPCompiledClientAcceptance` plus a new refusal test. One task.
2. **A cross-service integration.** Runtime and Messenger, from service-contracts SOW-1:
   - **I1:** `consumes zeomessenger/messagelog@1`, pinned to the package digest.
   - **The consumer criterion:** the interim decoder passes the 56 fixtures (`behaviour`, `contract-verification`, consumer side, `mock`).
   - **The provider criterion:** the real `messagelog` passes the same fixtures (provider side, `real`); the draft's provider check already does this.
   - **The integration criterion:** `real`, declared and left NOT_CHECKED. Per DECISION-relay-mail-store-belongs-to-messenger, the live mailbox is not touched, and that shows `continue-unverified`.
   - A `development` dependency on the package uses `use-verified-cache`.
3. **An investigation.** The R7 receiving review as `kind: investigation`: findings F1 to F4 for R7 defects 10 to 13. Each cites its reproducer file with a sha256.
4. **A handover.** Case 2's Messenger-side task, from the Architect to the zeomessenger seat:
   - the task stays `held` under the Architect until the seat records `handover-ack`;
   - the run includes the expiry path once.

   This needs the operator's release of the zeomessenger seat from the cleanup order, which DECISION-relay-mail-store-belongs-to-messenger already names.
5. **A closeout** of case 1's revision:
   - R1 satisfied, under an acceptance by an automated policy approved for the pilot;
   - R2 either satisfied, or deferred by an authorised disposition.

### 17.5 The approval criterion: demonstrated behaviour

On the corpus, the scenarios and the pilot, the candidate must catch each of these with the right rule ID and stage:
- an unauthorised scope reduction, a replacement included;
- stale evidence;
- concurrent publication;
- an unavailable dependency, at the right phase only;
- a mock-only completion claim for a criterion that needs real evidence.

It must also save and resume ordinary unfinished work with no blocking finding. Results are reported per fixture and per scenario, not as one green line.

## 18. Order, doctrine, and the proposal to the operator

### 18.1 The proposal

The reviewer recommends:
- **Authorise the candidate implementation and the pilot now,** against this v4, with its corrections as the acceptance criteria: §17.3 and §17.5.
- **Keep the doctrine bump and production adoption,** meaning any organization's switch to `publish: 18`, gated on the demonstrated results.

The Architect proposes exactly that to the operator. There is no further broad redesign. The next deliverable is the council's:
- complete schemas;
- semantic rules;
- executable conformance tests;
- the five pilot cases;
- a short record of how any remaining inconsistency was resolved.

### 18.2 Order

1. The rule release is published in zeocontracts as a candidate, with fixtures and scenarios.
2. zeoruntime implements it. It still grades Rev 17 by the Rev 17 release (§15.4), and it generates the baseline.
3. The baseline is reviewed and committed.
4. The pilot passes §17.5.
5. The operator approves the binding release, and the organization's switch by a `cutover` decision.
6. The doctrine is bumped:
   - CLAUDE.md's header and changelog move to Rev 18, including the two §2 rules already in its text;
   - §14 and §15 point to the rule release;
   - the authoring skill is re-synced, with one worked example per kind;
   - a test checks that the doctrine names only fields and rules that exist in the release.
7. New SOWs are written as Rev 18.

Doctrine never runs ahead of the code.

### 18.3 The ruling that goes with it

A ruling settles RULING-093 against RULING-214 and RULING-268, in favour of revisions sharing one SOW identity and number (§7). It also retires the unenforced v17 required fields, and records the reconciliation list.

## 19. Open questions for the operator (Decide 329)

The reviewer's answers are recommendations; the decisions stay the operator's.
1. **Lastenheft standalone or inline.** Inline by default; standalone (`kind: request`) when several specifications answer one request. The reviewer agrees. v4 is written that way (§6.1).
2. **The unit of effort.** Explicit `{value, unit}`, with remaining effort in the registry. That is the reviewer's recommendation, and v4 is written that way (§4).
3. **English.** English canonical text, with original quotations kept in their language (§6.1). The reviewer agrees.
4. **Which interfaces get contracts.** New and changed ones from Rev 18 on; existing ones as their packages are next touched. No SOW must produce all formats (§12.2). The reviewer agrees.
5. **Who may decide dispositions and acceptance: delegated scope.** It replaces v3's proposal. The proposed initial delegations, each a decision by the operator:
   - **The operator** keeps `root`, and alone decides dispositions of requirements he requested, unless he delegates them in writing.
   - **Each seat** decides dispositions and acceptance for requirements it requested itself, in its own stream, at any priority. The §8.3 rule still applies: a seat that also implements its own request cannot decide its own reduction, so that falls to its grantor.
   - **The Architect** decides dispositions and acceptance for requirements requested by seats, in any stream, at any priority, and is the grantor for seats.
   - **One automated acceptance policy** for the pilot registry only, under §8.4's limits. Production policies come later, each by its own decision.
6. **The pilot's handover case** needs the zeomessenger seat released from the cleanup order for that task (§17.4, case 4).

**Not settled here, and not the operator's:**
- **The vocabulary mapping.** It maps zeocontracts manifest values for `on_unavailable` (the external council's example `persist_pending_and_report_degraded`) to this release's enum (§13.1). It belongs to zeocontracts FORMAT v2, which is still to be written.
- **The concrete `requires_registry_schema` number,** which the council sets when it writes the migrations (§3.5).
- **Authenticated actors** depend on zeoconnect identity for seats. Until it exists, the pilot registry authenticates by Runtime's existing seat principals, and production switch-over waits for zeoconnect.

## 20. Tools: candidates only

Nothing is installed. Each candidate goes through the org's dependency checkpoint (name, registry link, age and downloads, reviewed before install), and the Go-first rule for zeoruntime applies.

| Need | Candidates | Note |
|---|---|---|
| Validate OpenAPI 3.1 in Go | `getkin/kin-openapi` | It can live inside `zeo` |
| Detect breaking API changes | `oasdiff` (Go) | Feeds R18-IF-BREAKING, through zeocontracts' publication gate |
| Lint OpenAPI, AsyncAPI and Arazzo | Spectral or Redocly CLI (Node.js) | CI side only, or an equivalent in Go |
| A mock server from OpenAPI | Prism (Node.js), or a small Go mock built on kin-openapi | The Go route avoids a Node runtime |
| Run Arazzo workflows | Few mature runners exist; a small Go runner in zeoruntime is likely | The council confirms what exists first. The runner's supported version decides the pinned Arazzo version. |
| JSON Schema 2020-12 in Go | `santhosh-tekuri/jsonschema` | For the release's schemas and the package fixtures |

Spec validation runs in zeocontracts' publication gate. zeoruntime checks only the pinned digests.
