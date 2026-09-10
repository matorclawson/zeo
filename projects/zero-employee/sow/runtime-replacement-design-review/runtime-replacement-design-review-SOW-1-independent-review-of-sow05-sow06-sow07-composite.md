---
sow: runtime-replacement-design-review
n: 1
schema_rev: 17
project: zero-employee
genre: sow
status: RULING-REQUESTED
lifecycle: ESCALATION
created: '2026-09-10'
updated: '2026-09-10'
supersedes: none
restaufwand: 6
done_when: "Master/Principal rules on this review's verdict (accept-with-conditions) against the SOW-05+SOW-06+SOW-07 composite - grep ruling/ for a citation of this SOW's n, or a coordinator message carrying a verdict, is the stopping predicate"
binds: [operator-runtime-restoration]
requested_by: "Master zeoruntime-master-g5 directive (Principal REQUEST msg_f999ba21-4b2f-4a12-9901-a63366e51b1b, corr_runtime-recovery-20260910) commissioning a bounded independent review of runtime-seat-replacement's design, with two mid-session scope additions relayed by the same coordinator: (1) attack SOW-06's answers to the three named edges rather than accept them, and assess whether the old-35 threat boundary is closable via provisioning; (2) carry SOW-06 s5 proof 1's self-contradiction (Scenario A/B conflated under one assertion) into the verdict and judge SOW-07's correction"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: 0c3cf586013f8de66f200ba92638916d8793df7e
last_head_work_repo: a7cdd036b8aa1075418f1b546cb37ab0300f1535
issue_first: true
ledger:
  - claim: independent-review-not-a-sparring-verdict
    state: FINDING
    commit: none
    check: "none - an explicit identity statement, not a runnable check. This artifact is authored by the freshly-commissioned stream `runtime-replacement-design-review`, with no prior stake in the reviewed design and no authorship role in it. Runtime Sparring (zeoruntime-sparring-g5) is retired and absent and is credited with none of this review. Per RULING-361 (ruling/RULING-361-codex-relay-architecture-scoped-doctrine-fix-now-minimal-relay-deferred-mcp-later.md, line 7, 'seat names are constructors, not addresses; resolve before spawn' - the doctrine fix for a Codex Master session that simulated a Sparring consult by spawning a fresh subagent and calling the result real), this stream does not stand in for Sparring and this SOW makes no such claim anywhere in frontmatter, filename or body."
    gate: "none - identity/attribution statement"
  - claim: edge1-launch-id-fix-independently-traced-sound-against-store-begin-and-consoleproject-one-omitted-case-named
    state: FINDING
    commit: none
    check: "read internal/terminalactivation/store.go's Store.Begin in full at work_repo HEAD a7cdd036: its FIRST branch matches by exact Intent.ID regardless of the existing record's State (Retired included) and refuses non-identical intents with activation.intent_conflict - independently confirms SOW-06 s1's own reproduction of the SOW-05 defect (fixed string <project>-<seat>-replaced repeating across an intervening full pair advance). Read the fix (generation embedded unconditionally, <project>-<seat>-g<generation>-replaced) against identifier's regex (^[a-z][a-z0-9_-]{0,95}$, store.go) and against internal/terminalactivation/project_relay.go's ConsoleProject (exact-string comparison, projectConsoleID(p, seat) == consoleID) - no collision with an ordinary seat's own id (which never carries the -replaced suffix) and no repeat within a project's lifetime because Plan.Generation is a checked, monotonic, non-repeating invariant (project_generation.go's next.Generation != current.Generation+1 refusal). The fix holds. GAP NAMED: none of SOW-06 s5's four proofs, nor SOW-07's revision of proof 1, contain a test that reproduces the ORIGINAL collision against the FIXED id scheme - replace seat X at generation 0, roll to generation 1, replace seat X again, assert the two minted ids differ and both successors' Begin() calls succeed. Without this, a future edit that reverts to omitting generation at 0 ('to match the ledger path's own convention', the exact confusion this design already had to correct once) regresses silently, since no existing proof would catch it."
    gate: "grep + read of store.go Begin, project_generation.go's generation-advance refusal, and project_relay.go ConsoleProject, all at work_repo HEAD a7cdd036; no test run"
  - claim: edge2-cardinality-replace-not-append-independently-reproduced-correct-new-cross-language-race-surfaced
    state: FINDING
    commit: none
    check: "re-read internal/service/project_relay.go's syncProjectRelay in full, independently of SOW-06's own re-trace: records starts from os.ReadDir over the on-disk instances/ directory (lines ~83-104) BEFORE status.Seats is consulted at all (lines ~105-111, which only ADDS an entry absent from the disk-sourced map) - confirms SOW-06 s2's claim byte-for-byte, not accepted on its word. Under replace-not-append, the original seat's disk-sourced relay record is still reconciled to retired via launches.Status(id) regardless of what status.Seats currently lists, so the fix is sound as stated. NEW FINDING, not addressed by SOW-05/06/07: this same on-disk instances/ directory is also read by src/zero_employee/relay.py's register()/resolve(), which enforce EXCLUSIVE_SEATS (frozenset({'master','sparring'})) by scanning for a peer of the same seat_type already 'active' and raising RelayError - a hard, fail-closed refusal, not a warning. relay_root() resolves via ZEO_RELAY_ROOT, which cmd/zeo/terminal_tool.go's consoleEnvironment sets to the SAME per-project relay root the Go side computes (projects.RelayRoot(id)) - this is literally shared state, not an analogy. The Go-side reconciliation that flips the original's disk record to retired runs only on a 10-second ticker (runProjectMonitor) or on-demand via projectStatus; nothing in the design's text establishes that this reconciliation is guaranteed to run, and complete, before the successor's own startup calls relay.register(seat=<kind>, ...). HYPOTHESIS: a successor launched fast enough after ReplaceSeatIdentity can have its own relay.register() call refused with 'active <seat> instance already registered' because the original's disk record has not yet been flipped to retired - a real, if self-healing (bounded by the next tick), coordination-layer refusal never named in SOW-05/06/07. SETTLING TEST: construct a project with a seat replacement completed and the original's terminal-activation event already Retired but its relay instances/<id>.json still hand-written with status=active (simulating the pre-tick window); call relay.py's register() for the successor's console id and assert whether it raises RelayError before any Go-side reconciliation tick runs. Requires either a real daemon+ticker fixture or a scripted race - this stream cannot execute Python or Go here per its no-code, no-run boundary; naming the test is the deliverable."
    gate: "grep + full-body read of internal/service/project_relay.go (Go) and src/zero_employee/relay.py (Python) at work_repo HEAD a7cdd036, cross-referencing ZEO_RELAY_ROOT's shared resolution in cmd/zeo/terminal_tool.go; no test run, the race is named as HYPOTHESIS not demonstrated"
  - claim: edge3-old-35-boundary-b-confirmed-provisioning-closure-assessed-non-viable-against-argv0-spoofing
    state: FINDING
    commit: none
    check: "read cmd/zeo/main.go:35 verbatim - if tool := filepath.Base(os.Args[0]); tool == \"git\" || tool == \"gh\" { return terminalTool(tool, args) } - confirms SOW-06 s3's quote exactly; every other argv[0] falls to the ungated switch, and cmd/zeo/project.go's projectCommand (rotate/replace-seat) requires only --runtime-root/--id/--seat flags, no seatprofile.ValidateToolArguments/VerifyActionWithGrants call anywhere in that path - independently confirmed, not assumed from the git/gh wrapper's own behavior. Read cmd/zeo/terminal_tool.go:192-221 (installConsoleTools): it unconditionally symlinks THREE names - git, gh, zeo-runtime - all to os.Executable() (whatever binary is currently running the install), every time a console's tool directory is (re)installed; this is the mechanism that produced Master's own terminal-tools/zeoruntime-master-g5/ directory pointing at the pinned old binary, since Master's console is never restarted onto a newer build. ANSWERING MASTER'S QUESTION: a provisioning-side fix (simply not creating the zeo-runtime symlink) is NOT a real closure of boundary B, for two independent reasons found this round, neither in SOW-06/07: (1) main.go's gate keys on filepath.Base(os.Args[0]) alone, which is caller-controlled at exec time and trivially spoofable against the SAME pinned binary that must remain reachable anyway (git/gh cannot be removed without breaking the git/gh gate itself) - e.g. a shell's `exec -a zeo-runtime ./git project rotate ...` or a freshly-created symlink under any name reaches the identical ungated switch through the identical executable bytes, with zero dependence on whether a symlink literally named zeo-runtime was ever provisioned; (2) internal/service/testdata/consoleprobe/main.go's existing canary test (results[\"runtime_entrypoint\"], via exec.LookPath(\"zeo-runtime\")) treats the zeo-runtime alias as tested, load-bearing console tooling, not an accidental leftover - removing it is not a zero-cost, side-effect-free provisioning tweak. CONCLUSION: the residual is genuinely irreducible by code or by provisioning alone, not merely outside this stream's lane - a provisioning-only fix would remove a convenience for a well-intentioned caller while providing no protection against a deliberate one, since the vulnerable artifact is the pinned executable's own argv[0]-keyed dispatch, not any particular symlink name. The only real closures are (i) a new build for the affected console (excluded by this recovery's own founding constraint that Master's process is never restarted) or (ii) an out-of-band host control (permissions/sandboxing/an execution monitor) outside this design's charter - consistent with, and sharpening, SOW-06 restaufwand item 5's proposal to charter the general zeo-runtime subcommand-authorization gap as its own unit."
    gate: "grep + read of cmd/zeo/main.go, cmd/zeo/project.go, cmd/zeo/terminal_tool.go, internal/service/testdata/consoleprobe/main.go at work_repo HEAD a7cdd036; no execution, no symlink creation, no host mutation performed by this review"
  - claim: proof1-split-and-bounded-first-use-in-sow07-independently-re-derived-as-sound
    state: FINDING
    commit: none
    check: "independently re-traced (before reading SOW-07's own s0) SOW-06 s3 against s5 proof 1(b) and reached the identical contradiction Master's message and SOW-07 s0 both name: old-35's advanceGeneration loop (project_generation.go) iterates restoration.Specs()'s fixed two entries in order [Master, Sparring] and refuses on the FIRST entry whose journaled State != Retired, with zero code path to any new-design accessor - so in the realistic single-replacement fixture (original survivor alive, successor alive), the refusal is caused ENTIRELY by the survivor's own liveness and would fire identically against a baseline project with no replacement anywhere, regardless of which seat (first or second in iteration order) was the replaced one, since the same code and the same error fire whichever position first finds a non-Retired original. SOW-07 s1's discriminating-control design (assert IDENTICAL refusal against an unreplaced baseline) is therefore airtight against either seat being the replaced one, a robustness SOW-07's own text does not spell out but that holds on inspection. SOW-07 s1 Scenario B (both originals retired, successor alive, old-35 ADVANCES obliviously, OrphanedSeatReplacements must then fire) correctly demonstrates the actual SOW-05 s3 hazard rather than merely asserting it, closing the alternative-sufficient-cause defect Master's message identified. SOW-07 s2's bounded-first-use proposal states all three required elements without omission: an exact operational boundary (one ReplaceSeatIdentity call, gated on the SAME processidentity.Verify check already inside its own precondition loop, under the SAME generation.lock that also serializes against a concurrent old-35 rotate at the OS flock level regardless of binary version - independently confirmed by re-reading both advanceGeneration's and replaceSeatIdentity's lock acquisition, byte-identical lock path); what stops on survivor loss (nothing continuous - explicitly named as a point-in-time gate, not a standing property); and the remaining defect (Scenario B, unchanged, detection-only) named plainly rather than minimized. This is a correctly-executed self-correction, not a bare offer accepted on faith - re-derived independently before comparing against the author's own text, and it holds."
    gate: "independent re-trace of project_generation.go's advanceGeneration loop and iteration order, and of both advanceGeneration's and replaceSeatIdentity's generation.lock acquisition in seat_replacement.go, at work_repo HEAD a7cdd036, performed before reading SOW-07 s0-s2's own reasoning; no test run"
