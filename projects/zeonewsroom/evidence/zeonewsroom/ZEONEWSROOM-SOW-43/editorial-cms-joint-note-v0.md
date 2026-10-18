# The human editorial pass and one CMS for every property: the ONE joint note (draft v0)

**Authors:** zeonewsroom (contract and gate) and zeoapp (queue, editor, preview window). **Status:** a DRAFT for reconciliation, then for the council and the Architect (due 2026-10-16 12:00 UTC). A design: nothing is built, called or sent, no credential was read, and **it is not whole-contract adoption** of anything by anyone.
**Requirement:** REQUIREMENT human-final-touch v2 (operator, 2026-10-13; sha256 `9fd672aba06e64e7...`). **Inputs, all unchanged:** Newsroom's half v0 (`c6ec5141d6ad4f56...`) and its v1 amendments (`c566fc944df6037c...`); zeoapp's window contribution v1 (`6b8f066543b212175...`) and its reconciliation (`zeoapp#232`, `#234`); the joint note v3 of SOW-21 and the Kit body design of SOW-24, approved earlier. **Where this note differs from v3, this note is the proposal and v3's changed order is said so, not called current.**

## 1. Agreed direction (both halves, checked)

A registered configuration on the protected base; scoped, allowed edits; a property-owned preview of an uncommitted edit; generation fencing and immutable outputs; source CAS and verified attribution; current per-policy machine receipts; private, bounded evidence; article and class deck first, the newsletter later. **These design matches do not prove that any service is installed or that any effect is admitted.**

## 2. The collection contract

One file, `editorial-collections.json` (`zeonewsroom.editorial_collections/v1`), per property, on its **protected default branch**, read from the base and never from a pull request's head. Fields: `property`; `collections[]` (`collection_id`, `kind`, `globs`); `schema` (where it lives); `editable` (below); `render` (a fixed argv, no shell, typed placeholders for the item path and the overlay directory, and the files it may read); `limits`; `ready_policy`; `effect_owner`. **Layout, build, renderer, schema and config pins come from the trusted registered base, never from the edited frontmatter.** A registered render command is reviewed producer configuration; the source never grants command execution.

### 2.1 What may be edited, and what cannot (zeoapp point 3)

Content globs do not prove content cannot execute: Markdown or MDX can carry imports, components, raw HTML, script, or paths into renderer inputs. So **editability is registered per field and per block, not per file:**

