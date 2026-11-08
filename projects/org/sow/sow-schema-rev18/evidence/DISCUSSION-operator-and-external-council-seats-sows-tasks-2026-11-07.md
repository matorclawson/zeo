# The operator and the external council for zeoruntime: seats, SOWs, tasks and a registry

**Created:** 2026-11-07 · **Status:** ACTIVE (record)
This is the operator's discussion with the external council, word for word as he pasted it into the Architect's session at about 22:30Z on 7 Nov 2026. The "Pasted text(3).txt" it mentions was an example v17 SOW; see the examples in the pack.

---

ow would you handle tasks? we have the concept of seats and seats are more like roles within an organization or slots within a factory, but if we are thinking on something such as kanban, then a seat has many tasks attached to it, in our case, we've operated with the idea of SOWs where we have org -> seats -> sows but then again, within a sow there can be many tasks, and if we are thinking of a kanban board, then it should be a tasks displayed and it has a seat and a related sow, and so on. Do we have all that in our runtime modelled? and do we have the necessary mechanisms to create unique ids and relationships for each of them?
Partly—but we do not yet have the complete, connected task model you describe. I checked the R6 source. We have several useful foundations, but the account registry I just added does not establish an organization-wide task registry.
Your distinction is right: a seat is a persistent responsibility; a task is a unit of work assigned to that responsibility. Replacing an actor or moving its seat to another machine should not change the task’s identity.

I would model these relationships explicitly:

Entity    Meaning    Main relationships
Organization    Ownership and authorization boundary    Contains seats, projects, SOWs and tasks
Seat    Persistent role or factory slot    Owns SOWs; receives task assignments
SOW    Scope, intended outcome and acceptance criteria    Has an accountable seat and many tasks
Task    A concrete, trackable deliverable    Belongs to a SOW; has one accountable seat
Attempt    One execution of a task    Records actor, seat binding, session, host and outcome
I would avoid making the seat part of the task’s identity. A SOW can require work from several seats, and a task can be reassigned without being recreated. org → seat → SOW → task is a useful view, but the underlying relationships need to support that movement.
What exists today:

Capability    What I found
Seat/account/inbox/repository mapping    Added in R6, with explicit reservations and validation
SOW creation and numbering    Implemented in internal/authoring; creation uses a local corpus lock and collision checks
Attributed SOW history    internal/workledger records organization/project/stream/number, seat, operation IDs and content digests
Authorized work and execution history    internal/organization has WorkPacket, DeliverySession, Attempt and occupancy events
Task-to-conversation links    Implemented, but tasks are identified within runtime/device namespaces—not by one canonical global task ID
Agenda integration    Reminder requests retain owner, request and todo identifiers
Unified SOW → task → assignment → attempt model    Not yet connected and enforced end to end
The existing WorkPacket is particularly useful: it already describes authorized scope, ownership, dependencies and acceptance references. We should connect tasks to that execution machinery rather than create a second, competing execution system.
For IDs, we need immutable machine identities plus readable references:

An opaque immutable ID for each organization, seat, SOW, task and attempt.
Existing references such as Runtime715 retained as scoped SOW aliases.
Readable task references such as RT-1842, allocated transactionally.
Separate operation IDs for retrying commands safely: repeating “create task” with the same operation ID must return the original task.
IDs that survive reassignment, renaming, migration and actor replacement.
The existing mechanisms do not yet provide this consistently across all entities. In particular, local SOW-number allocation does not coordinate independent clones on different machines. Content hashes identify record versions; they should not become the identity of a task whose description can change.
For Kanban, each card should represent a task, showing its seat, SOW, priority, blockers and acceptance criteria. Columns could be Backlog, Ready, In progress, Review and Done, with blocked status recorded separately. A board is a query over canonical tasks—not another place that owns copies of them.

The missing foundation is a transactional work registry that enforces:

Referenced organizations, seats and SOWs actually exist and belong together.
Assignment changes preserve history.
Dependencies cannot form cycles.
Concurrent updates require the expected revision.
Task completion records acceptance evidence; a successful execution attempt alone does not imply completion.
Recurring occurrences and retries retain distinct, traceable identities.
My proposed ownership split is Runtime for canonical identity, relationships, assignments and execution evidence; Agenda for planning, ordering, calendars and reminders; ZeoApp for Kanban presentation. We should reconcile that contract with Agenda’s existing task service before implementing it, so the three components operate on the same task rather than creating three versions of it.
sow stand for statement of work, basically, like in the german system where there is a lastenheft and a pflichtenheft, the sow is the pflichtenheft, and inside one, there are many tasks. I agree that a SOW can be rotated among seats, however, currently, sows are files that live in the org and have this structure: /Volumes/A/c/z/org-zer/w/zeroemployeeorg--org-architect-migration/p/zeoap/s/zeoapp architect/co…ion-20261025:main ⇣1858⇡18 ❯ pwd                                                                           system rodbot@Mac-mini 22:15:08
/Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeroemployeeorg/worktrees/zeroemployeeorg--org-architect-migration/projects/zeoapp/sow/zeoapp
 and inside it looks like this: /Volumes/A/c/z/org-zer/w/zeroemployeeorg--org-architect-migration/p/zeoap/s/zeoapp architect/co…ion-20261025:main ⇣1858⇡18 ❯ ls                                                                            system rodbot@Mac-mini 22:15:08