---

# SOW-1 — Independent design review: the SOW-05 + SOW-06 + SOW-07 seat-replacement composite

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** RULING-REQUESTED (lifecycle: ESCALATION)

## 0 — What this document is, stated on its own face

This is an **independent design review** by the freshly-commissioned stream
`runtime-replacement-design-review`. It has no prior stake in
`runtime-seat-replacement`'s design and no authorship role in it.
**This is NOT a Sparring verdict.** Runtime Sparring (`zeoruntime-sparring-g5`)
is retired and absent; per RULING-361's own "resolve before spawn" doctrine
(`ruling/RULING-361-codex-relay-architecture-scoped-doctrine-fix-now-minimal-relay-deferred-mcp-later.md`,
line 7 — the fix for a Codex Master session that simulated a Sparring consult
by spawning a fresh subagent and calling the result real), this stream does
not, and could not, stand in for Sparring. No frontmatter field, filename or
sentence in this document claims otherwise.

**Scope, as it evolved mid-session.** The original brief named the SOW-05
design and SOW-06 (Master's coordinator message: "SOW-06 has landed and is
now the design of record... review the composite"). A second mid-session
message carried Principal's finding that SOW-06 §5 proof 1 self-contradicted
§3 and asked this review to judge the correction. Before that judgment
could be delivered, **SOW-07 landed** (`org@0c3cf58`), superseding SOW-06
with exactly that correction plus a bounded-first-use proposal. This review
reads and grades all three as one composite: SOW-05 for the shape, SOW-06
for the launch-id/cardinality/boundary resolutions, SOW-07 for the proof-plan
fix and the bounded-first-use proposal.

**Verdict: ACCEPT-WITH-CONDITIONS.** The three named edges are each answered
correctly on independent re-verification, and SOW-07's self-correction is
sound on independent re-derivation, not merely accepted because offered. Six
conditions are named below (§5) as the gate before any code is written, one
of them (the cross-language relay race, §2) genuinely new and not previously
named in this chain.

## 1 — Edge 1 (launch-ID collision): the fix holds; one proof is missing

SOW-05's original id, `<project>-<seat>-replaced`, was traced by this review
directly against `internal/terminalactivation/store.go`'s `Store.Begin`
before reading SOW-06's own reproduction of the same defect: `Begin`'s first
branch matches an incoming `Intent` by **exact ID**, regardless of the
matched record's `State` — a fully `Retired` predecessor still blocks a
non-identical successor with `activation.intent_conflict`. A second
replacement of the same seat, after an intervening full pair advance,
recomputes the identical fixed string and is refused — not because the
system detects a collision and handles it, but because the launches store's
own append-only, ID-keyed journal treats the reused string as the SAME
launch, forever. SOW-06 §1's fix — encode `Plan.Generation` into the id
unconditionally (`<project>-<seat>-g<generation>-replaced`, including at
generation 0, deliberately diverging from the ledger path's own
omit-at-zero convention) — was checked against three things independently:
`identifier`'s regex (`^[a-z][a-z0-9_-]{0,95}$`, permits the format),
`ConsoleProject`'s exact-string match (no risk of an ordinary seat's id,
which never carries `-replaced`, colliding with it), and `Plan.Generation`'s
own checked monotonic-advance invariant (`next.Generation !=
current.Generation+1` refuses, so generation never repeats for a project).
**The fix is sound.**

