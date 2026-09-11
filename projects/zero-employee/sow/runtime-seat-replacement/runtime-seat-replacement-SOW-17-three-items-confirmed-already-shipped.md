---
sow: runtime-seat-replacement
n: 17
schema_rev: 17
project: zero-employee
genre: sow
status: SUPERSEDED-BY runtime-seat-replacement-SOW-18-goal-backward-assessment-one-item-remains.md
lifecycle: HANDOVER
created: '2026-09-10'
updated: '2026-09-10'
supersedes: runtime-seat-replacement-SOW-16-five-step-replacement-proof-closed-fixture-helper-fleet-size.md
resolved_by: "ruling: RULING-439"
restaufwand: 9
binds: [operator-runtime-restoration]
requested_by: "Master zeoruntime-master-g5: independent isolated make verify-go PASSED at exact f381cb9866d73b8e783c10af30ce7530cdd99aa9 (request c4abd3b7..., 31/31 Go packages including terminalactivation, format/vet/race all green), closing the production ReplaceSeatIdentity defect by isolated behavioural evidence rather than a fixture or a code reading. Relayed three remaining items (journal-directory fixture, fixture-precondition helper, bounded fleet-size option) as still owed and blocking root's next fleet run; this SOW confirms, by exact commit citation, that all three were already shipped in the prior revision (SOW-16, commits affdb0e/f04d3c8) before this message was dispatched - a message-ordering crossing, not new work. Also relayed for the record: full gate v15 remains RED on Python (runtime-principal-definition's own four failures, outside this stream's scope) and a tmux occupancy snapshot (31 live panes, Master/root/daemon PIDs and births unchanged) explicitly scoped by Principal as occupancy evidence only, not bearing on live-transition survivability"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: c43c4a53497ae97f9a23e1c26c40033033f8a2b9
last_head_work_repo: f381cb9866d73b8e783c10af30ce7530cdd99aa9
issue_first: true
ledger:
  - claim: production-exec-defect-closed-by-isolated-behavioural-evidence
    state: SHIPPED
    commit: f381cb9
    check: "Independent isolated make verify-go PASSED at exact f381cb9866d73b8e783c10af30ce7530cdd99aa9 (request c4abd3b7629b5469e96a71a7373b635edd14654c5a2384e9915b9dd5dc1eb309, completed 10:42:58.349123Z, log sha256 5c6ab16088c6aaf195a6da2e96dc27bed15b69ec22f16565f6cbe8e76a1ffdc6, matched against the accepted-35 receipt readback): format, vet and race suites passed, all 31 Go test packages passed including terminalactivation. TestReplaceSeatIdentityAcceptsRealProviderExecButRefusesAnImpostor now has isolated BEHAVIOURAL evidence for both halves - a real provider exec accepted, an impostor refused - in the environment that matters, closing the production ReplaceSeatIdentity survivor-binding defect (event.Provider vs stale Binding.Child) properly: not by a fixture passing, not by a code reading, by an isolated run. The guard was never weakened across any of the four failures that led here. The canonicalExecutablePath fix (filepath.EvalSymlinks vs the guard's own kernel-read Observe) held under -race specifically, confirming it is not accidentally green"
    gate: "Principal's independent isolated make verify-go, PASS, exit 0, whole log reviewed and hash-matched - the actual behavioral verdict, already delivered and cited exactly, not re-claimed by this stream"
  - claim: three-remaining-items-confirmed-already-shipped-not-redone
    state: SHIPPED
    commit: "affdb0e / f04d3c8 (both already reported in SOW-16, re-confirmed present at f381cb9's own ancestry this SOW)"
    check: "Master's message names three items as 'still owed' and blocking root's next fleet run; all three were already committed and reported in SOW-16, filed and pushed before this message was dispatched - a message-ordering crossing across a fast-moving relay, not new work required. (1) journal-directory fixture: assertPrivateJournalDirectory(t, filepath.Join(root, terminal-activation)) called at internal/service/terminal_live_fleet_test.go:441, confirmed present in the current work_worktree by direct grep this SOW, unchanged since affdb0e. (2) fixture-precondition helper: internal/service/fixture_preconditions_test.go exists (8608 bytes), confirmed present by direct file listing this SOW, scoped to the four genuine fixture defects only (its own header explicitly excludes the production exec defect, corrected in f04d3c8). (3) bounded fleet-size option: fleetSizeDefault=4/fleetSizeMax=64 constants and fleetSizeFromEnv() confirmed present at internal/service/terminal_live_fleet_test.go:112-124 by direct grep this SOW, validated at the one entry point this package has (no separate CLI layer), invalid values rejected via TestFleetSizeFromEnvRejectsInvalidValues, called directly by the real rehearsal. All three ground-truth-verified present in the CURRENT work_worktree state (f381cb9), not asserted from memory of having written them"
    gate: "direct grep + file listing against the live work_worktree, run fresh this SOW rather than trusted from memory - git log -8 also confirms affdb0e and f04d3c8 both present in HEAD's own ancestry"
  - claim: full-gate-v15-red-on-python-acknowledged-not-this-streams-scope
    state: FINDING
    commit: none
    check: "Full gate v15 remains RED on Python: four runtime-principal-definition failures, a different stream's own scope. No action taken or needed from this stream - this Go-only pass does not make the head publishable, and no publication or acceptance of unwired bridge behaviour follows from it, exactly as stated"
    gate: "none - relayed information, acknowledged, not independently re-derived or acted on"
  - claim: tmux-occupancy-snapshot-acknowledged-with-its-explicit-limit-not-overread
    state: FINDING
    commit: none
    check: "A fresh tmux inventory shows 31 live panes on operating server 93825, Master 93826/root 24803/daemon 89190 unchanged at process birth and parent observation. Principal's own explicit limit is carried forward without softening: this is OCCUPANCY evidence (the fleet is intact right now), not POST-CUTOVER PRESERVATION evidence (it says nothing about whether the fleet would survive an actual cutover). Not treated as bearing on the live-transition question in this SOW or in any restaufwand item below"
    gate: "none - relayed information, acknowledged with its stated limit intact, not extended past what was claimed"
