# Continue a saved SAMPLE newsletter after the first response

sow: zeoapp-SOW-33

Status: ADEQUATE AS DESIGN at6c4f5163, Council `ans_13f6c12859e95d41`;
implementation and receiving acceptance remain pending. This note is not a
canonical record. Newsroom owner `ans_cc51546c98bfda83` agrees with amendments
below. Owner `ans_6f040516a8a3409e` confirms the receiver
crash defect and is implementing its repair; actual repaired receiving is pending.
Council AMEND on 98bc (`msg-zeocouncil-zc-zeoapp33-98bc7d88-amend-20261019`)
was incorporated as F1-F4 and closed at design level by that recheck. Source and
executed persistence/native/receiver tests are separate acceptance stages.
Depends on PR113 at a7ecd6a56de1e418c93ae5d14074df9726139fdd. That exact
source and its unsubmitted qualification original remain unchanged. This note
advances the existing SOW's revision/history requirement while its native gate
awaits independent host-control review. It does not activate SOW31 or SOW32.

## Problem and existing behavior

The current sheet saves a real local body revision and exports its immutable
Markdown/metadata/completion batch, but accepts only first input `r1` with a
null parent, including recovery. An operator cannot continue editing that issue
after Newsroom answers without starting another first-input workflow. Merely
removing `requireInitialInput()` would allow a restored archive to nominate an
unverified parent and would lose the distinction between accepted inputs and
rendered versions.

The existing receiver already implements follow-on inputs. Read-only inspection
at dt-newsroom b17f00164c9dcb5c8cbf2e46f285f9da3085befb establishes:

- `scripts/newsroom_inbox.py`, `process_revision`: the required parent is the
  final `revision_id` in the issue's `accepted.jsonl`. A different parent returns
  an immutable `order` refusal. An existing response is returned only if its five
  immutable input fields match; conflicting bytes under the same ID refuse.
- Both `rendered` AND `unchanged` append an accepted input row. An unchanged input
  therefore becomes the next parent even though `owner_version`, `issue_digest`
  and the ledger receipt stay unchanged. Its response contains no HTML/checks.
- A refused input ID is consumed but is not appended as an accepted parent.
  A new attempt uses a new input ID and the last accepted parent, not the refused
  ID. A renderer/ledger failure without a response is uncertain, not acceptance.
- Existing tests cover next parent/version two, unchanged rendering, subject-only
  changes, wrong-parent refusal and refusal followed by a new attempt. These
  tests were read, not run as part of this design.

Input revision identity, saved local-body revision, rendered owner version and
rendered digest must remain separate in the UI and persistence model.

## Proposed smallest App contribution

Keep the first-input path and version-1 recovery format compatible. Add an
explicit **Continue this issue** flow, available only after the operator supplies
the existing owner-reported accepted-index snapshot and the matching response
for the locally retained input it names. This is advisory file reconciliation,
never identity, authorship, approval provenance or fresh organizational readback.
Newsroom's receiver remains the final authority on input ordering.

Read the selected index with bounded, symlink-refusing local reads. The receiver's
actual `MAX_RESPONSE_BYTES` is 8 * 1024 * 1024 at both inspected heads. Proposed
App limits are that same byte cap and a further 4096 complete LF-terminated rows;
these are not interchangeable limits, and App must never accept more bytes than
the agreed receiver cap. An otherwise valid index over 4096 rows produces a typed
hold, **Index exceeds App bound** (F3), never a corruption error. Stop bounded
parsing rather than allocating the remainder. Retain the selection and editor;
do not truncate the index or select an earlier row. Refuse duplicate revision
IDs, partial lines, invalid identifiers, nonpositive owner versions, invalid
digests and malformed/extra row fields. Each row is EXACTLY
`{revision_id, owner_version, issue_digest}`; there is no issue ID in a row.
Require a nonempty tail for continuation. Bind issue context through the selected
owner folder and matching response/local batch, then match its revision,
owner version and digest to the complete typed response and that response's five
input fields to the retained batch. Refused or absent responses cannot provide
a parent. Preserve the exact snapshot/response bytes and their hashes, rather
than storing a bare parent string. File selection cannot attest freshness or
authenticity; show that limitation and the selected parent explicitly. A tail
without its matching response is **Accepted, response pending** in the
owner-reported snapshot. It is neither a parent source nor a refusal. Keep the
editor/history and wait; do not fall back to an earlier row or mint a new attempt.

Reconcile index membership BEFORE treating a response as an ordinary refusal.
If accepted tail X has a five-field-matching `refused` response, show **Index and
response disagree: tail X answered refused** (F1). Preserve both exact evidence
objects privately and expose them for inspection in the UI; keep all editor and
history state, offer neither X nor an earlier row as parent, prepare NO new ID,
and route the disagreement to dt-newsroom-maintainer. This is not the missing-
response state and not an ordinary consumed-but-unaccepted refusal. Apply the
same hold to an already-accepted older row with a contradictory refusal. Never
delete or overwrite the response to make the conflict disappear. Require the
named `accepted_tail_answered_refused_holds` regression case before implementation
acceptance; the adjacent design cases include both initial and follow-on inputs.