**What is still missing:** none of SOW-06's four proofs, nor SOW-07's
revision of proof 1, contains a test that exercises the property the fix
exists for — mint a replacement id at generation 0, roll the project to
generation 1 via a full pair advance, replace the same seat again, and
assert the two ids differ and both successors' `Begin` calls succeed. This
is exactly the kind of omission Master's message asked this review to treat
as a finding in its own right: the defect this whole edge is about is a
**cross-generation** property, and every proof in the current plan runs
inside a single generation. A future edit that reverts to the ledger path's
own omit-at-zero convention — an easy, plausible mistake, since the SOW
itself has to explain at length why the two conventions diverge — would
regress silently. **Named as restaufwand item 2, not a blocker to the
design as stated**, since the design itself is correct; the gap is in what
proves it stays correct.

## 2 — Edge 2 (cardinality): replace-not-append is correct; a new cross-language race is not

Independently of SOW-06's own re-trace, this review re-read
`internal/service/project_relay.go`'s `syncProjectRelay` in full: `records`
is built from `os.ReadDir` over the on-disk `instances/` directory **first**,
and `status.Seats` is consulted only afterward, adding an entry solely when
one is not already present on disk. This confirms SOW-06 §2's claim
byte-for-byte — the original seat's relay record, already on disk from when
it first launched, is reconciled to `retired` via `launches.Status(id)`
regardless of what `status.Seats` says right now. **Replace-not-append is
correct, and demonstrably more compatible with this mechanism than append
would have been**, not merely equally safe.

