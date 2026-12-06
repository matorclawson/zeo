# Publication of issued snapshots and reports: what is guaranteed

sow: zeocontrolling-SOW-01. Applies to `internal/snapshot` (`Issue`, `IssueReport`, `publish`).

**Guaranteed** (tested):
- An issued file is never replaced. Its name is the SHA-256 of its content.
- The final name only ever appears with complete content: the bytes are written to a temp file in the same directory, flushed (fsync), made read-only (0444) and hard-linked to the final name. A process interrupted before the link leaves no final file (only an ignored `.publish-*` temp file).
- Concurrent callers issuing identical content all succeed with the same ID and leave exactly one file (16-way concurrency test, also under `-race`).
- Before an existing file is accepted as "already issued", its content must hash to its ID. An existing empty, truncated or altered file is an error, never a successful issuance, and is never replaced. `Load` verifies the same on read.

**Best effort, not claimed:** the directory entry is fsynced after the link, but durability across a host crash or power loss is NOT claimed; it depends on the filesystem honouring fsync. An unfinished publication after a crash is detected (a missing file, or a mismatching existing file is an error) rather than repaired.

**Not provided:** tamper-proofing against someone who can write the directory (an altered file is detected on `Load`, not prevented), signatures, retention or deletion.