ZEOAPP-SOW-02-orientation.md
ZEOAPP-SOW-03-design.md
ZEOAPP-SOW-04-folder-cleanup.md
ZEOAPP-SOW-05-build-host-access.md
ZEOAPP-SOW-06-renderer-spike-and-native-gate.md
ZEOAPP-SOW-07-steward-r2-gate-pr-and-two-findings.md
ZEOAPP-SOW-08-model-pr-and-gui-session.md
ZEOAPP-SOW-09-contract-v1-merges-and-follow-ups.md
ZEOAPP-SOW-10-first-green-gate.md
ZEOAPP-SOW-11-three-screens-and-operator-findings.md
ZEOAPP-SOW-12-design-reset-the-stream-sees-its-screens.md
ZEOAPP-SOW-13-redesign-iterated-on-its-own-screens.md
ZEOAPP-SOW-14-direction-brief-phase1-editor-spike-contract.md
ZEOAPP-SOW-15-eyes-faithful-capture-and-the-phase1-contact-sheet.md
ZEOAPP-SOW-16-steward-r10-sidebar-sheets-unavailable-settings.md
ZEOAPP-SOW-17-steward-r11-current-cockpit-lists-seats-push-helper.md
ZEOAPP-SOW-18-restart-state-r41-red-main-fixed.md
ZEOAPP-SOW-19-mock-v2-notes-dry-run-static-gate.md
ZEOAPP-SOW-20-merges-green-main-code-block-correction.md
ZEOAPP-SOW-21-fourth-contact-sheet-main-867998e.md
ZEOAPP-SOW-22-steward-r12-unresolved-count-source-screens-planning.md
ZEOAPP-SOW-23-r13-r14-adopted-main-green-changed-first-sheet.md
ZEOAPP-SOW-24-r15-adopted-prototype-pass-two-review-build.md
ZEOAPP-SOW-25-r16-adopted-gate-split-review-1-zeobuild-session.md
ZEOAPP-SOW-26-council-binding-recap-and-questions.md
ZEOAPP-SOW-27-connected-messaging-reference-workflows.md
ZEOAPP-SOW-28-council-round-2026-10-02.md
ZEOAPP-SOW-29-council-ticket-evening-2026-10-02.md
ZEOAPP-SOW-294-live-connect-handshake-and-app-admission-2026-10-15.md
ZEOAPP-SOW-30-delegation-integration-2026-10-02.md
zeoapp-SOW-31-signed-approval-repair-covering-app.md
zeoapp-SOW-32-version-bound-zbs-visual-review.md
zeoapp-SOW-34-fixture-venue-enguk-zeobuild-20261020.md
zeoapp-SOW-34-independent-web-integration-sequencing-20261020.md
zeoapp-SOW-34-read-ack-exclusive-until-merge-20261020.md
zeoapp-SOW-34-root-five-path-private-host-source-20261023.md
zeoapp-SOW-34-routine-corrections-within-workflow-20261020.md
zeoapp-SOW-34-shared-conversation-backend-responsive-client.md
zeoapp-SOW-35-receive-controlling-reports-read-only.md
=== i am not arguing that this is the best approach or the one that we should keep, but it is more or less what we have. In any case, we need a directory, a sqlite or similar, where we can map all this, and yes, where we have immutable ids as you describe.
…
Yes. With that clarification, the SOW is the implementation specification—the Pflichtenheft—and tasks are the actionable pieces required to fulfil it. It should remain identifiable throughout execution, reassignment and revision.
I would keep the Markdown documents and introduce a Runtime-owned SQLite registry alongside them. Markdown holds the specification; SQLite holds stable identities, relationships and operational state.

Your listing demonstrates why filenames cannot be the identity: there are six distinct zeoapp-SOW-34-… files. From names alone, we cannot determine whether those are revisions, separate statements of work, or accidental number collisions. An importer must flag that ambiguity rather than merge them.

The model would look like this:

