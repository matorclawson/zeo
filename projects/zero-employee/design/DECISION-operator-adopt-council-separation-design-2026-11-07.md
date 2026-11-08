**Created:** 2026-11-07 · **Last-updated:** 2026-11-07 · **Status:** ACTIVE

# Enforced separation: the operator adopted the external council's design

Operator, 7 Nov about 05:20 UTC: "yes, adopt their design as a plan". Source: EXTERNAL-COUNCIL-RETURN-enforced-separation-2026-11-07.md, which is the plan's text. This record is the summary and the order of work. The return wins where they differ.

**Supersedes:** the Architect's proposed rule "everything else on work drives is scratch". Withdrawn.

## What is decided

- One dedicated host account per seat, with that seat's actors inside a Pomar instance. Account and storage stay stable when an actor changes. No desktop sessions. Fifty seats do not mean fifty running VMs.
- Seven storage classes: canonical code read-only, one assigned checkout read/write, private session state, private bounded scratch and caches, published libraries and media read-only, evidence through a scoped service, secrets through a narrow gateway.
- Provisioner-owned directories. Seats write approved leaves only.
- Layout stays `code/<organization>/<repo>/main` plus `worktrees/<seat-id>/<checkout-id>`. Each writer has an independent clone. No shared writable git stores across seats.
- Private bounded caches first. Shared content only as published immutable versions.
- Scratch is an allocation with a hard limit and a lease. Expiry stops use and triggers reconciliation; it never deletes on age alone.
- Cleanup acts on a registered allocation, never an arbitrary path. An unregistered folder is unknown, not worthless. Clean git status is not proof.
- Per-seat launch and wake endpoints replace the shared tmux socket.
- The Architect requests provisioning and cleanup; it holds no ambient admin.

## Order of work

1. Inventory, read only: chart, processes, accounts, repositories, volumes, sessions, scheduled work, and ZeoWork02's numeric owners before any ownership change.
2. Protect recovery: capture and restore-test selected seat state, including ignored and unpublished files.
3. Prepare the boundary.
4. Pilot one noncritical Codex seat and one Claude seat.
5. Exercise failures: crash, reconnect, storage loss, restart, scheduled wake.
6. Expand in small dependency-aware batches.
7. Retire legacy access.

## Standing limits

No HFS+ conversion during this. No Mac mini restart until the recovery drill passes. Identify storage by volume identity; a missing mount blocks startup and creates no fallback folder. Acceptance tests are the council's table, run inside real seat environments under real seat identities.

## Rule from now on for delete rounds

Check git-ignored files as well as status and commits, and refetch remotes first.
