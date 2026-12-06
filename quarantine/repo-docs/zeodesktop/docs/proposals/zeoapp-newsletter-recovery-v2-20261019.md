# Private continuation recovery format

sow: zeoapp-SOW-33

Status: SCHEMA AGREED at0b411270, Council ans_9876585a24c8475a.
Catalogue container-bound/growth refinements added at98be2c08 have separate
Council catalogue source AGREE (20Oct02:08); they were not in the original0b schema.
Other implementation source and native acceptance require separate review.
Council AMEND A1-A12 on 5ab5e09b, the narrow fd7722b7 follow-up and the
9cc7e4aa namespace follow-up are incorporated in the agreed schema.
This extends the accepted-parent design, not the Newsroom wire or an authority
receipt. PR114's pure model remains unqualified by native execution. Version-1
first-input archives, guards, storage and export behavior remain unchanged.

## Prepared continuation envelope

One UTF-8 JSON object with exactly these five required keys:

| Key | Value |
| --- | --- |
| `schema_version` | Integer `2` |
| `batch_archive` | Canonical standard padded base64 of the next batch's exact v1 archive bytes |
| `parent_batch_archive` | Canonical standard padded base64 of the retained parent's exact v1 archive bytes |
| `parent_index` | Canonical standard padded base64 of the exact accepted-index snapshot bytes |
| `parent_response` | Canonical standard padded base64 of the exact parent response bytes |

No nulls in prepared envelopes, extra keys, duplicate keys (including escaped equivalents), fractional
numbers, BOM, non-UTF-8, trailing JSON values or permissive base64 decoding.
Check the encoded input bound before JSON decoding. Check each base64 string's
encoded-length bound before decoding; reject noncanonical base64 rather than
normalizing it. Preserve exact decoded bytes. Accept only exact canonical envelope
bytes: decode, re-encode, compare byte for byte. Pin JSONEncoder sortedKeys and
withoutEscapingSlashes, no whitespace outside strings, no trailing newline,
the exact ASCII layout specified below, and schema_version as bare `2`
(not 2.0, 2e0 or a quoted number). No alternate outer encoding is accepted.
The observation uses the same encoder, with bare schema_version `1`.
A whole-file SHA256 thus binds one exact accepted encoding.
The complete prepared layout is
`{"batch_archive":"B","parent_batch_archive":"P","parent_index":"I","parent_response":"R","schema_version":2}`.
B/P/I/R denote canonical padded base64, not literal fixture values. The observation
layout is
`{"accepted_index":"I","local_batch_archive":"B","response":R,"schema_version":1,"selected_issue_id":"S"}`,
where R is a quoted canonical padded base64 string OR the bare literal `null`.
S uses the restricted ASCII identifier grammar below. Keys are in ASCII order;
base64 and S require no JSON escapes, and escapes are forbidden. There is no
whitespace or newline anywhere outside string values. Exact encoding does not
depend on accepting alternative encoder-specific escapes.

Per-component decoded caps: each batch archive 4 MiB (existing v1 cap), index
8 MiB (plus the existing 4096-row typed App bound), response 8 MiB (existing
rendering cap). Check both encoded AND decoded component caps. Each archive's
base64 string is at most 5,592,408 ASCII bytes; index/response strings are each
at most 11,184,812 ASCII bytes. Encoded length alone is insufficient: a string
of allowed length may decode beyond its component cap. Check decoded length
again before nested parsing. Total decoded data cannot exceed 24 MiB. The aggregate ENCODED
file cap is **33 MiB = 34,603,008 bytes**, distinct from v1's 4 MiB cap.
Four individually base64-encoded maximum components occupy 33,554,440 bytes;
closed-key JSON overhead fits the remaining 1,048,568 bytes. This is a bounded
local recovery allocation, not an increase to any component or receiver limit.
Read/decode sequentially where possible; these byte bounds do not claim a peak
resident-memory bound. No new dependencies or unbounded file/directory traversal.