**A new finding, not named anywhere in SOW-05/06/07.** The same on-disk
`instances/` directory is not read only by the Go side. `src/zero_employee/relay.py`'s
`register()`/`resolve()` enforce `EXCLUSIVE_SEATS = frozenset({"master",
"sparring"})`: registering a new instance of an exclusive seat type raises
`RelayError` if a peer of the same `seat_type` is already recorded `active`.
`relay_root()` resolves via `ZEO_RELAY_ROOT`, which
`cmd/zeo/terminal_tool.go`'s `consoleEnvironment` sets to the exact same
per-project relay root the Go side computes — this is shared state on disk,
not merely a parallel design. The Go-side reconciliation that flips the
original's record to `retired` runs on a 10-second ticker
(`runProjectMonitor`) or on-demand via `projectStatus`; nothing in this
design's text establishes that reconciliation is guaranteed to have run and
completed **before** a freshly-launched successor's own startup sequence
calls `relay.register()` for its seat kind.

**HYPOTHESIS, not demonstrated:** a successor launched soon enough after
`ReplaceSeatIdentity` can have its own coordination registration refused
with `active <seat> instance already registered`, because the original's
on-disk relay record has not yet been flipped to `retired` — a real,
self-healing (bounded by the next 10-second tick, once one runs), but
previously unnamed, coordination-layer failure mode distinct from both
"retired history masquerading as current" and "a pair held permanently
non-ready." **Settling test:** construct a project with a completed seat
replacement whose terminal-activation event is already `Retired` but whose
`instances/<original-id>.json` is hand-written with `status: active`
(simulating the pre-reconciliation window); call `relay.py`'s `register()`
for the successor's console id and observe whether `RelayError` fires before
any Go-side reconciliation tick runs. This requires executing Python and/or
a daemon fixture, which this review's charter bars — naming the test
precisely is this round's deliverable, not running it.

