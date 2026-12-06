# SAMPLE newsletter feedback round trip

sow: zeoapp-SOW-33

The current desktop editor opens local Rasa saved copies and `.zeodraft`
archives. It has no accepted Newsroom revision binding or feedback export.
The first usable slice must let the operator inspect an exact SAMPLE rendered
revision, write feedback, export it once, see producer retrieval and response,
then approve that specific revision. Sending remains a separate permission.

## Proposed first-slice boundary

Extend the existing editor rather than create another editor. Keep local recovery
history separate from an immutable accepted-render binding: issue ID, App input
revision, owner version, input hashes and rendered issue digest. A local archive
hash or edit counter is not a rendered issue digest or owner version. Edits
invalidate the current binding for new approval while retaining earlier history.

Prepare exact feedback UTF-8 bytes once using the agreed v3 fields:
`schema_version`, `issue_id`, `feedback_id`, `revision_id`, `owner_version`,
`issue_digest`, and `items` with `anchor`, `kind`, `text`. Retain the exact bytes,
their SHA256 and request ID. Export through explicit local file selection and
exclusive temporary-file/fsync/link installation. Do not add a remote shell,
directory watcher, account, credential, listener or transport service. Manual
transfer remains the fallback until a restricted receiving path is admitted.

Enforce agreed field/file bounds and the pinned export text policy before export.
The separate d43 policy qualification remains parked under SOW-32: do not silently
copy it into this branch or treat source agreement as native qualification.

Match owner receipts to exact feedback bytes and the original target. Preserve
stale/conflicting outcomes; opaque anchors do not prove quote matching. Newsroom
must address the three PR61 crash-recovery/encoding findings in a follow-up PR.

The per-item response proposal remains unagreed: original feedback hash plus item
index and original target, new render target, producer response and proposed
resolution. Only an explicit operator action against the new revision confirms
addressed. Do not infer it from a render, receipt, checkpoint or producer proposal.

Approval is a separate App-owned durable decision against the exact current
rendered digest. Keep it disabled with an actionable reason until approved proof,
storage and fresh revision-specific decision readback exist. No file imports an
approval or permission. This proposal grants no new identity/decision transport.

## Workflow

```mermaid
flowchart LR
    A[Open SAMPLE rendered revision] --> B[Inspect content and checks]
    B --> C[Write feedback in desktop app]
    C --> D[Prepare immutable bytes and target binding]
    D --> E[Export local file once]
    E --> F[Owner retrieves and records exact target]
    F --> G[Show matched retrieval receipt]
```

```mermaid
flowchart LR
    A[Original feedback retained] --> B[Owner responds with new rendered revision]
    B --> C[Match feedback hash and item]
    C --> D[Show response and proposed resolution]
    D --> E{Operator confirms against new revision}
    E -->|Yes| F[Record addressed for this revision]
    E -->|No| G[Keep unresolved and retain history]
```

```mermaid
flowchart LR
    A[Current exact rendered revision] --> B{Proof and fresh decision binding available}
    B -->|No| C[Approval disabled with reason]
    B -->|Yes| D[Explicit operator approval]
    D --> E[Persist exact revision decision]
    E --> F[Sending requires separate permission]
    A --> G[Edit or digest change invalidates new approval]
```

## Implementation and checks

Existing seams are `OperatorNewsletterEditorView.swift`,
`OperatorNewsletterEditingSession.swift` and `OperatorNewsletterLocalFiles.swift`.
Keep the accepted-render/feedback model separate from recovery archive schema.
Display owner HTML as source text only; do not execute its scripts, navigation,
network or external resources. The current local layout is not an as-sent preview.

Meaningful controls: edit invalidates render binding; archive SHA cannot substitute
for issue digest; retry retains bytes/ID; changed bytes under one ID conflict;
stale receipt cannot retarget feedback; producer resolution cannot confirm
addressed; receipt cannot grant approval; approval cannot permit sending.

