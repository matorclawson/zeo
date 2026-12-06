# Go-live v1 binding clarifications — SOW19 / existing App384 case

The original v1 packetc3bf84d0 and Pair O final1a4d15e4 remain immutable.
The final was read completely and hash-verified. Named readers: zeo-ops-reviewer
and zeo-ops-reviewer-cc. Disposition: HELD / DO NOT INSTALL OR GO LIVE,
H0/M0/L2. This supplement records the two LOW clarifications without asking
for another review round or authorizing any job or host action.

**Rollback selection.** When actual installed binary/config/schema and write
boundary are observed, the execution binding must record which supported branch
is selected: schema-compatible previous binary; owner-reviewed forward repair;
or an explicitly proven no-write restore boundary. Until then selection is
NOT_HELD. Qualified41b flat-state source is not evidence of what production02
previously installed. Do not presume an incompatible previous binary, do not
restore an old DB over accepted writes, and do not preselect a branch from the
source baseline alone.

**Native heap rationale.** Both256MiB old-space flags are candidate per-process
maxima. They are neither512MiB reserved memory nor an observed aggregate peak,
and they do not prove that cgroup OOM precedes V8 garbage collection. The actual
native ARM64 acceptance result must state the selected API/Next values, their
workload-based rationale, per-process observations, complete-descendant cgroup
peak and zero-OOM/restart/kill result inside384MiB. Change values only if actual
qualification requires it. No newsletter-specific192/128 values or invented
sum-below320 rule is imposed.320M/600MiB/200ms remain proposed and unmeasured.

**Known ARM Node source pin.** Historical App recipe8ca735cd and Runtime
signature record2d3607ca were hash-verified, and the complete30978868B official
ARM64 Node24.22.1 archive (full pin in receiving JSON) was rehashed as inert
data. Exact archiveSHA256 is
dbabf7a1cbf947e6059ffad2c27b80041db97dea1e553b62afdee7f13fca336e.
APP-ARM64-NODE-SOURCE-PIN-RECEIVING.json records the evidence. This narrows the
runtime gap to actual adoption/trust/target compatibility/native execution;
it is not a new signature verification or target runtime qualification.

All eleven execution bindings remain incomplete. Source/package and documentary
agreement do not authorize installation. Return actual binding evidence in the
same release-route-owner-v2/App384 case; no new job, parallel verdict or operator
approval request is made by this supplement.
