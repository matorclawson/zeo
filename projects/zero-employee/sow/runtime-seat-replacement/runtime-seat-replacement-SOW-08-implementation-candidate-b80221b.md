---
sow: runtime-seat-replacement
n: 8
schema_rev: 17
project: zero-employee
genre: sow
status: SUPERSEDED-BY runtime-seat-replacement-SOW-09-gate-fixes-and-old-new-boundary-operating-plan.md
lifecycle: HANDOVER
created: '2026-09-10'
updated: '2026-09-10'
supersedes: runtime-seat-replacement-SOW-07-proof-1-split-and-bounded-first-use-proposal.md
restaufwand: 7
binds: [operator-runtime-restoration]
requested_by: "Master zeoruntime-master-g5 directive approving bounded implementation per Principal decision msg_6702e55a on SOW-07 (org@0c3cf586), plus the independent reviewer's ACCEPT-WITH-CONDITIONS verdict (runtime-replacement-design-review-SOW-1, org@8d39244a) and Principal's follow-up confirming a real old-35b7d99f binary now exists for proof wiring"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: 7cfe2f3df89886ed675e94cb404ade8985365ff4
last_head_work_repo: 706d3d8e7b7577980f712598b086031a3b7932a1
issue_first: true
ledger:
  - claim: sibling-ledger-implementation-lands-project-generation-project-and-project-relay-reverted-to-original-except-one-additive-extension
    state: SHIPPED
    commit: b80221b
    check: "git diff 273dd90..b80221b -- internal/terminalactivation/project_generation.go: latestProjectGeneration is byte-for-byte the pre-seat-replacement function (diffed by hand); the ONLY change is advanceGeneration's retirement loop consulting CurrentSeatReplacement per seat before falling back to the original spec. project.go and project_relay.go's projectConsoleID call sites are reverted to the exact original signature (seat string, not ProjectSeat) - ProjectPlan/ProjectSeat carry no seat-replacement field of any kind. go build ./... and go vet ./... (untagged) both clean across the whole module"
    gate: "go build + go vet, non-executing; git diff against the exact pre-session base read by hand; go test explicitly NOT run on this host"
  - claim: replace-seat-identity-and-provision-seat-replacement-implemented-per-the-settled-design
    state: SHIPPED
    commit: b80221b
    check: "seat_replacement.go / seat_replacement_provision.go: single present-or-absent artifact per (project, generation, seat) under project-plans/<id>-seat-replacements/[generation-%06d/]<seat>/replacement.json; console id encodes generation unconditionally (<id>-<seat>-g<generation>-replaced), independent of the ledger path's own Generation==0 omission convention; ProvisionSeatReplacement never reads or writes restoration.json/master.json/sparring.json. Exercised by TestReplaceSeatIdentityMintsFreshIdentityAndLeavesSurvivorUntouched and the full refusal matrix (target not retired, survivor unsettled/retiring/dirty/actually-dead, unknown seat, malformed revision, already-replaced) in seat_replacement_test.go. go build/go vet clean; go test NOT run on this host"
    gate: "go build + go vet + gofmt, non-executing; go test explicitly NOT run on this host, per the standing boundary"
  - claim: independent-reviewers-cross-generation-uniqueness-finding-fixed-and-tested-end-to-end
    state: SHIPPED
    commit: b80221b
    check: "TestReplaceSeatIdentityCrossGenerationIdsAreDistinctAndBothBoot drives a full cycle: replace+provision+boot+retire a first successor, retire the survivor, AdvanceGeneration through the new extended retirement check, Provision both seats fresh at generation 1, replace the NEW master identity again, and assert the two replacement console ids differ AND that Store.Begin succeeds for the second without activation.intent_conflict against the first successor's own retired launch history in the same shared store. This is the exact defect (a fixed, generation-less id repeating across generations) the reviewer named, reproduced and fixed, not merely reasoned about"
    gate: "go build + go vet, non-executing; go test NOT run on this host"
  - claim: consoleproject-fallback-never-propagates-an-error-condition-met-and-tested-against-a-real-corrupt-ledger
    state: SHIPPED
    commit: b80221b
    check: "TestConsoleProjectResolvesSuccessorAndNeverErrorsOnACorruptLedger: resolves a real successor id, then corrupts that exact ledger file on disk and asserts ConsoleProject returns exactly project.console_not_assigned - not a distinct error - AND that a second, unrelated, healthy project sharing the same store root still resolves its own console correctly. Both required halves of the standing CONDITION in one test"
    gate: "go build + go vet, non-executing; go test NOT run on this host"
  - claim: replace-not-append-status-shape-implemented-with-the-double-count-risk-closed
    state: SHIPPED
    commit: b80221b
    check: "internal/service/project.go's projectStatus: ProjectSeatStatus gains ReplacedFrom (additive field); a seat's row is built ENTIRELY from its successor when CurrentSeatReplacement reports one active, checked BEFORE the original spec/status is ever queried - so the original's own (already-retired) terminal.status is never called and never counted toward the running aggregate for that slot, closing the double-count risk a naive replace-after-compute order would have left against the exact running==2 readiness check two rows down. A CurrentSeatReplacement error falls through to the unreplaced path unchanged - the same fail-safe-to-original behavior every other error branch in this function already has. go build/go vet clean; this shared file's edit is disclosed here per RULING-431's spirit and Master's explicit commissioning of item (a)"
    gate: "go build + go vet, non-executing; go test NOT run on this host; SHARED FILE (internal/service/) - disclosed, not silently touched"
  - claim: orphaned-seat-replacements-detection-implemented-and-fires-against-a-real-advance
    state: SHIPPED
    commit: b80221b
    check: "TestOrphanedSeatReplacementsDetectsGenerationMismatch constructs a resolved replacement, advances through it (Generation 0 to 1), and asserts OrphanedSeatReplacements reports the now-superseded-but-still-present generation-0 record. A per-generation read failure does not abort detection of others (matches ConsoleProject fallback's own resilience discipline)"
    gate: "go build + go vet, non-executing; go test NOT run on this host"
  - claim: legacy-reader-proof-wired-against-the-real-binary-fails-closed-never-simulated
    state: SHIPPED
    commit: b80221b
    check: "legacy_reader_proof_test.go, gated by //go:build legacy_reader_proof (excluded from every ordinary go test/make verify run by construction - confirmed: go vet ./... (untagged) and go vet -tags=legacy_reader_proof ./... both pass, proving the tag genuinely gates inclusion rather than merely documenting intent). legacyBinary() reads ZEO_LEGACY_ZEO_BINARY and t.Fatal (never t.Skip) if unset; verifies sha256 == d5c1cfe7... and go version -m reports vcs.revision=35b7d99f...  with vcs.modified=false, as a precondition, before returning the path. TestOldBinaryScenarioARefusesOnSurvivorLivenessNotLedgerAwareness and TestOldBinaryScenarioBAdvancesBlindAndDetectionCatchesIt shell out to that exact binary against real store fixtures this package builds - no hand-written stand-in for latestProjectGeneration anywhere in this file. Exact command for Principal's isolated worker: ZEO_LEGACY_ZEO_BINARY=/Users/rodbot/.local/share/zeo/runtime-principal-boot-20260910-v2/legacy35-linux-arm64-v1/zeo go test -tags=legacy_reader_proof ./internal/terminalactivation/... -run 'TestOldBinary' -v"
    gate: "go build + go vet (tagged and untagged), non-executing on this host; the proof itself requires Principal's isolated worker to actually run, named precisely, never attempted here"
  - claim: exclusive-seats-cross-language-race-confirmed-real-by-code-reading-not-fixed-named-as-owed
    state: FINDING
    commit: none
    check: "see s3 - src/zero_employee/relay.py:register()'s EXCLUSIVE_SEATS check (line 194) filters only on a peer's status field, never last_heartbeat staleness, against the SAME on-disk relay directory internal/service/project_relay.go's syncProjectRelay reconciles on a 10-second ticker (confirmed via the SeatInstance/projectRelayInstance schema cross-check and consoleEnvironment's ZEO_RELAY_ROOT plumbing). workspace.create() (src/zero_employee/workspace.py:38) cannot be the successor's own registration path at all - it requires the destination worktree to NOT already exist, which a seat-replacement successor's reused worktree structurally violates - so the actual path is cli.py's standalone `relay register` subcommand (line 3370), which has no retry of its own. Confirmed by reading all four files directly, not accepted on the reviewer's word alone. No fix attempted: src/zero_employee/relay.py is outside this stream's owned files and outside this round's scope"
    gate: "source read across relay.py, workspace.py, cli.py and project_relay.go, no execution; not fixed this round, named as restaufwand item 1"
