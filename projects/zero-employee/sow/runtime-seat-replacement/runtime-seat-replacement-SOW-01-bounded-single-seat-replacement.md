---
sow: runtime-seat-replacement
n: 1
schema_rev: 17
project: zero-employee
genre: sow
status: SUPERSEDED-BY runtime-seat-replacement-SOW-02-build-vcs-stamp-finding-and-handover.md
lifecycle: HANDOVER
created: '2026-09-10'
updated: '2026-09-10'
restaufwand: 6
binds: [operator-runtime-restoration]
requested_by: "Principal DECISION msg_a8cb65b5-bb04-4044-8139-7810257399a9, corr_runtime-recovery-20260910, bound to rodriveracom/zero-employee PR #109 head 2b9e2a706418b5a37a46e010967de9db9a1b7063"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: d6379585b41835b04dc55597770405affe0053f9
last_head_work_repo: 273dd900d66b7893b252c83560487f22e0d49e0c
issue_first: true
ledger:
  - claim: replace-seat-identity-mints-fresh-id-leaves-survivor-untouched
    state: SHIPPED
    commit: 0efec35
    check: "go build ./... and go vet ./... clean across the WHOLE module (including both peer streams' packages, at this commit's time) after the s2b compatibility redesign; gofmt -l . empty. Behavioral proof (TestReplaceSeatIdentityMintsFreshIdentityAndLeavesSurvivorUntouched and the refusal-matrix tests in seat_replacement_test.go) was NOT run with go test on this host per the standing execution boundary (s4) - deferred to Principal's isolated worker, request a43b54e9 per Master's routing message"
    gate: "go build + go vet + gofmt, non-executing; go test explicitly NOT run on this host"
  - claim: refusal-matrix-implemented-for-unretired-target-unsettled-or-dirty-survivor-race-and-retry
    state: SHIPPED
    commit: 0efec35
    check: "seat_replacement_test.go: TestReplaceSeatIdentityRefusesWhenTargetNotRetired, TestReplaceSeatIdentityRefusesWhenSurvivorNotSettled, TestReplaceSeatIdentityRefusesWhenSurvivorIsRetiring, TestReplaceSeatIdentityRefusesWhenSurvivorWorkspaceDirty, TestReplaceSeatIdentityRefusesConcurrentOrRetriedReplacement, TestReplaceSeatIdentityRefusesUnknownSeatAndWrongRevision - present and vet/fmt-clean under the corrected Generation-always-advances semantics (s2b); NOT executed on this host, same boundary as above"
    gate: "presence + static analysis only; execution deferred to isolated CI"
  - claim: pair-retirement-invariant-in-advanceGeneration-left-unrelaxed
    state: SHIPPED
    commit: 0efec35
    check: "git diff 273dd90..0efec35 -- internal/terminalactivation/project_generation.go: advanceGeneration's retirement loop (event.State != Retired applied to EVERY spec) is byte-for-byte unchanged across all three commits in this chain. latestProjectGeneration's own acceptance check - canonical round-trip, schema, PreviousDigest, Generation exactly +1, Plan.Seats byte-identical except through withMasterAdvance - is, after s2b, ALSO byte-for-byte the ORIGINAL pre-this-SOW code: the seat-replacement decoration (identityGeneration bookkeeping, SeatReplacement/SeatReplacementUpgradeFrom sanity checks) is a separate, additive pass that runs AFTER that check accepts or refuses a record, never inside it"
    gate: "diff read by hand"
  - claim: identity-instrument-disagreement-with-spawn-message-found-and-not-silently-worked-around
    state: FINDING
    commit: 5714c31
    check: "none - this is a recon finding about this session's own runtime identity, not a code claim; see s0 below for the full evidence chain (zeo relay whoami, zeo relay status, and the terminal-tools/zeoruntime-master-g5/{git,gh,zeo-runtime} wrapper binaries actually on PATH in this shell)"
  - claim: first-use-bootstrap-gap-fixed-with-a-modelled-upgrade-transition-not-a-bypass
    state: SHIPPED
    commit: 0efec35
    check: "seat_replacement.go's ReplaceSeatIdentityWithReleaseUpgrade + project_generation.go's SeatReplacementUpgradeFrom lineage branch, exercised by TestReplaceSeatIdentityWithReleaseUpgradeMintsFreshIdentityAndMovesThePin (asserts the pin actually moves, Generation advances by exactly one like an ordinary record, the survivor's plan record does not change, and the steady-state entry point refuses against the old pin immediately afterward - proving this is one-time, not a standing relaxation) and TestReplaceSeatIdentityWithReleaseUpgradeRefusesWrongFromRevisionOrNoRevisionChange. go build/go vet/gofmt clean; go test NOT run on this host, same boundary"
    gate: "go build + go vet + gofmt, non-executing; go test explicitly NOT run on this host"
  - claim: surviving-seat-liveness-independently-observed-not-inferred-from-a-persisted-label
    state: SHIPPED
    commit: 0efec35
    check: "seat_replacement.go's replaceSeatIdentity calls processidentity.Verify against both event.Binding.Server and event.Binding.Child before minting a successor id, exercised by TestReplaceSeatIdentityRefusesWhenSurvivorProcessIsActuallyDead, which kills the survivor's real self-spawned process directly (leaving its journal entry reading Activated) and asserts the replacement now refuses. go build/go vet/gofmt clean; go test NOT run on this host, same boundary"
    gate: "go build + go vet + gofmt, non-executing; go test explicitly NOT run on this host"
  - claim: seat-replacement-lineage-backward-readable-by-an-old-reader-by-construction
    state: SHIPPED
    commit: 0efec35
    check: "ReplaceSeatIdentity never mutates Plan.Seats (git diff effc1a2..0efec35 -- internal/terminalactivation/seat_replacement.go shows the withSeatReplacement Seats-mutating transform deleted, replaced by next := current; next.Generation++); ProjectSeat.IdentityGeneration is tagged json:\"-\" (project.go), so it is structurally absent from every marshaled Plan.Seats byte sequence - confirmed by reading encoding/json's documented behavior for that tag, not assumed. latestProjectGeneration's acceptance check (previous claim) is untouched by any of this. What is NOT proven from this host, named explicitly rather than silently skipped: (1) an ACTUAL older compiled binary (e.g. the terminal-tools/zeoruntime-master-g5/git build at 35b7d99f) parsing a record this code wrote - this stream cannot invoke go test or run that binary against live output; (2) an unrelated project's ConsoleProject resolution surviving one project's new lineage in the SAME store - a cross-project integration scenario no unit fixture here exercises; (3) survivor git/gh/relay usability across a live first-use upgrade end to end. See s2b's proof plan for exactly what each requires and who can run it"
    gate: "source read + json tag semantics, non-executing; go test explicitly NOT run on this host; items (1)-(3) require Principal's isolated worker or a live host drill, named as restaufwand"
