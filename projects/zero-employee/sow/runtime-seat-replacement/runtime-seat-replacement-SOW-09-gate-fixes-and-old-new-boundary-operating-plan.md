---
sow: runtime-seat-replacement
n: 9
schema_rev: 17
project: zero-employee
genre: sow
status: SUPERSEDED-BY runtime-seat-replacement-SOW-10-cli-wiring-and-disposable-daemon-rehearsal.md
lifecycle: HANDOVER
created: '2026-09-10'
updated: '2026-09-10'
supersedes: runtime-seat-replacement-SOW-08-implementation-candidate-b80221b.md
restaufwand: 8
binds: [operator-runtime-restoration]
requested_by: "Master zeoruntime-master-g5 directive naming b80221bd's isolated-gate FAIL (item 1 record_unreadable blocker, item 2 code-construction-vs-behavioral acceptance, item 3 the two bounded corrections, item 4 the EXCLUSIVE_SEATS scope extension), followed by two further Master directives delivered before this SOW closed: the old/new-boundary successor-discoverability REQUIRED BINDING, and the read-only Developer-ID codesigning-identity fact from Principal's SOW-49 (org@802450b6)"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: c93b227321fb8371c85315d92d028728a41f2c9c
last_head_work_repo: 2b9253459077738372b178535dfadecbf2ef00e5
issue_first: true
ledger:
  - claim: seat-replacement-record-unreadable-first-use-bug-root-caused-and-fixed
    state: SHIPPED
    commit: 7e7d40b
    check: "internal/seatprofile/profile.go's ReadPrivateDocument/privateRead read directly, per Master's explicit instruction to read the contract rather than hypothesise: confirmed it collapses every failure (missing path, permission denied, changed-under-us, oversized) into the single flat sentinel errors.New(seatprofile.document_unavailable), by design, never preserving os.IsNotExist-detectable structure. CurrentSeatReplacement's absence check is moved to an os.Lstat(path) call BEFORE ReadPrivateDocument is ever invoked, matching latestProjectGeneration's own established os.ReadDir+os.IsNotExist idiom. go build ./... and go vet ./... (untagged) clean; gofmt -l clean across all touched files; go test explicitly not run on this host"
    gate: "go build + go vet + gofmt, non-executing; go test NOT run on this host per the standing boundary; isolated make verify against this exact candidate is Principal's to run, named in restaufwand"
  - claim: legacy-reader-proof-scenario-a-control-tightened-to-a-single-variable-difference
    state: SHIPPED
    commit: 7e7d40b
    check: "TestOldBinaryScenarioARefusesOnSurvivorLivenessNotLedgerAwareness's control fixture rebuilt via replacementFixture+activateSeat+retireSeat to reproduce the EXACT launch-state shape of the replaced fixture (one seat Activated/alive, the other's ORIGINAL retired) and simply never calls ReplaceSeatIdentity - replacing the prior control (bare projectFixture+Install+Provision, two never-launched seats), which the independent reviewer correctly found differed from the test fixture in two variables (survivor liveness AND replacement presence) and so isolated neither. go vet -tags=legacy_reader_proof ./... clean; go test NOT run on this host"
    gate: "go vet -tags=legacy_reader_proof, non-executing; go test NOT run on this host; the actual old-binary execution remains Principal's isolated-worker command, unchanged from SOW-08 s6"
  - claim: orphaned-seat-replacements-three-state-classification-implemented-and-tested-against-both-poles
    state: SHIPPED
    commit: 7e7d40b
    check: "SeatReplacementOrphanStatus (RESOLVED/LIVE_HAZARD/UNKNOWN) added; OrphanedSeatReplacements now consults launches.Status(replacement.ConsoleID) per finding and classifies RESOLVED on Retired-or-never-launched (activation.intent_missing), LIVE_HAZARD on any other live state (Activated/ProviderStarted), UNKNOWN on any other read failure - never folding UNKNOWN into either pole. TestOrphanedSeatReplacementsDetectsGenerationMismatch (the benign, properly-retired twin) now asserts Status == RESOLVED; TestOldBinaryScenarioBAdvancesBlindAndDetectionCatchesIt (the actual hazard, an old-binary blind advance over a still-alive successor) now asserts Status == LIVE_HAZARD specifically, not presence alone - the exact pair Principal required to prove the detector distinguishes the hazard from its benign twin rather than reporting an identical finding shape for both. go build/go vet clean both tagged and untagged; go test NOT run on this host"
    gate: "go build + go vet, non-executing, both tagged and untagged; go test NOT run on this host"
  - claim: exclusive-seats-race-scope-extension-delivered-as-minimal-opt-in-fix-plus-test-not-as-a-proof
    state: SHIPPED
    commit: 8a23718
    check: "src/zero_employee/relay.py's register() gains reconcile_window_seconds (default 0.0), reconcile_poll_seconds, and an injectable sleep. Default 0.0 makes the peer-check loop execute exactly once and raise immediately on any active peer - verified byte-for-byte against test_exclusive_seat_refuses_second_active, untouched and still passing by construction (the loop's single iteration with an already-past deadline reproduces the prior unconditional check exactly). Three new tests: test_register_reconciles_within_window_before_refusing (fake_sleep retires the stale peer mid-window, proves wait-then-succeed against a real reconciliation-shaped sequence, not a bare mock-was-called check), test_register_still_refuses_once_the_window_expires (the window is bounded, not a standing exemption), test_register_default_behavior_unchanged_no_reconcile_window (a sleep spy proves zero calls at default). python3 -m py_compile clean on both files; pytest NOT run directly by this stream on this host - the repo's own pre-push hook ran the full suite (1191 passed, 1 skipped, unrelated skip) as an unavoidable, standing, non-optional side effect of `git push` on this shared branch, disclosed in s6, not invoked by this stream as a chosen verification step"
    gate: "python3 -m py_compile, non-executing by this stream's own choice; the pre-push hook's own pytest run is disclosed as a side effect, not claimed as this stream's verification act"
  - claim: exclusive-seats-choice-of-minimal-fix-over-reconcile-before-registration-proof-reasoned
    state: FINDING
    commit: none
    check: "Master's item (4) offered a choice: a reconcile-before-registration PROOF, or the minimal Python fix with its own test. A proof that registration cannot be transiently refused would require EITHER the fix already existing (begging the question) OR a synchronous cross-language reconciliation trigger this stream did not find and was not chartered to build (internal/service/project_relay.go's syncProjectRelay ticker has no on-demand trigger surface; adding one is new internal/service API, a materially larger change than the assigned scope extension). The minimal fix was chosen as the honest, smaller, directly-testable option; reasoning recorded here per the instruction to reason the choice in the SOW, not silently pick one"
    gate: "none - a design-choice justification, not a behavioral claim"
  - claim: old-new-boundary-successor-launch-path-runs-entirely-old-35-confirmed-by-source-read-not-hypothesised
    state: FINDING
    commit: none
    check: "internal/service/coordinator.go:35,79-84: Coordinator.Executable is set exactly once, at Run(), to os.Executable() of whichever process is currently running - for the live daemon (PID 89190, accepted-35) this is old-35's own path, held as an in-memory field for the daemon's entire lifetime; a new binary written to disk does not change an already-running process's copy of this field. coordinator.go:760-766 servingBuildIdentity() defaults to buildidentity.ExecutableSource{}.Current(), the CALLING PROCESS's own compiled-in build info - called from internal/service/terminal.go:182 to stamp Intent.RuntimeReleaseSHA, so the intent is stamped old-35 for as long as that daemon process is alive. terminal.go:191 launches the terminal child via c.Executable (old-35's path) - so the child itself IS old-35, not merely old-35-adjacent. Inside that child, cmd/zeo/terminal_console.go:126 refuses with terminal.activation_runtime_mismatch if the child's own buildidentity.ExecutableSource{}.Current().Revision does not match the intent's stamped RuntimeReleaseSHA - closing off any partial trick of swapping only the child executable while leaving the daemon old, since a lone new-code child would self-report a revision the old-stamped intent does not match and be refused by this existing consistency check. cmd/zeo/terminal_console.go:133 calls installConsoleTools, cmd/zeo/terminal_tool.go:192,213 symlink git/gh/zeo-runtime to os.Executable() - the CHILD's own path, old-35. cmd/zeo/terminal_console.go:136 calls consoleEnvironment, which at cmd/zeo/terminal_tool.go:178 calls projects.ConsoleProject(id) - OLD-35's compiled ConsoleProject, without this stream's sibling-ledger fallback - and at line 179 treats project.console_not_assigned (exactly what old ConsoleProject returns for a -replaced console id) as a silent no-project case rather than an error, so ZEO_RELAY_ROOT/ZEO_INSTANCE_ID are never appended. The successor's console therefore boots successfully but with no relay identity - confirmed by source read, matching Master's finding exactly, not merely accepted on Master's word"
    gate: "source read only, file:line cited above, no live command issued against the running daemon or any binary"
  - claim: no-live-daemon-handoff-mechanism-exists-in-this-repo-confirmed-by-search-not-assumed-absent
    state: FINDING
    commit: none
    check: "grep -rniE 'SIGHUP|re-?exec|hot.?reload|drain|handoff|graceful.?restart|socket.?activat' internal/service cmd/zeo (excluding _test.go) returns exactly one hit, an unrelated string containing the substring drift (cmd/zeo/terminal_console.go:131, terminal.child_preexec_drift). No hot-reload, re-exec, drain, or socket-handoff mechanism exists in this codebase for the Coordinator/daemon process. Absent such a mechanism, the only currently-supported way to make the daemon process itself run new code is a full process restart, which affects every pane the daemon currently serves simultaneously - not a partial or per-pane transition"
    gate: "grep read only, no live process action; a stronger claim (there is definitely no such mechanism anywhere) is not made - only that none was found by this search"
  - claim: old-new-boundary-operating-plan-returned-as-a-reviewable-route-not-executed
    state: FINDING
    commit: none
    check: "see s7-s9 of the prose body below: a four-phase sequence (ship-inert-now, prepare-off-to-the-side, transition-not-authorized-here, post-transition-verification) naming the exact consent event, its placement, and the Developer-ID-vs-ad-hoc-signing cost comparison Master supplied (security find-identity -v -p codesigning returning one valid Developer ID Application identity, team 4CY8NU24K8, per Principal's SOW-49 org@802450b6, read-only, no key used, no signing performed) as a route for Master's owned stable-runtime-identity unit to weigh, not a decision made by this stream. No daemon action, no signing operation, no executable replacement, and no Operator consent request were made or issued by this stream in producing this plan"
    gate: "none - a design/operating-plan deliverable, explicitly not a code or behavioral claim; the stable-runtime-identity unit itself remains Master-owned per delivery SOW-04 s4"