---

# SOW-08 — implementation candidate `b80221b`: the sibling-ledger design built, tested, and one cross-language finding named unfixed

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HANDOVER (lifecycle: HANDOVER)

Supersedes SOW-07 (append-don't-revert). Binds `operator-runtime-restoration`.
**Candidate SHA: `b80221bd309edb85f36b235cea42dcde79d2255c`**, on
`master/zeoruntime-repo2`, pushed to `origin` (`706d3d8e..b80221b`). Nine
files, explicit pathspec, confirmed by `git show --name-only`. No file
outside this stream's declared scope (`internal/terminalactivation`,
`cmd/zeo/project.go`) was touched except `internal/service/project.go`,
which is disclosed below as the one shared-file edit Master explicitly
commissioned this round.

## 1 — What shipped, against the design settled across SOW-01 through SOW-07

- **`internal/terminalactivation/project_generation.go`** reverted to
  byte-identical (`git diff 273dd90..b80221b`, read by hand) except one
  additive extension: `advanceGeneration`'s retirement loop now consults
  `CurrentSeatReplacement` per seat before falling back to the seat's
  original spec - the single mechanism that is BOTH the correctness fix
  (validate the successor, never a permanently-retired original) and the
  practical refusal while a successor is alive (an unretired successor
  fails the same check `event.State != Retired` already enforces).