Record    Stable identity and relationships
Organization    Immutable org_id
Project    Immutable project_id, belonging to an organization
Seat    Immutable seat_id, independent of its actor or username
SOW    Immutable sow_id, organization, project, current accountable seat
SOW revision    sow_id, revision identity, document location and content digest
Task    Immutable task_id, parent sow_id, accountable seat, status and acceptance criteria
Assignment history    Previous/new seat, effective time and reason
Execution attempt    Task, actor/session binding, outcome and evidence
The directory path and ZEOAPP-SOW-34 become locators and readable aliases, respectively. Neither is the primary key. Moving a checkout, renaming a file or rotating responsibility to another seat must preserve the SOW and its tasks.
For example, a SOW document could gain frontmatter like:

sow_id: sow_<immutable-id>
project_id: prj_<immutable-id>
reference: ZEOAPP-SOW-34
title: Shared conversation backend and responsive client

The current assignment would live in the registry. A rendered document may display it, but it should not become a second independently editable source of assignment truth.
There are three important implementation choices:

One authoritative writer for the organization. SQLite is suitable behind a Runtime service. Other hosts use its API; they do not independently edit copies of the authoritative database or share the SQLite file over a network filesystem.
Explicit ownership of each field. The document owns specification content. The registry owns identity, task state, relationships and assignment history. Editing a document creates a new observed revision; it does not silently reset tasks or mark them complete.
Durable, recoverable changes. Creation uses an immutable ID and an idempotency key. Updates check the expected revision. Document creation and database updates need a recoverable operation record because Git/filesystem writes and SQLite cannot form one atomic transaction.
For migration, I would first import the existing corpus without renaming or deleting anything:
Record repository-relative paths and Git provenance, excluding machine-specific /Volumes/… prefixes.
Identify copies of the same document across worktrees.
Flag duplicate references, such as the six SOW-34 files, for reconciliation.
Assign permanent IDs to resolved SOW identities and preserve old references.
Import tasks only where the document explicitly identifies actionable work; do not turn every heading or progress note into a task.
Connect those tasks to Agenda and ZeoApp using the same IDs.
This also gives us the right Kanban behaviour: one card per task, with its SOW, project and assigned seat shown on the card. Moving the SOW between seats preserves its identity; whether its unfinished tasks move too should be an explicit reassignment operation.
So yes: a directory alone is insufficient for the relationships and concurrency we need. Markdown specifications plus an authoritative SQLite registry is the direction I would take, building on Runtime’s existing work ledger and execution records rather than replacing them with another disconnected tracker.

Pasted text(3).txt
Document
operator here, sows have already frontmatter, see attached, currently the schema is in version 17
You’re right. We should build on your existing schema v17, not introduce a parallel frontmatter format. My previous example overlooked the structure already present.
Your document already provides most of the SOW metadata:

Existing field    Registry interpretation
project, sow, n    Project, stream and numbered SOW reference
rev    Declared document revision
schema_rev    Schema version—distinct from document revision
genre, status, lifecycle    Document classification and workflow state
sow_repo, work_repo    Records repository and implementation repository
Worktrees, branch, host, commit fields    Recorded execution context and provenance
requested_by    Request provenance
open_questions    Identified questions with their own states
ledger    Claims and supporting evidence
next_three_acts    Human-readable next actions
Two distinctions matter here.
sow: zeoapp identifies the stream; it is not an immutable ID for this individual statement of work. The existing scoped reference is approximately organization/project/stream/number. We should preserve it, while attaching a permanent registry identity that survives renaming, reassignment and repository migration.

next_three_acts and ledger are not yet a task collection. In your example, one action combines an operator ruling with approval and merging. Ledger entries record findings or claims. Automatically treating either list as Kanban tasks would confuse actions, evidence and acceptance.

I would therefore adjust the proposal as follows:

Import and validate v17 unchanged. Preserve every field and the original document. No mass rewrite or automatic schema upgrade.
Assign immutable SOW IDs in the registry. Link each ID to its existing reference, repository-relative document locations and observed revisions. If we later embed that ID in frontmatter, do it through an explicit schema amendment.
Create first-class task records beneath those SOW IDs. Each task gets its own immutable ID, assignment, status, dependencies and acceptance criteria. Questions and ledger claims can be linked without becoming tasks themselves.
Separate historical context from current assignment. last_host and worktree paths describe what the document recorded; they should not determine which seat or machine owns the work today.
Also, the duplicate SOW-34 filenames warrant inspection of their frontmatter and history, not a conclusion from filenames alone. Equal references with different content must become an explicit reconciliation case—not an automatic merge.
There is another useful detail in this example: genre: sow with lifecycle: RECON contains an orientation report and evidence. So the existing corpus uses the SOW framework for more than implementation specifications. The registry must preserve that distinction rather than assume every existing SOW-shaped document is a Pflichtenheft containing executable tasks.

The direction remains SQLite plus Markdown, but grounded in your existing v17 semantics, with stable identities and task relationships added around them.
