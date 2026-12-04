sow: zeoapp-SOW-33

# File reconciliation and approval receipt v2 — design only

Inputs: Architect ans_490405afb20ba822/ans_f68aa7639b6195f9; Council
ans_eec814699ba08f88; Newsroom NEWSROOM-INBOX-FILE-CONTRACT-v0-2026-10-18.md.
This additive proposal preserves earlier drafts. Actual33 amendment and exclusive
implementation sequence remain pending. Nothing here is a deployed endpoint.

## Data handoff amendments to Newsroom v0

- Exact saved UTF8 Markdown bytes; LF/noBOM are export refusal conditions, never
  implicit normalization. Require immutable app_revision_id and parent plus
  Markdown SHA. Bind exact metadata bytes with a separately named metadata SHA;
  echo both hashes and app_revision_id in every rendered/refused/unchanged result.
  User subject/preheader changes need a new immutable input identity even when
  Markdown bytes are unchanged. saved_by is untrusted display data, never auth.
- Metadata-last means private staging then exclusive atomic install after body
  durability/validation; a partially written final JSON file is not a marker.
  Readers reject incomplete/malformed batches without recording them accepted.
  Same id/same bytes reconciles; same id/different bytes conflicts. Response
  finalization must also be atomic and exclusive. Lost outcome keeps same id.
- Distinguish contiguous input/export sequence from immutable accepted ledger
  version. Refused input consumes its input id; next input uses a fresh sequence
  and explicit last accepted parent, not a nonexistent rendered predecessor.
  Unchanged rendered digest returns existing version/receipt, not a fake new
  version. Owner must freeze exact refused/unchanged/accepted schemas and fixtures.
- CommonMark subset direction is agreed, exact pinned rule/renderer version and
  golden bytes pending. Decide inline code, autolinks, escapes, reference links,
  nested lists and URI safety explicitly. No active content/network in native
  preview; inert owner HTML display until safe rendering is separately reviewed.
- Each check shows PASS/FAIL/NOT_RUN plus evidence/reason. Unknown checks, missing
  checks and renderer refusal are visible, with draft/history retained. Local
  preview never claims provider/as-sent equivalence.
- G.6 issue_digest covers from_name/subject/plain_text/html, not preheader. Until
  owner defines coverage, exclude preheader from editable transmitted sendcontent
  or require an explicit amended content-binding contract; do not show it as
  approved by the four-string digest. App does not redefine owner digest recipe.
- Fixed remote directories, transport identity, permissions and retention are
  owner receiving inputs, not guessed paths. Existing iMac-initiated SSH push/read
  proposed; no reverse iMac connection, new key, HTTP service or credential.
  Shared-rodbot files are data, never independent operator authentication.

## Authoritative approval/permission record proposal

Required authoritative record fields: schema_version, store_record_id,
request_id, store_head, previous_store_head, event, operator_proof,
issue_id, owner_version_id, owner_parent_version_id, issue_digest,
app_revision_id, input_metadata_sha256, markdown_sha256, recorded_at.
Events are approve, void and permit_send; exact schema/limits/digest encoding
must be frozen with owner golden vectors before implementation. Proposed digest
encoding is lowercase64hex; no caller-selected hash algorithm or serialization.

operator_proof requires proof_kind and trusted actor subject/time provenance.
Interim is honestly local iMac host/user proof under Council conditions, never
ZEOconnect proof; record subject as a typed admitted local principal, not an
invented gateway UUID or saved_by text. Historical kinds never relabel.
Store record/head receipt is produced only after durable commit and authenticated
admission; payload fields alone are not that receipt. Request-id idempotency and
same-request authoritative read reconcile unknown outcomes without re-asking.

Approve requires the CURRENT immutable owner version and exact rendered digest,
bound to the selected local revision and owner accepted receipt. Any unsaved edit,
new local input, newer owner version or read-back mismatch disables subsequent
permission and voids approval/permission through explicit durable transitions.
Do not silently approve a different owner digest or carry old proof to new bytes.

permit_send is a SEPARATE record additionally binding approval_store_record_id,
fresh_readback_id, readback_issue_digest and readback_time; these come from the
admitted owner read-back, equal the current approved digest and current owner
version. Freshness bound/current-head fence need owner agreement, not a guessed
TTL. No provider send, scheduling or campaign mutation occurs in App.
Newsroom alone sends and records record_sent or incident; this design cannot
claim to close the known absence of an immutable/conditional provider send bind.

## Admitted receipt transport: UNAVAILABLE, prevents wiring

Council requires Newsroom to read the App STORE's authoritative server-side
record through an ADMITTED authenticated transport, checking record id,
version digest, decision, actor subject, time and current store head. K1 export,
client-side artifacts, untrusted JSON files and mutable rodbot files NEVER satisfy
this check. No such authoritative read/receipt transport is established today.
The App local-only store has no network listener; a new unauthenticated endpoint
or signing scheme is not introduced to bridge the gap. Owner/Architect must name
an admitted path and Council review its exact authentication/provenance first.
Until then: show render evidence as data, refuse authoritative approve/permit
integration, and retain existing separately authorized bridge where applicable.

Decision requested: Council AGREE/AMEND this precise receipt floor; Newsroom
freeze the input/result lineage/checks/dialect fixtures and preheader disposition.
Architect/authority owners name the admitted store-read transport or retain the
gap. No scope mint, integration, native testing or completion is claimed.