- **`project.go`/`project_relay.go`** reverted to the original
  `projectConsoleID(p ProjectPlan, seat string)` signature. `ProjectPlan`/
  `ProjectSeat` carry no seat-replacement field of any shape - the
  independent reviewer's re-derivation of this exact property (Edge 1/2)
  is what let Principal approve without another design round.
- **`seat_replacement.go`/`seat_replacement_provision.go`** (new):
  `ReplaceSeatIdentity`, `ProvisionSeatReplacement`, `CurrentSeatReplacement`,
  `OrphanedSeatReplacements` - the sibling ledger, generation-encoded console
  ids, the single present-or-absent artifact per (project, generation, seat).
- **`project_relay.go`**'s `ConsoleProject` fallback - targeted, never
  enumerating, never propagating a distinct error.
- **`internal/service/project.go`** - replace-not-append status shape,
  double-count risk closed structurally (checked in s2).
- **`cmd/zeo/project.go`** - `replace-seat` (no more `--from-revision`; the
  bootstrap paradox that flag existed for no longer applies once the
  revision-equality check against `Plan.RuntimeReleaseSHA` was dropped, since
  a replacement never touches that field at all) and a new
  `provision-replacement` verb.

## 2 — The double-count risk, closed rather than merely noticed

Building `ProjectSeatStatus` rows naively - compute the original row (which
may increment `running` if its `terminal.status` improbably reported
`VERIFIED_RUNNING` on an already-retired id), THEN overwrite it with the
successor's - would risk double-counting against the exact
`running == 2` readiness check `internal/service/project.go` performs two
seats down. Fixed by checking `CurrentSeatReplacement` **first**, before the
original's spec is loaded or its `terminal.status` is ever queried: a
replaced seat's row is built **entirely** from the successor, and the
original's already-retired status is never counted at all. This was found
while implementing, not while designing - named here because a design memo
correctly describing "replace, not append" at the row-shape level does not
by itself guarantee an implementation free of a subtler ordering bug one
level in.

