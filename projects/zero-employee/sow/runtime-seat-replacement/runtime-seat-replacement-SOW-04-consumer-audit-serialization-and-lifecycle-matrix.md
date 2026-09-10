---
sow: runtime-seat-replacement
n: 4
schema_rev: 17
project: zero-employee
genre: sow
status: SUPERSEDED-BY runtime-seat-replacement-SOW-05-three-edges-discoverability-idempotency-old-writer.md
lifecycle: DESIGN-MEMO
created: '2026-09-10'
updated: '2026-09-10'
supersedes: runtime-seat-replacement-SOW-03-old-reader-impossibility-and-sibling-ledger-design.md
restaufwand: 4
binds: [operator-runtime-restoration]
requested_by: "Master zeoruntime-master-g5 directive relaying Principal's five preconditions on the sibling-ledger design: the Plan() consumer audit, a single serialization boundary, explicit reset/carry semantics, and a five-case lifecycle matrix - all four owed before any code"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: aaf950abfe85278d967600f1252e2fc2b2aeeb1a
last_head_work_repo: a7cdd036b8aa1075418f1b546cb37ab0300f1535
issue_first: true
ledger:
  - claim: plan-consumer-audit-complete-reported-as-a-list
    state: FINDING
    commit: a7cdd03
    check: "see s1 - grep -rn against cmd/zeo and internal/service for every ProjectStore method call and every ProjectPlan/ProjectSeat field access, each call site read in context, false positives (other packages' unrelated .Plan/.Install/.Generation methods on delivery/localci/nativeci/launchd/lifecycle types) identified and excluded by checking the concrete receiver type, not the method name alone"
    gate: "grep + read by hand, no execution"
  - claim: single-serialization-boundary-named-both-directions-stated
    state: DRAFT
    commit: none
    check: "see s2 - both AdvanceGeneration and ReplaceSeatIdentity take the same projects/<id>/generation.lock for their entire critical section (blocking flock, not LOCK_NB); both directions of interleaving traced to a deterministic outcome via a fresh post-lock Plan()/Restoration()/CurrentSeatReplacement() read, not a special-cased error"
    gate: "design proposal, not yet implemented"
  - claim: reset-carry-semantics-decided-generation-namespaced-sibling-ledger
    state: DRAFT
    commit: none
    check: "see s3 - carry forward by default, automatically superseded (never deleted) by Generation-namespacing the sibling ledger path itself; AdvanceGeneration's own retirement check is extended to consult CurrentSeatReplacement first, so a rotation after a replacement validates the successor, not a stale original"
    gate: "design proposal, not yet implemented"
  - claim: five-case-lifecycle-matrix-each-case-one-outcome
    state: DRAFT
    commit: none
    check: "see s4 - retry, interruption mid-write, empty ledger, two replacements, stale intent, each given one deterministic outcome and, where the outcome is a pre-existing inherited risk (a stray temp artifact from a kill -9) rather than a new guarantee, named as such rather than oversold"
    gate: "design proposal, not yet implemented"
---

# SOW-04 — the four preconditions: consumer audit, serialization boundary, reset/carry decision, lifecycle matrix

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD (lifecycle: DESIGN-MEMO)

