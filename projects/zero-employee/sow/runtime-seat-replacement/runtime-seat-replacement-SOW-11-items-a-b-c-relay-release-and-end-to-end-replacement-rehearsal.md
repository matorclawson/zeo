---
sow: runtime-seat-replacement
n: 11
schema_rev: 17
project: zero-employee
genre: sow
status: SUPERSEDED-BY runtime-seat-replacement-SOW-12-contrast-restored-relay-defects-fixed-tmux-pin-ratified.md
lifecycle: HANDOVER
created: '2026-09-10'
updated: '2026-09-10'
supersedes: runtime-seat-replacement-SOW-10-cli-wiring-and-disposable-daemon-rehearsal.md
restaufwand: 9
binds: [operator-runtime-restoration]
requested_by: "Master zeoruntime-master-g5 relaying Principal across many rounds: Item A (NaN/inf bounds), Item B (real-daemon rehearsal, corrected three times - empty-endpoint-list/survival-chronology, then successor-naming/cleanup-ordering/non-determinism, then the full five-step project-path sequence after the raw-console test was kept only as a complementary proof), Item C (_cmd_mint_alias parser defect), the relay.py single-owner ruling (released by Master on this stream's behalf once A/C confirmed green), and the fleet-wide host-test-boundary restatement. Master explicitly declined this stream's SPLIT RECOMMENDED for the five-step sequence (\"File SOW-11 and keep going... a filed checkpoint is not a stopping point\"), so this revision reports genuine further progress on it rather than reopening that request"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: 553069cb879823188b1556f20201b7d1ebf3b43e
last_head_work_repo: d331a6413f0adca4bb28d43980e05bf62b13b0e5
issue_first: true
done_when: "Principal's isolated worker runs TestLiveSeatReplacementThroughActualProjectPath against d331a64 with two real profiles, ZEO_TEST_PYTHON_SRC and a clean-build candidate binary supplied, and it exits 0"
ledger:
  - claim: relay-py-released-per-master-single-owner-ruling
    state: SHIPPED
    commit: 15460c6 (work_repo, NOT pushed - RULING-437 push halt)
    check: "relay.py RELEASED - Master released it on this stream's behalf once Items A and C were confirmed green at ea62f585, rather than wait on a separate report. This stream has not edited relay.py since and will not without being sequenced back in. Full disclosure carried forward from the release moment: Item A's commit 15460c6 (src/zero_employee/relay.py, src/zero_employee/cli.py, tests/test_relay.py) was the last touch; Item C's commit db4f372 touched only cli.py and test_orient.py; two earlier commits this round (8a23718, 97463ec) also touched it and were already reported in filed SOW-09/SOW-10"
    gate: "none - a status statement, superseded by Master's own action"
  - claim: item-a-and-item-c-confirmed-green-by-principals-isolated-gate
    state: SHIPPED
    commit: ea62f585246be2475664526cf58bc38d51c45570
    check: "Principal's isolated make verify against ea62f585 exited 0: Python 1218 passed with one named sibling-org skip, 30 tested Go packages passed, receipt readback verified against an independent SHA256. This confirms Item A (relay.validate_reconcile_bounds, both entry points, nine tests) and Item C (_cmd_mint_alias help/unknown-flag fix, three tests) - full technical detail in SOW-10's own predecessor content, carried forward unchanged since neither item has been touched since ea62f585. The receipt binds that exact commit only; it does not transfer to d680d2c or d331a64 below, which are new and unverified by any gate"
    gate: "Principal's isolated make verify, exit 0, receipt SHA256 785aae620f0973b75fef072f8ecdce16368722b41700c288b536adf7af5bc1aa - not run by this stream"
  - claim: item-b-raw-console-fleet-test-corrected-per-all-three-named-defects
    state: SHIPPED
    commit: d680d2c
    check: "TestLiveFleetSurvivesOldToCandidateCoordinatorRestart (internal/service/terminal_live_fleet_test.go), kept by Principal's own words as a useful COMPLEMENTARY proof, corrected: the misleadingly-named fourth fleet member renamed fleet-pane-4 (was successor-console-g0-replaced, which named behavior - ProjectStore.ReplaceSeatIdentity - the test never invoked); a real cleanup-ordering leak fixed via startFleetCoordinator registering t.Cleanup at process creation, before any readiness wait that could itself t.Fatal, and the shared tmux socket's kill-server registered before any console launch so LIFO ordering stops coordinators first; the non-deterministic managed-endpoint contrast test REMOVED rather than shipped broken (its pass condition could not distinguish a successful restore from a failed one, and its outcome depended on whichever real claude binary happened to be on the executing host's PATH). go build/go vet/gofmt all clean; not executed by this stream"
    gate: "go build + go vet + gofmt, non-executing; go test in any form NOT run on this host"
  - claim: item-b-five-step-end-to-end-replacement-sequence-built-through-the-actual-project-path
    state: SHIPPED
    commit: d331a64
    check: "TestLiveSeatReplacementThroughActualProjectPath (internal/service/terminal_live_replacement_test.go), the full sequence Principal specified after ruling the raw-console test insufficient alone. All five steps drive REAL code: terminalactivation.ProjectStore.Install/Provision materialize both seats' initial ConsoleSpecs for real (real git-backed workspace capture per seat, real WorkspaceAllocation.Allocate, matching terminal_live_test.go's own established secondary-allocation pattern); the target seat (sparring) is retired through the real `zeo terminal stop` CLI, asserted durably Retired with a real Retirement reason; the successor is minted and provisioned through the exact `zeo project replace-seat`/`provision-replacement` CLI verbs cmd/zeo/project.go exposes (never reimplemented), then launched via `terminal.launch` against the spec those verbs actually wrote; the surviving master seat's exact Provider identity is asserted unchanged before and after; a real control-mode tmux client attaches to the successor's own session specifically and detaches cleanly, re-verified running afterward; and the successor's actual Python-side relay registration (register(), this stream's own SOW-09/10 reconcile-window fix) is driven from the CANDIDATE source tree via PYTHONPATH, never a possibly-stale installed copy, and asserted to report the successor's own instance id. go build/go vet/gofmt all clean. NOT executed by this stream, per the fleet-wide host-test-boundary restatement - three precise risk points are named in the file's own doc comment rather than hidden, because they could only be closed by running it: (1) replace-seat/provision-replacement's clean-build precondition (buildidentity.ExecutableSource{}.Current().Validate()) - a binary built from THIS work_repo's own currently-dirty tree would very likely fail it, Principal's isolated clean clone should not; (2) the successor's ConsoleSpec file path (<root>/projects/<id>/sparring-replaced.json) is inferred from reading the unexported generationDir/replacedSeatSpec helpers, not confirmed by execution; (3) whether relay.register()'s corpus directory needs scaffolding beyond what Provision already creates is not confirmed by execution. NOT self-contained yet: both seats require a real operator-provided profile (ZEO_TEST_PROFILE, ZEO_TEST_PROFILE_SPARRING) with distinct AccountIDs, since ProjectPlan.Validate() requires it and this round did not read seatprofile.Profile's full field/validation surface deeply enough to build a synthetic pair with confidence - named as restaufwand rather than guessed at blind"
    gate: "go build + go vet + gofmt, non-executing; go test in any form NOT run on this host; Principal's isolated worker is the only sanctioned executor, per the standing boundary"
  - claim: fleet-wide-host-test-boundary-restatement-self-audited-no-undisclosed-breach
    state: FINDING
    commit: none
    check: "Master's restatement (no go test/pytest/make verify/indirect test hooks, on any code, on this host, ever, not narrowed, not cached) is accepted without argument. Self-audit of every command this stream has run since commission: Python verification used only python3 -m py_compile / ruff format --check / ruff check; Go verification used only go build / go vet / gofmt. The one exception is not new: a git push before RULING-437's halt triggered the repo's own pre-push hook, which ran the full pytest suite automatically - already disclosed in SOW-09 s6 and already the subject of Master's prior boundary-notice message. No work-repo push has occurred since. Restated per instruction, as confirmation, not as a fresh incident"
    gate: "self-audit of this session's own command transcript, non-executing"