## 3 — Edge 3 (the old-35 writer): boundary B confirmed; a provisioning-side closure is not viable

`cmd/zeo/main.go:35` was read directly and matches SOW-06 §3's quote
exactly: `filepath.Base(os.Args[0])` is checked against `"git"`/`"gh"`
alone; every other invocation name — `zeo`, `zeo-runtime`, anything else —
falls to the plain, ungated `switch args[0] { case "project": ... }`.
`cmd/zeo/project.go`'s `projectCommand` was read in full: `rotate` and
`replace-seat` require only `--runtime-root`/`--id`(`--seat`) and a
`build.Validate()` clean-build check — no `seatprofile.ValidateToolArguments`
or `VerifyActionWithGrants` call anywhere in that path. This is independent
confirmation, not a repeat of SOW-06's own claim.

`cmd/zeo/terminal_tool.go:192-221` (`installConsoleTools`) was also read in
full: it unconditionally symlinks **three** names — `git`, `gh`,
`zeo-runtime` — to `os.Executable()`, every time a console's tool directory
is (re)installed. This is the exact mechanism producing Master's own
`terminal-tools/zeoruntime-master-g5/` directory pointing at the pinned old
binary, since that console is never restarted onto a newer build by this
recovery's own design.

**Answering Master's specific question — is the residual closable via
provisioning (not creating the `zeo-runtime` symlink) rather than code?**
No, for two independent reasons found this round:

