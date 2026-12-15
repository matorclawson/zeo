# Studio host adoption profile

**21 November 2026 — v3 draft for the existing Studio deployment case.**
Supersedes v2’s Mac mini hosting assumption; v2 remains retained as history.
This is a reviewable host integration proposal, not an adopted executable
profile, install script, host observation or deployment approval. Messenger
access is restored; the full host-role correction and governing direction were read.

## Binding direction

The operator's 21 November host-role amendment fixes ENG-UK as the host for
both web application and render worker, superseding the earlier Mac mini plan.
The Mac mini holds development/source and the compute-pool driver only; it
hosts no app, build, gate or render worker. Access is internal over Tailscale at
`animation.ducktyper.ai`, with no public surface. A local process must not be
accepted as the operator through node identity. The later account ruling
requires a dedicated user per hosted app; Rescue prepares that user and the
Studio owner adopts the application under it.

Rescue owns the shared Go installer and host/account profiles; distribution
consumes that same maintained installer for composition and rebuild integration.
No second installer or service-migration executor is introduced. The Studio
maintainer remains sole writer of application/worker code, source integration,
application migration and render acceptance. This draft creates no second
Studio implementation or deployment route.

## Proposed host contract

| Field | Proposed value or required owner input |
|---|---|
| Host and platform | ENG-UK, macOS, per the host-role amendment. Exact hardware, OS version, post-reinstall readiness and host identity are unknown until observed and bound. No Mac mini hosting or Linux substitution is inferred. |
| Account | Dedicated Studio service account on ENG-UK, provisioned by Rescue’s maintained installer. Name, UID, group and effective media permissions are unknown; do not infer or create them from this draft. |
| Release identity | Exact merged source plus immutable candidate artifact, full digest and runtime/engine pins supplied by the Studio owner through the merger release route. Never run a mutable development checkout. |
| Web/worker entry points | Exact executable/runtime, fixed arguments, working directory, dependency roots and health probes are owner inputs, not inferred shell commands. No general CLI dispatch from content buttons. |
| Protected local socket | Proposed invariant: dedicated service-account-owned socket parent mode `0700`, socket mode `0600`, no shared-seat direct access. Exact path, UID/GID, inode and actual permissions are missing; no adoption receipt exists. |
| Service definitions | Proposed instance labels `ac.zeo.studio.web` and `ac.zeo.studio.worker`; names are not adopted or installed. Owner-qualified launchd domains must allow background recovery without screen login, with the dedicated account and bounded restart behavior. |
| Listen/ingress | Private Tailscale access only. Listen addresses, ports, name routing, TLS/proxy ownership and firewall settings are unknown until the owner supplies the concrete route. No implied public listener or new credentials. |
| Authentication | Reject loopback and the node's own addresses before peer identity lookup; fail closed on unresolved identity. Exact deployed route must pass both local-process refusal and legitimate-remote-peer acceptance. Private reachability alone is not authentication. |
| Storage | Separate production and candidate/staging state. Exact database, upload, render-output and log directories must be owner-selected, private and writable only as intended. Never share the development DB with production. |
| Media and fonts | Owner-bound `SA_MEDIA_ROOT`, production font manifest and pinned engine roots with exact access permissions. This document contains no environment values or broad volume grant. |
| Resource profile | Owner measurements must identify web/worker concurrency, compiler bounds, deadlines, cancellation and resource budgets on ENG-UK; none are borrowed from the Mac mini. No borrowed App 384 MiB cap or unmeasured Studio capacity claim. |
| Schema | First return uses schema 3; stacked Comicana/catalog return introduces schema 4. Bind the exact candidate schema and explicit migration compatibility. Do not infer rollback compatibility across either return. |
| Recovery | Owner-defined consistent database backup, independent restore verification and rehearsed compatible rollback before go-live. Backup destinations and credential custody must follow the current operator/owner contract, not an assumed Storage Box allocation. |
| State authority | Application owns SQLite versions, leases, approval invalidation and exact-render publication records. Host restart must not rerun an unknown operation or accept a stale result. |
| Release manifest | Record source/artifact/runtime/engine versions, active service-definition digests, account binding, state schema and previous compatible manifest in the distribution host manifest. That manifest/executor is not yet implemented here. |