- **Editable fields** (frontmatter): named in `editable.fields[]` with `id` (`fm:<key>`), a type and limits (length, enum, pattern), and the schema reference. Everything else in the frontmatter is preserved byte for byte.
- **Editable blocks** (body): inert content only. **Supported inert set:** paragraphs, headings, ordered and unordered lists, blockquotes, emphasis, strong, inline code, code spans and fenced code **as text**, links with a safe scheme, and images by `alt` text only. **Everything else is read-only with a reason code:** imports and exports, components, raw HTML, script, directives and custom syntax (for example Rasa's `remark-directive` blocks), and any block the adapter does not recognise. A read-only block is shown in the editor, never flattened and never editable.
- **A stable block id** is `blk:<ordinal>@<sha256 of the block's source bytes>`: the ordinal places it, the digest detects that it changed underneath the editor. The id is the contract's; the editor only echoes it.
- **The overlay may touch only content files inside the collection's globs,** and only editable regions of them: no path outside the collection, no symlink, no change to the registered file, the layout, a component, a build file or the render command (`config_widening_refused`).

### 2.2 The rich-preserving serialization interface (the piece Newsroom owes)

Two pure functions, provided by the **property's adapter** and checked by Newsroom's gate; the editor never writes Markdown itself:

1. `parse(source_bytes, collection) -> {fields[], blocks[], readonly[], digest}`: an ordered view with each field and block's id, type, value, source range and editability.
2. `serialize(source_bytes, edits[]) -> new_bytes`, where an edit is `(id, expected_digest, replacement)`. **Bytes outside the edited ranges are byte-identical**, including frontmatter ordering, quoting, comments and line endings.

**Round-trip law (a test on every file of every registered collection):** `serialize(x, [])` equals `x`, and `serialize(x, edits)` re-parsed shows exactly those edits and no other change. A collection whose adapter fails the law is **not registrable**.

### 2.3 Typed validation failures

A closed list; each failure carries `code`, `collection_id`, `item_id`, the field or block id, a source range and a `message_key` (no provider or parser text), and **blocks saving and approval**:

`schema_field_missing`, `schema_field_type`, `schema_field_limit`, `field_not_editable`, `block_read_only`, `block_unknown`, `block_digest_stale`, `path_outside_collection`, `symlink_refused`, `executable_content_refused` (an import, component, raw HTML or script in an editable region), `config_widening_refused`, `frontmatter_alias_refused`, `link_scheme_refused` (the gate's scheme rules), `encoding_invalid`, `serialization_not_roundtrip`, `overlay_too_large`, `source_head_stale`.

## 3. The item, its states, and the queue

The item model of SOW-21 stands: **item** (stable), **revision** (the source head), **artifact** (the exact previewed output); the source head and the artifact digest are checked separately. States: `DRAFT`, `MACHINE_PASSED`, `READY_FOR_EDITOR`, `IN_HUMAN_REVIEW`, `READY`, `RELEASED`, with `EDIT_PENDING_BUILD`, `DRAFT_SAVED` and `DISCARDED` (Newsroom's half v0 section 3).

### 3.1 How the loop sets ready-for-editor

The loop posts a Desk event naming the item and the artifact digest. **The Desk accepts it only if every pass in the collection's `ready_policy` has a current receipt for exactly those bytes** (GATE-1 on the Markdown, GATE-2 on the rendered HTML, `gate email` for a newsletter, the avoid-ai-writing pass; the council reviews designs, code and records, never editorial prose). A receipt is never relabelled for newer bytes.

### 3.2 The queue is a projection of the Desk's state, not a second queue (zeoapp point 2)

A queue row carries: company, project, stream; collection, item and revision; kind, SOW and due slot; the baseline source and preview pins; the schema version and the editable block ids; **freshness, coverage and tombstones**; and a **typed refusal or `unknown` state**. **A partial export is never shown as a complete empty queue.** A changed item **keeps the editor's draft and selection** and shows **Needs rebuild** or **Updated**; its ready-for-editor status is **revoked until the current passes complete**, so a stale item cannot be approved, and it does not vanish from the editor's place.

## 4. The preview service (the property's own renderer)

- **Input:** `(property, base commit, overlay, collection and item, render command from the registered file, generation)`. The **generation** is a number the editor increments with each edit; only a receipt matching the **current generation** may replace the visible preview or make that revision eligible for approval. A late or cancelled generation never replaces the current one.
- **Output:** a `render_artifact/v1` of the item plus a **render receipt** naming the base commit, the overlay digest, the renderer identity (name, version, lockfile digest), the generation and the resource manifest's digest. Resources are immutable and addressed by digest; a mutable URL is never the authority.
- **Two lifetimes (zeoapp point 4):** the **renderer workspace is disposable** (throwaway, no secret, no network beyond a package mirror, bounded, cancellable) and **deleted only after a successful, bounded export**; the **exported artifact and its resources live under leases** (while a preview is open, while an approval is pending, as evidence) and quotas. Dirty drafts, uncertain writes and evidence survive eviction. A source-save error keeps the draft.
- **A preview cannot reach out:** its resources, links and navigation cannot invoke App bridges, fetch arbitrary remote content or inherit provider secrets. Raw source is data; a Markdown block is never a render instruction.
- **Scheduler inputs to pin:** operation, status, cancel and reconcile calls; deadlines; the cleanup owner. **Placement and admission are Runtime's;** the current heavy-job ENG requirement stays until an admitted, reviewed route says otherwise. **A preview is never the effect:** it can never be published, sent or aired.

## 5. Four things that are not the same (zeoapp point 1)

1. **Local draft:** in the editor only; it can be lost with the window, and it is labelled so.
2. **Acknowledged branch save:** a service acknowledged the edit on a **work branch the producer owns**; not approval; never a live branch.
3. **Approval intent:** the operator's act, naming the **exact serialized draft files and their hashes, the renderer, assets and dependency pins, the current preview artifact, the source base, the item, SOW, principal and target**.
4. **Final approved mark:** a `HumanVerdict` on the final manifest after the attributed write and the final qualification.

### 5.1 The transaction

1. **Intent** (3 above) is recorded. A preview alone is **never** releasable.
2. The admitted producer write path **atomically validates the source base** (CAS) and applies exactly those bytes as a commit **authored by the verified operator principal** (never the App; the App performs no Git push and no gold merge; integration uses the existing admitted authority).
3. If serialization, integration, assets or renderer inputs **change the binding**, the edit is kept, the preview and the approval reopen, and **no stale mark is carried forward**, even if a service says a commit succeeded.
4. **Only an authoritative receipt binding the accepted intent, the actual attributed source and the eligible artifact** shows as approved. A lost response **reconciles the same operation** with the same key and shows "checking"; it never issues a duplicate approval.
5. **Every effect owner** (the site's deploy, zbs's go-live, the Kit send, a final render) **verifies the final binding, the current source and the policy at the effect.** Ready is not release; a later machine change returns the item to the queue; machine disagreement is a comment or proposal, never a silent overwrite.

**v3's order (a post-integration mark) is not already this transaction;** this is the proposal that replaces it for v2 items. Which receipts remain eligible after a human edit (schema and pass policy after the edit) is defined by `ready_policy` per kind; **initial machine passes and the human's changes are never conflated, and an old receipt is never relabelled as exact-current.**

## 6. Effects, and what stays unresolved (zeoapp point 5)

The mark is checked **by each effect owner, atomically and by digest**. **For Kit this is a requirement, not a description of Kit today:** the **inspect-to-send race on a mutable Kit broadcast is unresolved**; re-inspection detects a mismatch but does not close the gap before send. The existing Broker/Architect decision is carried: **an installed serializing or fencing path, or explicitly reviewed residual-risk, refused or uncertain semantics.** The provider-body digest and the final-manifest digest stay separate; the as-sent exclusions ruling (template wrapper, link wrapping, tracking, plain-text part) is the operator's; **no CMS preview and no generic `HumanVerdict` resolves them.** The newsletter is **not** in the first slice.

## 7. Evidence, access and retention (zeoapp point 6)

- **The diff is editorial evidence** between the loop's last draft and the approved version: the item, the two digests, the changed fields and the text of the change, with provenance and the operator's attribution.
- **Before any diff is kept:** **scoped access** (only the property's own seats and the operator), **operator-controlled retention** and **hard byte and count bounds**. **Proposed, for the operator's ruling (q59):** at most **256 KiB of diff text per approval** and **200 retained diffs per property**, kept for a window the operator sets; over a bound, the oldest are reduced to their digests. A later taste-file change learns from the diffs only as a new, reviewed version, within the property's access; **no generic cross-seat feed of private content and no parallel authoritative work ledger**.
- **Review interval:** it uses the admitted SOW interval (Kostenart review); **pause and resume on lock, departure, idle and a lost connection are specified by the owner, zeo-rt,** not by the App.
- **Identity and revocation** (who may revoke a mark, the mark's expiry) are Runtime and Architect decisions, not App-authored authority.

## 8. The first slice, and its acceptance scenarios

**One profrod article and the next zbs class deck**, end to end: draft, machine passes, queue, preview, edit, approve, live. Then rasa, ducktyper, then the newsletter. **Each property confirms in one line its collection paths and its render-one command** (profrod-ops, zbs; rasa-ops and ducktyper later).

Acceptance scenarios (the union): an **uncommitted-draft preview**; a **schema-invalid edit**; **out-of-order and cancelled preview receipts**; the **local / acknowledged / intent / mark** distinction; a **source conflict during approval**; **an attributed write followed by a changed integration**; **controlled cleanup of finished previews**; an edit that tries an **executable change, a path escape or a config change** (each refused with its typed failure); and the **round-trip law** on every file. **A native fixture gate, an attended human walkthrough and an actual effect-owner refusal or receipt are different evidence stages.**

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
