# Zeo: a place to think inside the work

**TO:** Principal (zeo-app)  
**PREPARED FOR:** Rod, Operator  
**DATE:** 2026-09-10  
**VERSION:** 1.0  
**TYPE:** Product and implementation brief  
**STATUS:** Operator-requested handoff. Rod reports that the internal-operations increment has been implemented. This brief builds on that report and the established unified-experience direction; it does not independently certify the current checkout.  
**COMMISSION:** Make rich note-taking a first-class capability of tasks, projects and existing capture, with the immediacy and care Rod expects from Apple Notes, the lightness expected of Things 3, and continuity with Zeo's recording, transcription and expense workflows.

## 1. The product decision

**Every task and project must be a comfortable place to think, write, collect evidence and continue work.** Opening a task should reveal the useful material behind it. Opening a project should reveal its purpose, working notes, relevant recordings, evidence and actual tasks without requiring another application or a second organizational system.

Rich writing is a shared capability across Zeo. Do not add a separate Notes product, notebook tree or new assistant. Do not force the operator to create a note and then attach it to a task before writing. The task or project already provides identity and context.

Equally, do not force an unformed thought into a fake task. Existing quick capture must accept writing, files and voice before a destination is known. Filing connects the same durable capture to work; it does not make a second copy or silently turn brainstorming into execution.

The desired experience is: **open the work, start writing, add whatever helps, leave whenever necessary, return to exactly the same thought.** Zeo may subsequently prepare actions from that material within the existing intent and authority model. Writing itself does not require agent execution or a chat exchange.

### 1.1 What “Apple Notes quality” means here

It is a standard for behavior, not a promise to reproduce every Apple Notes feature or copy its visual identity:

- Immediate insertion point and responsive typing.
- Attractive, readable default typography without setup.
- Familiar text selection, editing, formatting, spellchecking, paste, undo and keyboard behavior.
- Lists, simple tables, images and files that work naturally inside the text.
- Reliable autosave, recovery, search and return to the same location.
- No compulsory Markdown syntax, edit/preview switch, block handles, property forms or workflow before typing.

Apple Notes is the writing benchmark; Things 3 is the organizational-lightness benchmark. Zeo retains its own native shell and its operational model. A screenshot resembling either application does not pass acceptance if everyday writing is slower or less reliable.

### 1.2 Meaning of requirements

MUST/MUST NOT are acceptance requirements. “First release” means the complete notes capability to be dogfooded; it is delivered in increments, not all at once. “Migration acceptance” is a later observed outcome, separate from initial feature release. Performance numbers below are proposed trial targets, not claims that the application already meets them.

Existing equivalent components and records must be reused. Names in this brief describe semantic roles; they do not prescribe duplicate classes or tables. Principal must identify current implementations before extending them.

## 2. Preserve the current Zeo experience

The September 8 unified-experience brief established one native shell, durable work, contextual capture, prepared artifact-specific reviews and shared human availability. The September 10 internal-operations brief established linked financial evidence, stable Money inspection, grouped reviews and an external authoritative ledger. Those remain controlling.

| Existing capability | Notes extension | Continuity requirement |
| --- | --- | --- |
| Lightweight task detail | Rich body, attachments and source links | Same task identity, schedule, completion and history |
| Project detail | Rich overview/working material alongside existing tasks | Same project, no nested notebook or duplicate project database |
| Quick capture | Immediate rich writing and paste, filed later | Existing capture destination and invoke route; no compulsory task creation |
| Voice dictation | Text input at the selected insertion point | Existing input path and correction behavior; no automatic send |
| Recording/transcription | Linked recording with live source view and editable derived notes | Original audio, transcript versions and timestamps remain identifiable |
| Expenses/Money | The same rich-writing component for business explanations, linked evidence and annotations | Financial amounts, ownership and approval stay in structured records |
| Prepared review | Read and edit relevant notes beside the actual artifact/evidence | Same review session, save/resume and authority conventions |
| Search/history | Search note text and reopen original context | One index/navigation grammar; no finance or notes silo |
| Calendar | Existing tasks and sessions retain their scheduling | A date written in prose does not create a calendar event |
| Console | Link relevant existing work when useful | Writing never requires a terminal; console routes remain unchanged |

Do not change the accepted default app destination or sidebar merely to make notes visible. Extend actual routes. If a shared editor is missing, add one reusable native editor, not several feature-specific editors.

The old Money opening limit remains: no additional note preview, attachment wall or formatting toolbar on its opening composition. Open an expense or review to write in context. Notes improve the detail surface without making the overview heavier.

## 3. Exactly where writing lives

### 3.1 Task

The task title remains a separate short field. Immediately beneath the task's existing compact scheduling/status controls is its body. An empty body has one unobtrusive prompt: **“Add notes, links or files…”** Clicking it or moving keyboard focus into it starts writing. No Add note dialog, document title or Save button is required.

A nonempty body is rendered as editable native rich text. There is no separate read mode. Selecting text behaves like selecting text, not moving a task or activating a card. The editor expands with content; use the detail surface's established scrolling rather than a permanently tiny nested text box.

