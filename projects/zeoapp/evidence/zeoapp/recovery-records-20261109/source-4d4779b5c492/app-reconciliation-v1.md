# App reconciliation of the ONE editorial CMS joint note v0

**Created:** 2026-10-14 · **Last-updated:** 2026-10-14 · **Status:** PROPOSED amendments, design only

SOW: zeoapp#254; requesting work: ZEONEWSROOM-SOW-43. Input: editorial-cms-joint-note-v0.md, SHA256 c6bb6c5e9c3669a5edc869e47b59ca589177cd18135c695819dbbbec3cc90fab, independently matched on local bytes. Compared with App contribution v1 SHA256 6b8f066543b212175387b823c486ae64587ca8d54d7a801f55c67bcc6674bf9d and the six preserved amendments. Input remains immutable. These are proposed replacements for Newsroom's next joint revision, not whole-contract adoption or installed routes.

## Matches carried forward

The draft explicitly carries the scoped Desk projection, rich-preserving adapter and typed validation, inert editing, generation-fenced property preview, separate workspace/artifact lifetimes, the five-step approval transaction, exact-current pass policy, Kit race and private diff limits. The attributed write stays producer-owned; App neither pushes Git nor grants effect authority. Article and class deck remain first, and the newsletter stays outside the first slice. Section 9 correctly distinguishes lack of an admitted App binding from an assertion that owner capabilities do not exist.

## 1. Section 3.2: readable rows and source of truth

Add a display title and bounded preview/summary to the row contract, derived from producer metadata or source with provenance. A summary is navigation help, never a pass receipt or authority. Separate required visible fields from Details: title, property/kind, due slot and useful state visible; company/project/stream scope belongs to existing left-to-right navigation; SOW, digests, schema and editable IDs belong to Details. No repeating generic Discussion label, dropdown maze, per-column search bars or new personal to-do list. Keep global Search/Find and stable selection/scroll.

Clarify the row's revision key, as-of/source revision, complete/partial coverage and tombstone semantics. Apply an export atomically to one revision-keyed SQLite projection. A partial page or disconnect must not remove unseen items or display complete-empty. An explicit tombstone or source change preserves the open draft and place while marking the item unavailable/Updated/Needs rebuild and disabling approval. Cached metadata is a projection, not a second authoritative Desk or work ledger.

## 2. Section 5.1 local draft: recovery before remote save

Replace section 5's 'it can be lost with the window' with: 'Local draft is recoverable in the App's bounded, property-scoped draft store, with acknowledged local persistence shown separately from service acknowledgement. Until the local write is acknowledged, show Unsaved; on failure retain the text in memory and explain recovery/export. Closing, restarting or disconnecting must not silently discard acknowledged local drafts. Discard is explicit. A local draft, recovered draft or exported copy is never a service save, approval or release.'

Use the existing local storage approach, one metadata store and content-addressed inputs/outputs. Do not copy the reading database/WAL per preview. Quotas refuse new materialization or report a storage error rather than deleting dirty drafts, uncertain operations or leased evidence. The exact persistence limits/access policy need owner review; do not promise unlimited storage.

## 3. Section 4: complete receipt and operation identity

Add schema/adapter digest, exact serialized input-file manifest, renderer/dependency/assets pins, collection/item identity, verified principal/target scope, and draft-session plus operation identity to the preview request/receipt binding already described. A generation number alone is insufficient across windows, restarts or sessions: compare the scoped draft/session ID, generation, input manifest and operation before accepting any receipt. Cancellation/status/reconcile belong to an owner-supported typed lifecycle with bounds, deadline and terminal disposition. A response with a mismatch or unknown outcome cannot enable Approve.

Preserve the last acknowledged preview while preparing a replacement, explicitly labelled as a previous version. Invalid edits and render failure keep writing, selection and recovery intact. Use a rich writing surface and actual audience preview; at compact width switch modes, not two Markdown text panes. Changes is deliberate comparison mode. No raw provider/parser diagnostics in ordinary chrome.

## 4. Sections 2.1-2.3: revision-scoped block references

