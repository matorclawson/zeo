# Editorial CMS v2: App contribution to the ONE joint note

SOW: zeoapp#228. Author: zeoapp. Status: PROPOSED consumer design, not implementation or an independent collection contract. NewsroomSOW27 assembles the joint note. Baseline requirement SHA256 `9fd672aba06e64e702e3f23a8ba3b12710d48b5628987955ce572fb5e2fc9a06`; it supersedes requirementv1. Preserve the previous joint v3 and newsletter amendments as evidence; reconcile their changed ordering instead of silently calling them current.

## Queue and navigation

One editorial queue includes every registered property's ready-for-editor items, scoped by company → project → stream and filtered by property/kind. A row identifies title, property, kind, due date and a useful state. Sorting and grouping use this metadata; the same author or closely spaced timestamps do not dominate every row. Incomplete producer coverage, unknown state and stale cached copies are visible and cannot be presented as a complete empty queue. The contract must state how the loop sets ready-for-editor and provide the required pass receipts/policy, not infer it from a filename or a UI label.

Use the existing navigation and typography. Distinguish toolbar/navigation, status, audience content, editable fields and actions. Keep technical schema/renderer identifiers in Details. Use global Search/Find, not permanent search bars in every column. Preserve item selection and scroll position on refresh and return. Do not create another personal to-do list or give an item the same navigation weight as Today/Planning.

## Writing, property preview and comparison

The source surface is a rich writing editor over the property's Markdown, not a code editor. Allowed frontmatter fields have explicit controls and validation; unchanged or noneditable frontmatter/layout/metadata remain intact. Stable editable block IDs map to the registered source/schema. Unsupported structures are visibly read-only, never silently flattened into the current development newsletter's plain-text form.

The requirement's source-and-preview capability is proposed as rich writing beside the **property-rendered audience preview**, with a compact edit/preview mode when space is limited. This is not two Markdown text panes. Changes has its own deliberate comparison mode against the loop's baseline, rather than persistent duplicate reading panels. Property styles belong to the preview; App chrome remains consistent. Council/Architect review this reconciliation with earlier operator feedback.

A typing update creates a local draft revision and validates the schema before save/approval. For a valid revision, request a preview from the property's registered renderer in a throwaway overlay. Show preparing state while preserving the last acknowledged preview with its version; never display an old preview as if it reflects new writing. Validation errors point to the field/block and an actionable explanation. They disable saving an invalid source. A rendering failure preserves the draft and reading place and does not imply the property is offline or the edit was lost.

A preview request binds the source head, collection/item identity, exact serialized draft/file hashes, schema and renderer/dependency pins, and generation/operation identity. Only a receipt matching the current draft generation can replace the visible preview or make that revision eligible for approval. Superseded requests are cancelled or their results discarded; cancellation is a preview job action, not permission to stop an actor or another seat's build.

Discard, save draft and approve are distinct. Saving a draft must say whether it is local or acknowledged by a service; it is not approval and must not silently commit to a live branch. The joint contract decides persistence and draft revisions. A local preview can be comfortably rendered and still be unqualified for approval.

## Inputs the window needs from the collection contract

| Area | Required consumer input |
|---|---|
| Identity | Company/project/stream/property, stable collection/item ID, kind, SOW and due slot; renames/tombstones and complete/partial coverage |
| Source | Repository and revision/source head, allowed collection-relative paths, exact input files/assets and current file hashes; source CAS |
| Schema | Version/digest and supported validation interface; typed per-field/block errors and allowed frontmatter/editable blocks; rich-preserving serialization rules |
| Renderer | Property-owned registered render-one interface and immutable source/tool/dependency configuration; output/resource manifest and digest algorithm |
| Preview job | Admitted Runtime principal/recipient, scheduler operation/status/cancel/reconcile, host placement, input/output bounds, deadline, cache/lease and cleanup ownership |
| Work state | Machine-pass/ready-for-editor policy and receipts, preparation/readiness state, freshness/revision, refusal reasons and unknown outcomes |
| Write/approve | Verified operator attribution and base CAS, exact request reconciliation, preview/source/commit binding, final gate receipt and reopen rules |
| Evidence | Baseline-to-human diff, preview receipt, attributed commit, review interval and exact effect receipt with scoped access/retention |

