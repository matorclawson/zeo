# Observation fences for the pure host projection

Created: 2026-10-17. SOW: `zeo-rt-sched-SOW-01`.

This dependent source preparation adds `hostcapacity.ProjectFenced` alongside
the original support projection. The exact original qualification head
`8d7d9e729e6b28d1046a740530cee10319cf8b04` remains frozen on its existing branch.
No original gate, receipt, review or publication transfers to this descendant.

The owner contract at org-zeroemployeeorg@47450d3d requires a registry binding,
request challenge, monotonic observation sequence and remote sample window.
The pure helper compares those inputs after the original projection checks
observer identity, boot, policy generation and runtime receipt age/skew. It
keeps unavailable inventory entries visible. A missing, duplicate or changed
fence clears all capacity for the affected host and preserves its reason.

The runtime caller supplies an independently authenticated inventory and
`ObservationFence` for each adopted observer. A fence carries the exact registry
generation, full observer binding, current request challenge and previously
accepted sequence watermark for that binding. A reading must match the request
challenge and generation and have a sequence strictly greater than the
watermark. Equality refuses; a maximum-uint64 watermark cannot wrap to a new
accepted sequence. A fence for an old boot or observer refuses.

The sample start must be known, no later than the sample end, and no older at
receipt than the adopted maximum age plus clock skew. Equality passes, one
nanosecond beyond refuses. The existing end-time check still applies, so a
fresh end cannot conceal an expired sample start. Accepted source receipts
retain sequence, registry generation and sample endpoints, and hash the request
challenge rather than displaying its raw value. A receipt is a pure projection
record, not an authenticated acceptance or reservation.

These types are internal source inputs, not an adopted wire or reader schema.
The helper neither issues challenges nor authenticates their source. The owner
must generate fresh unpredictable challenges, authenticate readings, bind the
watermark to the current observer incarnation and advance replay state at its
actual receiving boundary. Repeating identical pure inputs returns identical
output; changing the supplied watermark to the accepted sequence then refuses
the old reading. A claimed watermark or digest alone creates no authority.

The original `Project` remains a pure utility without these additional checks;
it is not an alternate acceptance route for live readings. No CLI, network,
store writer, tick, registry, credential, observer principal or admission API is
adopted here. Actual independent-observer enrollment and authenticated mount
provenance remain live-reader prerequisites. Runtime-owned qualification and
Architect PR order still apply.

The separate mount-fence companion compares each required logical volume's
owner-supplied mount generation, owner UID, ownership record and caller-available
access profile. It checks raw total/free/available block counters and block size
in exact arithmetic, refuses inconsistent or overflowing counters, and matches
normalized used/available bytes. Shared APFS backing must agree on the entire
raw counter vector, even if two conflicting vectors yield identical normalized
bytes. Missing, duplicate, extra or changed required mount evidence clears host
capacity. The accepted projection receipt preserves sorted mount identity,
generation, ownership/access references and raw counters without input aliases.
These are comparisons of supplied inputs, not proof of live ownership, mount
identity, signed provenance or actual filesystem access. The owner reader must
establish those facts outside the job before invoking the helper.

A fence may agree with a sample's raw counters even when the filesystem or
combined disk projection is unavailable. The fenced entry point checks both
and clears the host's capacity without issuing an observation receipt when a
required filesystem is unadmitted. Filesystem support is governed by the
typed projection; this addition does not enroll an Ubuntu or network-volume
observer.