---

# SOW-11 — Items A/B/C, the `relay.py` release, and the real five-step replacement rehearsal

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HANDOVER
(lifecycle: HANDOVER)

Supersedes SOW-10 (append-don't-revert). Binds `operator-runtime-restoration`.
Five new commits on `master/zeoruntime-repo2`, **all committed locally,
deliberately NOT pushed** per RULING-437: `15460c6` (Item A), `db4f372`
(Item C), `d680d2c` (Item B, raw-console fleet test corrected), `d331a64`
(Item B, the real five-step sequence). This revision reports genuine
further progress on the item Master explicitly ruled should continue
rather than split - it is not a re-raised scope request.

## 1 — `relay.py`: released

Master released it on this stream's behalf once Items A and C were
confirmed green - no action needed here beyond confirming the file is
untouched since (`git diff -- src/zero_employee/relay.py` empty) and
restating the full disclosure of every touch this session, carried
forward unchanged from the release moment (ledger above).

## 2 — Items A and C: confirmed green by Principal's isolated gate

`ea62f585246be2475664526cf58bc38d51c45570` passed the full isolated
`make verify` (exit 0, 1218 Python passes, 30 Go packages, independently
verified receipt). Both items are closed; full technical content is
unchanged from what SOW-10 already recorded and is not repeated here.

## 3 — Item B, part one: the raw-console fleet test, corrected

Kept by Principal's own words as **"a useful executable test... as a
COMPLEMENTARY proof"** and corrected against all three named defects -
the misleading successor-shaped name, the cleanup-ordering leak, and the
non-deterministic contrast test (removed rather than shipped broken).
Full detail in the ledger above; unchanged in substance from what was
reported before this revision, restated here for a single coherent
checkpoint.

## 4 — Item B, part two: the real five-step sequence, built

Master's instruction, followed exactly: **"File SOW-11 and keep going."**
`TestLiveSeatReplacementThroughActualProjectPath` (`internal/service/
terminal_live_replacement_test.go`, commit `d331a64`) drives all five
steps Principal specified through REAL code, not through a name:

1. **Replace the retired target** - `zeo terminal stop` retires the
   `sparring` seat for real, durably, with a real retirement reason,
   before `zeo project replace-seat`/`provision-replacement` (the exact
   CLI verbs `cmd/zeo/project.go` exposes, never reimplemented) mint and
   materialize the successor.
2. **Preserve the surviving original** - the `master` seat's exact
   `Provider` identity is captured before the replacement and re-asserted
   unchanged after every subsequent step.
3. **Launch the successor through the actual project path** -
   `terminal.launch` against the spec `provision-replacement` itself
   wrote, not a hand-built stand-in.
4. **Reattach a control client** - a real control-mode tmux client
   attaches to the successor's own session specifically, confirms
   attachment, detaches cleanly, and the successor is re-verified running
   afterward.
5. **Observe the actual generated wrapper and relay registration** - the
   successor's real Python-side `relay.register()` call (this stream's
   own reconcile-window fix) is driven from the **candidate source tree**
   via `PYTHONPATH`, never a possibly-stale installed copy (the exact
   distinction Item C's own defect report surfaced), and asserted to
   report the successor's own instance id back.

**Three risk points are named in the test file's own doc comment, not
hidden, because only execution can close them and this stream did not and
must not execute it:** the `replace-seat`/`provision-replacement` clean-
build precondition (likely to fail if built from this work_repo's own
currently-dirty tree, not expected to fail from Principal's clean clone);
the successor's spec-file path, inferred from reading unexported helpers
rather than confirmed by running them; and whether `relay.register()`'s
corpus needs scaffolding beyond what `Provision` already creates.

**Not yet self-contained:** both seats still require a real, operator-
provided `seatprofile.Profile` (two of them, with distinct `AccountID`s -
`ProjectPlan.Validate()` requires it). Building a genuinely synthetic,
no-real-credential pair was not attempted this round - `seatprofile.
Profile`'s full field and validation surface was not read deeply enough
to build one with confidence, and a guessed-at synthetic fixture that
silently fails validation would be a worse artifact than an honestly-
scoped real-profile requirement. Named as restaufwand.

## 5 — The fleet-wide host-test boundary, self-audited

Accepted without argument; self-audit confirms no undisclosed breach
since commission - detail in the ledger above, unchanged from the prior
round's own confirmation.

## 6 — What this round did not do

No live restart. No host mutation beyond source edits and static checks.
No daemon action against a real PID. No signing operation. No work-repo
push (five commits held locally). Master (PID 93826) and the real daemon
(PID 89190) were not touched or signaled.

## 7 — restaufwand

1. **Execution of `TestLiveSeatReplacementThroughActualProjectPath`** by
   Principal's isolated worker, against a clean candidate build, with two
   real distinct-account profiles and `ZEO_TEST_PYTHON_SRC` supplied - the
   `done_when` predicate for this SOW.
2. **A synthetic, no-real-credential pair of profiles** to make the
   rehearsal genuinely self-contained - requires first reading
   `seatprofile.Profile`'s complete field/validation surface, not done
   this round.
3. **Resolution of the three named risk points** (clean-build precondition
   under Principal's actual build process, the inferred spec-file path,
   the relay corpus scaffolding question) - each closes or reopens once
   the test is actually run.
4. **Isolated `make verify`/`go test`** against `d680d2c` and `d331a64` -
   not yet gated (the `ea62f585` receipt does not transfer, per Principal's
   own explicit statement).
5. **The approved isolated publication path** (RULING-437/438) - Master's
   to arrange; this stream holds all work-repo pushes.
6. **Re-review of this exact diff** by `runtime-replacement-design-review`.
7. **Go-to-Python orchestration for successor registration** (SOW-10
   restaufwand item 1, unchanged) - separate, unscoped work; this round's
   Step 5 drives the Python side directly from the Go test rather than
   building that orchestration into production code.
8. **launchd-supervision rehearsal** and **RPC-availability-gap
   measurement** (SOW-10 restaufwand items 3/4, unchanged).
9. **The three survivor-identity captures and hard-stop-on-loss preflight**
   (SOW-08 restaufwand item 6, unchanged) - Principal's to run.