## Proposed transaction boundaries

1. Read-only plan binds the actual host/account/service preimages, release
   closure, paths, state schema, health probes and recovery contract. Missing
   required inputs refuse before writes; missing paths do not prove empty state.
2. Stage the immutable release without replacing an unrelated service or
   modifying production state. Candidate and production roots remain separate.
3. Execute only the exact reader-cleared account/service/ingress transaction
   through the maintained installer and established authorization route.
   Account creation remains Rescue's contribution;
   application migration remains the Studio owner's contribution.
4. Probe the private route and real worker behavior, then publish the active
   host release manifest. Failed or unknown execution has an explicit receipt;
   it is never reported successful from file placement or a running process.
5. Restore only eligible compatible service/configuration preimages on failure.
   Never restore an old database over accepted new work. If schema or outcome
   is unknown, stop for reconciliation instead of a blind retry.

These phases describe the existing deployment case; they do not authorize a
root action, account change, launchd bootstrap, DNS edit, service move or host
probe now. ENG-UK is not treated as released for execution by this proposal.

## Existing acceptance to return

- Exact integrated-head full Linux gate through zeoconnect, including the
  relevant Studio tests and production build. Council evidence is not a
  replacement for that repository gate. No build runs on this Mac.
- Existing two-vendor backend and frontend/API reads, signature and merger.
  The Comicana/catalog return remains a second stacked PR with its own exact
  migration and source evidence; never merge the reconstructed import root.
- Two consecutive real renders for each of cartoon, comic, HUD and flashcard
  through the ENG-UK worker using production fonts/media, with the operator's
  frame review and actual worker admission. No render runs on the Mac mini.
- Actual local/self-peer refusal and legitimate remote-peer authentication;
  concurrent-edit protection, reconnect, cancellation, stale-result rejection,
  worker recovery and consistent backup/restore and rollback evidence.
- A host reboot drill proving background services recover without a screen
  login, then private web/worker health checks and an owned render readback.

None of these results is established by this draft. No live date is promised.
The next owner handoff should fill the unknown fields with exact source,
release, host and recovery references within the existing deployment case.

## Superseding access ownership and receipt fields

The full owner ruling is now received: Studio owns peer identity and local/self-node
refusal inside Studio code. No Connect peer gateway/interface is a go-live
prerequisite. Connect remains the existing Linux qualification actor; future
Connect login is a separate change. Rescue owns the dedicated ENG-UK app account through the shared installer.

The proposed profile receipt must bind: exact source/profile/release and runtime
digests; actual host/account binding; immutable release root; separate SQLite,
media and backup roots; observed service-owned socket parent/socket modes and
identity; supervisor-definition digests; active/prior state schema; backup and
restore proof; and bounded web/worker/access readback outcomes. Missing values
remain null/unknown and hold adoption. No credential values belong in this
receipt. An installed tuple is never derived from a proposal or a process PID.

This addition supplies reviewable profile requirements, not actual adopted
values. No account, listener, service, credential, render or install action ran.

## Host and compute-pool receiving limits

Governing source: the Roles of the hosts amendment in the 21 November
one-click-install and compute-pool direction. ENG-UK is the application,
build/test and macOS worker host. Its Pomar VM route is applicable only
where the owner-qualified workload requires it; Studio hosting is not
automatically evidence of a qualified VM worker. Linux pool hosts use
process/user or transient systemd-scope isolation with cgroup budgets and
separate workspaces, without VMs.

Actual ENG-UK account, artifact, storage, socket, supervisor, ingress and
backup/restore receipts remain unknown. No numeric UID, runtime pin, port or
service state is inferred from a different host. Existing Linux source-gate
requests retain their actors and exact-head scope; this host correction
dispatches no duplicate qualification. Studio continues to own access-code
behavior; no Connect peer gateway is added as a Studio go-live prerequisite.
