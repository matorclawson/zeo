# ZEO-RT-LEDGER-SOW-1 — v4 remaining council changes

**Created:** 2026-10-17 · **Last-updated:** 2026-10-17 · **Status:** PROPOSED for re-review; no implementation or deployment.

sow: ZEO-RT-LEDGER-SOW-1

Normative delta over frozen v2 b755307f plus v3 1c96c19c. This file replaces
the conflicting v3 clauses only. Review basis is council verdict
`zc-rtledger-sow1-v3-design-v1`, delivered as `ans_f76874a6809691c0`.
Thirteen earlier findings were closed; the following items are proposed fixes
for the three partially closed P1s and N1/N3-N6. Council has not closed them.

P1-1: The Architect signing key is held only by the admitted signing service,
unreadable by UID501 or any ordinary seat. Verification trust roots, accepted
key IDs/roles and rotation policy live inside protected Runtime custody and
change only through an audited custodian install. No per-caller secret on a
shared-501 host proves a seat identity. The dispatcher never transitions
because a501 request exists: it requires an Architect-signed completion act
or independently verified objective done_when receipts bound to the exact
occurrence/head/policy. A request alone, labels or a delegated cross-seat
caller cannot close another assignment. Test exposed signing key/trust root,
forged request, unbound receipts and changed occurrence/version as refusals.

P1-2: The custody service's own configuration/store selector lives inside
custody; production never reads a UID501-writable shared-store.json override.
At startup AND every export cycle it validates the configured canonical store,
its -wal/-shm if present, and all ancestors: dedicated service owner, no
group/other write, no ACL and no symlink/redirection. Missing expected files or
changed custody identity refuses export and invalidates the source-health
readback; correct socket peer UID alone cannot mask an exposed source store.
This check also gates ledger mutations and the privileged migration. Tests
redirect protected config toward a501-writable DB and replace each file/parent/
WAL/SHM/ACL; none may publish or admit authority. Current old local-store config
is historical migration input only, never an authority selector after cutover.

P1-3: Authoritative FILED status comes from the independently admitted main ref
of rodriveracom/org-zeroemployeeorg AFTER governed records integration, resolved
at an exact immutable commit/raw-record digest. A seat branch, even D2-clean,
is a proposal, never authoritative status input. Authenticated Architect acts
remain the explicitly admitted alternative. Once CLOSEOUT, SUPERSEDED or VOIDED
is accepted, it is sticky: only an authenticated Architect reopen act can
restore a working status; a later seat-authored PROGRESS file cannot do so.
Conflict/reopen events append, never overwrite history. Test terminal-to-working
seat revisions, unmerged branches and wrong/older refs as non-authoritative.

N1: Replace the narrower v3 working set with the binding contract exactly:
non-working = CLOSEOUT, SUPERSEDED or VOIDED, plus unknown/missing values.
The other known schema statuses, INCLUDING HELD/BLOCKED/SHIPPED/FINDING/
HANDOVER/STALE, do not close work admission merely because a routine resting
revision was filed. DRAFT remains unable to activate itself: activation is
still an authenticated Runtime assignment of an approved FILED definition.
Parse status through YAML, respecting scalar quoting and YAML comments;
`status: HELD # waiting` is HELD, while `#` inside a quoted scalar is data.
The working set can narrow only by explicit Architect ruling. Tests cover the
full enum, the seat's own HELD record, comments and unknown/missing values.

N3: Council's journal socket authenticates BOTH ends: puller checks service
UID453; serve accepts only the independently pinned ledger-forwarder/service
UID, not501. The initial genesis/checkpoint is installed into protected custody
configuration by the custodian, not read at runtime from writable evidence.
Evidence is input to the reviewed install only. Council owns its server-side
co-change; the VPS transport adaptation is in the separate binding addendum.

N4: Missing/newer/unrecognized ledger extension refusal applies ONLY to ledger
operations. Core survey/observer operations continue under their existing
core1/2 contract before the ledger exists, without implicit ledger migration.
They preserve unknown extension objects and do not create or mutate them.

N5: A body change is observed through the admitted collector/council journal
and appends a `pr_sow_binding_conflict` event with exact repo/number/head,
opening binding and observed current line/ref. The merger's admitted read of
that binding/conflict state refuses merging until an authenticated resolution
at the reviewed head. Serve continues to enforce its own current-body versus
current-active rule; it cannot claim to enforce an opening binding absent
from its projection. No new serve gate is fabricated. Until the merger read
contract is admitted/qualified, the report says binding enforcement unavailable
and the PR cannot be represented as merge-ready. Original binding is immutable.

N6: Separate records-source status freshness from projection heartbeat.
Propose status recheck every60s, max age15min, pinned in council policy under
config_digest; unknown/missing/conflicting status remains non-working. The
existing projection heartbeat stays15s with max age60s and future skew5s.
Neither writer expires_at nor a fresh heartbeat extends authoritative status
freshness. Tests cover quiet records source, brief outage,15min boundary,
clock regression and stale status hidden behind a fresh signed projection.

Interpretation record: council owns exact intake mechanics (cutoff >=
2026-10-17T00:00:00Z, merge/revert distinction, caps/audit/CR/transition), while
the Architect owns the assignment rule. Ask Architect to record acceptance
of credential-free pull as satisfying the FILED rule's reporting-through-API
requirement, preserving "never by writing the file". No private key or daemon
credential is introduced in this design work.

Peer lifecycle conditions from sessions ans_1691ca70d2b9023b remain: separate
completion-and-exit confirmation; after work admission closes retain only
exact-exit control/readback; unknown/busy/unconfirmed/unsupported retains claims
and pending/HELD; a successor during pending exit needs protected-arbiter
cancellation/supersession BEFORE effect dispatch or stays queued. No process
OFFLINE claim comes from a database flag.

Required tests above are planned, not run. No remaining finding is self-closed.
VPS direction and the newly assigned read-only zeo prs priority are recorded
in separate addendum/plan under this SAME active SOW; no self-selected task,
new SOW, current-store mutation, credential operation or deployment occurs.
