# The human editorial pass and one CMS for every property: the ONE joint note (draft v1)

**Authors:** zeonewsroom (contract and gate) and zeoapp (queue, editor, preview window). **Status:** a DRAFT **v1**, which folds zeoapp's seven reconciliation groups (`zeoapp#254`, `app-reconciliation-v1.md`, sha256 `02aa56438c3096e6...`; none rejected) into v0 (`c6bb6c5e9c3669a5...`, immutable); for the council and the Architect after any last zeoapp check (the council's date is for the council and the Architect 2026-10-16 12:00 UTC). A design: nothing is built, called or sent, no credential was read, and **it is not whole-contract adoption** of anything by anyone.
**Requirement:** REQUIREMENT human-final-touch v2 (operator, 2026-10-13; sha256 `9fd672aba06e64e7...`). **Inputs, all unchanged:** Newsroom's half v0 (`c6ec5141d6ad4f56...`) and its v1 amendments (`c566fc944df6037c...`); zeoapp's window contribution v1 (`6b8f066543b212175...`) and its reconciliation (`zeoapp#232`, `#234`); the joint note v3 of SOW-21 and the Kit body design of SOW-24, approved earlier. **Where this note differs from v3, this note is the proposal and v3's changed order is said so, not called current.**

## 1. Agreed direction (both halves, checked)

A registered configuration on the protected base; scoped, allowed edits; a property-owned preview of an uncommitted edit; generation fencing and immutable outputs; source CAS and verified attribution; current per-policy machine receipts; private, bounded evidence; article and class deck first, the newsletter later. **These design matches do not prove that any service is installed or that any effect is admitted.**

## 2. The collection contract

One file, `editorial-collections.json` (`zeonewsroom.editorial_collections/v1`), per property, on its **protected default branch**, read from the base and never from a pull request's head. Fields: `property`; `collections[]` (`collection_id`, `kind`, `globs`); `schema` (where it lives); `editable` (below); `render` (a fixed argv, no shell, typed placeholders for the item path and the overlay directory, and the files it may read); `limits`; `ready_policy`; `effect_owner`. **Layout, build, renderer, schema and config pins come from the trusted registered base, never from the edited frontmatter.** A registered render command is reviewed producer configuration; the source never grants command execution.

### 2.1 What may be edited, and what cannot (zeoapp point 3)

Content globs do not prove content cannot execute: Markdown or MDX can carry imports, components, raw HTML, script, or paths into renderer inputs. So **editability is registered per field and per block, not per file:**