Only locally retained exact inputs may be continued in this slice. Importing an
unknown writer's revision or synthesizing its saved body is outside the proposal.
If the owner index tail is unknown locally, show **Newer input is not available
here** and preserve the current editor/history; do not select an older tail.
Before choosing that hold, future wiring must search all retained local batches
for the exact issue/tail input ID, not just the currently open batch. Conflicting
local copies hold; never choose by filename order. For every model result the
caller retains the original local-batch IDs and exact index/response bytes/hashes
in the private store, including holds, so the F1 UI can expose both pieces of
evidence. A fixed diagnostic code is not a replacement for that retained context.

Use the existing rich editor and body history. Preparing a changed input flushes
and reads back the actual saved local body, captures the current subject, and
creates a fresh input ID such as `r-<lowercase UUID>` within the existing grammar.
The parent is the matched accepted input ID, never an inferred `rN`, maximum
filename, owner-version number or most recently exported batch. Freeze those
bytes before recovery/export. Reuse the current no-overwrite installer and
completion-last protocol. No new receiver, wire field or renderer is proposed.

Keep version-1 first-input archives unchanged. Proposed follow-on recovery uses
a separate closed version-2 envelope containing the exact batch plus the exact
parent-index snapshot and matching prior response. Decode and bind those bytes
on restoration; never silently rewrite a version-1 archive or relax the initial
sheet's guards. The envelope is local recovery data, not an approval receipt.
Its exact schema must be agreed before implementation.

The v2 envelope (including retained index and response bytes) is private content
(F4): store it under the existing owner-only `NewsletterInputs` sibling of Bodies,
with response copies under `NewsletterResponses`, not under shared exports or
the Bodies store. Reuse the existing no-follow descriptor-based file discipline:
0700 owner directories, 0600 owner regular files, single link, bounded reads,
path/descriptor revalidation, immutable conflict checks and atomic publication.
Apply the same discipline to any deliberately user-selected recovery destination;
an unsafe destination refuses without broadening permissions. Define the v2
aggregate encoded-byte cap explicitly before coding; the existing v1 archive cap
cannot silently expand to hold an index and response.

No body, subject, HTML, plain text, raw envelope/response, parser input excerpt or
producer diagnostic containing that content goes to logs, telemetry or failure
reports. Diagnostics use fixed typed codes and bounded identifiers/counts/hashes.
Content remains in the private files and explicit review UI. The
`private_recovery_diagnostics_omit_content` regression uses distinct body/subject/
HTML sentinels across successful, refused and malformed inputs and requires that
none appears in captured diagnostics. These are proposed implementation acceptance
tests, not claims about a v2 implementation that does not yet exist.

After preparation, repeated export uses the SAME frozen ID and bytes. A changed
save requires an explicit new preparation with a new ID. Missing response after
delivery is **awaiting response**, not permission to mint another attempt. A
stale-parent refusal preserves the consumed input and editor history; the user
must reconcile a new owner snapshot before explicitly preparing another ID.
Concurrent owner acceptance may make any selected snapshot stale. For serialized
runs the receiver's parent check refuses stale parents; current code has no
per-issue lock/CAS, so it does NOT yet guarantee refusal of concurrent siblings.
The owner's repair scope must include a per-issue lock (F2) spanning current-parent
read/check, recovery reconciliation, ledger decision, index append and response
publication for all competing paths. Do not claim this repaired guarantee until
the owner's exact source and concurrent failure tests qualify it. The App must
not automatically rebase or overwrite. Where the retained tail batch is known,
also check that its declared parent equals the preceding accepted row (or null
for the first row); disagreement holds, rather than proving the receiver safe.

Treat `unchanged` as an accepted INPUT only after its bound response/index row
match. Retain its owner version/digest/receipt in a typed model instead of the
current fieldless `.unchanged` case. Display the earlier full rendering only if
the retained rendering matches that same owner-version/digest; otherwise show
the accepted input without inventing a preview. An unchanged response must not
create a new rendered version or copy feedback onto another digest.

All earlier batches, saved body revisions, response copies, feedback and local
confirmation records survive. Existing feedback stays bound to its original
tuple. Producer suggestions and explicit local SAMPLE confirmation remain
separate; no feedback is automatically marked addressed by a newer save.
Approve and Permit-send stay disabled. No assertion projection, key, token,
role, HTTP service, provider action or independent authority ledger is added.

## Confirmed receiver defect and owner repair

