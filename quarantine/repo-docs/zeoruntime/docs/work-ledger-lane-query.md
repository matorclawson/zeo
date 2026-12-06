# Admitted lane read

A managed seat can call ledger.lane with its usual endpoint, session and scope
and an empty query object. The service derives the lane from canonical reader
admission and requires the supplied scope to match it exactly. Cross-lane
chain/document reads remain separately admitted and audited; they cannot be
presented as the caller's own lane.

The response describes one exact charter scope at one immutable Git commit:

- Original charter, current SOW and latest global record summaries.
- Attributed current SOW status.
- The origin of its uninterrupted status interval: exact record, time, seat and
  origin reason/evidence when a verified machine event supplies them.
- Exact open Architect ruling request locators, oldest first.
- Up to eight newest learning summaries, newest first, and an explicit
  more_learnings flag.

Every locator can be followed through ledger.document at the returned commit.
The latest global digest starts a fresh ledger.since query. The complete raw
history remains available through chain/since; selection does not delete it.
Documents and claims remain attributed data. A status of SHIPPED does not
establish a passed gate, execution, current authority or merge permission.

The store validates the complete lane and reference closure before returning
any selection. Charter/current/latest, pending rulings and learnings share one
checkout lock, Git head and disposable index. Corruption in history outside the
selected records refuses the entire response. An empty scope produces an
explicit empty view; it does not invent a charter.

The response contains bounded metadata, not raw document bodies, and must fit
the existing 512 KiB wire budget. Disclosure is audited before returning through
the existing peer, endpoint, session and binding guards. Audit refusal prevents
disclosure. The runtime does not grant authority through these locators.

State origin is reconstructed through verified SOW history. Later claims,
bindings, messages and repeated same-status transitions do not reset its time
or author. Leaving and re-entering a status starts a new interval. Origin reason
means the reason recorded at that interval's start, not the latest explanation.
Later updates remain available through current/history document locators.
Unmarked legacy prose is never parsed as a command, even when it resembles the
runtime marker; origin_reason_known remains false. A marked state event with
malformed fields or a mismatched kind/status refuses the projection. Attribution
does not identify the actor currently permitted to unblock or execute work.

This is one charter's lane view, not organization-wide discovery, a blocked-work
query or the final lifecycle projection. The runtime boot consumer, scheduled
distillation packages, doctrine selection and measured complete boot-read bound
remain separate work. Bounded metadata alone does not prove those requirements.

Lane validation also checks additions in the selected commit's complete Git
ancestry against the current validated record blobs. Deleting an entire lane
or a tail cannot turn retained history into an empty or shorter valid response.
This applies to appends as well as reads and referenced lanes. Shallow or
unavailable ancestry refuses; replacement objects, grafts and commit-graph
shortcuts cannot hide additions. A full offline clone needs no network fetch.
The check proves preservation at that selected snapshot, not remote freshness
or organization-wide scope discovery. It does not claim that no intermediate
commit ever modified and later restored a record.

The store's QueryLanes inventory derives runtime scopes from current records and
all reachable record additions at one pinned Git commit. It rebuilds a private,
disposable disk index; no separate scope registry becomes authoritative. Every
discovered lane and its reference closure is validated before any page is
returned, including lanes outside a project filter or later in pagination.
Whole-lane deletion and replacement cannot make an obligation vanish. Legacy
unmarked documents are not invented into runtime charters; malformed recognized
runtime records refuse discovery. Shallow or unavailable ancestry also refuses.

Pages contain at most eight lane views and fit the existing wire budget. The
ordering is project, stream, number. Continuations bind the exact commit,
project filter and a verified preceding lane; later writes cannot change an
older page sequence. Full offline clones rebuild the same inventory. The cost
of rebuilding remains proportional to retained history and reference validation;
this is not a claim of constant-time boot or complete lifecycle projection.

This inventory is currently a store API. Socket integration must retain canonical
reader admission and audit every scope disclosed before returning it. In
particular, attributed HELD/BLOCKED origins do not identify the actor currently
permitted to act; that requires current runtime policy and lifecycle facts.

The separate read-set audit format prepares multi-lane blocked/project
responses. A trusted runtime caller supplies targets derived from the actual
response; zero matches records an explicit empty set. The immutable audit binds
all targets, canonical reader identity and any exact Architect ruling grant,
Git snapshot, request/response digests and response size. Duplicate or foreign
scopes, invalid reader custody, unknown snapshots and unsafe audit destinations
refuse. Authority is rechecked after waiting and immediately before the write;
callers must also recheck before disclosure. Each retransmission receives a new
attempt ID. Raw response bodies are not duplicated in the audit journal.

Existing single-target audits retain their original schema. The new writer is
not yet socket integration: the blocked/project handler must derive the complete
target set and withhold all bytes on audit refusal. An audit establishes neither
delivery nor current permission to act on the described work.

Organization ownership diagnostics have a separate InspectOwnershipStatusFor
reader. It reports the same decoded current-claim or legacy-marker census as
the existing reader but never quarantines corrupt bytes or creates locks,
projections or repairs. Corruption still refuses; absent ownership does not
create a root. Existing mutation paths retain their quarantine behavior.
This diagnostic census does not establish private record custody, complete
claim ancestry or permission to act. A stable actor observation still needs the
existing ownership lock and independent canonical admission/endpoint checks.
Legacy markers cannot supply missing packet or seat attribution.

ReadOwnershipEvidence is a separate, stronger retained-evidence reader for the
actor projection. It requires private canonical claim files, contiguous epochs,
matching claim identities and predecessor links, and valid recorded transition
shapes. It validates every retained epoch before returning the head, reading a
bounded batch of directory entries and one claim at a time. A SHA256 digest binds
the key and the length-delimited retained bytes. Unsafe files, missing epochs,
changed predecessors, unknown fields and ambiguous legacy/modern first epochs
refuse without quarantine or repair.

A private legacy marker may supply the virtual first epoch; legacy_origin remains
explicit and missing seat/packet attribution stays absent. The caller must hold
the existing ownership lock for a stable snapshot. This evidence reader does not
prove historical external grants or current permission: current canonical packet,
session, binding and endpoint checks remain required before naming a permitted
actor or admitting an effect.

ReadBindingEvidence supplies private canonical binding-history evidence for the
same future actor projection. It checks every event's filename and bytes before
projecting, and rejects missing predecessors, cross-seat supersession or skipped
lease epochs. Initial epochs retain the existing journal's allowed baseline.
The digest binds the project configuration and all retained events. Revoked and
expired current bindings remain visible as facts, rather than being silently
removed or presented as permission. Existing status/mutation readers retain their
compatibility behavior. The stricter reader performs no quarantine or projection
writes and requires the caller's existing binding lock for a stable snapshot.
It still needs current session, packet, ownership and endpoint checks. Its history
replay retains the existing linear memory/time cost; this is not a constant-cost
boot claim.