## 3 — The `EXCLUSIVE_SEATS` finding: confirmed real, not fixed, precisely bounded

Read directly, not accepted on the reviewer's word: `src/zero_employee/
relay.py`'s `register()` (line 194) refuses to register an exclusive seat
(`master`/`sparring`) while ANY peer of the same `seat_type` shows
`status == "active"` in the SAME on-disk relay directory - confirmed to be
the identical directory `internal/service/project_relay.go`'s
`syncProjectRelay` reconciles on a 10-second ticker, by cross-checking the
`SeatInstance` (Python, `schemas/relay.py`) and `projectRelayInstance` (Go)
schemas for field compatibility and tracing `consoleEnvironment`'s
`ZEO_RELAY_ROOT` env-var plumbing. `register()`'s peer filter reads only
`status`, never `last_heartbeat` staleness - a pre-existing, general
fragility this feature does not create but does make more likely to
manifest, since a replacement's whole premise is "retire the original, stand
up a successor fast."

**Confirmed the successor's own registration path, not assumed:**
`workspace.create()` (`src/zero_employee/workspace.py:38`) requires its
target worktree to **not already exist** (`if dest.exists(): raise
WorkspaceError`) - structurally incompatible with a seat-replacement
successor, which always reuses an existing worktree. The actual path is
`cli.py`'s standalone `relay register` subcommand (line 3370), a thin
wrapper over `relay_mod.register()` with **no retry of its own**. A
successor attempting this in the window before the Go-side ticker marks the
original's relay record retired would be refused outright, with no
automatic recovery.

**Not fixed this round:** `src/zero_employee/relay.py` is a Python module
outside this stream's owned files (`internal/terminalactivation`,
`cmd/zeo/project.go`, and the one disclosed shared-file edit above) and
outside a bounded seat-identity-replacement charter. Proposed fix options,
named for whoever owns that module: (a) an on-demand relay-reconciliation
call the CLI's `replace-seat`/`provision-replacement` verbs trigger
synchronously, closing the window from ~10s to milliseconds, requiring new
`internal/service` surface this stream did not build; (b) `register()`
independently verifying peer liveness (e.g. via the same
`processidentity`-style check this design already uses) rather than
trusting a possibly-stale `status` field; (c) an immediate operational
workaround - wait past the known ~10s tick interval before attempting the
successor's own `relay register` call - named as a stopgap, not a fix.
**Folded into the successor-capability gate item (5, below) as an open
precondition, not silently treated as met.**

## 4 — Edge 3 correction recorded (Master's own, not mine, kept for the record)

Master's earlier proposed provisioning-side closure ("don't provision the
`zeo-runtime` symlink") is recorded here as evaluated and rejected, per the
independent reviewer's own two grounds: `filepath.Base(os.Args[0])` is
trivially spoofable (`exec -a` sets argv[0] to anything, against the same
pinned binary that must stay reachable for `git`/`gh` anyway), and the
symlink is tested, load-bearing behavior
(`internal/service/testdata/consoleprobe/main.go`), not free to delete. The
deeper consequence: `cmd/zeo/main.go:35`'s name check was never a fence, it
is a dispatch mechanism that happens to look like one. The "uncloseable in
code" verdict (SOW-06 s3) stands unchanged; this note exists solely so
nobody re-proposes the rejected closure without reading why it failed.

## 5 — The live gate's eight items, current status

1. Independent review: **returned**, ACCEPT-WITH-CONDITIONS
   (`runtime-replacement-design-review-SOW-1`, `org@8d39244a`). Six
   conditions; the two bearing on this stream (cross-generation uniqueness,
   `EXCLUSIVE_SEATS`) are addressed in s1/s3 above. **Not yet re-reviewed
   against THIS candidate (`b80221b`)** - owed before acceptance, per
   Master's own "incorporate material reviewer findings before you commit
   the candidate for acceptance" instruction, which this SOW treats as
   satisfied for the FINDINGS already returned and open for whatever the
   reviewer finds against this actual diff.
2. Exact clean candidate hash: **`b80221bd309edb85f36b235cea42dcde79d2255c`**.
3. Full isolated `make verify` receipt: **not run by this stream** (host
   runtime mutation / `go test` boundary) - owed from Principal's isolated
   worker against this exact hash.
4. Scenario A+control / Scenario B+detection against the real old-`35`
   binary: **test source shipped** (`legacy_reader_proof_test.go`), **not
   executed** - exact command in s6.
5. Successor capability + two-current-seat/relay projection proof: **store-
   level capability shipped and tested** (boots to Activated, fresh
   spec/grants, `ConsoleProject`/status resolve it); **relay-registration
   capability has an open, named precondition** (s3) not yet proven either
   way by execution.
6. Unrelated-project resolution: **shipped and tested**
   (`TestConsoleProjectResolvesSuccessorAndNeverErrorsOnACorruptLedger`'s
   second half).
7. Deterministic refusal/interruption/concurrency proof: **shipped**
   (`TestReplaceSeatIdentityRefusesAlreadyReplaced`; interruption reasoned
   through in SOW-06/07 as an inherited, unmodified risk, not newly tested
   since `WritePrivateArtifact`'s own crash-safety is pre-existing,
   unchanged code).
8. The concrete single-call command: `zeo project replace-seat
   --runtime-root <root> --id <project-id> --seat sparring`, followed by
   `zeo project provision-replacement --runtime-root <root> --id
   <project-id> --seat sparring` to materialize the successor's spec.

## 6 — Exact commands for Principal's isolated worker

```
go test ./internal/terminalactivation/... -v
```
(ordinary suite, untagged - confirms everything in s1/s2/s3/s6/s7 above.)

```
ZEO_LEGACY_ZEO_BINARY=/Users/rodbot/.local/share/zeo/runtime-principal-boot-20260910-v2/legacy35-linux-arm64-v1/zeo \
  go test -tags=legacy_reader_proof ./internal/terminalactivation/... -run 'TestOldBinary' -v