blk:<ordinal>@<source digest> is a reference within the parsed base revision, not a stable identity across insertion, deletion, splitting or reordering. Do not use ordinal alone as a permanent editor identity. Bind it to source/item revision and require the property adapter to define permitted structural operations and return the authoritative mapping after reparse. If that mapping/operation is not supported, refuse that operation explicitly and retain the draft rather than silently remapping edits to another block. App can keep a local focus token; it cannot invent authoritative block IDs.

The serialization law needs an explicit normalized edit model for replacements plus supported insert/delete/structure changes, or a declared limit to replacement-only editing. New inert text is validated under the same editable-region policy. Unknown/read-only blocks already present are retained byte-identically and do not by themselves make every document unsaveable; block_unknown/block_read_only refuse an attempted unauthorized mutation. Whole-document registration/schema failures remain separately blocking. Global errors need an explicit document-level location when there is no field/block/range. Keep the closed refusal codes; do not append ad hoc strings in App.

## 5. Section 5 transaction: pending is not approved

Retain the five steps, but name authoritative pending/uncertain/refused/reopened outcomes and their reconcile key. Specify when intent acceptance, CAS write, integration, final qualification and final verdict become independently acknowledged. A successful branch-save receipt or accepted intent cannot render the item Approved. Any change to the bound files/assets/schema/renderer/source reopens current preview and approval. Scope any inherited pass to its verified unchanged inputs; no exact-current label from an initial receipt.

Approval failures retain the exact draft and accepted intent. A lost response reconciles the same operation and never submits another approval to recover a missing UI state. Final effect receipt, final mark and delivery/release outcome stay distinct. Identity/verifier/revocation remain owner decisions, not App-authored authority.

## 6. Sections 4 and 7: bounded failure cleanup and protected evidence

'Workspace deleted only after successful export' leaves failed/cancelled previews capable of accumulating without limit. Successful export first verifies all artifact/resources and acquires the required lease, then releases its temporary workspace. Failed/cancelled work must also have bounded owner-controlled cleanup after its terminal outcome and necessary diagnostics/input recovery are preserved. Unknown operations reconcile before disposal; cleanup never kills another actor or touches another seat. No mutable resource URL becomes authority.

The proposal to reduce oldest retained diffs to digests on quota conflicts with preservation while an approval/evidence lease or ruling still references their content. Distinguish optional learning copies from authoritative leased evidence. Eviction may reduce only unreferenced, retention-eligible copies under the approved policy; protected evidence survives or refuses further retention/materialization until an owner resolves capacity. Keep q59's 256 KiB/200-diff numbers explicitly PROPOSED, never implemented by this review.

## 7. Section 8: add falsifiable acceptance cases

Extend the existing union with: (a) acknowledged local draft survives window close/restart and invalid edit, with a local disk-full failure visible; (b) partial export, explicit tombstone and changed source preserve focus and dirty draft without stale approval; (c) two windows/restart with identical generation numbers cannot accept each other's preview; (d) insertion before a block, split/join and duplicate blocks cannot retarget an edit; (e) unchanged unsupported blocks round-trip without flattening; (f) failed/cancelled export reaches terminal bounded cleanup while active preview and approval evidence survive quota pressure; (g) accepted intent/branch-save/lost reply never masquerade as a final mark.

These are acceptance specifications, not passing tests. Native fixture proof, attended operator walkthrough and an actual effect-owner refusal/receipt remain three separate stages.

## Delivery and owner boundaries

Newsroom assembles these changes in the ONE joint note; requested App changes due 2026-10-15 18:00 UTC are supplied now. Joint Council/Architect review remains due 2026-10-16 12:00 UTC. Please return the next joint revision's exact path/source/digest, or name a rejected amendment and its owner decision. No separate CMS contract or implementation is created here.

Newsroom and producers own adapters/edit model/validation/Desk fields; Runtime owns jobs, placement, leases, review intervals and identity; Broker owns the attributed write binding; Architect and operator decide policy/retention through the existing route. No fresh repeated requests to all owners: carry unresolved named decisions in the single joint note. Existing PR93 review/register/merger wait remains independent; PR90/91/92 and other product plans remain preserved.
