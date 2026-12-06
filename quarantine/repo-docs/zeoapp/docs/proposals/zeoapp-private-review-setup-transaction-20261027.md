# Protected private review setup: source increment and atomic recovery

sow: zeoapp-SOW-34 rev13 / Architect14:17 source-first plan

Root actual15:09 agrees the source-only review/identity-only factory and supplies
/private/var/db/zeoapp-web root-staged0640 input/service497 contract. Connect
actual15:07 confirms emitted600s/emptyclasses/refresh-key-absent wire, a local
browser-delegation-v1 selector with no wire mapping, and no competing App writer.
Neither source agreement is a real registration, account, host or permission.

First increment implements the closed config and descriptor-relative bounded
input reader. It accepts only exact root:4970640 single-link regular files under
the fixed config/incoming roots, protected directories root:4970750, and safe
system ancestors. It opens the leaf no-follow/nonblocking, then refuses unsafe types before any
content read using FD type/custody/size checks,
compares exact supplied length+digest and pre/post FD identity, and rejects other
paths. Legacy same-service0600 conversation config is unchanged. Config refuses
Messenger/action fields, missing actual identities, noncanonical origins, shared
service identities and incomplete current exclusion bindings. Actual native
identity validation observes account497, its groups and conservative OS UID set;
config flags never create a native identity. Expected config length/hash does not
bypass owner/mode checks. Tests cover real FD symlink/FIFO/hardlink/bounds/hash
refusals plus source-level custody/native-binding controls, in actual verify.
These are authored controls, native NOT_RUN until admitted ENG qualification.

Remaining source increment composes the factory and reviewed offline setup. The
proposed transaction contract is roll-forward under the existing PrivateStore
GLOBAL lock, not flock-as-multi-file-atomicity:

1. Read/validate root-staged copy, annotation and ACL metadata before the lock;
   no Connect network or unbounded import I/O under lock. Use existing intake
   caps, no inferred operator subject or first-login promotion.
2. Under the global lock, reconcile original ID/fingerprint and compare expected
   setup version, current copy and current editorial version. Persist a bounded
   PREPARED original before staging any transaction; changed same-ID conflicts.
3. Durably stage bounded next rows (ACL, new editorial state when absent, setup
   registry/document references and COMPLETE receipt). A journal binds only fixed
   issue/copy/original target keys and pre/post hashes of those staged values.
   Persist the journal before replacing any active row.
4. Every session/review/setup holder of the same PrivateStore global lock first
   rolls forward a pending journal. Validate all staged hashes and each target
   being either its bound preimage or postimage before any replay; an unexpected
   target blocks as recovery-required. This prevents a partial ACL/state view or
   replay after later review writes. No other store or authority is introduced.
5. Clear+fsync the journal only after all active rows and receipt are durable;
   stage cleanup follows. A crash before intent leaves authority unchanged; a
   crash after intent recovers before any later session/review write. Setup
   status queries use the original operation, not blind retry/new IDs.
6. Never reset an existing editorial row, remove old event/history/receipts or
   silently switch the active copy back to an already historical revision. Fixed
   setup/document/receipt capacities refuse growth rather than discard history.

Factory review mode creates one Sessions/PrivateStore/ReviewBackend domain,
without Messenger or action grant. Owner-staged document references load with
bounded FD reads outside the lock, followed by current ACL/session verification
under the global lock before returning content. Production activation still
requires actual Root custody, Connect registration and operator-approved ACL.
No accounts/config/store are provisioned by source/tests. Root retains installer,
service, Serve/TLS, runtime adoption and collector; Rasa retains MantleWorker.

This branch is a work in progress, not a PR or ready implementation of the whole
factory/setup. Exact-head whole makeverify and independent C4 remain required
before opening its single ready PR. Test fixtures are never deployable inputs.


Root15:23 agrees the transaction direction and found another-primary-group user
can bypass gr_mem-only isolation. Successor source refuses every other pwd entry
with primaryGID497, a wrong group name, explicit supplementary members and
sharedUID aliases. The meaningful primary-group/empty-gr_mem and wrong-name
negatives are included. No permission/account repair is performed by validation.

The roll-forward transaction is now authored in private_review_transaction.py;
PrivateStore installs recovery only for the new review factory, before yielding
EVERY global lock. Crash-point, corrupted-stage/unexpected-active-target, replay,
stale-version, history-retention and no-rewind tests are actual verify inputs.
Existing editorial state is never overwritten during ACL updates; a newly
received annotation must fit500 total registered IDs including reserved document
ID. Over-cap inputs explicitly refuse instead of silently loosening that bound.
Native execution, final factory/setup wiring and fullgate remain pending.

Root15:31 identified an unhooked second PrivateStore holder could yield into a
pending setup. Successor default-None holders refuse a pending fixed-namespace
journal; hooked holders recover before yielding. A two-instance/same-root real
FD/flock fixture crashes after the first active ACL write and verifies neither
an unhooked reader nor normal work can observe a partial transaction. The global
reservation ledger now counts pre-intent/PREPARED/orphan originals as well as
completed ones, bounded32 with deterministic four-stage names and original status;
no claim that completed-index count alone bounds crash leftovers.

The final source wiring is now authored: separate rooted-config server mode,
offline setup/apply/status, same-store dynamic received documents, exact current
config/setup fingerprint at startup and current session/ACL before root landing
and before/after document I/O. Conversation modes retain their legacy input path;
review-only mode has no Messenger/action endpoints. Direct review adds a visible
Sign in link; root navigation does not reveal issue/copy metadata to outsiders.
All new source suites are actual verify dependencies. Source is awaiting admitted
native checks and independent receiving; no PR, installed command, live principal
or completed App34 acceptance is claimed by authorship.