Within this v2 envelope, require EACH embedded archive's exact bytes to equal
`restore(bytes).archive()` after successful strict decode. The existing v1 decoder
only canonicalizes/checks metadata and completion, not outer archive encoding;
this extra v2 constraint is explicit and does not change standalone v1 behavior.
Reject a noncanonical embedded archive, never rewrite it.
Restore both embedded batches with the existing strict v1 decoder (without
calling the first-input-only guard on a follow-on batch). Reconcile the parent
batch, index and response using the continuation model. Require ready, matching
issue IDs, `batch.parentRevisionID == parent.revisionID`, and a different next
revision ID. The next revision ID must occur NOWHERE in parent_index, not just
differ from its tail. Reconciliation checks the parent's preceding-row relationship and
bound response/version/digest/receipt. For a rendered parent response, also require
parent_version equal to the preceding accepted row's owner_version, or null for
the first row. Apply this rendered parent-version check to fresh replay readback
as well. Unchanged wire responses have no parent_version; preserve that closed
schema and validate their matching version/digest/receipt without inventing a
field. The current pure model checks revision links but not this rendered-version
relation: implementation and tests must add it before accepting v2 restoration.
A forged bare parent string is insufficient.
The local body save/history reference is preserved, not proof the body store
exists: missing/mismatched saved history holds editing/next preparation without
rewriting the frozen batch. Imported evidence is advisory, never authentication.

The embedded snapshot is preparation-time evidence, not current readback.
Restoration is read-only: it never writes, exports, sends, re-catalogues the
parent_batch_archive as sendable, allocates an ID or repairs history. Only the
next batch_archive is eligible for an explicit exact retry. Before EVERY retry
of a restored prepared batch, require fresh owner readback through the named
`newsroom-current-retry-v1` exchange. This is a required owner-exchange contract,
NOT an implemented or adopted exchange: owner agreement/currentness support is
UNAVAILABLE today, so retry MUST hold until that exchange exists. No cached,
stored or earlier readback counts as fresh, whatever its age. The exchange must
be made after and within this user's explicit retry action, with no App operation
in between; validation and immediate retry must belong to that same bounded
action. An arbitrary imported file/mtime is not that exchange. No service or
new implementation authorization is inferred from naming the required contract.

For a fresh tail still equal to the embedded parent, equality means the FULL
row tuple `(revision_id, owner_version, issue_digest)`, and fresh rows through
that tail must equal parent_index row for row in order and value. Any changed,
removed or inserted history or next ID in a non-tail row MUST hold. For exact
replay with fresh tail equal to the next batch, fresh index must consist of the
same complete parent_index prefix plus that next row; require the same revision
ID, matching declared parent chain and exact five-field response-to-input binding.
Recompute the retained input Markdown/metadata hashes from batch_archive and
validate the returned rendering's issue_digest against its exact rendered bytes
and fresh tail row/version. For unchanged, require the retained full rendering
bound to that same owner version/digest; otherwise hold without inventing pixels.
The rendered issue_digest CANNOT be recomputed from the Markdown batch archive
alone: it includes Newsroom's rendered fields. A Markdown/archive SHA256 is never
a substitute. This preserves the SOW's input/rendered-digest boundary.

All other tails or unavailable exchange MUST hold, never rebase or allocate a
replacement ID. An absent matching next response remains accepted,response
pending and routes to the receiver owner. Restore never resends the parent or
invents a response. **Residual: readback-to-send race** remains even for this
bounded action; no ledger-wide CAS exists, and host-local receiver locking is
not proof about other writers. This proposal does not claim to close that race.

Any failed prepared restore (corrupt, truncated, oversized, misnamed, bad binding
or noncanonical) returns a fixed typed hold and preserves editor/history and
existing files. Never repair, truncate, rename, delete, mint an ID or reinterpret
the file as an observation. Inspection is explicit; restoration grants no export.

## Hold observations are separate and preserved