Supersedes SOW-03 (append-don't-revert). Binds `operator-runtime-restoration`.
**No Go source was written or modified this round** - all four items below
are design/audit, per instruction ("those four before any code").

## 1 — The `Plan()` consumer audit, reported as a list

`grep -rn` for every `ProjectStore` method call and every `ProjectPlan`/
`ProjectSeat` field access across `cmd/zeo` and `internal/service`, each
site opened and read in context rather than counted from the grep alone.
**False positives excluded by checking the concrete receiver type**, not the
method name: `store.Install(...)` in `delivery_policy.go`, `ci_fleet.go`,
`ci_local.go`, `ci_native.go` are `delivery.DeliveryAuthorityStore`/
`delivery.FleetCIStore`/`localci.Store`/`nativeci.Store` - unrelated types,
same method name. `manager.Install()` in `main.go:562` is `launchd.New(...)`.
`store.Plan(request.PlanID)` in `internal/service/local_ci.go` is
`localci.Store.Plan`, confirmed at line 15's `store := localci.Store{...}`.
`.Generation` in `capacity.go`, `coordinator.go`, `console_geometry.go` is
`lifecycle.CapacitySample.Generation`/`EndpointOwnershipRenewalRequest.
Generation`/a console-resize sequence number - a different domain's
optimistic-concurrency counter, unrelated to `ProjectPlan.Generation`.

**Real consumers, every one confirmed by reading the surrounding function:**

1. `cmd/zeo/project_prepare.go:40,92` - `store.Plan(*id)` (existence guard
   before first install), `store.Install(p)` (first install). Constructs a
   literal `terminalactivation.ProjectSeat{...}` with no reference to any
   field this design touches. **Impact: none** - `ProjectPlan`/`ProjectSeat`
   are byte-identical to before this whole feature under the accepted design.
2. `cmd/zeo/terminal_tool.go:178` (`consoleEnvironment`) - calls
   `projects.ConsoleProject(id)` to resolve `ZEO_RELAY_ROOT`/
   `ZEO_INSTANCE_ID` for a launching console's environment. **This is the
   exact mechanism that produced this session's own
   `terminal-tools/zeoruntime-master-g5/` directory.** Any error from
   `ConsoleProject` other than `project.console_not_assigned` becomes
   `terminal.project_assignment_unavailable`, which this function returns as
   a hard failure - this is the literal code path Contradiction-class
   failures would have broken. **Impact under the accepted design: none** -
   `ConsoleProject`'s enumeration never touches the sibling ledger (SOW-03
   s4's proof), so nothing here ever sees a difference.
3. `internal/service/project_relay.go:167-180` (`runProjectMonitor`) - a
   10-second ticker that also calls `IDs()` then loops `c.projectStatus`
   per id. Already well-behaved: a per-project error is logged
   (`status.RelayError`), never propagated to break other projects' status.
   **Impact: none**, and this consumer's own containment is pre-existing,
   not something this design needed to add.
4. `internal/service/operator_project.go:26-45` (`operatorProject`,
   `project.list`/scoped lookup) - loops `store.IDs()` + `store.Plan(id)`,
   silently omitting (not erroring the whole call on) a project whose
   `Plan()` fails. **Impact: none** on correctness; a pre-existing "silent
   omission over hard failure" design choice, unrelated to this feature.
5. `internal/service/project.go:56-135` (`handleProject`/`projectStatus`,
   the `project.list`/`project.status`/`project.provision`/`project.start`
   RPC handlers `cmd/zeo/project.go`'s `provision`/`status`/`list` dispatch
   actually calls through `restorationCall`) - reads `p.Seats[i].Seat`
   (unaffected field) and, via `Restoration()`, `plan.Master.Path`/
   `plan.Sparring.Path` then `LoadSpec` on those paths for `spec.ID`.
   **Real, named consequence, not a blast-radius risk:** under the accepted
   design, `Restoration()`/`Provision()` for a replaced seat are NEVER
   touched by `ReplaceSeatIdentity` - they keep returning the seat's
   ORIGINAL (now-retired) console id and spec, forever, unless a SEPARATE
   accessor is also wired into this status surface. **`project.status`/
   `project.list` will not show a replacement has happened at all until
   this surface is explicitly extended** - additively, without touching what
   it already returns for an unreplaced seat. This is not this round's
   blocker (compatibility, not visibility, is what is gated), but it is a
   real gap against the original charter's "truthful project/relay
   projection" requirement and is named here rather than discovered later.
6. `internal/service/terminal.go`, `terminal_stop.go`,
   `project_workspace.go` - operate entirely on `terminalactivation.Store`/
   `Event`/`ConsoleSpec`/`Binding` (the LAUNCHES journal) or a `ConsoleSpec`
   value passed in by the caller, never on `ProjectPlan`/`ProjectStore`
   lookups themselves. `LoadSpec` reads whatever path it is given -
   structurally indifferent to which mechanism produced that path.
   **Impact: none**, and no change is needed here for the design itself;
   whatever future code resolves a replacement's spec path is responsible
   for handing these functions the right path, which is a separate,
   additive wiring task, not a risk to what already exists.

**Verdict, as a fact rather than a grade:** every real consumer either has
no dependency on anything this design touches, or has a pre-existing
containment property (log-and-continue, silent-omission) that already
survives an unreadable project without help from this feature. The one
uncontained real gap - `project.status`/`project.list` not reflecting a
replacement - is a visibility gap, not a compatibility one, and is named as
restaufwand rather than silently absorbed into "audit passed."

## 2 — The single serialization boundary

**Both `AdvanceGeneration` (existing) and `ReplaceSeatIdentity` (this
design) take the same lock file, `projects/<id>/generation.lock`
(`s.projectDir(id)/generation.lock`), for their entire critical section,**
via a **blocking** `unix.Flock(fd, unix.LOCK_EX)` - not `LOCK_NB`. This is
not a new choice; `ReplaceSeatIdentity`'s first two candidates already used
this exact lock. What SOW-03 did not state explicitly is what that shared,
blocking lock actually guarantees in both directions:

- **A replacement that begins while an advance holds the lock**: its own
  `Flock` call **blocks** (does not error, does not retry-loop) until the
  advance's deferred unlock runs. It then proceeds with `current, err :=
  s.Plan(id)` - a **fresh** read, reflecting whatever the advance just
  committed. If that fresh state no longer satisfies the target-retired /
  survivor-alive-and-settled preconditions (for instance, the advance just
  retired and is about to relaunch both seats), the **existing** precondition
  checks refuse it - no special-cased "an advance just ran" error is needed,
  because the fresh read plus the existing checks already produce the
  correct refusal or the correct success.
- **An advance that begins while a replacement holds the lock**: symmetric -
  it blocks, then reads `Restoration()`/`Specs()` fresh. Because
  `ReplaceSeatIdentity` **never writes to `<id>.json` or
  `<id>-generations/`** (the entire point of the sibling-ledger design), an
  advance that runs after a replacement sees **exactly** what it would have
  seen had the replacement never happened - which is precisely why s3's
  reset/carry question is real: the advance's retirement check, unmodified,
  would validate the seat's **original**, long-retired identity, never the
  successor's. s3 extends the check itself, not the lock.

**One boundary, stated as the actual rule:** `projects/<id>/generation.lock`
serializes every mutation this package makes to project state, generation
ledger or seat-replacement ledger alike, for a given project id. No second
lock is introduced. Ordering between the two operations is decided entirely
by flock's own FIFO-unspecified-but-mutually-exclusive semantics plus a
fresh read after acquisition - never by inspecting which operation "got
there first" as a value.

## 3 — Reset/carry semantics, decided

**Carried forward by default, automatically superseded (never deleted) by
Generation-namespacing the ledger path itself: `project-plans/
<id>-seat-replacements/generation-<G>/<seat>/NNNNNN.json`, where `<G>` is
the `Plan.Generation` value in force when that replacement's chain was
written** (`000000` for the base, pre-any-advance generation, matching
`generationDir`'s own convention of omitting the suffix at `Generation ==
0` - open question named in s5, not decided silently). Reasoning:

- **Why not a flat reset (delete/ignore old entries on advance):** the
  ledger's whole purpose is truthful, append-only lineage (the original
  charter's requirement #4). Deleting or ignoring old replacement records
  the moment a rotation happens would erase exactly the history an operator
  or auditor would want to reconstruct later - which seat needed replacing,
  when, and why the pair needed a full rotation afterward.
- **Why not a flat carry-forward (same path, no namespacing):** because
  `AdvanceGeneration` legitimately mints BOTH seats fresh, old-visible
  identities through the untouched, already-trusted mechanism. A stale
  replacement record from the PRIOR generation, read against the NEW
  generation's identities, would misdescribe which console id is
  actually current for that seat - decorating a pair that has since
  rotated wholesale, exactly the risk Principal named.
- **Why namespacing resolves both:** once `AdvanceGeneration` succeeds and
  `Plan.Generation` moves to `G+1`, **any future `ReplaceSeatIdentity`/
  `CurrentSeatReplacement` call for this project automatically operates
  against `generation-<G+1>/`** (since both key off the CURRENT, freshly-
  read `Plan.Generation`), which starts empty. The `generation-<G>/` records
  remain on disk, inspectable, valid history - simply no longer the ACTIVE
  namespace. Nothing is deleted; nothing stale is silently trusted as
  current.
- **The consequence this creates for `AdvanceGeneration` itself, named
  explicitly rather than left implicit:** its retirement check must be
  extended to consult `CurrentSeatReplacement(id, seat, currentGeneration)`
  for each seat **before** falling back to `restoration.Specs()`'s original
  identity - if a replacement exists in the CURRENT generation's namespace,
  the advance checks the **successor's** retirement, not the original's.
  This is an additive precondition change to `advanceGeneration`'s existing
  loop, not a change to what it writes to `<id>-generations/` - the written
  record stays exactly as it always has been, still byte-identical for old
  readers. Not yet implemented; named here as the specific edit the next
  round owes, so it is designed rather than discovered mid-build.

## 4 — The five-case matrix, one outcome each

| Case | Outcome |
|---|---|
| **Retry** (caller re-invokes with identical inputs) | Idempotent success. The record's content is fully deterministic from (current ledger state, seat, revision) - no timestamp, no random field - so a retry recomputes byte-identical content. `WritePrivateArtifact`'s existing "same bytes at this path: succeed; different bytes: `activation.artifact_conflict`" behavior makes this a natural no-op on the second call, not a special retry path. |
| **Interruption mid-write** | If the crash lands before `os.Link` succeeds, the destination never existed - a retry is case 1. If it lands after `os.Link` succeeds, the file is complete (link is atomic; there is no torn write) and a stray temp artifact may remain uncleaned - **an inherited, pre-existing risk identical to the main generation ledger's own `kill -9` exposure, not a new one this design introduces**, and not specially handled here for the same reason the main ledger does not special-case it either. |
| **Empty ledger** (`<id>-seat-replacements/generation-<G>/<seat>/` absent or empty) | Not an error. `CurrentSeatReplacement` returns `(SeatReplacement{}, false, nil)` - "never replaced in this generation" is the default, common, valid state for every seat, always, until it isn't. |
| **Two replacements** (a second `ReplaceSeatIdentity` call for a seat already replaced within the current generation, whether truly concurrent or a fast sequential retry) | The shared lock (s2) makes these strictly sequential regardless of arrival order. The second call's fresh, post-lock `CurrentSeatReplacement` read finds an existing entry and refuses with a distinct error (e.g. `project.seat_already_replaced`) - **chained/sequential re-replacement of an already-replaced seat is an explicit, named scope boundary for this round** (SOW-03's original bound, restated here against the matrix rather than left implicit), not a race bug. It never succeeds twice, in either arrival order. |
| **Stale intent** | Read two ways, both closed: (a) a caller deciding "seat X is retired, seat Y is alive" from a snapshot taken *before* acquiring `generation.lock` - structurally prevented by discipline this design must preserve as an invariant: every precondition check (target retired, survivor alive/settled/clean, not-already-replaced) happens strictly *after* lock acquisition, against a *fresh* read, never a pre-lock snapshot; (b) the existing `event.Intent.SpecDigest != hash(currentSpec)` binding check already in `ReplaceSeatIdentity`'s per-spec loop, which refuses if the target's retired launch no longer matches what `restoration.Specs()` currently reports (e.g. `Provision` regenerated a different spec in between) - this is this codebase's own pre-existing term for exactly this condition (`activation.intent_conflict`'s sibling), kept unchanged. |

## 5 — Open items named, not silently closed

1. Whether `generation-000000` (the base, never-yet-advanced generation) gets
   an explicit subdirectory or - matching `generationDir`'s own convention of
   omitting the suffix entirely at `Generation == 0` - the sibling ledger's
   `Generation == 0` case also omits the `generation-<G>` segment
   (`<id>-seat-replacements/<seat>/...` directly). Either is internally
   consistent; picking one is an implementation decision for the next round,
   not a compatibility question - named so it is a choice, not a default.
2. `internal/service/project.go`'s `project.status`/`project.list` gap (s1
   item 5): real, not blocking this round, owed as its own additive follow-on
   once the accessor exists to wire in.
3. `advanceGeneration`'s retirement-check extension (s3) is designed, not
   implemented - it is the first code change the next round owes, before
   `ReplaceSeatIdentity` itself, since it is what keeps the two mutation
   paths honest about each other's effect.

## 6 — Restated: still no code, still no proofs, per this round's exact instruction

Nothing in `internal/terminalactivation`, `cmd/zeo`, or anywhere else was
written or modified this round. `0efec35` remains committed, unreverted,
refused. The two proofs (an actual `35b7d99f` binary accepting this design's
output and resolving the survivor's console id; an unrelated project
resolving when the affected one sorts first) remain the eventual falsifier,
owed once implementation lands - not built against a design that has not
been implemented yet, per the same discipline that produced this round's
correction in the first place.
