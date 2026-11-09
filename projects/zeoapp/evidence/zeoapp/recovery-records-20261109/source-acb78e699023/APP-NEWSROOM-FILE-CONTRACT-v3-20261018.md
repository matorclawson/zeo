sow: zeoapp-SOW-33

# App/Newsroom file contract v3 — consolidated draft for agreement

One proposed DATA contract, superseding App v1 and Newsroom v0 only upon owner
agreement. Incorporates Council zc-app33-filecontract-v1 A1-A7 and Newsroom
ans_319845845d3bdce1. Neither renderer, paths, transport nor App adapter is claimed
installed. Approval/permit receipt contract remains separate and unwired.

## Ownership and transport

App owns exact saved Markdown, durable local revision id/history and native
preview. Newsroom owns deterministic rendering and G.6 rendered issue_digest.
No HTTP service. AUTOMATED TRANSFER IS DISABLED: existing full-shell rodbot SSH
is not least-privilege App authority. Current fallback is operator-manual handoff
of the immutable batch; it is a human step, not agentic/connected acceptance.
Any dedicated key/helper requires explicit Architect authorization and Council
review: fixed receive/read commands and directories, restricted origin, no PTY
or forwarding. No account, key or helper is created by this contract.

Proposed remote inbox/outbox roots from Newsroom are
/Volumes/ZeoWork/zeo-newsroom/inbox and /Volumes/ZeoWork/zeo-newsroom/outbox,
with issue/revision children. They are NOT activated until Architect/ops binds
owners, fixed paths and permissions at receiving. Shared-rodbot policy is not
per-seat OS isolation. Refuse symlinks, traversal, unsafe ownership/modes and
caller-selected roots. No Mac-mini-initiated connection into iMac.

## Immutable request batch and completion

Issue id is owner-issued, revision id App-issued, both restricted opaque path
components; exact grammar must be frozen with fixtures. App persists a local
save/history before export. Batch files are draft.md, revision.json, COMPLETE.json.
Closed revision.json fields: schema_version=1, issue_id, revision_id,
parent_revision_id(nullable), app_store_revision_id, markdown_sha256, subject,
preheader(nullable). app_store_revision_id identifies the durable local save;
it is not approval or authentication. No sender address/name or caller actor
field is imported; Newsroom pins sender values.

Markdown digest is SHA256 of EXACT saved UTF8 bytes, lowercase64hex. No newline,
normalization or line-ending conversion; LF/noBOM and SOW32 Unicode17 policy are
refusal conditions at App export AND before owner rendering. Any subject or
preheader edit creates a new input identity even if Markdown bytes are unchanged.
metadata_sha256 separately hashes exact revision.json bytes, never a reserialize.

COMPLETE.json, written last, has closed fields schema_version=1, issue_id,
revision_id, markdown_sha256, metadata_sha256. Stage privately, flush validated
files, then atomic no-overwrite final install; marker presence is not enough:
reader recomputes BOTH hashes and checks all ids against metadata/path. Refuse
partial or mismatched batches. Metadata or marker may never become visible via
a partial final-file write. Interrupted installation preserves source/history.
Same id/same bytes reconciles; same id/different bytes conflicts; unknown outcome
reconciles that id rather than issuing a fresh one. Do not overwrite/delete old
batches to recover. Exact platform durability mechanics still need source review.

## Text limits and dialect

Owner agrees Markdown<=2MiB, response<=8MiB, <=100checks. Rendered html and
plain_text are EACH<=256KiB per owner gate. Proposed subject/from_name<=150Unicode
scalars and600UTF8bytes each; preheader<=200scalars and800bytes. Refuse rather
than truncate. Subject/from_name plain text: no angle brackets, links or invisible
characters; exact owner field-validation rules must be pinned. Sender is owner
configuration, not App input. SOW32 policy and strict UTF8/surrogate checks apply
to exported textual input; never silently strip source characters.