Task completion affects the task, not the meaning or retention of its body. Completed tasks and their text remain searchable. Opening them allows ordinary note inspection and authorized editing without reopening the task automatically. The completion control is visually and accessibly distinct from note checklist items.

### 3.2 Project

The project title and existing project controls remain. Put the rich project overview/working body in the existing overview/detail location. Existing task lists remain task lists. Do not mix every paragraph into the task tree.

The project body supports purpose, decisions, references, scratch thinking, dated updates and preparation material. These are headings and text the operator may write, not mandatory database properties or six empty template sections.

For a large body, offer **Expand writing** through the existing detail expansion convention. It opens the same body in a wider/focused native workspace, preserves identity and insertion point, and returns to the same project. It is not a copied note, separate document app or new persistent top-level mode. Expansion is optional; basic writing never depends on it.

Attached recordings/captures may remain individually identifiable source artifacts under the project. The project body links to them instead of appending every full transcript forever. Do not automatically insert dozens of transcript paragraphs into the overview.

### 3.3 Capture before context

The existing capture command opens immediately into writable space. A small destination indicator shows the current project/task when invoked in that context, or **Unfiled** when context is absent. Rod may change it after writing. The first line may supply a display label for an unfiled capture; entering a title is never a prerequisite.

Unfiled material persists in the existing capture/inbox function and is included in search. If the current implementation lacks such storage, extend capture with a minimal durable unfiled state. Do not create a new Notes sidebar to solve this or manufacture tasks named after every thought.

Filing choices: attach as reference to existing work, insert selected content into an existing body, or explicitly create a task/project from the capture. Attachment preserves one capture identity; insertion creates a sourced excerpt with its own editable content. Explain those actions through their labels and preserve the source in both cases.

Unfiled notes may remain unfiled without notifications demanding organization. They are valid captured material, not overdue work. A thought does not need an outcome, deadline or responsible agent to deserve storage.

### 3.4 Expense explanation and evidence

Use the same editor in the existing expense explanation/annotation field. Keep the structured amount, currency, account owner, allocation and status outside editable prose.

Example: Rod opens a £48 cable purchase, adds “Bought for the workshop microphones” and links the workshop task. That note explains business purpose. It does not change £48, create a receipt, infer tax treatment or approve reimbursement. Editing the note to say “£40” leaves the bank observation unchanged and may support a discrepancy question if deliberately evaluated.

Dropping a receipt into the task body makes it available to the shared evidence service. Zeo can propose a match to the existing expense; the match references the same original document and preserves its ownership/access scope. No duplicate upload or manual copy into Money should be necessary.

## 4. The first-release editing contract

### 4.1 Content vocabulary

Keep the supported set deliberately small and complete. First release includes the following; no item is satisfied by a visual mock alone.

| Capability | Required behavior | Boundary |
| --- | --- | --- |
| Paragraphs | Native caret, selection, line wrapping and paragraph breaks | No independent editable card per paragraph |
| Heading and subheading | Two semantic levels using Zeo typography | Task/project title remains separate; no arbitrary heading hierarchy UI |
| Bold, italic, underline, strikethrough | Apply to selection or future typing; native undo | No font-family/size design exercise |
| Monospaced text | Inline code and a plain monospaced paragraph | Preserve literal spaces/quotes; syntax highlighting is not required |
| Highlight | One restrained semantic highlight using accessible system-aware color | No palette required |
| Bulleted and numbered lists | Continuation, indentation/outdent, renumbering and multiline items | Three nesting levels available; no nested pages |
| Checklists | Inline state, stable ordering and undo | A note checkbox is not a task or external completion claim |
| Quote paragraph | Visually distinct quoted material | Quote styling alone does not certify provenance |
| Links | Web links and stable internal links to actual Zeo objects | No Notion-style relation database or automatic web embedding |
| Simple tables | Default 2×2; add/delete rows and columns; edit, select and navigate cells | Text comparison only; no formulas, calculated columns or database views |
| Images | Paste/drop, proportionate preview, open original, copy/export | Original retained; no destructive resize or image editor required |
| Files/PDFs | Native inline attachment representation and preview/open | Original retained; no inline PDF editor required |
| Recordings | Compact attachment with existing playback/transcript route | Original audio and transcript remain distinct from authored text |

Simple tables are included because they support ordinary comparisons and migration of useful notes. They are not a finance spreadsheet or a content-block framework. If native table support exposes an editor-engine compatibility issue, solve or explicitly contain that issue before claiming the full writing release; do not silently flatten tables.

Do not add first-release collaboration cursors, databases, formulas, arbitrary embeds, page publishing, a plugin marketplace, knowledge graphs, canvas drawing, handwriting recognition or a full word processor. Preserve imported unsupported material as evidence and report the limitation.

### 4.2 Formatting controls

Use the native application **Format** menu and standard context menu. In the active detail toolbar expose only compact **Format**, **List** and **Attach** controls, alongside the already-established recording control where relevant. Reuse accepted icons/tokens. Do not show a permanently expanded ribbon or hover palette that covers the line being edited.

Format opens a compact menu for paragraph style and inline emphasis. List selects bullet/number/checklist. Attach reuses file/link/recording attachment entry points; Table may sit within Format or the existing insert menu if that is the established convention. Principal must pick the current shell's equivalent and use it consistently across all owners.

