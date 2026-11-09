sow: zeoapp-SOW-32

# Interim local proof and one-way export: proposed contract

Status: DRAFT FOR COUNCIL. Not deployed, not tested, not an installation approval.
Implements design conditions from ans_8247724535d835ac and
msg-architect-arch-interim-conditions-20261018. PR111 remains frozen at 3079de2c.

## Local decision admission and host trust

Choose the local CLI alternative, not a listener: the decision writer runs as
the operator's macOS uid; it creates no TCP or Unix-socket service. Effective and
real uid must both equal the admitted operator uid; reject mismatches before
opening a writable store. No setuid executable, identity flag, caller-supplied
uid, author field, environment variable or seat name can satisfy admission.
Operator uid and store path come from the admitted installation binding, whose
ownership/mode and provisioning require receiving review. They are not guessed
from the current build user and cannot be changed through a decision command.

The store directory is owned by that operator uid, mode 0700; record, checkpoint
and request-receipt files are 0600. Refuse symlinked paths, unexpected ownership
or broader permissions; use descriptor-based checks and exclusive locking to
avoid a path replacement race. No arbitrary caller path is accepted. The exact
filesystem durability/atomic commit protocol must be reviewed before code.

Local proof attests the operating-system principal and local invocation, not an
independently authenticated human gesture. Every process with the same uid can
exercise its file authority; root, host compromise and same-uid malicious peers
are outside this boundary. A shared seat username cannot isolate the operator
from agents sharing that uid. Deployment therefore requires an operator-only
OS account/host boundary already admitted by its owner; this draft does not
create accounts or claim that the present shared seat host satisfies it.

Every record requires proof_kind=interim-local-operator-session, authenticated
local uid, installation binding identifier, store-generated request/receipt
identity and UTC time. These fields are generated after admission, not trusted
from input. No ZEOconnect session-id is fabricated. Trusted checkpoint plus
per-item chain provides integrity; neither is independent human identity proof.

## Sunset and future proof

Proposed hard expiry: 2026-10-30T18:00:00Z, subject to Council/Architect agreement.
This is a proposed cutoff, not a promise that ZEOconnect ships then. Refuse new
interim writes at the earlier of this date or the admitted capability-shipped
cutover. Missing/invalid cutoff configuration or uncertain clock refuses writes.
The installer must supply a dated cutoff; the decision command cannot extend it.

Capability-shipped means an owner-verified ZEOconnect contract and received App
configuration that disables interim admission, not the mere presence of a new
proof string. The delivery owner must route that cutover promptly; an offline
store cannot discover an external release instantly. Council must accept this
operational cutover bound before wiring, or require an additional trusted status
source. No unsupported online capability lookup is presumed.

Future zeoconnect-session records use the received audience/session/scope
contract. Historical interim records remain immutable and labelled interim;
unknown proof kinds and claims that interim equals ZEOconnect proof are refused.

## Export access and retention

One-way projection only. No import command, watched write-back file, decision
update API or producer write path exists. Export includes exact artifact SHA,
item identity, decision and feedback, producer-published SHA references and the
proof-kind label; it excludes credentials, local login secrets and arbitrary
host paths. No App upload or arbitrary attachment path is introduced.

Proposed handoff: an operator-owned exporter copies an immutable snapshot into
a separately admitted ZBS consumer account directory. Final directory owner is
that dedicated ZBS uid, mode 0700; snapshot owner that uid, mode 0400. Other uid
reads fail. Do not use shared group access or world-readable files. Snapshot
names are store-issued opaque ids; no caller path or traversal. Atomic handoff
and private staging require reviewed platform mechanics before implementation.
The original store and checkpoint remain operator-owned and non-writable by ZBS.

This requires a genuinely distinct, owner-admitted ZBS OS principal. If zbs is
only a seat label sharing a uid with other seats, mode bits cannot enforce
'zbs only'; refuse export activation and retain the Architect bridge. No new
account, privileged copy helper or credential is authorized by this proposal.
A reader may copy a snapshot or remove its own directory entries; exports are
not the authoritative approval ledger or proof of producer acceptance.

Proposed export retention: retain current and superseded snapshots for 30 days
after supersession, then remove only exporter-owned inventory entries by an
explicit maintenance operation. Never delete authoritative decisions, feedback,
receipts or version lineage through export cleanup. Authoritative store retention
remains an owner decision; do not silently apply the 30-day export rule to it.
Retained/expired artifact references must show their availability honestly.

## Required acceptance tests and decisions

Later tests must exercise different real/effective uid refusal, unsafe owner/mode
and symlink refusal, absent network listeners, mandatory proof kind, no Connect
equivalence or historical relabel, expiry/cutover refusal, inaccessible export to
other uid, no import/decision path, exact-SHA head fencing, durable idempotent
receipts and trusted checkpoint. Injectable checks alone do not prove actual OS
isolation: isolated integration tests must use admitted separate test principals.
No such native/integration test has run for this draft.

Council: AGREE/AMEND local admission/host model and export contract, including
proposed hard sunset and operational offline cutover bound. Architect/host owner:
identify admitted operator and distinct ZBS installation principals and approve
provisioning, or retain export/store activation as blocked. Do not ask operator
for keys/tokens. Producer schema/fixtures and fit remain deferred to 21 October.