1. **The gate is keyed on caller-controlled data, not on which file was
   invoked.** `filepath.Base(os.Args[0])` is set by the caller at exec time
   and is trivially spoofable — `exec -a zeo-runtime ./git project rotate
   ...` (or a freshly-created symlink under any name) reaches the identical
   ungated switch through the identical executable bytes, with **zero**
   dependence on whether a symlink literally named `zeo-runtime` was ever
   provisioned. The vulnerable artifact is the pinned binary's own
   argv[0]-keyed dispatch, and that binary must remain reachable regardless
   (the `git`/`gh` names cannot be removed without breaking the gate they
   exist to enforce), so removing one convenience name changes nothing for
   an actor willing to spend one shell command.
2. **The symlink is tested, load-bearing behavior, not an accidental
   leftover.** `internal/service/testdata/consoleprobe/main.go`'s existing
   canary (`results["runtime_entrypoint"]`, via `exec.LookPath("zeo-runtime")`)
   asserts this alias resolves correctly. Removing it from provisioning is
   not a free, side-effect-free tweak; it is a behavior change against an
   existing, tested expectation.

**Conclusion:** the residual is genuinely irreducible by code or by
provisioning alone — not merely outside this stream's lane. A
provisioning-only change would remove a discoverability convenience for a
well-intentioned caller (an agent that would have typed `zeo-runtime
project status` out of habit, not out of intent to bypass anything) while
providing no protection at all against a deliberate one. The only real
closures are (i) a new build for the affected console, which this
recovery's own founding constraint (Master's process is never restarted)
excludes, or (ii) an out-of-band host control (permissions, sandboxing, an
execution monitor) entirely outside this design's charter. This sharpens,
rather than overturns, SOW-06 restaufwand item 5's own proposal to charter
the general `zeo-runtime` subcommand-authorization gap as its own,
separate unit — that proposal should proceed, but not on the premise that a
provisioning tweak buys real security margin, because it does not.

## 4 — The proof-plan defect and SOW-07's correction: independently re-derived, and it holds

Before reading SOW-07's own §0, this review re-traced SOW-06 §3 against §5
proof 1(b) directly: `project_generation.go`'s `advanceGeneration` iterates
`restoration.Specs()`'s fixed two entries in **declared order**
(`[]seatprofile.FileReference{p.Master, p.Sparring}`) and refuses on the
**first** entry whose journaled state is not `Retired`. In the realistic
single-replacement fixture — original survivor alive, successor alive — the
refusal SOW-06 §5 predicted is caused **entirely** by the survivor's own
liveness, at whichever position it occupies in that fixed order, and fires
identically against a baseline project carrying no replacement anywhere.
Old `35b7d99f` has no code path to "this design's read path" at all; the
proof's own causal language was wrong about mechanism, and the test as
originally specified could not have discriminated the real hazard (both
originals eventually retired, §3's own scenario) from an unrelated,
pre-existing check. This independently reproduces the exact contradiction
Master's message named and SOW-07 §0 owns.

SOW-07's fix was then checked, not accepted on the strength of its own
prose:

- **Scenario A's discriminating control** (assert the identical refusal
  against a second, unreplaced baseline project) is airtight regardless of
  **which** seat was replaced — Master-replaced-first or
  Sparring-replaced-second both hit the same refusal code through the same
  loop, since either position's non-Retired original triggers it. SOW-07's
  own text does not spell this out; it holds on inspection.