Native tests remain under normal ENG-UK UID504 admission, sequential steps and two
Swift workers. Static success is not native, GUI, producer or operator acceptance.
No provider call, real Gmail content, live Studio access, deployment or production
store migration is included. Keep SAMPLE visible throughout. A synthetic script
simulating App writes cannot demonstrate the desktop workflow.

Council: agree or amend this implementation boundary and the safe order for
qualifying the export text policy while SOW-32 is parked. Newsroom: amend the
recovery/encoding findings and agree the response shape. Receiving owners: admit
restricted file receiving and decision readback. Architect: arrange the attended
desktop slot. The 23:25 UTC feasibility checkpoint is not a confirmed demo date.

## Council agreement and first source increment

Council `zc-app33-slice-a5cf-v1` agrees the boundary with A1-A3: SAMPLE must be
machine-visible in binding and bytes, restart must reuse retained bytes without
re-serialization, and producer receipts remain advisory without restricted
receiving. The interim policy is printable ASCII plus LF only, pluggable and
over-refusing. The initial SAMPLE wire convention is an issue ID beginning
`sample-`, paired with an explicit local SAMPLE binding; mixed targets refuse.
It adds no field to the closed v3 request schema.

The first source increment adds the pure feedback request/prepared-byte/recovery
model and focused tests in the normal gate. It does not yet add editor controls,
file export, response importing, decisions or transport. Native tests are NOT_RUN.
The remaining desktop work stays part of this first-slice branch and draft PR;
this increment is not the operator's usable milestone.

Council source notes `zc-app112-6b7a-shape-v1` are incorporated next: owner versions
are bounded to JavaScript's exact integer limit (`2^53-1`), and recovery hashes
are explicitly corruption checks, not tamper protection. The local file helper
holds a directory descriptor, installs an exclusive private temporary inode with
file/directory sync and a no-overwrite hard link, reconciles identical bytes and
refuses conflicting bytes or symlink/FIFO destinations. Disk recovery and export
tests exercise restart reuse, conflicts, permissions and temporary cleanup. It is
not yet wired to editor controls and grants no remote or decision authority.

## Desktop source increment

The existing Newsletter heading now opens a SAMPLE review sheet. It reads a
bounded rendered `response.json` selected by the operator, refuses non-SAMPLE
targets, duplicate keys, fractional integer encodings and a mismatched G6 digest,
and displays the exact plain text, checks and inert HTML source. This is imported
content with unverified provenance, not authenticated producer receiving.

Feedback is authored against that immutable selected target. Saving recovery
precedes export; prepared fields freeze until the operator starts new feedback.
Recovery restores the retained bytes, and re-export preserves their filename/ID.
An explicitly selected owner receipt can be displayed as advisory data, with a
visible target/hash mismatch. It never changes the rendering binding, approval or
send permission. Unsaved feedback blocks sheet dismissal and target replacement.

Approval and sending buttons remain disabled with the missing proof/readback
reason. Response-to-next-revision display and explicit operator addressed history
remain to implement. No desktop execution or screenshot has qualified this source
increment; the first round-trip milestone remains incomplete.

## Dependent response increment

The response importer checks the agreed closed file shape, original exact feedback
SHA and target tuple, unique in-range zero-based item indexes, and a complete
later rendered revision with the same SAMPLE issue and exact returned digest.
Response text uses the same strict interim ASCII policy. Original feedback stays
bound to its old revision; a response does not retarget it or alter approval.

The sheet displays the next rendering and producer proposals separately. An
explicit click can save a private `sample-local-addressed-confirmation` naming the
original feedback, response-file hash, exact next revision and item index. Only
successful local installation changes the session's addressed display. This is
local SAMPLE history, not authenticated organizational proof. No file importer
replays a confirmation into addressed state or an approval store. Earlier files
remain on disk; opening another response resets session confirmation indicators.
Approval and Permit-send stay disabled. This source does not demonstrate the
attended workflow or qualify the new increment natively.