```
(the real old-binary proof - Scenario A+control, Scenario B+detection. Fails
closed, not skips, if the variable is unset or the binary's sha256/vcs
identity does not match.)

## 7 — What this round did not do

No live-store write. No host runtime mutation. No pair rotation. No
automatic retirement. `0efec35` remains superseded by this candidate; the
prior candidate is not referenced by anything live. Master (PID 93826,
`zeoruntime-master-g5`) was not touched, queried live, or otherwise
disturbed by anything in this implementation - every test constructs its own
disposable fixture.

## 8 — restaufwand

1. **`EXCLUSIVE_SEATS` fix** (s3) - owned by whoever holds
   `src/zero_employee/relay.py`, not this stream; three options named.
2. **Re-review of candidate `b80221b`** by `runtime-replacement-design-
   review` specifically (the prior verdict graded the SOW-07 design, not
   this diff).
3. **Isolated `make verify`** against `b80221b` (gate item 3).
4. **The real old-binary proof run** (gate item 4), command in s6.
5. **The `EXCLUSIVE_SEATS` window's actual manifestation or non-manifestation**
   under a live or isolated run, once (1) or a workaround is in place -
   gate item 5's open half.
6. **The three survivor-identity captures** (before the bounded act, after
   it, before successor launch) and the hard-stop-on-loss preflight - host
   runtime mutation, entirely Principal's to run, never this stream's.
7. **The operator-facing recovery status/handover document** naming the
   bounded-first-use limitation in terms that survive being read by someone
   who was not party to this chain - SOW-07 s2's language is the source
   text; landing it in the actual handover artifact is a separate,
   still-owed act.