- **Scenario B** (both originals retired, successor alive, old-35 advances
  obliviously, `OrphanedSeatReplacements` must then fire against the exact
  resulting state) correctly demonstrates SOW-05 §3's hazard occurring,
  rather than merely asserting it is possible — closing the
  alternative-sufficient-cause defect.
- **The bounded-first-use proposal** (§2) states its operational boundary
  (one `ReplaceSeatIdentity` call, gated by the survivor-liveness check
  already inside its own precondition loop, under the same `generation.lock`
  that also serializes against a concurrent old-35 `rotate` at the OS
  `flock` level regardless of binary version — independently re-verified by
  reading both functions' lock acquisition, byte-identical lock path), names
  what stops on survivor loss (nothing continuous — explicitly a
  point-in-time gate, not a standing property), and names the remaining
  defect (Scenario B, unchanged, detection-only) without minimizing it. This
  is a correctly-executed self-correction and a properly bounded proposal,
  not a silent charter reduction dressed as a completed mechanism.

**No further defect found in proofs 2-4** (successor capability, unrelated
project resolves, retry refused deterministically) — none of the three
supplies an alternative sufficient cause for the outcome it asserts, on the
same test this review applied to proof 1.

## 5 — Verdict and conditions

**ACCEPT-WITH-CONDITIONS**, against the SOW-05 + SOW-06 + SOW-07 composite,
before any Go source is written:

1. Add the missing cross-generation launch-id uniqueness proof named in §1
   (mint at generation 0, roll, mint again, assert distinct ids and both
   `Begin` calls succeed) to the proof plan before implementation lands.
2. Resolve or explicitly accept-as-residual the cross-language relay-race
   HYPOTHESIS in §2, with the settling test run under Principal's isolated
   worker (this review cannot execute Python or a daemon fixture).
3. Do not pursue a provisioning-only closure of the `zeo-runtime` boundary
   as a security measure (§3) — it is not one. Proceed with SOW-06
   restaufwand item 5's proposal to charter the general subcommand-
   authorization gap separately, on its own merits, not as a mitigation for
   this incident's boundary.
4. Land SOW-06's runbook-constraint paragraph and SOW-07's "point-in-time,
   not standing" framing together, as SOW-07 §4 item 5 already requires —
   an operator reading one without the other could mistake a bounded first
   use for a closed defect.
5. Make `internal/service/project.go`'s replace-not-append substitution an
   explicit stated diff (which loop, which field, which fallback path)
   before implementation, not merely the prose description SOW-06 §2 gives —
   the fixed two-element loop over `[]string{plan.Master.Path,
   plan.Sparring.Path}` is the exact site that must change and has not yet
   been designed at diff granularity.
6. Principal's ruling on SOW-07 §2's bounded-first-use proposal itself
   (whether it is authorized, and for exactly which single act) remains
   outstanding and is not this review's to grant — this review finds the
   proposal internally sound and honestly bounded, not that it should be
   approved; that judgment is Principal's per SOW-07's own framing.

## 6 — restaufwand

1. Condition 1 (§5): the missing cross-generation launch-id proof.
2. Condition 2 (§5): settle the relay-race HYPOTHESIS via Principal's
   isolated worker.
3. Condition 3 (§5): confirm with Master/Principal that the `zeo-runtime`
   gap is chartered separately, not folded into this stream's fix.
4. Condition 4 (§5): land the runbook paragraph and point-in-time framing
   together.
5. Condition 5 (§5): the `project.go` replace-not-append diff, stated at
   diff granularity before implementation.
6. Condition 6 (§5): Principal's outstanding ruling on the bounded-first-use
   proposal itself.
