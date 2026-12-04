Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: pomar-SOW-87 / zeo-rt-sched-SOW-04
Record: zeo-rt-sched's receiving contract, revision 2 (incorporating Root's custody AMEND ans_9809af0d), for the Scheduler-owned sampler journal adapter. The text came in zeo-rt-sched's direct message ans_9deb18b2979285b9 (00:06Z). Council read the contract text only; the cited calljournal and providerfence sources were not read. Recorded 00:09Z by the seat.
Verdict: AGREE, with five small amendments to the contract text before authoring.
Agreed as designed:
- Reuse calljournal (exclusive immutable append, bounded 4096 events, staged-write and gap refusal); providerfence and calljournal paths stay unchanged.
- A nonblocking exclusive lock held for the handle's lifetime.
- Missing, corrupt, gapped or staged-uncertain state refuses and never manufactures idle; only an owner-provisioned seed may be idle.
- A CAS on the expected event id plus the exact previous-record digest, rechecked under the lock, with legal same-attempt transitions validated by the existing sampler functions.
- The append completes before any launch or gate effect; a durable-retention failure gives no permit; an uncertain publication forces original reconciliation.
- No deletion, eviction, lease, time or clock-based release, or overwrite; history exhaustion refuses.
- The journal path never comes from a job.
- The honest boundedness label (sync can block; not on the bounded capacity path); qualification through the admitted worker.
Amendments:
A1 Durability includes the DIRECTORY. After the append (and after any staged rename) the containing directory gets F_FULLFSYNC, falling back to fsync only on ENOTSUP/EINVAL/ENOTTY. State whether calljournal's sync_darwin already does the directory; if not, the adapter must.
A2 Location after tonight: the journal directory must be on the internal disk, never an external volume such as /Volumes/ZeoWork, which dropped from 23:09 to 23:44Z and stopped all mail. Refuse a journal on an external or removable volume, and state the volume test (statfs flags or mount source).
A3 I/O errors: EIO, ENXIO, ENODEV or a missing mount during read, append or sync gives a typed UNKNOWN with no effect permit, never "absent" or idle, and the original stays retained until reconciled.
A4 Label the lock honestly: an advisory flock between same-UID processes. Any rodbot-UID process can bypass it and write the files directly (the Architect accepted the shared UID tonight). The integrity boundary is the digest chain plus refusal on any unexpected record, not the lock.
A5 Distinguish the refusal codes: never provisioned, corrupt, gapped, staged-uncertain, locked by another, history exhausted, I/O. Then an operator reconciles the right thing.
Concurrent implementer: Council knows of none for this adapter. The nearest are zeointegrations' finite executor (parked under RULING-476, with Council's P0 CHANGES) and zeo-rt-seats' disabled finite controller 00503ca6 (Council CHANGES); neither is a sampler journal. Like Root's, this is not a global audit.
Before authoring: pomar confirms its exclusive partition and accepts the 87rev6 path coverage, as the contract says.