Do not force pending/refused/conflicting observations into a ready preparation
package. A second closed JSON object retains a single local observation:
`schema_version` integer `1`, `selected_issue_id` identifier,
`local_batch_archive` base64 exact v1 archive, `accepted_index` base64 exact bytes,
`response` base64 exact bytes OR explicit null. The response key is ALWAYS present:
use an explicit encodeNil when absent, never synthesized Optional encodeIfPresent.
Missing response key refuses. This response value is the ONLY null carve-out
from the prepared-envelope rule. Require a pending-null canonical-byte round-trip
test with all five keys present. Use a distinct file kind/name,
never guess the format from schema_version alone. It inherits ALL prepared-envelope
strictness rules: closed keys, duplicate/escaped-key detection, integer lexical
form, UTF-8/BOM rules, exact canonical outer bytes and canonical padded base64,
encoded-length and decoded-length checks. selected_issue_id uses the existing
1-64 byte ASCII alphanumeric-first identifier grammar, followed only by ASCII
alphanumeric, underscore, dot or hyphen; leading `-` and `.` refuse. Recompute the model result on
restore; no trusted saved `ready` flag or producer diagnostic is stored.

Caps: archive 4 MiB, index 8 MiB, response 8 MiB; aggregate encoded observation
cap **28 MiB = 29,360,128 bytes**. Decoded sum <=20 MiB. Oversize input produces
a typed unavailable/bound result and retains the existing editor and prior safe
files; it is not truncated into a snapshot. Valid within-cap F1/pending/unknown
observations retain raw evidence bytes and recomputable batch identity/hashes.
A new observation never replaces a preparation package or earlier observation.
Batch identity and component/file SHA256 values are recomputed on restore,
never stored as extra fields in this five-key observation schema. Its fixed
diagnostic identifies the hold; content inspection happens only in UI.
Malformed evidence within these caps may be retained privately for explicit
inspection, but never becomes a parent. Unsafe paths/files are not copied.

Before reporting unknown tail, search all retained local batch sources for the
exact issue/tail ID, including embedded parent/next archives; conflicting copies
hold, never choose by filename. Recovery catalogue accounting below applies only
to its dedicated root. Existing v1 retained-batch lookup remains separate: examine
at most 256 entries (files OR directories, including hidden names) per explicitly
selected private issue root, without recursion into unrelated directories. Bound
or incomplete lookup gives a typed catalogue-bound hold, never a claim that the
tail is absent. Hidden staging names are not decoded. This lookup cannot consume
or evict v1 history, and a recovery retention hold cannot be caused by v1 entries.
No unknown-writer import or trusted freshness catalogue is introduced.
Parent/root container listings have a distinct4096-entry examined-name bound,
including hidden names; reaching it yields containerBound, not issue entryBound.
It cannot be cleared by deleting issue history. Route a container hold to App's
receiving owner for a separately reviewed catalogue-growth/indexing change; no
automatic cap increase, recursive lookup or deletion of issue directories.
Exact-name and differently cased sibling detection apply before opening a root
or issue, including when both spellings exist on a case-sensitive volume.

## Names, retention and explicit removal

Use a NEW owner-private sibling root `NewsletterContinuationRecovery` beside
Bodies, NewsletterInputs and NewsletterResponses; place issue directories under
that root. Only recovery envelopes and their same-root temporary publications
belong here. Never place them in NewsletterInputs/<issueID>, which already holds
v1 revision directories and .batch-*.tmp staging. V1 batch names/directories and
staging count toward neither recovery enumeration nor recovery retention bytes;
there is no shared namespace or deletion requirement for old v1 batches.
The prepared
basename is `<issueID>--<nextRevisionID>.recovery-v2.json`; the observation basename
is `observation-<64 lowercase hex SHA256 of canonical file bytes>.json`.
Both issue/revision IDs use the existing identifier grammar above. Derive the
expected full basename and issue directory from decoded/validated content and
compare exactly against the actual on-disk directory-entry bytes, not merely a
case-insensitive URL lookup. On case-insensitive APFS, a differently cased
issue/name collision (News1 versus news1) MUST hold without overwrite or rename;
no lowercase normalization. Do not infer identity by splitting a filename. A mismatch holds
without rename. Distinct file kinds choose decoders before reading content.
Parent archive bytes embedded in a preparation are evidence, not another entry.