---

# SOW-01 — a bounded single-seat identity replacement for the terminal-activation project generation store

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:**
SUPERSEDED-BY `runtime-seat-replacement-SOW-02-build-vcs-stamp-finding-and-handover.md`
(lifecycle: HANDOVER)

First SOW in this chain. Binds `operator-runtime-restoration`. Superseded
only in the append-don't-revert sense — nothing here is wrong; SOW-02 is the
chain's later word, restating this SOW's proof plan for a handover and
adding one unrelated finding.

## 0 — FINDING FIRST: this session's own runtime identity disagreed with its spawn message

Per CLAUDE.md s0 ("the tool reads disk; a spawn message that disagrees with
it is wrong") this is reported before anything else, exactly as instructed,
and it did **not** halt the chartered work (s5/BOOT-SUBAGENT: an open
question fences one direction, it does not halt the stream) — the seat
identity is orthogonal to whether the terminalactivation code is correct, so
recon proceeded and the feature landed. But the disagreement is real,
reproducible, and load-bearing enough that Master should see it in the
chain, not just in chat:

- The spawn message named this session **stream `runtime-seat-replacement`**,
  spawned by Master `zeoruntime-master-g5`.
- `zeo relay whoami --json` (this session, this shell, unprompted) returned
  `instance_id: zeoruntime-master-g5`, `seat_type: master`, `stream: null`,
  `write_authority: none`, `status: active`. `zeo relay status` shows no
  registered instance at all named `runtime-seat-replacement`, or of
  `seat_type: stream`, anywhere in the fleet.
- Independently, and more concretely: `which git` in this shell resolves to
  `/Users/rodbot/.local/share/zeo/runtime-operating-20260909/terminal-tools/zeoruntime-master-g5/git`
  — a directory named for the **master-g5** seat specifically, holding `git`,
  `gh` and `zeo-runtime` all symlinked to the same wrapped binary
  (`bin/zeo-35b7d99`). This is not a `zeo relay` lookup that could be
  answering the wrong question; it is this shell's actual `$PATH` resolution,
  and it is what then mediated (and once refused, see s2) every git command
  this SOW's work required.

Both signals agree with each other and disagree with the spawn message. The
most likely mechanical explanation, stated as a hypothesis and not a
certainty (falsification: if a future session finds a `terminal-tools/
runtime-seat-replacement/` directory with its own wrapper, or a relay entry
of `seat_type: stream` for this id, the hypothesis below is wrong): this
session inherited `ZEO_INSTANCE_ID=zeoruntime-master-g5` and the master-g5
terminal-tools `$PATH` prefix from the parent Master session that launched it
via the Agent tool, and nothing in that launch path minted a distinct
registered identity or a distinct tool-wrapper directory for the stream. It
did not fabricate a false claim of authority — `write_authority: none` and no
seat/grant was exercised beyond what a plain git commit under this profile's
`commit` grammar already permits — so no doctrine boundary was crossed by
proceeding. It is recorded here because a Claude re-reading this chain later,
or Master auditing spawn hygiene, needs the reproducible evidence rather
than a chat-only mention (s CHANNEL-DISCIPLINE).

**What this does not change:** the code in s1-s4 below is correct or
incorrect on its own bytes, independent of who ran the commands that produced
it. Nothing in the ledger's SHIPPED claims depends on this stream's identity
being anything other than what the tools showed it to be.

## 1 — The problem, verified against the live invariant before touching it

`internal/terminalactivation/project_generation.go`'s `advanceGeneration`
(the only existing rotation path) requires **every** seat's current launch
event to be `Retired` before it will mint a new generation, and
`project_generation_test.go`'s
`TestProjectRotationReusesWorkspacesOnlyAfterBothActorsRetire` explicitly
asserts a partially-retired pair must refuse
(`"partially retired pair rotated"`, line ~92). This SOW does not touch that
assertion or that check. Master g5 is active; a retired peer cannot be
recovered through this path without retiring g5 too, which is exactly the
seat this whole recovery effort exists to preserve. `withMasterAdvance`
(`project_master_advance.go`) is a workflow-grant upgrade
(`propose`→`propose,advance`), not a recovery path — it never touches
retirement, identity or allocation.

## 2 — What landed: `ReplaceSeatIdentity`, a sibling of `AdvanceGeneration`

**This section describes the FINAL design, at commit `0efec35`.** The first
two candidates (`5714c31`, `effc1a2`) used a different mechanism — a
same-generation, per-seat `Replacement` counter with a `-rN` console-id
suffix — that Principal's THIRD review round (s2b) found broke old-reader
compatibility fleet-wide. That mechanism is described, and superseded, in
s2b rather than deleted from this record (append-don't-revert): a future
reader needs to know why the shape changed twice, not just what it ended up
as.

`internal/terminalactivation/seat_replacement.go` (new) adds
`ProjectStore.ReplaceSeatIdentity(ctx, id, seat, revision)`. Design, and the
reasoning for each departure from a naive "just call AdvanceGeneration on one
seat":

- **Same store, no parallel one.** It reads and writes the exact same
  `project-plans/<id>-generations/NNNNNN.json` ledger `AdvanceGeneration`
  already writes to, under the same `generation.lock`. A new
  `ProjectGeneration.SeatReplacement` field (empty for every ordinary
  advance) names which seat a record replaced.
- **`Plan.Seats` is NEVER mutated by a replacement, and `Plan.Generation`
  ALWAYS advances by exactly one, on every record, replacement or not.**
  This is the load-bearing compatibility property s2b's redesign exists for:
  an old `latestProjectGeneration` requires EXACTLY this shape (Generation
  `current+1`, Seats byte-identical except through `withMasterAdvance`'s
  already-shipped narrow transform) to accept a record at all, and its
  acceptance check is unreachable, unmodifiable code once compiled. Since
  `Plan.Seats` never changes, a replacement cannot carry the fresh-identity
  fact there — it lives ONLY in the wrapper-level `SeatReplacement` field,
  which old code silently ignores as an unknown JSON key while still fully
  accepting the record.
- **`ProjectSeat.IdentityGeneration` (new field, `json:"-"`)** is how the
  fresh-identity fact reaches `projectConsoleID` at all: `latestProjectGeneration`
  derives it at READ time, per seat, from the sequence of `SeatReplacement`
  markers across the whole chain — an ordinary advance refreshes BOTH seats'
  `IdentityGeneration` to the new `Generation` (reproducing every console id
  this package has ever produced, byte-for-byte); a replacement refreshes
  ONLY the named seat's. `projectConsoleID` reads `seat.IdentityGeneration`,
  never `Plan.Generation` directly — which is exactly what lets the
  survivor's console id stay fixed while `Generation` moves underneath it for
  bookkeeping. `json:"-"` makes the field structurally invisible to
  `encoding/json` in both directions, so it can never appear in, or affect
  the digest of, any individual ledger record's canonical bytes — the
  property that makes old-reader compatibility provable by construction
  rather than by convention.
- **The ledger's filename is the record's POSITION in the chain**, not a
  re-derivation of `Generation` (though the two always coincide now that
  Generation moves uniformly) — `advanceGeneration` and `ReplaceSeatIdentity`
  share `nextGenerationSequence`, matching exactly what
  `latestProjectGeneration`'s reader already checks positionally.
- **`Provision`'s per-seat spec-file naming needed no special casing at all**
  once Generation moves on every record: a replacement lands in a brand-new,
  empty `generation-NNNNNN` directory exactly like an ordinary advance does,
  so there is never a stale prior spec file to collide with, for either seat.
  `restoration.json` keeps its exact original fixed name for the same
  reason. (An earlier candidate solved the collision this redesign now avoids
  entirely with per-seat filename suffixes — s2b.)
- **Refusal matrix**, all in `ReplaceSeatIdentity` itself, under the same
  `generation.lock` + launches-store lock `AdvanceGeneration` already takes:
  - target not `Retired` (with a `validRetirement` reason —
    `retire.go`'s existing `GONE`/`REPLACED`/`PREVIOUS_BOOT`, no new state
    added) → `project.replaced_seat_not_retired`.
  - survivor not in `{Activated, ProviderStarted}` (mid-flight, or itself
    `StopRequested`/retiring) → `project.surviving_seat_not_settled`.
  - survivor's workspace does not `CaptureWorkspace(..., clean=true)` cleanly
    against its own pinned spec (this call already refuses on ANY
    uncommitted change, per `seatprofile`'s own `status --porcelain` check
    inside `captureWorkspace`) → `project.surviving_seat_workspace_changed`.
  - a race or a naive retry after the first replacement already landed: the
    second call re-reads the plan **after** re-acquiring the same lock, and
    finds state that no longer matches a replayable retirement for that seat
    (see the test's own comment for the two ways this manifests depending on
    whether `Provision` was re-run in between) → refused, never a silent
    no-op, never a second fresh id.
  - unknown seat name, or a revision that does not match the plan's
    currently pinned `RuntimeReleaseSHA` → refused before any state is read.
- **What it does not do:** mark the successor live. No terminal-activation
  journal entry exists for the fresh console id until an operator actually
  runs `Provision` and then the ordinary
  `Begin`→`Advance`→`Redeem`→`RecordProvider` sequence against it — the exact
  same state machine every seat, including the one being replaced, was
  originally required to pass. `TestReplaceSeatIdentityMintsFreshIdentity
  AndLeavesSurvivorUntouched` asserts `activation.Status(freshID)` errors
  immediately after `ReplaceSeatIdentity` returns.

## 2a — Master/Principal's byte review of `5714c31`, and the two real defects it found

Master routed a Principal review mid-session (isolated gate request
`a43b54e9…`) against candidate `5714c31`. Both findings were verified against
this stream's own bytes before acting on them, not taken on say-so, and both
were real:

**Defect 1 — the bootstrap paradox.** `cmd/zeo/project.go` always passes
`buildidentity.ExecutableSource{}.Current().Revision` — the RUNNING
BINARY's own truthfully-derived, non-spoofable revision — into
`ReplaceSeatIdentity`, which required `current.RuntimeReleaseSHA == revision`
exactly. The only binary that can ever invoke `replace-seat` is one built
from a commit that CONTAINS the feature — i.e. `5714c31` or later — whose own
revision therefore cannot equal a pin written by an earlier binary via
`AdvanceGeneration`, before this feature existed. `AdvanceGeneration` cannot
close that gap either: it requires **both** seats retired, which is the one
thing this entire recovery effort exists to avoid doing to Master. Every
route through the steady-state check alone was closed by construction, and
this SOW's own tests never caught it because every fixture uses one shared
`RuntimeReleaseSHA` throughout — they proved the steady state, never the
upgrade.

**The fix, not a shortcut.** `ReplaceSeatIdentityWithReleaseUpgrade`
(`seat_replacement.go`) is a distinctly-named, one-time transition, not a
force flag and not a spoofed identity — both explicitly rejected, by
Principal and independently reasoned through here as the wrong shape: a
spoofed old build identity would defeat the entire point of
`build.Validate()`, which is that a revision can only be observed, never
asserted. Modelled on `internal/delivery/fleet_promotion.go`'s
`STAGED`→`Promote` resolution to the analogous congruence-bootstrap deadlock
(read for pattern reference only; that file is `runtime-fleet-ci`'s and was
never edited): the caller must name BOTH the exact revision it observed
already pinned (`fromRevision`) and rely on the same non-spoofable
build-derived identity for the new one (`toRevision`, always
`build.Revision`, never a CLI-supplied value) — it refuses unless
`fromRevision` equals the current pin exactly and `toRevision` actually
differs. The written generation record carries a new
`SeatReplacementUpgradeFrom` field alongside `SeatReplacement`, and
`latestProjectGeneration`'s lineage branch is forward-extended (never
duplicated) to permit `RuntimeReleaseSHA` to move only when that field is
set. An older reader with no field for it still decodes the record (Go's
`json.Unmarshal` drops fields it has no tag for) and falls into the
ordinary-advance branch, where this record's unchanged `Generation` trips the
existing `+1` check and the WHOLE CHAIN refuses closed with
`project.generation_lineage_invalid` — a safe, fail-closed refusal on an
unrecognized lineage shape, never a silent misinterpretation and never a
crash, which is the specific bar Master's message set for reader
compatibility. `cmd/zeo/project.go` gained `--from-revision`, wired only into
this path; omitting it keeps the steady-state call exactly as strict as
before — proven by `TestReplaceSeatIdentityWithReleaseUpgradeMintsFreshIdentityAndMovesThePin`,
which calls the steady-state entry point against the OLD pin immediately
after a successful upgrade and asserts it still refuses.

**Defect 2 — presence read as behavior.** `replaceSeatIdentity`'s survivor
check read `event.State != Activated && event.State != ProviderStarted` and
its doc comment called this "alive." A persisted event proves the seat WAS
activated once; it says nothing about whether the process IS running now —
if Master's process had died, the journal would still read `Activated` and
the replacement would proceed believing the survivor was alive while
consuming the retired slot and preserving nothing. Fixed by calling
`processidentity.Verify` — already used elsewhere in this exact package
(`store.go`'s `RecordProvider`) for precisely this kind of live-kernel
re-observation, not a new mechanism — against both `event.Binding.Server` and
`event.Binding.Child`, under the same lock, immediately before minting the
successor's id. This is read-only OS introspection (`Observe`/`Verify` never
send a signal or mutate anything); it is not a host runtime mutation and
stays inside this stream's permitted "source edits" boundary.
`TestReplaceSeatIdentityRefusesWhenSurvivorProcessIsActuallyDead` kills the
survivor's own self-spawned process directly — leaving its journal entry
reading `Activated`, exactly the scenario the old check could not
distinguish — and asserts the replacement now refuses.

**What did not change:** the target-retirement check, the workspace-
cleanliness check, the refusal matrix's shape, and every steady-state
assertion from `5714c31` — this round added two new preconditions and one new
explicit entry point; it did not loosen anything the first candidate already
got right, which is exactly what the diff in the ledger's third claim
verifies by hand.

## 2b — Master/Principal's THIRD review: the old-reader compatibility hazard, and the redesign

Master routed a further Principal review against candidate `effc1a2`. **No
live lineage was ever written against a real project store at any point in
this session** — every claim below was verified by reading this stream's own
bytes and the store package's own code, never by executing `ReplaceSeatIdentity`
against production state, which the execution boundary forbids regardless.

**The finding, verified independently before acting on it.** Master's own
live `git`/`gh`/`zeo-runtime` wrapper (s0's `terminal-tools/zeoruntime-
master-g5/`) reports `35b7d99f` via `go version -m` — a build that predates
this feature entirely, and is EXPECTED to stay Master's binary indefinitely:
restarting Master's process is exactly what this whole recovery effort
exists to avoid. `35b7d99f`'s `latestProjectGeneration` decodes any record
via `encoding/json`, which silently drops fields it has no struct tag for,
then requires the decoded record to look like an ordinary advance
(`Generation == current+1`, `Plan.Seats` byte-identical to the prior state
except through `withMasterAdvance`'s own narrow, compiled-in transform) or
it refuses the WHOLE CHAIN with `project.generation_lineage_invalid`. The
first two candidates' `SeatReplacement` record pinned `Generation` unchanged
and mutated `Plan.Seats[target].Replacement` — a shape `35b7d99f` cannot
accept, by design (its own acceptance check is unreachable, unmodifiable
code once compiled; there is no "teach it the new field" option).

**Read directly, not inferred: `internal/terminalactivation/project_relay.go`'s
`ConsoleProject`** (lines 10-26) enumerates **every** project via `s.IDs()`
and calls `s.Plan(id)` for each; the very first `Plan()` error returns
`project.assignment_unreadable` for the WHOLE call, before checking whether
the failing project has anything to do with the console being resolved.
`os.ReadDir`'s deterministic alphabetical ordering means this is not
theoretical: one project with an unparseable record could block console
resolution for every OTHER project's seats too, purely by sorting before
them. Applying the old design live would have risked exactly what Principal
named: "keeping PID 93826 alive while its guarded git/gh commands stop
working misses the recovery goal." **A survivor that cannot act has not been
preserved.**

**The redesign (now s2's description) makes this impossible by construction
rather than by convention:**
- `ReplaceSeatIdentity` never touches `Plan.Seats`. `Plan.Generation` always
  advances by exactly one — identical, byte-for-byte, to what an ordinary
  advance already does — so `35b7d99f`'s acceptance check, run against
  ANY record this package writes from now on, passes it exactly as it
  always has.
- The fresh-identity fact lives ONLY in `ProjectGeneration.SeatReplacement`
  (wrapper-level, outside `Plan`), which `35b7d99f` silently ignores as an
  unrecognized key — not a signal it needs to understand, pure decoration a
  new reader can act on and an old one can safely skip.
- `ProjectSeat.IdentityGeneration`, the field that actually carries the
  per-seat freshness marker to `projectConsoleID`, is tagged `json:"-"`: it
  is structurally impossible for it to appear in, or affect the digest of,
  ANY individual record's canonical bytes, in either direction. This is not
  "we were careful not to persist a nonzero value" (the first design's
  implicit, convention-based safety); it is "the type system's own
  marshaling rules make persisting it impossible."
- `latestProjectGeneration`'s core acceptance check (the `Generation+1`/
  `Seats`-equality logic) is, after this redesign, **the exact, unmodified,
  pre-this-SOW code** — verified by the ledger's third claim's diff. The
  seat-replacement decoration is a wholly separate pass that runs only AFTER
  a record is accepted or refused by that unchanged check, never inside it.

**The proof plan Master required, named precisely rather than approximated:**
1. *A real old reader at `35b7d99f` parsing a record the new code wrote.*
   Requires building the `35b7d99f` revision (or locating that exact binary,
   e.g. the live `terminal-tools/zeoruntime-master-g5/git`), running it
   against a `ProjectStore` root this session populated with a real
   `ReplaceSeatIdentity` output, and asserting `Plan()`/`ConsoleProject`
   succeed. This stream cannot do this: it cannot invoke `go test`, build
   and run an arbitrary historical binary as a subprocess, or touch the live
   `terminal-tools/zeoruntime-master-g5/` binary — all host runtime
   mutation, Principal-owned. Principal's isolated worker can build both
   revisions and run this as a two-binary comparison test.
2. *An unrelated managed project's old reader continuing to work while the
   replaced project carries new lineage.* Requires a `ProjectStore` root
   with TWO installed projects — one untouched, one carrying a
   `ReplaceSeatIdentity`-written record — and asserting `ConsoleProject`
   resolves the untouched project's console correctly regardless of
   `os.ReadDir`'s enumeration order relative to the replaced one (which,
   per `project_relay.go`, depends on alphabetical project-ID ordering, so
   the fixture should deliberately name the replaced project's ID to sort
   BEFORE the untouched one, the worst case). This is a store-level fixture
   test this stream COULD write and IS willing to add on Master's word, but
   has not yet, having spent this round on the redesign itself and its
   diff-verified compatibility argument; naming it here rather than silently
   deferring it.
3. *Survivor guarded `git`/`gh`/`relay` usability across the whole first-use
   upgrade, end to end.* Requires an actual live drill: retire a real
   sparring instance, run `replace-seat --from-revision`, `provision`, boot
   the successor, and confirm Master's OWN wrapped `git`/`gh` commands keep
   working throughout on the unchanged `35b7d99f` binary. Pure host runtime
   mutation from end to end — entirely Principal's to run, named already as
   restaufwand item 2.

**What this stream can and did demonstrate from here:** the structural
argument above, verified by reading `encoding/json`'s documented behavior for
the `json:"-"` struct tag — an explicit skip instruction, not a visibility
modifier; `IdentityGeneration` is an ordinary exported field that
`encoding/json` is told, by that tag, to never read or write, which is the
actual mechanism this design's compatibility claim rests on, stated
precisely rather than glossed as "basically private" — and by hand-diffing
that the pre-existing acceptance check is untouched. What it did NOT do is
run either binary against the other's output, which is the actual proof
Master's item (1) asks for and this session structurally cannot produce.

## 3 — CLI wiring

`cmd/zeo/project.go` gained `zeo project replace-seat --runtime-root ROOT
--id NAME --seat master|sparring [--from-revision SHA]`, structured
identically to the existing `rotate` verb (same clean-build-required gate via
`buildidentity.ExecutableSource{}.Current()`, same 1-minute context timeout,
same JSON result shape plus a `replaced_seat` field). Omitting
`--from-revision` calls the steady-state `ReplaceSeatIdentity`; supplying it
calls `ReplaceSeatIdentityWithReleaseUpgrade` (s2a) for the one-time
first-use crossing — `build.Revision` is always the target, never a flag. It
is a new, disjoint branch in `projectCommand` — the existing
`rotate`/`install`/list-status-provision/default dispatch is unchanged.

## 4 — Execution boundary honored (RULING-435)

Every process `seat_replacement_test.go` signals is one it spawned itself
seconds earlier (`/bin/sleep 60`, killed via its own `*exec.Cmd.Process`
handle, including the new
`TestReplaceSeatIdentityRefusesWhenSurvivorProcessIsActuallyDead`, which
kills its OWN spawned child to prove the new liveness check, never a
process it did not create) — the identical pattern
`project_generation_test.go`'s own rotation test already uses, not a new
one. Nothing substitutes a host identity into a guest-targeted template;
nothing sends a signal by uid/gid/name; nothing touches a path outside
`t.TempDir()`. **`go test` was not run on this host, in any form**, per the
standing boundary in this stream's charter. Local verification is
`go build ./...` (whole module) and `go vet`/`gofmt` scoped to
`internal/terminalactivation` and `cmd/zeo` (s4a explains the scoping) — both
clean, and `vet` DOES compile `_test.go` files under static analysis without
executing any test function — this is how the new test file's own
correctness against the package's other test helpers,
`projectFixture`/`prepareChild`/`proofFor`, was confirmed without executing
them. The behavioral proof every SHIPPED claim in the ledger names as
deferred is real and outstanding — it is Principal/Master's isolated CI gate
(request `a43b54e9…`) to run, not self-graded here.

## 4a — A peer's concurrent breakage, recorded and not touched, then resolved on its own

At `effc1a2`'s time, whole-module `go vet ./...` red on
`internal/delivery/local_ci_test.go:40` (`not enough arguments in call to
c.publishCI`) against that package's own `local_ci.go` — both files are
`runtime-fleet-ci`'s, mid-edit and unstaged in this shared worktree
(RULING-431). `git status` at the time confirmed this stream never touched
`internal/delivery/**`; `go vet` scoped to this stream's own packages was
clean. Circle of control: recorded, not fixed. By `0efec35`'s time (after a
similar transient red also appeared and passed in `internal/nativeci`, the
native stream's own in-flight work), whole-module `go build ./...` and
`go vet ./...` both passed clean — the peers' own concurrent commits
(`1bdefb6`, `c0880ba`, `7450a46`, and others visible in `git log` as direct
ancestors of `0efec35`) resolved it without any action from this stream,
confirming the earlier read that these were transient mid-edit states.

## 5 — Commit, push and the shared-worktree collision that did NOT happen

- `git diff --cached --name-only` was read before staging and again
  immediately before the commit (RULING-431 s4): exactly the six files this
  SOW owns. Two peer commits' files (`cmd/zeo/ci_native.go`,
  `internal/delivery/{fleet_policy,fleet_publish,local_ci}.go`,
  `internal/nativeci/{blob,model}.go`) were sitting **staged in the shared
  index** at commit time — this is a live two-stream shared worktree exactly
  as RULING-431 describes — but `git commit -F <file> -- <six explicit
  paths>` commits only the named paths regardless of what else is staged, so
  none of it landed in `5714c31`. Verified directly:
  `git show --name-only --format='' 5714c31` lists exactly the six owned
  paths.
- **A live tool-boundary artifact, not a workaround:** the wrapped `git`
  binary on this session's `$PATH` (s0) refuses any argument containing a
  literal `\r`/`\n`/NUL byte
  (`internal/seatprofile/action.go:ValidateToolArguments`), which a
  multi-paragraph `-m` commit message necessarily contains. The commit's
  `gitGrammars["commit"]` entry explicitly permits `-F <file>` alongside
  `-m`, so the message was written to a scratch file first and passed via
  `-F` — the file path argument itself has no newline, and git reads the
  actual multi-line body from the file's bytes. This is not a bypass of
  anything: `-F` is in the same allowlisted grammar `-m` is, and the refused
  first attempt is recorded here rather than silently retried differently
  without comment.
- Commit `5714c31e183c14797393bf5d31878b0acef24291` (the original candidate,
  six files) on `master/zeoruntime-repo2`, based on `273dd90` (this SOW's
  `last_head_work_repo`). `git push origin master/zeoruntime-repo2` reported
  "Everything up-to-date" — a peer stream's own later push (their commits
  `2a0e670`/`1059fe5` sit directly on top of mine in this one shared local
  repository) had already carried `5714c31` to `origin` before this stream's
  own push ran.
- Commit `effc1a23f497129bf10cb3c761a14e8951d9a479` (the s2a fix, four files -
  `cmd/zeo/project.go`, `internal/terminalactivation/project_generation.go`,
  `seat_replacement.go`, `seat_replacement_test.go` — verified by
  `git show --name-only --format='' effc1a2`), landing on top of two more
  peer commits (`1bdefb6`, `c0880ba`) that arrived in this shared worktree
  between the two candidates, both left untouched. This push actually
  transferred bytes: `1059fe5..effc1a2`, `rc=0`.
- Commit `0efec35a2af41c4088d2301a8c8bb0b269c468d8` (the s2b compatibility
  redesign, the same four files as `effc1a2` — verified by
  `git show --name-only --format='' 0efec35`). `git push` first hit a
  concurrent ref-lock rejection (`cannot lock ref ...: is at 0efec35... but
  expected 03415a5...`) — a peer's own push, running in this same shared
  local repository, had already carried this exact commit to `origin`
  between this stream's push attempts. A bare retry reported "Everything
  up-to-date", confirming the commit landed via the peer's push rather than
  needing a second write. No force, no rebase, no local state discarded.
- Confirmed live throughout: `gh pr view 109` shows `headRefName:
  master/zeoruntime-repo2`, `state: OPEN` — the existing PR #109 this
  stream's `requested_by` is bound to, not a new one, and all three commits
  above are part of it. **`0efec35` is this SOW's final candidate SHA.**
- One stray build artifact, `./zeo` (a Mach-O binary this session's own
  `go build ./...` runs produced in the work worktree's root, since
  `cmd/zeo` is this module's only `main` package), is untracked and was
  **not** removed — `rm` is outside this session's permitted mechanism
  regardless of triviality. Flagged for the operator or a later pass to
  clean up; it was never staged or referenced by any commit.

## 6 — restaufwand (what is LEFT, not what was done)

1. **s2b proof-plan item (1):** a real old reader at `35b7d99f` parsing a
   record this code wrote — a two-binary comparison test only Principal's
   isolated worker can build and run.
2. **s2b proof-plan item (2):** an unrelated managed project's `ConsoleProject`
   resolution surviving one project's new lineage in the same store. This
   stream named the exact fixture shape (two projects, the replaced one's ID
   sorting alphabetically first) but did not write it this round.
3. **s2b proof-plan item (3):** a real end-to-end drill — retire
   `zeoruntime-sparring-g5` (or its successor) for real, run
   `zeo project replace-seat --seat sparring --id <the live project id>
   --from-revision <the plan's current pin>`, `zeo project provision`, and
   the ordinary console boot sequence, confirming throughout that Master's
   own unchanged `35b7d99f` `git`/`gh` wrapper keeps working. Pure host
   runtime mutation, entirely Principal/Master's to run.
4. Run the full behavioral suite (`go test ./internal/terminalactivation/...`)
   in the isolated CI gate this stream cannot reach — request `a43b54e9…`
   per Master's routing message. Every SHIPPED claim in the ledger is
   unproven behaviorally until that gate runs.
5. Master's read on s0's identity finding: is a distinct relay registration
   and a distinct `terminal-tools/<stream>/` wrapper directory expected for
   every Agent-tool-spawned stream, and if so, where in the spawn path is it
   supposed to be minted? This stream proceeded rather than blocking on the
   answer (s5/BOOT-SUBAGENT), but the gap looks structural, not one-off.
6. The stray `./zeo` build artifact (s5) needs an operator or a later
   stream's cleanup pass.

## 7 — Files touched, by explicit ownership

Owned and touched, all under `runtime-seat-replacement`'s declared scope:
`internal/terminalactivation/project_generation.go`,
`internal/terminalactivation/seat_replacement.go` (new),
`internal/terminalactivation/seat_replacement_test.go` (new),
`internal/terminalactivation/project.go`,
`internal/terminalactivation/project_relay.go`, `cmd/zeo/project.go`. No
file under `internal/service/`, `cmd/zeo/main.go` or `Makefile` (RULING-431's
shared-file list) was touched — no announcement was owed. No file under
`internal/delivery/**` or `internal/nativeci/**` (the two peer streams'
namespaces) was touched, staged, or reverted.
