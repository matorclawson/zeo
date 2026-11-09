sow: zeoapp-SOW-32

# Interim contract v2: two-host boundary and review amendments

DRAFT FOR COUNCIL reconciliation. Additive to the immutable v1 c20ece5d; not
implemented, installed or qualified. Authority: Architect ans_38aa81d0b24ac158;
Council zc-zapp32-interim-669a-v1 / ans_acadc9ec7947a2be.

## Local authority and host principals

Authoritative App/store runs only as rodrivera on the operator iMac. It has no
network listener, including localhost TCP. Keep v1 local CLI real/effective-uid
checks against admitted installation binding, private0700 directory/0600 store,
checked descriptors, no symlink admission and no caller-authored identity.
Names identify owner-directed deployment targets, not numeric uid attestations;
actual uid/host binding and ownership are verified during admitted receiving.
No assumption that the ENG build user or a Mac-mini seat is the operator.
Same-host shared-uid topology remains refused for authoritative operation.

The export consumer is rodbot on the Mac mini, where ZBS runs. Distinct-host
principals replace v1's separate local consumer account proposal; no new account,
key or privileged helper is proposed. Same-uid Mac-mini seats are not isolated
from one another by0400 permissions. The trusted consumer boundary is therefore
rodbot and processes with that account authority, not a cryptographically
separate ZBS seat. Council must reconcile the earlier 'zbs only' requirement
against this explicitly weaker per-seat isolation before export activation.

## One-way SSH push, replacing v1 handoff

Follow Architect's existing operator SSH route from iMac to rodbot@mac-mini.
The consumer machine never connects into iMac. No new SSH server/listener on
iMac, import command, watched write-back file, decision mutation or producer
write channel is introduced. Existing route/host-key verification must be
received from its owner, not guessed or replaced by a new credential.

The iMac prepares a bounded immutable snapshot. Remote creation runs as rodbot,
so final owner is rodbot without chown/privilege. Private destination directory
is0700, final snapshot0400, private staging0600 with same-directory atomic
rename and descriptor/ownership checks. Store-issued opaque identifiers only;
no interpolated arbitrary path, raw text shell argument or producer executable.
Only trusted existing transfer tools may handle payload bytes, not evaluate them.
No live route probe/transfer or account change has been performed for this draft.

Council A2 proposed same-host ACL/PULL to avoid privileged ownership changes.
This v2 instead submits the Architect's two-host SSH PUSH for explicit agreement:
remote account creates its own file, so chown is unnecessary. Do not silently
claim A2 pull semantics met or deploy a conflicting inbound iMac read path.

## Clock, proof and sunset

Refuse writes when current UTC precedes the newest trusted checkpointed record
or is at/after2026-10-30T18:00:00Z. Invalid/missing checkpoint or cutoff refuses
admission. A backward jump older than checkpoint is an explicit clock error;
forward jump past sunset also refuses. The CLI cannot extend the deadline.

Every record requires proof_kind. Interim means local operator-session evidence,
never ZEOconnect proof; hash chain plus trusted head means integrity, not human
identity. Historical interim records are never relabelled when zeoconnect-session
becomes available. All v1 exact-SHA/head-fence/idempotent durable-receipt and
published-SHA-reference-only requirements remain; no uploads.

Once ZEOconnect capability ships, cutover is operationally bounded to24hours:
the delivery owner records disabling interim and tells Architect the same day.
The earlier of received disabling or fixed sunset refuses interim writes.
There is no fictitious instantaneous offline ship detector. This implements
Council A3's accepted operational bound; Architect's 'earlier when ships' phrase
must be read with that bound, or tightened by an explicit reviewed mechanism.
Moving fixed sunset requires a recorded Architect ruling, not CLI configuration.

## Closed export and retention

Proposed schema version1: exact envelope keys schema_version, snapshot_id,
created_at, items; no unknown keys at any level. Max1MiB UTF-8 encoded snapshot,
max100items and max20feedback entries per item; larger history is explicitly
unavailable until a bounded paging contract is agreed, never silently truncated.
Each item requires item_id, artifact_file_sha256, previous_file_sha256 (nullable),
decision, proof_kind, receipt_id, feedback and published_references. Exact enum
values and nested field types must be frozen in a machine-readable schema before
implementation review. Decisions retain approved/changes-requested/rejected
meaning; proof kinds preserve interim versus gateway distinction.

Feedback proposed bounds: card id128characters, correction2048 and context8192
UTF-8bytes; cardinality/type/byte bounds enforced before emitting. Preserve
original authoritative feedback. For exports refuse NUL, invalid UTF-8 and
control characters other than LF/TAB; no silently normalized author text. Display
text as inert text, never HTML/terminal escapes/commands. Reject prohibited or
oversized export with a precise error rather than claiming a complete snapshot.
No credentials, local paths, arbitrary attachment fields or file uploads.
Published references must resolve to bounded producer-published SHA targets.
Required tests include unknown-field refusal at envelope and nested levels,
malformed text/oversized text refusal and non-evaluation of shell/markup text.

Retain superseded export snapshots30days after supersession, then explicit
inventory-bounded cleanup. Authoritative records/checkpoints/receipts/history
are never truncated by export cleanup. Consumer copies may survive cleanup;
no remote erasure or per-seat confidentiality guarantee is claimed.

## Review and remaining gates

Council: AGREE/AMEND A2 two-host push plus consumer same-uid trust boundary,
A3 ship-to-disable interpretation and proposed schema/text limits. No tests have
run; drafting checks do not establish uid, SSH, filesystem durability or native
acceptance. Actual integration tests require separately admitted principals and
venue. Current source PR111 remains frozen3079 pending board review; subsequent
incorporating source head needs fresh C4 review. Mon/Tue Architect durable
exact-episode-SHA bridge remains unchanged.