Per issue retain at most **32 prepared envelopes / 256 MiB prepared bytes** and
**64 observation envelopes / 256 MiB observation bytes**. Count these classes
separately, including accepted historical preparations; accepting a batch never
releases its retained capacity automatically. At most 7 maximum 33-MiB prepared
files fit the prepared byte cap. All 32 prepared entries fit only at average
<=8 MiB. The observation limit is the conjunction of
count and bytes: 9 maximum 28-MiB observations use 264,241,152 bytes; the tenth
exceeds 256 MiB. 64 fit only at average <=4 MiB. These are intentionally
fail-closed growth bounds, not promises that every count-sized set fits.

Account all managed envelope copies by actual file size. Hidden .tmp entries are excluded
from decoding/parent lookup only, NOT from examined-entry or total-byte counts.
Count every entry in the recovery issue directory, including hidden crash
leftovers. A new temporary file's worst-case bytes and one entry slot are reserved
before creation; its successful rename transfers that accounting, not doubles it.
Leftovers count until explicit safe deletion. Count corrupt/misnamed
files conservatively against the issue's total byte/enumeration budget and hold
new publication pending explicit removal; never make them invisible to accounting.
Cap total accounted issue bytes (including unclassified files) at 512 MiB.
Before a new immutable publication, validate the complete
bounded catalogue and account actual sizes; if the write would exceed either
cap, HOLD without publishing or evicting, and offer the explicit deletion path.
A retention/accounting hold blocks new input preparation BEFORE ID allocation
and blocks outbound batch export/retry in this continuation workflow, not merely
recovery-file publication. Editor/body saves remain available; existing evidence
is inspectable. Successful explicit removal and complete re-accounting clear the
retention hold; fresh owner readback and all other retry guards remain mandatory.
Never bypass the hold by exporting a batch without durable recovery.
Enumeration examines at most 256 entries per recovery issue across all classes,
including hidden entries, files and unexpected directories;
if reaching this limit prevents complete accounting, hold. New publication never
silently increases a limit or evicts history. A future growth-policy change needs
an explicit agreed amendment, not a runtime override. Unknown, conflicting or incomplete
accounting holds. The same canonical observation retry reuses its same file and
does not consume another count. Retention bounds are independent of per-file caps.
Do not silently delete old batches, accepted parents, body history or feedback.
A prepared envelope whose next batch becomes accepted remains immutable history;
it is no longer a new submission, and can supply exact local parent evidence
through reconciliation. Immutable means never rewritten; removable only by the
explicit deletion action below, never automatically.

Deletion requires an explicit user action listing the exact selected envelopes
and managed recovery/evidence copies, with a consequence preview before confirm.
At preview bind each selected entry to device, inode and size, plus whole-file
SHA256 when safely readable. Immediately before unlinkat, recheck those attributes
with fstatat(AT_SYMLINK_NOFOLLOW) and compare the digest when one was captured;
any mismatch holds that deletion. A corrupt/misnamed file need not decode, but
still receives the same identity checks. Do not follow links. **Residual:** a
same-user actor can swap an entry between the final check and unlinkat; no atomic
unlink-if-inode primitive is claimed. Explicitly label this residual rather than
claiming a race-free deletion guarantee.
It is independent of restore/export, respects no-follow/owner/path checks and
revalidates the selection before removing anything. The selection MAY include a
corrupt or misnamed regular envelope: show its actual entry name/size and
unavailable identity, account its bytes until successful removal, and unlink only
the exact confirmed entry after descriptor/path/owner revalidation. Do not require
successful decoding just to remove a bad managed file. A file that fails safe
ownership/link/path validation is not removed by this action; report the exact
restriction, retain its accounting hold and route repair rather than bypassing
checks. This deletion can be selected by exact entry without a successful whole
catalogue decode; incomplete accounting still prevents NEW publication.
Remove only user-confirmed
managed copies; preserve bodies, feedback, other envelopes and owner originals.
Record no content in deletion diagnostics. Externally user-selected saved copies
are tracked only by explicit chosen location; offer separate explicit removal,
never scan external directories. If a copy is unavailable, report removal
incomplete rather than claiming all private copies gone. There is no automatic
withdrawal/authority revocation, secure-erasure promise or shared-export deletion
in this recovery-file action. Dropped evidence may make later continuation
unavailable; a deletion does not license a new ID or parent fallback.