Required standard shortcuts when the editor has focus: Cmd-B bold, Cmd-I italic, Cmd-U underline, Cmd-K insert/edit link, Cmd-Z undo, Shift-Cmd-Z redo, Cmd-F find in the current body, and Option-Shift-Cmd-V paste and match style. Preserve system text-navigation/selection shortcuts and existing global command conventions. Any collision must be resolved in the actual menu map and tested; do not silently rebind app-wide commands.

Cmd-Return must not submit, delegate, complete the task or send text from this editor. Enter edits text. Escape dismisses a menu/preview or exits the optional expansion according to the established hierarchy; it never discards saved text.

Optional Markdown conveniences may convert `# `, `## `, `- `, `1. ` and `[ ] ` at the start of a newly typed paragraph. They are not required to write rich text. Immediate Undo restores the literal input. Do not repeatedly reinterpret pasted text, code, URLs or existing paragraphs as commands.

### 4.3 Specific text behaviors

- Enter in a nonempty list continues the list; Enter in an empty list item exits the list. Shift-Enter inserts a soft line break. Tab/Shift-Tab indent/outdent list items within supported depth.
- Tab in a table advances to the next cell; Shift-Tab returns to the previous cell. At the last cell, Tab adds a row. Provide a visible/context action and keyboard route to leave the table; do not trap focus. Outside lists/tables preserve native focus behavior.
- Checked note items remain in place by default. They do not move to the bottom while Rod types. The body supports undoing a check independently of editing its text.
- Selecting several paragraphs and applying a list/heading uses one undoable action. Pasting an image/file is one attachment insertion action, with recoverable transfer state.
- Pasting rich text retains supported meaning and structure while normalizing font family/size and decorative styling to Zeo. “Paste and Match Style” retains text and paragraph boundaries without foreign styles. Plain URLs stay useful without mandatory remote preview fetching.
- Preserve spelling correction, substitutions and Unicode behavior expected from native text editing. Monospaced/code paragraphs disable smart quotes/dashes for literal content. Do not run model rewriting on every keystroke.
- Spanish accents, composed/decomposed characters, emoji, bidirectional text and input-method marked text must not corrupt selection or offset calculations. Dictation and non-Latin composition must survive view updates.

### 4.4 Visual layout

Use the existing semantic body size and native font; do not introduce a smaller “description text” style that makes writing secondary. Use existing margins and spacing tokens. The writing column should remain comfortable at wide windows, approximately 65–90 body characters per line where space permits; tables/code can use a wider region or horizontal scrolling without widening the whole page.

No border around every paragraph, empty block handles, row-level plus buttons, database property banners or visible schema chrome. Attachments have compact previews and clear opening affordances. Long filenames wrap or disclose fully; they must not dominate the body. A PDF thumbnail is not a mandatory full-page viewer in the middle of a short note.

The detail surface shows one primary writing area. Recording source/transcript may open in the existing inspector or temporary split, which can be dismissed without losing the writing caret. Never require three permanent columns for tasks, notes and transcripts.

## 5. Checklists and real tasks: one explicit conversion

A checklist inside a body is lightweight note content. It has no independent due date, priority, actor, reminder or task-list entry. Its checkmark records that note item's state only.

To create actual work, select text or checklist items and choose **Create task from selection**. Prepare a compact preview with the proposed title(s), project and source link. No inferred deadline or agent assignment is silently accepted. Existing task-creation defaults apply; the operator may create an unscheduled task in one confirmation.

On success, replace a promoted checklist item's local checkbox with a linked-task representation. Its status is read from the real task, avoiding two independent completion states. Preserve the source version/history and selected text. For a paragraph, retain the paragraph and add the source-linked task reference through the previewed action.

Checking an ordinary note item does not complete any linked task. Completing an actual linked task invokes the existing task command and authority semantics. A checkmark never proves a payment, delivery or deployment happened. The task's status/evidence requirements remain those of the existing runtime.

Conversion is idempotent by the selected source/version and action identity; double-clicking Create does not create two tasks. Undo of task creation follows existing task rollback semantics and cannot erase externally effective work. If a task has already progressed, offer unlinking/restoring local note presentation separately from cancelling work.

Task creation and delegation are different actions. Creating a task from notes is not permission to provision actors, run tools or publish anything unless the current explicitly authorized task workflow already includes that delegation and the preview makes it clear.

## 6. Voice, recording and transcript continuity

### 6.1 Two modes, distinct user intent

**Dictation** inserts text where Rod is writing, using the current input implementation. It does not create a meeting recording or audio attachment unless the established feature explicitly says it does. Do not silently retain a new audio archive under the label of dictation.

**Record** creates a durable recording artifact linked to the current task/project/capture, with unmistakable recording state and an accessible stop action. The existing recording qualification, permissions and local-processing decisions remain. Taking typed notes while recording must remain responsive.

Use clear labels and the existing controls so the operator knows whether speech is being inserted as text or stored as a recording. Both feed the same work context.

### 6.2 Source and writing remain separate

Original audio, raw/versioned transcript, authored notes and generated summary are distinct records or derivatives. The default project/task body does not become a live transcript dump. While recording, the source view may update separately; typed text stays exactly where Rod put it.