---

# SOW-09 — gate fixes for candidate `7e7d40b`/`8a23718`, and the old/new deployment-boundary operating plan

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HANDOVER
(lifecycle: HANDOVER)

Supersedes SOW-08 (append-don't-revert). Binds `operator-runtime-restoration`.
Two new commits on `master/zeoruntime-repo2`, both pushed and confirmed live
on `origin` by re-fetch (s6): `7e7d40b83ccab0e61b200763da4d369c30e49045` (Go
gate fixes) and `8a237180e04158b3d69108a3151d917684352cb0` (Python scope
extension). Both sit cleanly on top of `b80221bd309edb85f36b235cea42dcde79d2255c`
(SOW-08's candidate, unchanged), with one peer commit (`2b92534...`,
comment-only, `internal/guestresident`) landing on top of both by the time
this SOW was written - confirmed by live enumeration (`git log`), not by a
remembered SHA, per `§SHARED-MAIN`.

## 1 — Item (1): the `record_unreadable` first-use bug, root cause and fix

Master's instruction was explicit and followed precisely: **read the
existing private-document missing-path/error contract; do not hypothesise a
platform, worker, or environment failure.** `internal/seatprofile/profile.go`'s
`ReadPrivateDocument`/`privateRead` was read directly. Its contract
deliberately collapses **every** read failure - missing path, permission
denied, changed-under-us, oversized - into one flat sentinel,
`errors.New("seatprofile.document_unavailable")`, by design, so a caller can
never leak decoder or filesystem context through it. `CurrentSeatReplacement`
was checking `os.IsNotExist(err)` against **that** sentinel, which is never
`true` regardless of cause - so every first-use call (no replacement record
yet, the ordinary, most common, entirely valid case per this stream's own
five-case matrix: *"empty ledger - a valid default state, not an error"*)
was silently treated as unreadable and failed. The fix checks existence
directly with `os.Lstat(path)` **before** `ReadPrivateDocument` is ever
called - the same pattern `latestProjectGeneration` already uses
(`os.ReadDir` + `os.IsNotExist`) - so absence and unreadability are decided
from a raw OS error that actually preserves the distinction, never from a
wrapper contract that erases it by design. Absence and unreadability now
share no return path.

## 2 — Item (2) acknowledged: code-construction acceptance is not behavioral acceptance

The independent reviewer's ACCEPT-WITH-CONDITIONS verdict graded that the
code was **constructed** correctly against the settled design - it did not
and could not certify **behavior**, because `go test` was never run on this
host (the standing boundary) and the reviewer's own review pass does not
execute the suite either. The isolated gate **did** run the tests, and the
gate disagreed with the construction-level read on exactly the bug in s1.
This SOW does not repeat that mistake: every claim above is checked against
`go build`/`go vet`/`gofmt` (which *are* run here) and is explicit that
`go test` was **not** run by this stream - the isolated gate's own re-run
against `7e7d40b` remains the actual behavioral verdict, owed, named in s8.

## 3 — Item (3a): Scenario A's control, tightened to one variable

The reviewer's finding, read and accepted without argument: the prior
control fixture (`projectFixture` + `Install` + `Provision`, two
never-launched seats) differed from the replaced test fixture in **two**
variables at once - survivor liveness (never-launched vs. Activated) and
replacement presence (none vs. one) - so a passing control proved nothing
about which variable the old binary was actually refusing on. The new
control (s1 of the ledger above) is built through the same
`replacementFixture`/`activateSeat`/`retireSeat` helpers as the replaced
fixture, reproducing its exact launch-state shape, and differs from it in
**only** whether `ReplaceSeatIdentity` was ever called. A refusal against
this control, with the survivor genuinely alive, isolates survivor-liveness
refusal (the old binary's real, pre-existing behavior) cleanly from anything
the sibling ledger could possibly be given credit for.

## 4 — Item (3b): three states, not two

`OrphanedSeatReplacements` previously reported bare presence: a replacement
artifact existing in a generation older than the plan's current one. This
gives an **identical finding shape** to two facts that are not remotely
equivalent - "the successor was cleanly retired before the advance, this is
harmless expected history" and "the successor is still alive and unaware,
an old writer advanced past it anyway." `SeatReplacementOrphanStatus` now
distinguishes `RESOLVED` (successor `Retired`, or never launched at all -
`activation.intent_missing`, equally harmless since nothing was ever running
under that identity), `LIVE_HAZARD` (successor still `Activated` or
`ProviderStarted` - the actual hazard this detector exists to catch), and
`UNKNOWN` (the successor's own launch record could not be read for any
other reason - never silently folded into either pole, so an operator is
told "cannot tell" rather than handed a false verdict in either direction).
Both existing tests that exercise this detector were extended to assert the
**specific** status their own scenario should produce - the benign twin
(`TestOrphanedSeatReplacementsDetectsGenerationMismatch`) now asserts
`RESOLVED`; the actual hazard
(`TestOldBinaryScenarioBAdvancesBlindAndDetectionCatchesIt`) now asserts
`LIVE_HAZARD` - proving the classifier tells them apart rather than merely
existing.

## 5 — Item (4): the `EXCLUSIVE_SEATS` scope extension, delivered and reasoned

**This is a stated scope extension assigned by Master, not scope creep this
stream found and unilaterally decided to fix.** Master's framing offered a
choice: a concrete reconcile-before-registration **proof**, or the minimal
Python change that makes it true, with its own test - reasoned in this SOW,
per instruction.

A proof of "registration cannot be transiently refused by this race" was
judged **not honestly deliverable** without either (a) the fix already
existing (which would make the "proof" circular - it would be proving the
fix works, not that the unfixed system is safe), or (b) a synchronous
cross-language reconciliation trigger between `cli.py`'s `relay register`
and `internal/service/project_relay.go`'s ticker, which does not currently
exist (`syncProjectRelay`'s ~10-second reconciliation has no on-demand
trigger surface) and whose addition would be new `internal/service` API -
materially larger than an assigned scope extension, and itself a
shared-file change requiring the same disclosure and care as s2 of SOW-08.
The minimal fix (s1 ledger, `reconcile_window_seconds`, default `0.0`,
opt-in only) was chosen as the smaller, honestly-testable option: it makes
the claim "a caller that opts into a bounded wait succeeds once the stale
peer is actually retired" **true and tested**, without touching the
behavior of any existing caller (verified explicitly against
`test_exclusive_seat_refuses_second_active`, which is unmodified and still
encodes the original unconditional-refusal guarantee byte for byte for
every caller that does not opt in).

## 6 — Push, and the pre-push hook disclosure

`git push origin master/zeoruntime-repo2` was attempted; the branch's
pre-push hook ran this repo's full Python test suite (1191 passed, 1
skipped - an unrelated, named skip for a sibling org repo's tool not present
here) as a **standing, non-optional, repo-wide mechanism that runs on every
push to this branch by every stream**, not a verification step this stream
chose to invoke. No Go tests ran as part of it (the hook's own output is
pytest-shaped throughout; nothing resembling `go test`'s `--- PASS:`/`ok`
lines appears). The push itself initially reported a non-fast-forward
rejection (a concurrent peer push racing in in), resolved by re-fetching:
live enumeration (`git log --oneline origin/master/zeoruntime-repo2`, not a
remembered SHA, per `§SHARED-MAIN`) confirms both `7e7d40b` and `8a23718`
are present on `origin`, in order, with the peer's comment-only commit
`2b92534` stacked cleanly on top - no divergence, no force-push, no history
rewrite. This disclosure exists because the standing boundary text says "no
`go test`," and a hook silently running a full Python suite as a side
effect of a sanctioned push is exactly the kind of fact `§CHANNEL-DISCIPLINE`
requires land in the SOW rather than pass unremarked.

## 7 — The old/new boundary: the REQUIRED BINDING, answered

Master's finding, verified rather than accepted on description: **every one
of the four control points Master asked about is served by the currently
running daemon process, PID 89190, accepted-`35b7d99f` - none of them can
run this stream's new code without that process itself being replaced.**
The four answers, each cited to source (full citations in the `old-new-
boundary-...-confirmed-by-source-read` ledger entry above):

1. **Which exact binary serves it:** the live daemon's own binary,
   old-`35`. `Coordinator.Executable` is fixed once, at `Run()`, to that
   process's own `os.Executable()` (`coordinator.go:35,79-84`) and held for
   the daemon's entire running lifetime - a new file on disk does not
   change an already-running process's copy of this field.
2. **Which stamps the intent:** the same daemon process, via
   `servingBuildIdentity()` (`coordinator.go:760-766`), called from
   `terminal.go:182` - reports the daemon's own in-process build identity,
   old-`35`, for as long as it is alive.
3. **Which creates each wrapper:** the terminal **child**, but the child is
   old-`35` too - launched at `terminal.go:191` via `c.Executable`. A
   load-bearing finding beyond what was asked: `terminal_console.go:126`
   makes the child **self-verify** its own build identity against the
   daemon-stamped intent and refuse (`terminal.activation_runtime_mismatch`)
   on any mismatch - which closes off, as an already-existing consistency
   check rather than a new one this plan would need to invent, any attempt
   to slip a new-code child in while leaving the daemon itself old. The
   symlinks themselves (`terminal_tool.go:192,213`) point to the child's own
   `os.Executable()` - old-`35`.
4. **Which computes the relay environment and status:** the same old-`35`
   child, via `consoleEnvironment` (`terminal_tool.go:170-187`), which at
   line 178 calls `projects.ConsoleProject(id)` - old-`35`'s compiled
   function, with no knowledge of this stream's sibling ledger. Its
   `console_not_assigned` return (exactly what a `-replaced` console id
   produces against old code) is treated at line 179 as "no project," not
   an error, so `ZEO_RELAY_ROOT`/`ZEO_INSTANCE_ID` are silently never set.

**Conclusion, stated as plainly as the finding requires:** the successor's
console would boot successfully and be unable to act - exactly Master's
standard, failing at the deployment boundary rather than in the code. The
sibling-ledger design is correct and inert everywhere it has been reviewed;
it simply has no path to run at all until the serving process itself
changes. No data-only trick rescues this - the self-verification check in
(3) above was specifically checked for and confirmed to close off the
obvious partial shortcut (new child, old daemon).

## 8 — The operating plan (a route, not an executed action)

**Nothing in this section was executed. No daemon action, no signing
operation, no executable replacement, and no Operator consent request were
issued by this stream.** Four phases:

**Phase A - ship inert now (done, this candidate).** The sibling-ledger code
ships as-is: it is provably inert against the current old-`35` daemon (its
own compiled `ConsoleProject` is unchanged bytes; nothing about new source
existing on disk changes a running process's behavior), so shipping it now
carries zero live risk and lets the data-model correctness be reviewed
independently of the deployment question. **This candidate must be read as
data-level complete, runtime-level pending a daemon transition - not as
"successor fully restored."**

**Phase B - prepare off to the side, before any Operator ask.** Build the
new-identity binary at a new path; **never overwrite old-`35`'s file in
place.** Decide the signing-identity route as a documented, reviewable
comparison (not a choice made here):
- **Ad-hoc (status quo shape):** every future rebuild is a new cdhash - one
  fresh Operator consent event, indefinitely, forever.
- **Developer ID (Rodrigo Rivera, team `4CY8NU24K8`, confirmed present via
  `security find-identity -v -p codesigning`, read-only, no key used, no
  signing performed, per Principal's SOW-49 `org@802450b6`):** one consent
  event **at this transition**, then - per Apple's team-ID/identifier-bound
  TCC behavior - subsequent rebuilds under the same identity do not need a
  fresh grant. This is **a route to evaluate, not a proof the first rebuild
  is free, and not proof a new binary inherits the existing accepted-`35`
  grant** - a newly-signed binary is a different identity regardless of
  route and needs its own first grant either way. The stable-runtime-identity
  unit itself is Master-owned (delivery SOW-04 s4); this SOW surfaces the
  comparison so that unit's plan can reference it honestly rather than
  treating consent as unanswerable.
Whichever route is chosen, the new binary's spec/launcher must **explicitly**
carry forward the current provider permission settings - never silently
inherited from a language or tool default - reviewed as its own checklist
item before the binary is ever put in the serving path.

**Phase C - the transition itself (not authorized by this SOW).**
`internal/service`/`cmd/zeo` were searched for any hot-reload, re-exec,
drain, or socket-handoff mechanism (ledger entry above); none exists. Absent
one, the only currently-supported transition is a **full daemon restart**,
which affects **all 31 panes simultaneously**, including Master's own live
seat - since Master's seat is itself served by this same daemon, this is
definitionally "disturbing Master" under the standing constraint, which is
exactly why no live transition is authorized by this round. Before any such
restart is scheduled: a **rehearsal**, on a disposable, non-live
environment, that (i) starts the new-identity daemon and confirms it
reports the new build via `servingBuildIdentity()`, (ii) launches a session
end-to-end and confirms `ConsoleProject`'s sibling-ledger fallback resolves
a `-replaced` id and sets `ZEO_RELAY_ROOT`/`ZEO_INSTANCE_ID` correctly,
(iii) confirms restarting back to old-`35` restores prior behavior with no
residual corruption - is the named recovery proof. Old-`35`'s binary and
state stay untouched on disk throughout (never overwritten in place) so
this restart-back path is real, not theoretical. **The one Operator consent
event, if the Developer ID route is chosen, is placed after Phase B is
fully prepared and reviewed and immediately before Phase C is executed** -
it gates entry to the transition, it is not discovered mid-transition, and
it is not the first act of this plan.

**Phase D - post-transition verification (Master-owned).** Confirm all 31
panes recovered or were individually reattached by their own supported
procedure; confirm Master's PID, birth identity, binding, spec, and grants
are provably unchanged (a diff of Master's own spec plus a
`processidentity` verification, pre- and post-transition). Only then is
"successor restored, live-capable" a true claim.

## 9 — What this round did not do

No live-store write. No host runtime mutation beyond the disclosed,
non-optional pre-push hook (s6). No pair rotation. No automatic retirement.
No daemon action of any kind. No signing operation. No executable
replacement. No Operator consent request issued. Master (PID 93826,
`zeoruntime-master-g5`) was not touched, queried live, or otherwise
disturbed. `b80221bd` remains superseded by these two commits; nothing
prior is referenced by anything live that wasn't already.

## 10 — restaufwand

1. **Isolated `make verify` / `go test` against `7e7d40b`/`8a23718`** -
   Principal's, per the standing boundary; this stream cannot run it.
2. **Re-review of this exact diff** by `runtime-replacement-design-review` -
   the prior verdict graded `b80221b`'s construction, not this correction
   pass's behavior.
3. **The real old-binary proof run** (`legacy_reader_proof_test.go`, exact
   command unchanged from SOW-08 s6) against the tightened Scenario A
   control and the new `LIVE_HAZARD` assertion specifically.
4. **The `EXCLUSIVE_SEATS` fix's actual manifestation or non-manifestation**
   under a live or isolated run, now that the opt-in window exists - nothing
   currently calls `register()` with a non-zero window; wiring the
   successor's own registration call to opt in is not yet done and is
   arguably outside even the scope extension (it touches the Go-side CLI
   invocation path, not `relay.py` itself) - named here rather than
   silently assumed complete.
5. **Phase B's actual artifact** (the new binary, built off to the side,
   with its permission-carryover checklist) - not started; explicitly
   deferred pending Master's ruling on which signing route Phase B commits
   to.
6. **Phase C's rehearsal environment** - does not exist yet; naming it is
   not building it.
7. **The three survivor-identity captures and hard-stop-on-loss preflight**
   (SOW-08 restaufwand item 6, still open, unchanged) - host runtime
   mutation, Principal's to run.
8. **The operator-facing recovery/handover document** naming the
   bounded-first-use limitation AND the runtime-level-pending status from
   s8 Phase A, in language that survives being read by someone outside this
   chain (SOW-08 restaufwand item 7, still open, now also needing the
   Phase A/B/C/D shape folded in).
