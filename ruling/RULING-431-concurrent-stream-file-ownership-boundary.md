---
ruling: 431
title: "Two streams share one Runtime worktree: the file-ownership boundary is drawn from what is already on disk, and shared files are append-only registration points announced before the edit"
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: "operator directive 2026-09-09 that every ZEO-installed repository use Woodpecker, routed by Principal msg_6cd7c3e7-d86e-4373-bed5-f3a8c0947c41 (corr_runtime-fleet-ci) which directs Master to advance the native CI unit alongside the running fleet stream with explicit file ownership and coordination, and states the two streams are not alone and must not revert each other"
created: 2026-09-09
updated: 2026-09-09
landing_commit: self
binds: [operator-runtime-restoration]
binds-class: stream
genre: ruling
conformance: "No stream creates or edits a file inside another stream's namespace as listed in s2; every edit to a s3 SHARED file is announced to Master and to the peer stream before it is made, is additive, and is a registration point rather than a behavioural change to existing v1 paths; and no commit by either stream contains a file it does not own without that announcement on the record."
---

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** ACTIVE

# RULING-431 — The concurrent-stream file-ownership boundary in the Runtime worktree

## 0 — Why a ruling and not a note

Two streams now work the **same** worktree
(`workspaces/master-zeoruntime-repo2`, branch `master/zeoruntime-repo2`), because
the commission forbids provisioning new ones. `runtime-fleet-ci` is mid-flight on
enrollment/discovery/publication; the native macOS adapter starts now. Principal's
instruction is explicit: *"they are not alone and must not revert each other."*

A boundary carried only in two spawn briefs is a boundary neither stream can cite
when they collide at 2am. It goes on the record so both can point at the same
sentence.

## 1 — The boundary is DERIVED, not invented

This seat read the live tree before drawing it. `git status --short` in the
Runtime worktree at `a5226be1`, this session:

```
?? internal/delivery/fleet_congruence.go
?? internal/delivery/fleet_freeze.go
?? internal/delivery/fleet_policy.go
?? internal/delivery/fleet_publish.go
?? internal/delivery/fleet_scope.go
?? internal/localci/frozen.go
```

Six new files, none committed. The fleet stream has already chosen a `fleet_`
prefix inside `internal/delivery/` and has reached **once** into the shared
executor package with `internal/localci/frozen.go`. The boundary below ratifies
the namespace that stream actually picked rather than imposing a different one on
work already in progress — a Master renaming a stream's in-flight files to match a
tidier scheme would be paying for neatness with a merge conflict.

## 2 — Owned namespaces. A stream never creates or edits inside the other's.

**`runtime-fleet-ci` OWNS:**
- `internal/delivery/**` — all existing files, and the `fleet_*.go` set above
- `internal/localci/frozen.go` — already created; grandfathered, see §3.1
- `cmd/zeo/delivery.go`, `delivery_policy.go`, `delivery_queue.go`, `ci.go`

**`runtime-native-worker` OWNS:**
- `internal/nativeci/**` — a NEW package, nothing pre-existing, entirely disjoint
- `internal/localci/native_*.go` — the `native_` prefix, if and only if a type
  genuinely must live in that package
- `cmd/zeo/ci_native.go` — new
- `scripts/bootstrap-native-worker-*.sh` — new, sibling to the existing
  `bootstrap-isolated-ci-v*.sh`, which it does not edit

Neither stream touches `internal/delivery/**` and `internal/nativeci/**`
respectively. That is the disjointness Principal asked for, and it covers the large
majority of both units' code.

## 3 — SHARED files: append-only, announced BEFORE the edit

These belong to neither stream and are where a silent revert would actually happen:

- `internal/localci/{model,runner,store,recovery,retirement,observations,blob}.go`
- `internal/service/{local_ci.go,project.go}`
- `cmd/zeo/{ci_local.go,main.go}`
- `Makefile`

Rules, all three binding:

**3.1 — Announce, then edit.** An edit to a shared file is announced to Master and
to the peer stream *before* it is made, naming the file and the shape of the hunk.
Not a request for permission — a broadcast, so the peer never discovers it by
conflict. `internal/localci/frozen.go` already exists and is grandfathered to
`runtime-fleet-ci`; it is a NEW file in a shared package, which is the good shape,
and the native stream must not edit it.

**3.2 — Additive registration points only.** A shared-file edit adds a case, a
constructor, a registration, or a new symbol. It does **not** change the behaviour
of an existing v1 path. Sparring's verdict §2.7 is decisive here and is adopted as
binding: `localci/model.go`'s `validateShape` hard-pins `Profile == "zeoci"` and the
Colima executable reference, so a macOS plan is **impossible** in v1 — and the
correct consequence is *a new schema version with its own receipt and recovery
contract, NOT a widened v1 validator*. A native stream that loosens `validateShape`
to admit its own profile has broken the immutability of every enrolled plan and
will be reverted.

**3.3 — `Makefile` is append-only per stream.** Each stream appends its own
targets. Neither edits a target it did not write. `verify` itself is shared: a
change to the umbrella gate comes to Master.

## 4 — Commit hygiene, which is where this actually fails

`§EXPLICIT-PATHSPEC` stops being a style rule the moment two streams share an
index. Both streams:
- commit with `git commit -m "..." -- <explicit paths>`, **never** a bare commit;
- print `git diff --cached --name-only` and read it before every commit;
- if a file appears that the stream does not own under §2, **stop and report** —
  do not unstage-and-continue silently, because the interesting question is how it
  got there.

The paid precedent is already in this corpus: a bare commit shipped 22 foreign
renames under an unrelated message. One shared worktree and two concurrent
streams is that failure's ideal habitat.

## 5 — Conflict resolution

Neither stream resolves a conflict in a file it does not own, and **neither stream
reverts the other's work under any circumstance** — including when the peer's code
appears wrong. A conflict in a shared file, or a peer's change that looks like a
regression, is reported to Master with the diff. Master sequences it.

## 6 — What this does not do

It does not partition the *gate*: both streams run the full `make verify` and both
are answerable for a red anywhere in it, including one the peer introduced —
reported, never fixed unilaterally (circle of control). It does not authorize
either stream to merge protected main. It does not shrink either commission.
