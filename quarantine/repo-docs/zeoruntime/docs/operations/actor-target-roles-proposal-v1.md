# Per-target producer and consumer purpose

The operator assigned consumer seats both deployment and daily operations.
Runtime prepares a closed target-purpose schema for the future `actors.yaml`:
each seat occurs once, with one `role: producer` or `role: consumer` for each
distinct target. A seat can produce one target and consume another. An interim
dual-purpose run for the same target needs a separately reviewed role-run model;
duplicate pairs are refused rather than silently treated as two permissions.

Producers build tools/products and publish signed releases. Consumers deploy
each signed release and use released tools to create, upload and publish content.
These purpose descriptions are separate from capability roles such as Architect
and Merger, native account allocation, repository grants and service admission.

`zeo org-tools registry target-roles --from-file FILE` emits a read-only JSON
projection with exact input and normalized role/evidence digests. Input is at most
64 KiB, with 128 actors, 32 targets per actor and 1,024 assignments. Exact lowercase
identifiers and full record-ref pointers are required. Unknown fields, duplicate
pairs/keys, mixed roles, aliases, custom tags and multiple documents are refused.
The file reader refuses symlinks, directories and FIFOs before reading, and emits
bounded error codes without reflecting contents or filenames.

The example `docs/examples/actors-target-roles.proposal.yaml` is a marked proposal,
containing only RT's previously declared producer purpose. The canonical tools
catalogue and its adopted source pin have not been supplied to this increment.
Evidence is not fetched or authenticated by this reader. No GitHub, Broker, seat
settings, wake/heartbeat, service or permission projection is installed. The
Architect must review the schema and supply the authoritative catalogue before
it becomes part of the single adopted `actors.yaml` and enforcement projections.

The seat and target names use `^[a-z0-9][a-z0-9-]{0,63}$`. Consumers verify each signed release, deploy it, read back the installed release, retain rollback, and use released artifacts for content creation and publication. These are proposed duties, not installed permissions.