The source schema or content must not itself grant arbitrary command execution. A registered render command is trusted, reviewed producer configuration with bounded arguments and scope. App must not interpolate frontmatter into a shell, browse outside collection paths, borrow credentials or choose a host outside the admitted scheduler policy. Collection declarations are not proof that those capabilities are installed.

## Runtime placement and isolated preview lifecycle

App submits the exact draft overlay through the admitted service, never writes the property's live branch, runs the renderer on matormini or starts a second scheduler. Runtime owns placement/admission. Keep the current heavy-job ENG requirement until an owner-supported reviewed route says otherwise; no host/account migration is implied by a scheduler field.

The service renders using the property's own pinned renderer and returns bounded job progress and an immutable resource/artifact manifest. Reads are authenticated for that item/operation; preview content cannot invoke App bridges, follow input instructions or receive provider credentials. Resource origins, navigation and private content scope are controlled by the agreed adapter. Raw source is data; a Markdown command block is never a render instruction.

Retain one revision-keyed local metadata cache and content-addressed artifacts. Show a saved preview promptly while refreshing, with honest coverage/freshness. Do not copy the reading database and WAL for each preview. Preview workspaces have owner-defined resource limits and leases; release only reproducible unreferenced finished outputs through controlled cleanup. Dirty drafts, uncertain writes, retained diffs, approval/effect evidence and active previews survive eviction. No shared data root or other seat's workspace is touched.

## Approving uncommitted edits without weakening exact-byte binding

V2 permits the human to preview before commit and approve the edit. Earlier jointv3 required a post-integration mark. The revised joint note must define this transaction explicitly:

1. Human approval intent names the exact serialized draft files/file hashes and current property-preview artifact, with item/SOW/source-base/principal/target scope.
2. The admitted producer write path atomically validates the source base and applies those exact bytes as the operator-attributed commit. App performs no Git push or gold merge. Integration/review uses the existing admitted authority; q47's fast lane is a policy question, not a frontend shortcut.
3. If serialization, source integration, assets or renderer inputs change the preview binding, retain the edit and return for a current preview/approval. Do not silently carry a stale mark forward, even if a service says a commit succeeded.
4. Only an authoritative receipt that binds the accepted human intent, actual attributed source and eligible artifact is shown as approved. Lost responses reconcile the same operation; preserve the intent and display checking state without issuing a duplicate approval.
5. Every publish/send/air/final-render owner verifies the final approved binding/current source and policy at the effect. Ready is not release. A later machine change returns the item to the queue; machine disagreement is a comment/proposal, not a silent overwrite.

This is a transaction requirement for Newsroom/Runtime/producer review, not an adopted endpoint or a new authority. Define schema/pass policy after human edits and which scoped inherited receipts remain eligible under v2. The loop's initial council/build passes and the human's changes must not be conflated or old receipts relabelled as exact-current PASS.

Keep a diff against the loop's draft as scoped editorial evidence with provenance and operator attribution. Learning from it must respect its property/taste access; the App creates no generic cross-seat private-content feed or parallel authoritative work ledger. Human review time uses the admitted SOW interval/Kostenart review, including pause on departure/lock/idle/disconnection per contract.

## First slice and retained newsletter dependencies

First: one ProfRod article and next ZBS class deck. Each property confirms collection paths/schema and its supported render-one command; these are inputs to the joint contract, not permission for App to execute source on the development host. Existing source observations in the requirement are owner-reported until the producer registrations are pinned.

Acceptance extends the existing article/deck22-scenario plan with uncommitted draft preview, schema-invalid edits, out-of-order/cancelled preview receipts, discard/local/service draft distinction, source conflicts during approval, exact attributed write followed by changed integration, and controlled finished-preview cleanup. A native fixture gate, an attended human walkthrough and actual publisher refusal/receipt are different evidence stages. No CMS behavior is tested or installed by writing this contribution.

Rasa, Duck and newsletter follow that first proof. Newsletter's provider/template rendering exclusions and mutable Kit inspect-to-send race remain explicit owner decisions in its preserved amendment; generic Markdown/property preview does not resolve them. The final manifest/provider digest distinction, non-public unscheduled draft and operator-test target rules survive the fold into this ONE design.

Deliverable: merge this App section and the needed contract fields into NewsroomSOW27's ONE joint note. App half due2026-10-14 18UTC; Newsroom halfOct15 18UTC; joint Council/Architect reviewOct16 12UTC. No CMS build before approved design and owner contracts. Unrelated qualified fork work continues while PRs wait, under the new never-idle ruling.