Owner amendment 2 says the next receiver run completes a response after a crash
between accepted-index append and response publication. Source inspection of
actual main b0617563b7992ef050fac8f9d0fe420202e90157 conflicts with that claim:
`process_revision` reads a missing response at lines 324-337, takes the accepted
tail at 338-339, then compares the original parent against that tail at 341. If
the same input was appended before the crash, its own revision is now the tail,
so the original parent fails. Lines 384-394 append before response publication.
This was a source-derived finding, not an App-executed failure-injection test.
The same gap exists at the earlier inspected b17f head. Newsroom subsequently
confirmed it in `ans_6f040516a8a3409e` and withdrew its earlier completion claim.

Do not claim automatic completion is qualified. The App's pending-response hold
above remains valid regardless of the receiver repair. Resolution owner and
implementer is dt-newsroom-maintainer, branch
`zeonewsroom/inbox-crash-repair-20261019`. The owner reports full verification
passing and mutations in progress. These are owner-reported intermediate results,
not an App source review, merged availability or consuming-workflow acceptance.
At this update the branch was not publicly readable at the standard gold/fork
refs; the exact pushed head/PR is requested before App consumer review.

The earlier App journal-first suggestion is WITHDRAWN as an implementation path;
do not duplicate the owner's repair or proceed on the requested contribution
coverage. The owner's selected semantics complete an already-indexed revision:
check its parent against the preceding row, look up the row's existing ledger
version without re-recording, verify the rendering digest, derive rendered versus
unchanged from the preceding/current row versions, and never append a second row.
A conflicting row refuses without publishing a response. Completion of an older
input after its child must remain possible. Preserve the original source finding
and validate these semantics against the actual repaired head and owner evidence.
Council's F2 per-issue locking requirement is part of that owner repair, not a
second App implementation. Required test: two simultaneous children with the
same parent must not both append accepted sibling rows or create competing
versions; the loser is reconciled/refused under the owner's serialized rule.

Never replay a render/ledger mutation merely to recreate missing bytes, silently
change rendering profile/theme, or turn an old gap into an order refusal. Verify
the claim of exact lost-response bytes, including checks and render-profile
fields under changed runtime inputs; a matching issue digest alone does not
establish equality of the entire response. A response-before-index reorder alone
would create the opposite crash gap and is insufficient.

Require owner/Council review and failure injection at each persistence boundary,
including unchanged inputs, exact retries, concurrent calls, input/hash conflicts,
missing recovery evidence and preservation of earlier ledger/index evidence. No signed
receipt, provider send, authority grant or replacement renderer is proposed.

## Acceptance and review

Before implementation, ask dt-newsroom-maintainer to AGREE or AMEND the index
snapshot/tail semantics, the conservative local-only continuation boundary and
the unchanged-input parent behavior. Council reviews the recovery/provenance and
stale/concurrent boundaries. The confirmed upstream defect is being repaired by
its owner; this App proposal requests no duplicate receiver implementation.

Planned meaningful tests: r1 rendered -> changed next input; unchanged input
advances parent without owner-version advance; refused input never becomes
parent; unknown newer tail; wrong issue/digest/version/five-field binding;
partial/oversize/duplicate index; same-ID conflicting bytes; interrupted delivery
and exact retry; restart restoring v1 and v2 without rewriting; concurrent save
and receiver order refusal; retained feedback remains on its original version.
Do not weaken existing bounds or remove first-input negative controls.
Concrete abstract design cases for F1-F4 are retained in
`docs/evidence/zeoapp-parent-reconciliation-cases-20261019.json`. They are not wire
messages, allocated SAMPLE issues, executable tests or test-pass evidence.

Exact-head native focused/full gates run on admitted ENG-UK as zeobuild with the
existing controls. A later currently attended SAMPLE demonstration must exercise
actual edit/save/recovery/export, owner retrieval and rendered/unchanged/refused
responses, process restart and preserved prior feedback. No new SAMPLE allocation
or execution is requested by this note. Source/static checks on this prose do
not qualify implementation, GUI behavior, operator usability or iMac delivery.

```mermaid
flowchart TD
  A[Retained exact input and bound owner response] --> B[Select owner accepted-index snapshot]
  B --> C{Tail matches local input and response?}
  C -->|No| D[Preserve editor; reconcile newer or conflicting input]
  C -->|Yes| E[Edit existing body; save real local revision]
  E --> F[Freeze new input ID, exact bytes and accepted parent]
  F --> G[Save recovery; export same batch]
  G --> R{Index and response reconciled?}
  R -->|Accepted row answered refused| M[Disagreement hold: no parent or new ID; route owner]
  R -->|Accepted tail response absent| N[Accepted response pending: keep editor and wait]
  R -->|Consistent index and response| H{Owner response}
  H -->|rendered| I[Accepted input; new rendered version]
  H -->|unchanged| J[Accepted input; existing rendered version]
  H -->|refused and absent from index| K[Consumed unaccepted ID; reconcile before new attempt]
  H -->|missing and absent from index| L[Await same original response; no new ID]
```