---

# SOW-17 — three items confirmed already shipped; the exec-defect fix closed by isolated evidence

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** SUPERSEDED-BY SOW-18 (goal-backward assessment - one chartered item remains unconfirmed)
(lifecycle: HANDOVER) · **Resolved by:** `RULING-439` (unchanged)

Supersedes SOW-16 (append-don't-revert). Binds `operator-runtime-restoration`.
**No new commits this round** - every item this SOW addresses was already
committed and reported in SOW-16 (`affdb0e`, `f04d3c8`) before Master's
message was dispatched. This is a confirmation SOW, ground-truth-verified
against the live work_worktree rather than trusted from memory, so root's
next fleet run - which Master states is waiting on items (1) and (3) - can
proceed without this stream re-doing work already on disk.

## 1 — The production defect: closed by isolated behavioural evidence

Independent isolated `make verify-go` **PASSED** at exact `f381cb9`: format,
vet and race all green, all 31 Go packages including `terminalactivation`.
`TestReplaceSeatIdentityAcceptsRealProviderExecButRefusesAnImpostor` now has
isolated behavioural evidence for both halves - closing the survivor-
binding defect (`event.Provider` vs stale `Binding.Child`) the way this
project's own doctrine requires: an isolated run, not a fixture passing,
not a code reading. The guard was never weakened across any of the four
failures that led here, and the `canonicalExecutablePath` fix held under
`-race` specifically.

## 2 — The three "remaining" items: already shipped, re-verified present

Rather than assume the prior round's report was accurate, each was
re-checked directly against the live work_worktree this round:

1. **Journal-directory fixture** - `assertPrivateJournalDirectory` called
   at `terminal_live_fleet_test.go:441`, confirmed present by direct grep.
2. **Fixture-precondition helper** - `fixture_preconditions_test.go`
   confirmed present by direct file listing, scoped to the four genuine
   fixture defects only (production exec defect explicitly excluded, per
   `f04d3c8`'s own correction).
3. **Bounded fleet-size option** - `fleetSizeFromEnv()`/`fleetSizeDefault`/
   `fleetSizeMax` confirmed present at `terminal_live_fleet_test.go:112-124`
   by direct grep, validated through the one entry point this package has,
   invalid values rejected.

All three land in `f381cb9`'s own ancestry (`affdb0e`, `f04d3c8`), already
filed in SOW-16 and pushed to `org-zeroemployeeorg`. This is a message-
ordering crossing across a fast-moving relay, not new work outstanding.

## 3 — Two items acknowledged, neither over-read

Full gate v15 remains RED on Python - `runtime-principal-definition`'s own
four failures, outside this stream's scope, no action taken. The tmux
occupancy snapshot (31 live panes, Master/root/daemon unchanged) is
acknowledged with Principal's own explicit limit intact: occupancy
evidence only, not post-cutover preservation evidence, not treated as
bearing on the live-transition question anywhere in this SOW.

## 4 — What this round did not do

No new commits. No live restart. No host mutation. No daemon action
against a real PID. No signing operation. No work-repo push beyond what
was already pushed in SOW-16. Master (PID 93826) and the real daemon (PID
89190) were not touched, signaled, or queried beyond the read-only
occupancy snapshot Principal already performed and relayed.

## 5 — restaufwand

1. **Root's next fleet run**, now confirmed unblocked on items (1) and
   (3) - both already on disk at `f381cb9`.
2. **`runtime-principal-definition`'s own four Python failures** (full
   gate v15) - a different stream's scope, named for visibility only.
3. **An isolated 31-console (or other bounded) crossover run** via
   `ZEO_TEST_FLEET_SIZE` - buildable, not yet executed.
4. **RULING-440 §1/Amendment 1 A-D authority obligations** (provisioning
   stream's own scope) - unchanged, still open.
5. **The exact host 31-identity snapshot/readback and the signing/native-
   custody holds** - host-cutover-gating, unchanged.
6. **Sparring's own separately-reviewed `ruling-only` authority binding**
   for a production-restored successor - unchanged, not inferred from any
   proof or occupancy snapshot to date.
7. **Re-review of the exec-defect diff** by
   `runtime-replacement-design-review` - now backed by isolated PASS
   evidence rather than awaiting it.
8. **launchd-supervision rehearsal** and **RPC-availability-gap
   measurement** - unchanged, still deliberately unattempted.
9. **The three survivor-identity captures and hard-stop-on-loss preflight**
   for the LIVE production restoration - unchanged, Principal's/root's to
   run.
