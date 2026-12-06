# Reseat capture source foundation

Created: 2026-10-15. Source-only; no CLI or installed interface.

`Store.CaptureReseat` receives verified metadata through admitted owner ports
into the existing lifecycle store. It records an immutable request before any
collector call, refuses stale endpoint incarnations, holds incomplete coverage
and uncertain original outcomes, and replays a saved occurrence without calling
collectors again. Capture deadlines and independent verification apply to every
returned component. Owner errors are replaced with bounded gap codes.

Each component intent is durable before calling its owner; its verified receipt
or bounded gap is durable before advancing. An uncertain original records
UNKNOWN before HELD. These use Store's existing immutable same-directory
temp/file-sync/atomic-link/directory-sync writer, rather than a second journal.

This is the first source increment for the Council-confirmed B2/B4 contract,
not the completed mechanical collector or preservation implementation. It
contains no provider adapters, raw repository/file reader, transcript access,
publication, stop/start, mail acknowledgment, ledger write or live effect port.
Nil owner ports are explicitly unsupported. Production admission must bind the
real owner and sealed-custody interface; fake ports are used only in private
fixtures. Metadata reception, even complete, never yields `PRESERVED` or stop
eligibility. Final capture B6 and Phase B are intentionally absent from this API.

Next increments must implement and qualify actual owner collectors, complete
Git recovery/custody reconstruction and durable receipt recovery. Full B1/B3/
B5/B6 composition fences remain prerequisites for any live reseat. Same-disk
storage is not protection from disk loss. No private actor data was read while
authoring or testing this source.


Council review f77e6952 corrective contract (not a qualification claim):
requests require purpose=phase-a, included in capture_id. Blank/other purposes
refuse; a future B6 API needs its own version/purpose and explicit final-capture
identity and never reuses this key. Nil context and nil/typed-nil owner ports
refuse before authorization/custody. Every nonnil-error return carries a zero
result, including final receipt persistence failure. Changed incarnation or
late completion durably records UNKNOWN before returning a HELD result.

Explicit deferred gaps before any real collector/Phase B adapter:
- AuthorizeCapture must be side-effect free. This metadata-only seam does not
  yet persist an owner-derived admission revision or grant; caller AuthorityRef
  and WorkspaceRevision alone do not prove them. Real collector admission is
  HELD until that owner receipt is structurally added and independently reviewed.
- Collector/verifier share one object: independent verification is an owner
  obligation, not structurally enforced. No production adapter is admitted.
- Owner errors collapse to a generic unsupported/unreadable gap; typed B4
  categories, detailed submodule/LFS/nested/worktree/operation/settings coverage,
  manifest/cursor structure and reconstruction remain unimplemented. HELD here
  is not an accepted omission or a preservation result.
- Saved-result access is reauthorized against the current live incarnation.
  After generation/lease change it refuses rather than acting as an archival
  lookup. Phase B must not rely on this API to read prior-incarnation custody.
- Publication branch custody namespace and B6 final capture are absent. No
  source-received manifest here authorizes push, stop, start or reset.
Parent-directory sync fault injection remains separate INFO; production still
requires successful sync and the source adds no filesystem-error waiver.

Follow-up test scope: an injected UNKNOWN publication failure must prevent any
result write and return the zero result, for both an uncertain original and a
changed incarnation. Canonical bytes must include purpose=phase-a, and changing
purpose changes capture identity even before request validation. These tests
add no future final-capture API or permission.

The own-UID lock-stat helper has an artificial foreign-UID rejection test;
its actual lock acquisition call site still explicitly supplies os.Geteuid().
A mutation replacing that expected UID with the observed file UID is not
behaviorally covered by the current unprivileged owned-file fixtures. That
Council P3-C limitation remains explicit: no foreign-UID file, elevated fixture
or new production stat injection seam is admitted by this follow-up.

The next source-only mechanical primitive, `copyCaptureBounded`, accepts an
already-owned reader and private temporary writer. It writes at most the
configured byte limit, consumes only one extra byte to detect overflow, and
requires EOF without an error before reception succeeds. Errors return a
partial-write count, never a complete artifact. The caller must discard or
reconcile partial private bytes and cannot publish them on an error.

This unexported helper is not wired to `CaptureReseat`, any CLI, collector or
filesystem publisher. It performs no grant resolution, process dispatch or
durability operation. It does not prove admission, independent custody,
reconstruction, file/parent sync, total/object counts or crash recovery. Context
is checked before/after I/O, but the actual reader/writer must honor cancellation:
the helper cannot interrupt a blocked callback and promises no hard I/O timeout.

The stream regression also combines a final read returning bytes with io.EOF
and a writer that cancels after accepting those bytes. The partial byte count
is retained but context.Canceled takes precedence over a successful EOF return.
This closes the post-write cancellation mutation gap; no collector is wired.
