---
genre: intake
id: 2026-09-03-ducktyper-single-asset-store-and-immutable-release-snapshot
intake: 2026-09-03-ducktyper-single-asset-store-and-immutable-release-snapshot
created: '2026-09-03'
updated: '2026-09-03'
status: PROMOTED
promoted_to: projects/ducktyper/sow/single-asset-store/single-asset-store-SOW-01-single-asset-store-and-immutable.md
project_hint: ducktyper
stream_hint: single-asset-store
project: ducktyper
---

WHAT:
Separate heavy source media from Git worktree checkouts into one canonical, content-addressed asset store resolved by logical IDs, while making every production engine release close over an immutable hash-verified asset snapshot.

WHY:
DuckTyper is 12 GiB on this host; its Git object database is only 461.71 MiB, while each worktree materializes another 261.50 MiB tracked packages/assets tree and provisioned dependencies multiply the footprint further. Production must remain reproducible and brand-correct without copying canonical asset bytes into every branch worktree.

DONE WHEN:
A promoted implementation SOW defines the resolver, manifest schema, one-copy development projection, immutable release closure, migration sequence, and fail-closed acceptance gates, grounded in current repository bytes and primary-source studio pipeline precedents.

NOT THIS:
Do not rewrite Git history in this packet.
Do not make symlinks the release identity or rely on mutable SA_MEDIA_ROOT paths.
Do not move generated renders, paid caches, or archives into source Git.

CONTEXT:
Operator directive 2026-09-03: one asset repository/store, shared locally, but included reproducibly in production engine releases.
RULING-354 already establishes source/store/cache/renders/compiled/diagnostics policy tiers and one shared media-root resolver.