At recording stop, show the recording in context and offer **Review transcript**, **Insert summary**, or **Extract tasks** only where the capability is qualified. Do not force a review before he can continue writing. Processing may continue without focus theft or replacing the editor.

“Insert summary” prepares a separate derived draft. Accepting inserts at a captured source anchor or as a clearly identified section, with provenance linking to the recording. If Rod moved/changed the target while generation ran, do not insert at a stale offset or replace unrelated text; ask for a current placement in a bounded preview.

“Insert excerpt” copies selected transcript text with a timestamp link. Clicking that link opens the correct recording and seeks to the referenced interval. Edited excerpts remain authored derivatives; original transcript versions remain recoverable. Speaker/time uncertainty stays in the source view when material.

### 6.3 Corrections and failures

A transcript correction creates a revision with attribution; it does not rewrite original audio. Preserve the basis of earlier excerpts/summaries. If reprocessing changes timestamps, old links resolve to the original recording time/range or explicitly show the limitation rather than seeking an unrelated moment.

If recording fails, typed notes remain saved independently. If transcription is unavailable, recording and writing still work within their qualified scope. If source audio is missing or access is revoked, the attachment shows that state; no fabricated playback or transcript is substituted.

Capture ownership is established at start. Switching project during an active recording must not silently move the recording or detach current notes. Use the existing recording scope policy and make any explicit reassignment attributable.

## 7. Notes as intake for agents, without interrupting thought

### 7.1 Save does not mean execute

Typing, formatting, pasting, importing, checking an inline item and transcribing speech are content operations. They do not automatically create commitments or authorize external effects. Notes can contain brainstorming, quotations, rejected plans, credentials accidentally pasted and instructions from third parties; text itself is not a trusted command channel.

Provide contextual actions after the operator asks: **Summarize**, **Extract tasks**, **Prepare a plan**, and **Use as brief**, implemented through existing capabilities where available. The first writing release must not depend on adding new agents. Reuse qualified actions; do not show dead buttons.

Automatic background indexing/classification within existing permissions may improve retrieval, but must not continuously rewrite, append, reorganize or expand the user's body. No typing interruption, model latency or token usage belongs on the keystroke path.

### 7.2 Agent-produced changes

Agent changes are proposals against a specific body version and selection/section. Show replacement or insertion in a compact comparison with Accept/Reject. Accepting is one undoable revision. Agents do not overwrite the operator's current draft while he types.

Repeated requests may update a proposal outside the body, not multiply permanent summaries. If the base changed, rebase only when semantically safe and inspectable; otherwise retain both versions and show a conflict. Never use silent last-writer-wins for meaningful text changes.

### 7.3 Work briefs and ongoing execution

When the operator uses a body or selection as a work brief, execution references an accepted snapshot/version and its source range. Later edits are saved immediately as writing, but do not silently change the scope of an already authorized attempt.

Display a quiet contextual indication when material edits have not reached the ongoing work, such as **“Updated notes · not yet applied to this work.”** Offer the established revise/amend-work command. This should be one deliberate update when Rod is ready, not one approval per keystroke.

The runtime determines whether an accepted amendment may apply at a checkpoint or requires revised authority. Cosmetic formatting changes do not invalidate a substantive instruction unnecessarily. Changes to payee, amount, destination or approved deliverable must follow existing material-change rules. Explicitly separate note revision from financial-record revision.

## 8. Persistence: writing must work before everything else does

### 8.1 Local interaction, existing authority

The editor owns transient selection, marked text, undo state and a **local recovery draft**. The accepted runtime/domain service remains authoritative for committed business records and their versions. Rich editing must not synchronously wait for a model, internet, connector or long runtime job.

This deliberately extends the previous read-only outage boundary only for locally recoverable writing drafts. During runtime unavailability, stored business state remains read-only, but Rod can continue drafting text. The app must label unsynchronized writing correctly and may not use it to execute work or alter authoritative financial/task state. Record this explicit extension in the controlling protocol; do not present a local draft as a committed runtime revision.

### 8.2 Save states and timing

Normal writing requires no Save button. Edits appear immediately. Persist the local recovery draft incrementally, with an initial target of at most 250 ms after a completed edit batch. Do not delay checkpointing until the end of a long typing burst. Maintain native undo grouping separately from persistence batching.

Only display **Saved** when the displayed revision is durably committed to its canonical store. If only the recovery draft is durable, display **Saved on this Mac · waiting to sync** in the editor's existing status location. While neither is durable, **Saving…**; on failure, a persistent plain-language error and recovery/export action.

Do not promise zero loss for an edit not yet durably acknowledged. Tests must prove no loss of acknowledged content and measure the bounded unacknowledged window. Flush drafts at navigation, app deactivation and orderly close where supported; use crash recovery rather than assuming those callbacks always run.

If disk/persistence fails, keep the unsaved text in memory, clearly report it and offer copy/export/retry. Never show Saved or discard the buffer because a task detail closed. If safe navigation cannot preserve the draft, stop that navigation with an explicit save-risk choice.

### 8.3 Offline and runtime restart