## Private persistence and tests required

Base persistence on OperatorNewsletterMarkdownBatchFiles, specifically its
renameatx_np(RENAME_EXCL) atomic no-overwrite publication, descriptor-based
no-follow reads, owner/link checks and path revalidation. Do NOT substitute
OperatorNewsletterLocalFiles.saveNew (link(), plain fsync, no directory sync,
only final-component no-follow). Extend the former narrowly, preserving v1.
Order publication as: write temporary regular file -> F_FULLFSYNC that file ->
atomic RENAME_EXCL -> F_FULLFSYNC containing directory. Do not rename before file
sync or report success before directory sync. For either sync use F_FULLFSYNC;
fallback to fsync ONLY for ENOTSUP, EINVAL or ENOTTY, not arbitrary failures.
The current directory branch of sync() uses plain fsync and must be strengthened
for this slice; claiming existing helpers already do this would be incorrect.
Use the dedicated NewsletterContinuationRecovery root for envelopes; existing
NewsletterInputs and NewsletterResponses remain unchanged for their existing
batch/response functions. All these are owner-private siblings with
0700 directories/0600 regular files, no-follow descriptor opens, single-link and
owner checks, bounded reads, descriptor/path revalidation, atomic no-overwrite
publication. Existing unsafe permissions refuse; do not broaden or repair them
implicitly. Exact retry returns the same bytes; same-name/different-byte refuses.
A user-selected recovery destination requires an explicit save action and clear
"Private recovery: contains draft and response content" labeling before selection.
It receives the same discipline; it is not the shared export destination.
No shared-export
copy of parent evidence; only the unchanged three-file Markdown batch is exported.

No raw body, subject, HTML, response, parser excerpt, envelope or producer reason
in diagnostics, telemetry or failure reports. Codes and bounded IDs/counts/hashes only. Diagnostic hashes are of WHOLE
components/envelopes only, never a subject, short field or text fragment. Real F4 tests must capture actual persistence diagnostics on success,
refusal and malformed restore with separate content sentinels. Pure-model
structural checks do not replace this test.

Required exact-head native tests before acceptance: v1 compatibility; v2 exact
round-trip including unchanged parent and all four component hashes; wrong
parent/issue/five-field/digest/version; corrupt embedded archive; duplicate keys;
base64 canonicality and per-component/aggregate bounds; canonical-name mismatches;
next ID appearing in any earlier row; fresh-readback tail mismatch/unavailable;
restore has no publication/ID side effect; explicit-null observation round-trip;
prepared/observation count/byte limits, hidden crash-leftover accounting,
v1 namespace isolation, corrupt/misnamed accounting, case collisions;
rendered parent_version mismatch, noncanonical nested archive;
observation count/byte cap without
eviction; explicit copy removal failures; absent/unsafe parent
files; private permissions/link/symlink/path races; immutable conflict and atomic
failure; pending/conflicting observation round-trip without new ID; previous
body/history/feedback survival; restart plus explicit retry and no silent rebase.
No tests are executed or claimed by this proposal. Native worker refusal remains
in force. No GUI launch, installation, authority grant, approval or send action.

## Receiving dependency checkpoint

Newsroom PR71 at 139e982a was Council APPROVED and Architect signed; GitHub now
reports MERGED at 4935061f682f3110f64c9ba14c3d9d321c619bbf. App source review
closed indexed and orphan receipt/environment findings. This is integration
availability, not executed consumer acceptance. Owner/Council limits on other
ledger writers and outcome inference remain; local snapshots are not freshness
or provenance proofs. Actual receiving follows the qualified native route.