Owner pins CommonMark subset/profile/rules digest: paragraphs, headings2-3,
emphasis/strong, https links, lists, block quotes, thematic break. Unspecified
syntax is refused; explicitly settle inline code/autolinks/escapes/reference
links/nesting/URI safety in profile fixtures before coding. No new renderer
dependency is inferred. Golden input/output vectors precede integration.

Preheader remains an OPEN digest-binding decision: G.6 covers four strings only.
To accept an editable preheader as covered content, owner must demonstrate its
bytes enter hashed rendered output and agree provider-field reconciliation, or
amend content binding. Until then preheader must be null in accepted App batches;
never claim an unhashed provider preheader was approved.

## Outcomes and lineage

Every response has schema_version, issue_id, revision_id, app_store_revision_id,
markdown_sha256, metadata_sha256 and outcome; all input binding fields must match
the outstanding immutable batch. Closed outcomes:
- rendered additionally has render_profile_id, owner_version, parent_version,
  from_name, subject, plain_text, html, issue_digest, checks, receipt.
- unchanged additionally has owner_version, issue_digest and existing receipt;
  never invent a new ledger version for identical rendered bytes.
- refused additionally has code/reason; stable codes markdown_unsupported,
  meta_mismatch, too_large, order, gate_failed, utf8_invalid, duplicate_key,
  unsupported_version. A renderable gate failure remains rendered with FAIL so
  the operator sees exact failing content; pre-render refusal uses refused.

Receipt is ledger_seq plus line_sha256 (authoritative provenance remains a
separate trust requirement). Check entries are id/state/evidence_ref(nullable)/
reason, with state PASS/FAIL/NOT_RUN. No silently omitted/unknown checks. Response
is immutable and installed atomically/exclusively; contradictory outcomes conflict.
Separate .html/.txt are optional derived displays, never canonical digest inputs;
if used, verify exact equality with JSON strings before showing them.

Input sequence/revision id and accepted owner ledger version are DISTINCT.
Refused input retains its id; next input is new and names the last accepted
parent explicitly. Exact ordering/parent fixtures, including refused then retry
and unchanged, must be agreed before adapter implementation. New unsaved/saved
App edits disable use of earlier render evidence as current; stale response
cannot replace the draft. Preserve original/old/new versions and all receipts.

## Digest, UI and authority

G.6 is SHA256 of UTF8 canonical JSON of from_name/subject/plain_text/html, sorted
keys, compact comma/colon separators, ensure_ascii=false. App verifies owner
published golden byte vectors; it does not redefine the algorithm or substitute
Markdown SHA. Require Swift/Python byte-equal fixtures for controls, nonBMP,
U+2028, quote and backslash, plus lone-surrogate refusal. Serialization fixtures
with forbidden input text are not acceptance of such text in real batches.

App shows exact rendered strings/digest/version and check states/reasons. HTML
is SOURCE TEXT ONLY: no network loads, fonts/CSS/pixels, script, navigation or
link-follow. Native Markdown preview is explicitly not HubSpot/as-sent.

Returned files are DATA ONLY, never approval. No imported approved/permit field.
App operator clicks stay in its authoritative store bound to owner current
rendered digest/version. Separate permit requires fresh owner read-back and
current approval; edits/mismatch void both. Council requires an ADMITTED
authenticated authoritative read/receipt transport for Newsroom to trust that
store record; that transport is UNAVAILABLE. No unauthenticated endpoint,
shared-file proof, K1 advisory export or new signing scheme fills this gap.
No provider dispatch/send/scheduling in App. Feedback anchor/status/receipt
schema remains a separate required owner agreement; opaque location is not
verified resolution. Actual33 approval amendment/exclusive sequence still pending.

AGREE/AMEND requested on this consolidation, proposed field limits/preheader
rule and lineage fixtures. No native, transfer, UI or live acceptance claimed.