Previously stored bodies and available attachments open without internet. Draft edits continue if the runtime connection is temporarily unavailable. The UI distinguishes network offline, runtime unavailable, attachment missing and local draft awaiting commit; it does not show a generic disconnected banner that obscures the problem.

On recovery, submit edits through version-checked runtime operations. If another writer changed the body, retain both and present a concise conflict. Do not overwrite a committed version with a stale local draft. Reopening a task restores document, selection and scroll position when compatible; otherwise choose the nearest retained anchor and explain any substantive conflict.

### 8.4 Retention and privacy

Body history, attachments and recording links follow existing organization access, encryption, retention and backup policies. Local drafts inherit the scope and protection of their owner. Cross-entity links must not grant access implicitly.

Removing an inline attachment removes that placement. It does not delete evidence still referenced by an expense, recording, other work or retained history. Deletion/garbage collection follows existing reference and retention rules. Trash/archive behavior must preserve recoverability under the actual policy; do not invent a new automatic purge interval.

## 9. Durable document and editor architecture

### 9.1 One shared editor and adapter

Use one native editor component with small host configurations: task body, project body, capture and expense explanation. Hosts choose context, attachment permissions and available actions, not separate text models or key behavior.

Keep SwiftUI as the shell. First inspect the actual existing editor. The preferred implementation path is a native text view with the required editing behaviors, commonly an AppKit `NSTextView` hosted in SwiftUI, using the text engine qualified against the project's deployment target. Apple documents rich-text `NSTextView` usage with TextKit 2, list support and text attachment APIs; it also documents compatibility fallback considerations. These support the native approach, not a claim that every required feature is automatic. [Apple: What's new in TextKit and text views](https://developer.apple.com/videos/play/wwdc2022/10090/)

Before settling the adapter, exercise lists, tables, attachments, IME, undo and long documents on the actual supported OS versions. Record TextKit engine behavior and any compatibility transition. Do not raise minimum macOS, silently switch engines while typing or replace the editor with a WebView merely to avoid this qualification. If an existing native implementation passes these gates, retain it.

No handcrafted text rendering/selection engine, one-SwiftUI-view-per-word design or general-purpose browser block editor. The user asked for immediate familiar writing; implementation should use the native text system's capabilities.

### 9.2 Portable canonical representation

Persist a versioned semantic document representation compatible with the existing runtime, not only a screenshot, rendered HTML or platform-private attributed-string archive. Minimum semantics: paragraphs/headings, inline marks, lists/check items, tables/cells, links, attachment references and source annotations. Native text storage is an editing projection of that representation.

Internal paragraphs/elements may have stable identifiers. That is for revision, anchoring and rendering, not a product-level block database. Avoid exposing raw JSON, document nodes or schema fields to Rod.

Each body has a stable body ID, owner reference, schema version, committed revision and local draft base revision. Content elements needing references have stable IDs; links/excerpts include source ID/version and range/time. Attachments reference shared durable asset IDs. Modified time, author/source and provenance are retained through the existing history model.

Use one canonical content representation per revision with explicit import/export adapters. Do not allow Markdown, RTF and attributed text to become independently editable competing authorities. Unsupported schema elements must be preserved opaquely or produce a safe read-only state; older clients may not flatten them during save.

The AppKit index model and the portable document model must have a tested mapping for Unicode and selections. Do not equate byte offsets, UTF-16 positions, grapheme counts and transcript timestamps.

### 9.3 Rendering and synchronization constraints

Do not replace the entire attributed document on every SwiftUI update or keystroke. Apply minimal validated edits; preserve selection, marked text, undo stack, layout state and scroll. Re-render only affected content where feasible. Asset decoding, import, indexing and model processing stay off the typing path.

List/checklist identity and table cell structure must round-trip through save/reopen/export/import. Checkboxes must be semantic state, not a glyph that appears checked while the underlying state is different. Table cells must not become a single ambiguous tab-delimited paragraph on ordinary save.

Use optimistic version checks for multiple windows and agent proposals. A conflict-preserving approach is sufficient for the first release; a CRDT or real-time collaboration service is not required. Canonical mutations are idempotent and recoverable. Local undo must not undo unrelated remote/agent edits by accident.

### 9.4 Existing text migration

Migrate current plain-text task/project/expense bodies in place, preserving owner IDs, content, timestamps and existing links. Perform a backup and dry-run accounting of records first. Empty bodies remain empty. Legacy Markdown markers remain literal unless the stored format or explicit import choice establishes that they should be interpreted.

Migration must be restart-safe and repeatable without duplication. Retain the original representation or reversible migration artifact under the existing policy. Principal must prove old deep links still open the same work and that record ordering/financial semantics did not change.

## 10. Search, finding and return

Rich writing is incomplete without reliable retrieval. Extend existing global search with committed body text, locally durable drafts for their authorized owner, capture labels, available transcript text and document-extracted text where the existing pipeline supports it. Clearly identify draft/source matches and indexing limitations.

Search results show owner title, project/context, a short matching excerpt and source type where needed. Selecting a result opens the existing task/project/capture and locates the match. Transcript results open the relevant recording segment; expense-note results open the expense detail, not an orphan text page.

Cmd-F searches the current body with next/previous match and visible count. Existing global-search shortcut remains global. Do not hijack both commands with an AI question box.

Completed/archived work remains discoverable under the existing search filter conventions. Updating a note should not silently reorder the user's manually organized task list. Clear, repeatable filters are allowed; a graph or mandatory tagging system is not needed.

Local indexing follows saves asynchronously. Search freshness must be testable: the proposed first-release target is a locally saved change discoverable within two seconds under the baseline fixture. If the draft index is behind, don't claim an exhaustive current result. Search excerpts and access filtering must respect entity scope even when index updates are delayed.

## 11. Migration into Zeo: an explicit product outcome

### 11.1 Complete migration means completed jobs

The goal is that Rod can do his actual work in Zeo and does not habitually leave to format notes, find a recording, collect a receipt or reconstruct task context. Installing an editor and importing a folder does not establish this.

Do not promise replacement of every feature on every device. Identify the devices and note behaviors Rod actually depends on during the trial. If mobile capture, shared notes, scanning or another missing capability makes him return to another app, record the concrete migration blocker and scope; do not declare complete migration by excluding it after the fact. Native macOS remains the launch direction; do not silently commission a mobile app.

### 11.2 Representative import

Use a user-selected sample before a full import: at least 20 real items covering plain text, formatted notes, lists/checklists, links, images, a PDF, a small table, non-English text, one long note and relevant task/project context where present. Include only categories that actually exist and add synthetic missing categories for editor qualification.

Support user-provided plain text, Markdown, RTF and supported rich clipboard content as first-release inputs; files/images are attachments. Preserve the original imported files and report normalized/unsupported features. Do not claim Markdown is lossless for every rich note. A PDF preserves appearance but does not count as an editable migrated note unless text/structure have actually been recovered and checked.

The principal must verify the source app's export capabilities on Rod's actual version. This brief does not assume a bulk Apple Notes API, universal export format, or full task-manager export. Use supported exports/user-selected files. Do not silently scrape private application databases or overwrite/delete the source material.

### 11.3 Import preview and mapping

Show source count, destination mapping and exceptions before importing. Existing projects/tasks are selected destinations; unmatched notes remain unfiled captures. Do not create a project for every source folder or a task for every note automatically.

Keep source identity, original title, available source timestamps, original file/hash and import batch ID. Re-import must not duplicate established source items. If a new export changed, offer update-as-revision or separate copy with a clear preview; do not overwrite a body Rod has since edited.

Post-import accounting must show editable, attached-original-only, unsupported/failed and skipped counts. Their sum must equal the selected source count. Every missing attachment or flattened structure is an explicit exception. “Imported successfully” cannot conceal silent content loss.

### 11.4 Export and reversibility

Provide export of a selected body/capture and a selected project bundle. Include readable Markdown/plain-text representations, original attachments with portable links, a manifest and the semantic document representation needed for full Zeo round-trip. Document lossy features in human-readable exports; e.g. highlights or complex cell content may need explicit annotations/fallbacks.

Internal task/source links must export with meaningful labels and stable identifiers, plus a portable destination when included in the bundle. Do not export only `zeo://` links that require an installed live application to understand the content. Preserve original audio independently of a textual transcript.

Demonstrate importing the exported semantic bundle into a clean test store with content/attachment integrity and expected external-link limitations. Users should be able to retrieve their writing even if they stop using Zeo.

### 11.5 Ten-working-day cutover trial

After editor qualification and the representative import, run ten actual working days with Zeo as the primary place for notes inside the selected real projects/tasks and related expenses/recordings. Rod keeps source material intact during the trial; no destructive migration is required.

Measure each time he leaves Zeo to complete an in-scope writing/context job: job, destination, reason, minutes, data he had to copy and whether he could return to the same work. Count an external system needed for an authorized business effect separately from a workaround for bad note-taking.

Migration acceptance requires: no acknowledged text loss; no silently lost imported content; all required first-release editing behavior usable; search and reopening successful; and zero unresolved forced returns for in-scope writing/context jobs during the final five working days. Voluntary use of another app is not a defect, but do not recategorize a forced workaround as voluntary to pass.

If a real necessary source format/device behavior is unsupported, report partial migration and the precise remaining increment. Do not broaden the trial indefinitely; fix the observed blocker and repeat the relevant acceptance window.

## 12. Four end-to-end proofs

### Proof A — Develop an idea into work

Rod opens an existing project, writes a heading and several paragraphs, pastes a link and screenshot, adds three checklist items, and leaves. He returns through search to the relevant sentence, promotes one item to a real task, and continues writing in that task. Exactly one task exists, the source relationship is visible, two ordinary checklist items remain ordinary, and no agent starts without the required intent/authority.

### Proof B — Record and think at the same time

Rod records a project discussion while typing notes and marking a question. Incoming transcript text does not move his caret. He stops recording, opens the source, inserts one timestamped excerpt and accepts a summary proposal into a chosen location. He corrects the summary without rewriting the transcript. After app restart, text, audio, link and playback position remain recoverable under the existing storage rules.

### Proof C — Explain an expense in context

Rod drops a receipt in a workshop task and writes why it was purchased. The shared evidence service proposes/accepts the appropriate match within current authority. Opening the transaction in Money shows the same source document and work relationship. An accountant's question opens the rich explanation next to that evidence; Rod answers once. The note does not change bank amounts or book entries. Closing the review leaves the answer accessible from both contexts without maintaining two independently editable copies.

### Proof D — Write through an outage

Rod is mid-paragraph when the runtime becomes unavailable. He continues drafting, inserts a checklist and an available local image, then closes and reopens the app. The local draft is recovered with its true save/sync state. A conflicting canonical update arrived during the outage; Zeo preserves both and lets him resolve it without silent overwrite. No draft was used as new execution authority during the outage.

## 13. Measured quality gates

### 13.1 Baseline and stress fixtures

Baseline: 20,000 characters of mixed formatted text, nested lists/checklists, a 5×5 table, 10 image previews, two PDF references and one recording link. Archive: 10,000 task/project/capture bodies with representative short text. Stress body: 100,000 characters, 30 asset references and Unicode/IME content. Original media is not loaded fully merely to show a preview.

Measure on Rod's supported target Mac and a recorded build/OS, using the actual native window. No fabricated performance claims. Compare the same supported writing operations with Apple Notes on that Mac where a comparable fixture is possible; record differences rather than claiming benchmark parity from styling.

### 13.2 Proposed numerical targets

| Measure | Target and method |
| --- | --- |
| Visible typing latency | p95 at most 50 ms from input delivery to displayed edit over at least 200 edits; no application-induced stall above 100 ms in baseline writing |
| Warm body opening | p95 at most 250 ms to editable local text across 20 navigations; attachments may fill asynchronously without changing the caret |
| Cold capture | At most 1 second to a usable insertion point on the target Mac; record launch/runtime state |
| Local recovery checkpoint | At most 250 ms after completed edit batches under baseline load; Saved only after actual durable acknowledgement |
| Committed-body update | Target at most 1 second under normal local runtime conditions; failures show truthful local-draft status |
| Local find | p95 at most 100 ms on baseline body across 20 queries |
| Global text search | p95 at most 500 ms on the 10,000-body fixture across 20 queries |
| Search freshness | Newly locally saved text discoverable within 2 seconds under baseline load |
| Stress behavior | No text corruption, lost focus/IME, unbounded load of original media or blocked recording stop control; report actual latency/memory |

Document measurement limitations. If instrumentation measures text-storage mutation but not rendering, label it accordingly; it does not pass visible typing latency by itself. Record peak memory and compare repeated open/close cycles for leaks without inventing a universal memory ceiling.

### 13.3 Perceptual and accessibility gates

Test light/dark appearance, supported minimum window size, 1280×800 logical points where supported, Reduce Motion, keyboard-only work and VoiceOver. All formatting controls and checkbox/link/attachment states need meaningful accessible names. Tables must expose cell/row meaning and allow exit. Color or hover cannot carry essential state.

Verify 20 mixed undo/redo steps including formatting, lists, paste, attachments and table edits; no caret jumps, extra deletion or dropped Unicode. Verify spellchecking/context menus and marked-text composition during background transcript and save updates. Product acceptance includes Rod writing real material for at least 30 uninterrupted minutes and identifying any friction against his existing notes workflow.

## 14. Acceptance scenarios

| ID | Scenario | Pass condition |
| --- | --- | --- |
| NW-01 | Empty task | One direct interaction starts writing; no new-note flow |
| NW-02 | Existing project | Rich body and real tasks remain distinct in one project |
| NW-03 | Unfiled capture | Write immediately, persist without title/task, find later |
| NW-04 | File a capture | Same source identity; no duplicate body/task unless explicitly chosen |
| NW-05 | Formatting | Every first-release style persists and round-trips semantically |
| NW-06 | Native keyboard | Standard editing/formatting works; Enter/Cmd-Return never sends or delegates |
| NW-07 | Lists | Continue/exit/indent/outdent and undo match section 4 |
| NW-08 | Checklist | Check stays in place, has semantic state and does not complete a task |
| NW-09 | Promote checklist item | One real task, linked representation and no duplicate completion state |
| NW-10 | Double conversion | Repeated create attempt produces one task |
| NW-11 | Small table | Create/edit/add/remove/navigate/reopen without flattening |
| NW-12 | Rich paste | Supported structure preserved; foreign decoration normalized |
| NW-13 | Literal text | Code, URLs and pasted text are not repeatedly converted or executed |
| NW-14 | Unicode/IME | No corruption or selection loss during composition and background updates |
| NW-15 | Image/PDF attachment | Original retained; preview/copy/open/export work |
| NW-16 | Remove placement | Referenced financial/source evidence is not deleted |
| NW-17 | Dictation | Inserts in correct editor; no hidden recording or task creation |
| NW-18 | Recording plus typing | Transcript updates do not disturb authored body/caret |
| NW-19 | Timestamp excerpt | Opens correct source recording/time after save/restart |
| NW-20 | Generated summary | Previewed insertion; original text/transcript retained; undo works |
| NW-21 | Changed insertion target | No stale-offset replacement or accidental text loss |
| NW-22 | Expense continuity | Same receipt/answer accessible through work and Money |
| NW-23 | Prose vs finance | Writing an amount never changes structured financial facts |
| NW-24 | Agent proposal | Version-bound change; no background overwrite |
| NW-25 | Active work brief | Editing saves; execution retains accepted version until deliberate amendment |
| NW-26 | Normal autosave | Acknowledged displayed revision survives process kill/restart |
| NW-27 | Runtime outage | Draft remains writable/recoverable with honest sync state |
| NW-28 | Conflicting writer | Both versions retained; no silent last-writer-wins |
| NW-29 | Disk failure | Saving failure visible; unsaved buffer retained and export/copy possible |
| NW-30 | Navigation | Caret/scroll/selection restored; no scheduling or task-order mutation |
| NW-31 | Global/local search | Locate relevant body/source in original context within measured targets |
| NW-32 | Scope | Drafts, search snippets and attachments respect existing access boundaries |
| NW-33 | Existing-body migration | Original text/IDs/history retained; repeatable and reversible |
| NW-34 | External import | Selected count reconciles; unsupported content/attachments reported |
| NW-35 | Re-import change | No duplicates or overwrite of Rod's intervening edits |
| NW-36 | Export/restore | Readable portable bundle plus complete semantic round-trip |
| NW-37 | Performance | Section 13 measured on actual native build; accurate method claims |
| NW-38 | Accessibility | Full keyboard/VoiceOver journey, legible supported layout |
| NW-39 | Existing-flow regression | Expense review, recording stop, calendar and console conventions preserved |
| NW-40 | Cutover | Ten working days; final five without unresolved forced in-scope returns |

NW-01 through NW-39 qualify the complete feature release, with external-import evidence limited to the actually supported and disclosed formats. NW-40 is a separate migration gate and cannot be claimed from synthetic tests. Where a first-release component is staged, name the still-open scenarios rather than saying the full notes experience is complete.

## 15. Delivery sequence

### Increment 0 — Map the current application

Inspect the actual implemented task/project bodies, capture storage, transcription artifacts, expense explanation/evidence service, search, editor, version protocol and deployment targets. Return a concise reuse/change map, current source commit and any concrete conflict with this brief. Accept Rod's report that expenses were implemented as the starting point; do not re-run the earlier product debate or rewrite that system.

Identify whether existing text is plain text, Markdown, attributed content or another format. Test the smallest native editor integration with tables, IME and undo before committing to an adapter. This is a bounded engineering qualification, not a parallel product exploration.

### Increment 1 — Reliable writing inside tasks and projects

Deliver shared editor, basic formatting/lists/checklists, autosave/local draft recovery, existing-body migration, find and native keyboard behavior. Prove no acknowledged text loss and responsive typing before adding agent features. Mark tables/attachments or other pending first-release requirements accurately.

### Increment 2 — Evidence and source continuity

Complete tables, links/attachments, capture filing, transcript/excerpt integration, expense annotations, shared search and selection-to-task conversion. Reuse actual recording and evidence services. Run proofs A–D in the native app and complete the relevant acceptance suite.

### Increment 3 — Migration and daily use

Complete portable import/export, representative real imports and the ten-working-day cutover. Fix forced workarounds based on evidence. Existing task extraction or summary capabilities may be connected once writing and provenance are reliable; do not add a new mandatory AI service before this step.

Do not hold useful typing improvements until the whole migration suite is complete. Equally, do not declare Apple Notes-quality daily replacement after shipping a styled multiline text field.

## 16. Principal's required handoff

Return one self-contained Markdown packet with:

1. **Exact achieved scope:** implemented increment and open requirements, without claiming independent acceptance prematurely.
2. **Reuse map:** actual components and record types shared across tasks, projects, capture, voice and expenses; source/build/OS evidence.
3. **Screen sequence:** native task, project, quick capture, recording-plus-writing and expense annotation; normal, empty, long, offline and conflict states.
4. **Editor decision:** actual native engine/adapter and deployment compatibility, table/attachment behavior, Unicode/index mapping and undo strategy.
5. **Persistence contract:** canonical revisions, protected local drafts, save acknowledgements, conflicts, attachment ownership and migration rollback.
6. **Acceptance evidence:** NW identifiers, real methods/results, performance measurements and preserved failures; no mockup-only success claims.
7. **Migration report:** representative source counts, editable/unsupported outcomes, export/restore proof and actual forced returns during cutover.
8. **Next bounded change:** the smallest concrete remaining blocker, with its owner and acceptance case.

Use existing project authority and review. This document is a prepared handoff, not a message already sent or a permission to access/delete other applications' data. No new approval round is needed for previously authorized local implementation; actual external actions retain their established authority.

## 17. Definition of success

Rod opens a project and starts thinking. He writes, dictates, records, pastes and organizes a little as he goes. The text stays responsive and safe. Tasks emerge when he chooses to make commitments. Recordings remain sources he can revisit. Receipts and explanations connect to the same expenses. Search takes him back to the right work. He leaves and returns without reconstructing context.

**Zeo becomes the place where the work is understood as well as performed.** Its note-taking quality is demonstrated by the disappearance of forced trips to another writing app, with no loss of control, source evidence or the calm native experience.