- **Editable fields** (frontmatter): named in `editable.fields[]` with `id` (`fm:<key>`), a type and limits (length, enum, pattern), and the schema reference. Everything else in the frontmatter is preserved byte for byte.
- **Editable blocks** (body): inert content only. **Supported inert set:** paragraphs, headings, ordered and unordered lists, blockquotes, emphasis, strong, inline code, code spans and fenced code **as text**, links with a safe scheme, and images by `alt` text only. **Everything else is read-only with a reason code:** imports and exports, components, raw HTML, script, directives and custom syntax (for example Rasa's `remark-directive` blocks), and any block the adapter does not recognise. A read-only block is shown in the editor, never flattened and never editable.
- **A block reference is `blk:<ordinal>@<sha256 of the block's source bytes>` and is scoped to the parsed base revision:** the ordinal places it, the digest detects that it changed underneath the editor. **It is not a stable identity across insertion, deletion, splitting or reordering, and the ordinal is never a permanent identity.** The adapter returns **the authoritative mapping after every reparse**; if an operation or mapping is not supported the operation is **refused explicitly** and the draft is kept; **an edit is never silently remapped to another block.** The id is the contract's; the App keeps a local focus token and invents no block id.
- **The overlay may touch only content files inside the collection's globs,** and only editable regions of them: no path outside the collection, no symlink, no change to the registered file, the layout, a component, a build file or the render command (`config_widening_refused`).

### 2.2 The rich-preserving serialization interface (the piece Newsroom owes)

Two pure functions, provided by the **property's adapter** and checked by Newsroom's gate; the editor never writes Markdown itself:

1. `parse(source_bytes, collection) -> {fields[], blocks[], readonly[], digest}`: an ordered view with each field and block's id, type, value, source range and editability.
2. `serialize(source_bytes, edits[]) -> new_bytes`, where an edit is `(id, expected_digest, replacement)`. **The normalized edit model of the first slice is REPLACEMENT-ONLY:** the text of an editable field or of an existing editable block. **Insert, delete, split, join and reorder are not supported in the first slice** and are refused with `structure_change_unsupported`; an adapter may declare more, each with its own round-trip tests. New text is validated under the same editable-region policy. **Bytes outside the edited ranges are byte-identical**, including frontmatter ordering, quoting, comments and line endings.

**Read-only and unknown blocks already present are retained byte for byte and do not, by themselves, make a document unsaveable;** `block_unknown` and `block_read_only` refuse an attempted unauthorized mutation of one. **Whole-document registration and schema failures are separate and do block.**

**Round-trip law (a test on every file of every registered collection):** `serialize(x, [])` equals `x`, and `serialize(x, edits)` re-parsed shows exactly those edits and no other change. A collection whose adapter fails the law is **not registrable**.

### 2.3 Typed validation failures

A closed list; each failure carries `code`, `collection_id`, `item_id`, **a location (a field id, a block reference with range, or `document` when there is none),** and a `message_key` (no provider or parser text), and **blocks saving and approval**:

`schema_field_missing`, `schema_field_type`, `schema_field_limit`, `field_not_editable`, `block_read_only`, `block_unknown`, `block_digest_stale`, `path_outside_collection`, `symlink_refused`, `executable_content_refused` (an import, component, raw HTML or script in an editable region), `config_widening_refused`, `frontmatter_alias_refused`, `link_scheme_refused` (the gate's scheme rules), `encoding_invalid`, `serialization_not_roundtrip`, `overlay_too_large`, `source_head_stale`, `structure_change_unsupported`. **The App appends no ad hoc strings; the codes are the contract's.**

## 3. The item, its states, and the queue

The item model of SOW-21 stands: **item** (stable), **revision** (the source head), **artifact** (the exact previewed output); the source head and the artifact digest are checked separately. States: `DRAFT`, `MACHINE_PASSED`, `READY_FOR_EDITOR`, `IN_HUMAN_REVIEW`, `READY`, `RELEASED`, with `EDIT_PENDING_BUILD`, `DRAFT_SAVED` and `DISCARDED` (Newsroom's half v0 section 3).

### 3.1 How the loop sets ready-for-editor

The loop posts a Desk event naming the item and the artifact digest. **The Desk accepts it only if every pass in the collection's `ready_policy` has a current receipt for exactly those bytes** (GATE-1 on the Markdown, GATE-2 on the rendered HTML, `gate email` for a newsletter, the avoid-ai-writing pass; the council reviews designs, code and records, never editorial prose). A receipt is never relabelled for newer bytes.

### 3.2 The queue is a projection of the Desk's state, not a second queue (zeoapp point 2 and group 1)

A queue row carries: **a display title and a bounded summary (at most 280 characters) taken from producer metadata or the source, with provenance; a summary is navigation help, never a pass receipt or an authority;** company, project, stream; collection, item and revision; kind, SOW and due slot; the baseline source and preview pins; the schema version and the editable block ids; **freshness, coverage and tombstones**; and a **typed refusal or `unknown` state**. **The row's revision key, its as-of source revision, its coverage (complete or partial) and tombstones are explicit.** **Visible by default:** title, property and kind, due slot and a useful state; **company, project and stream are the navigation's scope; SOW, digests, schema and editable ids belong to Details.** The App applies an export **atomically to one revision-keyed projection;** a partial page or a disconnect **never removes unseen items and never shows complete-empty;** the cache is a projection, **not a second Desk or work ledger.** **A partial export is never shown as a complete empty queue.** A changed item **keeps the editor's draft and selection** and shows **Needs rebuild** or **Updated**; its ready-for-editor status is **revoked until the current passes complete**, so a stale item cannot be approved, and it does not vanish from the editor's place; an explicit tombstone or a source change keeps the open draft and place, marks the item unavailable, Updated or Needs rebuild, and disables approval.

## 4. The preview service (the property's own renderer)

- **Input:** `(property, base commit, overlay, collection and item, render command from the registered file, generation)`. The **generation** is a number the editor increments with each edit; only a receipt matching the **current generation** may replace the visible preview or make that revision eligible for approval. A late or cancelled generation never replaces the current one.
- **The request and the receipt bind, together:** the **schema and adapter digest, the exact serialized input-file manifest, the renderer, dependency and asset pins, the collection and item identity, the verified principal and target scope, and the draft-session and operation identity,** besides the base commit, overlay and generation. **A generation number alone is not enough across windows, restarts or sessions:** a receipt is accepted only if the scoped draft-session id, the generation, the input manifest and the operation **all** match. **A mismatch or an unknown outcome never enables Approve.** The last acknowledged preview stays visible while a replacement is prepared, **labelled as a previous version.** Invalid edits and render failures keep the writing, the selection and recovery intact; ordinary chrome shows no raw provider or parser text.
- **Output:** a `render_artifact/v1` of the item plus a **render receipt** naming the base commit, the overlay digest, the renderer identity (name, version, lockfile digest), the generation and the resource manifest's digest. Resources are immutable and addressed by digest; a mutable URL is never the authority.
- **Two lifetimes (zeoapp point 4):** the **renderer workspace is disposable** (throwaway, no secret, no network beyond a package mirror, bounded, cancellable) and **released after a successful, bounded export:** the export first **verifies every artifact and resource and acquires its lease, then releases the workspace;** **failed and cancelled work also has bounded, owner-controlled cleanup after its terminal outcome,** once the diagnostics and the input needed for recovery are kept; unknown operations reconcile before disposal; cleanup never kills another actor or touches another seat's workspace**; the **exported artifact and its resources live under leases** (while a preview is open, while an approval is pending, as evidence) and quotas. Dirty drafts, uncertain writes and evidence survive eviction. A source-save error keeps the draft.
- **A preview cannot reach out:** its resources, links and navigation cannot invoke App bridges, fetch arbitrary remote content or inherit provider secrets. Raw source is data; a Markdown block is never a render instruction.
- **Scheduler inputs to pin:** operation, status, cancel and reconcile calls; deadlines; the cleanup owner. **Placement and admission are Runtime's;** the current heavy-job ENG requirement stays until an admitted, reviewed route says otherwise. **A preview is never the effect:** it can never be published, sent or aired.

## 5. Four things that are not the same (zeoapp point 1)

1. **Local draft:** recoverable in the App's **bounded, property-scoped draft store,** with **acknowledged local persistence shown separately from service acknowledgement.** Until the local write is acknowledged the editor shows **Unsaved;** if it fails the text stays in memory and recovery or export is explained. **Closing, restarting or disconnecting never silently discards an acknowledged local draft; discard is explicit.** A local, recovered or exported copy is **never** a service save, an approval or a release. Quotas refuse new materialization or report a storage error **rather than deleting dirty drafts, uncertain operations or leased evidence;** the exact limits and access policy need the owner's review and **no unlimited storage is promised.** One metadata store and content-addressed inputs and outputs; the reading database and WAL are not copied per preview.
2. **Acknowledged branch save:** a service acknowledged the edit on a **work branch the producer owns**; not approval; never a live branch.
3. **Approval intent:** the operator's act, naming the **exact serialized draft files and their hashes, the renderer, assets and dependency pins, the current preview artifact, the source base, the item, SOW, principal and target**.
4. **Final approved mark:** a `HumanVerdict` on the final manifest after the attributed write and the final qualification.

### 5.1 The transaction

1. **Intent** (3 above) is recorded. A preview alone is **never** releasable.
2. The admitted producer write path **atomically validates the source base** (CAS) and applies exactly those bytes as a commit **authored by the verified operator principal** (never the App; the App performs no Git push and no gold merge; integration uses the existing admitted authority).
3. If serialization, integration, assets or renderer inputs **change the binding**, the edit is kept, the preview and the approval reopen, and **no stale mark is carried forward**, even if a service says a commit succeeded.
4. **Only an authoritative receipt binding the accepted intent, the actual attributed source and the eligible artifact** shows as approved. A lost response **reconciles the same operation** with the same key and shows "checking"; it never issues a duplicate approval.
5. **Every effect owner** (the site's deploy, zbs's go-live, the Kit send, a final render) **verifies the final binding, the current source and the policy at the effect.** Ready is not release; a later machine change returns the item to the queue; machine disagreement is a comment or proposal, never a silent overwrite.

### 5.2 Pending is not approved: the independently acknowledged outcomes

Each step is acknowledged on its own, under the **operation id that is the reconcile key**: `intent_accepted`, `write_applied` (the attributed CAS commit), `integrated`, `qualified` (the final passes), `approved` (the final mark). Besides these, the **authoritative non-final outcomes are named:** `pending`, `uncertain`, `refused` (with the typed reason) and `reopened` (the binding changed). **An accepted intent or a branch-save receipt never renders the item Approved;** any change to the bound files, assets, schema, renderer or source **reopens the current preview and the approval;** an inherited pass is scoped to its verified unchanged inputs and **an initial receipt is never labelled exact-current.** A failed approval **retains the exact draft and the accepted intent;** a lost response **reconciles the same operation** and never submits another approval to recover a missing display. **The final effect receipt, the final mark and the delivery or release outcome are three different things.**

**v3's order (a post-integration mark) is not already this transaction;** this is the proposal that replaces it for v2 items. Which receipts remain eligible after a human edit (schema and pass policy after the edit) is defined by `ready_policy` per kind; **initial machine passes and the human's changes are never conflated, and an old receipt is never relabelled as exact-current.**

## 6. Effects, and what stays unresolved (zeoapp point 5)

The mark is checked **by each effect owner, atomically and by digest**. **For Kit this is a requirement, not a description of Kit today:** the **inspect-to-send race on a mutable Kit broadcast is unresolved**; re-inspection detects a mismatch but does not close the gap before send. The existing Broker/Architect decision is carried: **an installed serializing or fencing path, or explicitly reviewed residual-risk, refused or uncertain semantics.** The provider-body digest and the final-manifest digest stay separate; the as-sent exclusions ruling (template wrapper, link wrapping, tracking, plain-text part) is the operator's; **no CMS preview and no generic `HumanVerdict` resolves them.** The newsletter is **not** in the first slice.

## 7. Evidence, access and retention (zeoapp point 6)

- **The diff is editorial evidence** between the loop's last draft and the approved version: the item, the two digests, the changed fields and the text of the change, with provenance and the operator's attribution.
- **Before any diff is kept:** **scoped access** (only the property's own seats and the operator), **operator-controlled retention** and **hard byte and count bounds**. **Proposed, for the operator's ruling (q59):** at most **256 KiB of diff text per approval** and **200 retained diffs per property**, kept for a window the operator sets; over a bound, **only copies that no approval, evidence lease or ruling references and that retention allows are reduced to their digests; protected, leased evidence survives or refuses further retention until an owner resolves capacity.** Optional learning copies are distinct from authoritative evidence. A later taste-file change learns from the diffs only as a new, reviewed version, within the property's access; **no generic cross-seat feed of private content and no parallel authoritative work ledger**.
- **Review interval:** it uses the admitted SOW interval (Kostenart review); **pause and resume on lock, departure, idle and a lost connection are specified by the owner, zeo-rt,** not by the App.
- **Identity and revocation** (who may revoke a mark, the mark's expiry) are Runtime and Architect decisions, not App-authored authority.

## 8. The first slice, and its acceptance scenarios

**One profrod article and the next zbs class deck**, end to end: draft, machine passes, queue, preview, edit, approve, live. Then rasa, ducktyper, then the newsletter. **Each property confirms in one line its collection paths and its render-one command** (profrod-ops, zbs; rasa-ops and ducktyper later).

Acceptance scenarios (the union): an **uncommitted-draft preview**; a **schema-invalid edit**; **out-of-order and cancelled preview receipts**; the **local / acknowledged / intent / mark** distinction; a **source conflict during approval**; **an attributed write followed by a changed integration**; **controlled cleanup of finished previews**; an edit that tries an **executable change, a path escape or a config change** (each refused with its typed failure); and the **round-trip law** on every file. Added by zeoapp's reconciliation (falsifiable specifications, not passing tests): (a) an **acknowledged local draft survives** window close, restart and an invalid edit, and a **local disk-full failure is visible**; (b) a **partial export, an explicit tombstone and a changed source** preserve focus and the dirty draft **without a stale approval**; (c) **two windows or a restart with the same generation number cannot accept each other's preview;** (d) **insertion before a block, split, join and duplicate blocks cannot retarget an edit;** (e) **unchanged unsupported blocks round-trip without flattening;** (f) **a failed or cancelled export reaches bounded cleanup while the active preview and approval evidence survive quota pressure;** (g) **an accepted intent, a branch-save or a lost reply never masquerade as a final mark.**

**A native fixture gate, an attended human walkthrough and an actual effect-owner refusal or receipt are different evidence stages.**

## 9. What is established, and what is not

**Not yet established as owner-supported, admitted CMS routes for the App:** the preview host and its admission and quota (zeo-rt); the operator identity, the verifier and the review-interval service (zeo-rt); the admitted attributed repository write (zeoconnect); the `EDITED`, `PREPARED` and `READY_FOR_EDITOR` Desk events and the adapters' `parse`/`serialize` (Newsroom, with each property); each property's registered file. **Current source and API capabilities elsewhere are not proof of this binding, and the App's lack of proof is not proof that the owners have nothing.** Owner, source, contract, installation and qualification are pinned separately.

## 10. Who owns what

| Owner | Owns |
|---|---|
| zeonewsroom | the collection contract, the item and gate states, the Desk events, the gate, the validation words and the serialization law, the evidence record |
| zeoapp | the queue, the editor and the preview window over the contract |
| zeo-rt | the preview host, placement and admission, operator identity and verifier, review intervals |
| zeoconnect | the admitted attributed repository write and any Broker route the preview uses |
| each producer (profrod-ops, zbs, rasa-ops, ducktyper) | its registered file, its render-one command, its adapter's `parse`/`serialize`, its effect-owner check |
| The Architect | decisions of record on q42 to q44 and q47; who may revoke a mark |
| The operator | the retention window and bounds (q59); the as-sent exclusions |

## 11. Questions

q57 (overlay scope: content globs and editable regions only, as in 2.1), q58 (the registered file on the protected base), q59 (diff retention and bounds). **New:** q77, is a collection whose adapter fails the round-trip law refused registration (proposed: yes)? q78, is the supported inert block set in 2.1 the right first set for a profrod article and a zbs class deck (the producers confirm)?
