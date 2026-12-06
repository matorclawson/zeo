# Durable published snapshot store: first implementation increment

sow: zeoapp-SOW-34 rev15. Implements the storage part of the agreed
[ingress contract](zeoapp-hetzner-feed-ingress-20261031.md). No endpoint, publisher,
credential, production profile, private-host binding or installation is added.

`published_feed_store.py` accepts only explicitly enabled fixed stream IDs and
owner-supplied closed profile validators. It retains the exact JSON bytes and
separate immutable provenance. Strict JSON, SHA, schema, time, source revision
and projection digest validation precede mutation. Network authentication and
stream authorization MUST finish before body reading in the future ingress;
this class does not authenticate callers or grant publication rights.

A private, UID-owned directory holds each fixed stream. A bounded flock protects
processes and threads; readers copy a consistent generation locally and never
contact a producer. A generation contains separately fsynced payload/metadata;
an atomically replaced, fsynced pointer commits them together. Readers preserve
source time and accepted time separately; view adapters still owe read-time age
masking. Same instant/hash/revision/original hash retries return the original
acceptance; older or changed-tuple collisions refuse.

Retention is current plus prior and at most one orphan until the next writer's
preallocation cleanup, bounded to three 1 MiB payloads per stream. This explicitly
bounds the crash/cleanup residue in the earlier current-plus-prior proposal.
No recursive symlink following, client paths or arbitrary filenames are used.
The host custodian must create the trusted private parent; ancestor ownership,
host accounts, firewall, Tailscale policy and transport are not supplied here.

A precommit failure leaves the old pointer. A post-rename fsync failure attempts
durable pointer restoration and returns failure. If restoration itself cannot
be established, `commit_uncertain` explicitly requires exact-tuple/current
metadata reconciliation; no backend can promise an unambiguous prior state
through failed filesystem durability operations. No success is returned for
that case, and a caller must not mint new time/revision on retry.

Synthetic controls cover restart with original age, missing source, retry and
equivalent UTC spellings, provenance conflicts, older-after-newer, duplicate
keys/nonfinite values/bounds/schema, projection hashes, interrupted writes,
post-pointer durability failure, uncertain restoration, concurrent writers,
symlink/tampering refusal, bounded contention and orphan retention.

Qualification: source checks passed. Focused execution on ENG-UK is separate
from the unchanged whole gate and independent sensitive review. Nothing in this
increment establishes installed availability or a usable app.zeo.ac deployment.


## Review repairs, 1 November

Root APP136-UNCERTAIN-RETRY-DURABILITY-01: exact-tuple acknowledgement and
snapshot/metadata reconciliation now fsync both generation files, generation
directory, current pointer and stream directory before returning success. A
failed restoration that left a visible new pointer cannot turn into an
unchanged acknowledgement through retry or reopening while durability fails.

Root APP136-READ-PROVENANCE-VALIDATION-02: stored acceptance instant, revision
and original digest now receive ingress-equivalent validation, including the
projected payload's original source digest. Tampered receipts fail closed.

Council low findings: profile exceptions become content-free refusals; file
opens use O_NONBLOCK before regular-file validation. Corrupt-current recovery
is owner action: stop publication, preserve the entire private directory and
receipt, independently verify a retained generation against the owner profile,
and review an explicit repair before resuming. No automatic fallback, deletion,
source-time rewriting or unverified prior-generation promotion is implemented.
The unmounted store exposes no recovery command or credential bypass.

Root ancestry follow-up: the trusted root parent must also be a private UID-owned
directory. Every root opening fsyncs its parent link; every locked operation
fsyncs the stream parent even when mkdir reports an existing directory. A
prior failed mkdir/fsync cannot be bypassed by reopen, retry or a read. Two
parent-specific failure controls distinguish root-link and stream-link refusal.
