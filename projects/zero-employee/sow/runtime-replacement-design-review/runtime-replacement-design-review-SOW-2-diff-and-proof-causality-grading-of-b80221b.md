---
sow: runtime-replacement-design-review
n: 2
schema_rev: 17
project: zero-employee
genre: sow
status: RULING-REQUESTED
lifecycle: ESCALATION
created: '2026-09-10'
updated: '2026-09-10'
supersedes: runtime-replacement-design-review-SOW-1-independent-review-of-sow05-sow06-sow07-composite.md
restaufwand: 4
done_when: "Master/Principal accepts or rejects this grading of candidate b80221b, and the one new finding (OrphanedSeatReplacements is a structural, not a hazard-specific, detector) is either accepted as a named operator-facing limitation or answered with a code change - grep ruling/ or a coordinator message for a verdict citing this SOW's n is the stopping predicate"
binds: [operator-runtime-restoration]
requested_by: "Master zeoruntime-master-g5 directive: grade the FINAL DIFF and PROOF CAUSALITY of runtime-seat-replacement's implementation candidate once returned, per the same adversarial charter as SOW-1, with three specific instructions - verify Scenario A/B causality and the Edge-1 gap closure, grade the real old-35b7d99f binary's use (no imitation, fail-closed, verified identity) against a supplied sha256 and vcs.revision, and hunt the replacement proofs for the same presence-versus-behavior shape Principal found in the native unit's disabled-marker precondition"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: 819ea4250e6a6b56b32baa4e12d97be51ae4d76a
last_head_work_repo: b80221bd309edb85f36b235cea42dcde79d2255c
issue_first: true
ledger:
  - claim: independent-review-not-a-sparring-verdict
    state: FINDING
    commit: none
    check: "none - carried forward unchanged from SOW-1. This grading is authored by runtime-replacement-design-review, credits no part of it to the retired Runtime Sparring (zeoruntime-sparring-g5), per RULING-361 line 7 ('resolve before spawn')."
    gate: "none - identity/attribution statement"
  - claim: final-diff-matches-the-accepted-design-with-one-documented-positive-refinement-and-two-named-minor-drifts
    state: FINDING
    commit: none
    check: "read the full diff 706d3d8..b80221b (9 files, 1079+/477-) against SOW-05/06/07's text, file by file. project_generation.go: latestProjectGeneration read line-for-line against the pre-feature body I read from 273dd90 in SOW-1 - byte-identical, confirmed by my own re-read not the author's diff description. seat_replacement.go/seat_replacement_provision.go implement the single present-or-absent artifact, the generation-unconditional console id, the ConsoleProject validated-lookup fallback, exactly as designed. POSITIVE REFINEMENT, not a drift: advanceGeneration's new extension validates the SUCCESSOR's own retirement state (via CurrentSeatReplacement + replacedSeatSpec) rather than SOW-05 s3's literal proposal (blanket-refuse while ANY replacement record exists) - the implemented version is MORE correct, since it lets AdvanceGeneration proceed normally once a successor is itself properly retired, which SOW-05's literal text would have permanently forbidden; the code comment states this tradeoff honestly ('a single extension serves two purposes at once, not two separate mechanisms'). MINOR DRIFT 1: SOW-07 s1's Scenario A control was specified as 'two original seats, one alive, one retired, no ledger anywhere'; the actual control fixture (projectFixture + Install + Provision only, read in project_test.go:11-25) never runs Begin/Activate/Retire on either seat, so both specs are activation.intent_missing rather than one Activated/one Retired. This still discriminates the claim under test (old-35's refusal is not caused by ledger awareness) because both conditions hit the identical `err != nil || event.State != Retired` disjunction in advanceGeneration and return the byte-identical error string regardless of which disjunct fires - but it is a looser match to the fixture SOW-07 promised, and a tighter control (matching seat liveness exactly, varying only the ledger) remains buildable and would close even the theoretical objection. MINOR DRIFT 2 (labeling only): the shared test fixture fixes replacedTarget=master/replacedSurvivor=sparring for every test including the two old-binary proofs, the OPPOSITE assignment from SOW-07 s1's prose (Master survives, Sparring is replaced) - functionally inert, independently confirmed in SOW-1 s4 that the refusal mechanism is order-independent regardless of which seat occupies which role, but worth naming so a future reader does not mistake the code's convention for a contradiction of the design text."
    gate: "full-file reads of project_generation.go, seat_replacement.go, seat_replacement_provision.go, project.go, project_relay.go, cmd/zeo/project.go, internal/service/project.go and both test files at work_repo b80221b; diffed by eye against SOW-05/06/07's prose; no execution"
  - claim: proof-causality-scenario-a-and-b-independently-re-verified-sound-edge1-gap-closed-with-the-right-mechanism
    state: FINDING
    commit: none
    check: "legacy_reader_proof_test.go read in full. Scenario A (TestOldBinaryScenarioARefusesOnSurvivorLivenessNotLedgerAwareness): runs the real binary against the replaced fixture AND a second, separately-built control fixture, asserts the IDENTICAL error substring (project.previous_generation_not_retired) in both - the discriminating-control requirement from SOW-07 s1 is present and does what it claims, modulo the drift named above. Scenario B (TestOldBinaryScenarioBAdvancesBlindAndDetectionCatchesIt): retires BOTH original identities in a disposable fixture (never the real live Master, confirmed by reading replacementFixture's self-contained /bin/sleep child-process pattern, RULING-435-conformant), asserts the real binary's rotate SUCCEEDS and Generation moves, THEN as a SEPARATE, independently-failing assertion that OrphanedSeatReplacements finds the SPECIFIC record (seat==master AND ConsoleID==replacement.ConsoleID, not merely a non-empty list) - the required TWO assertions, confirmed present and precise, not one. Edge-1 gap (TestReplaceSeatIdentityCrossGenerationIdsAreDistinctAndBothBoot, seat_replacement_test.go:476-541): drives a REAL AdvanceGeneration between two replacements of the same seat and calls activation.Begin directly on the second successor's own intent, asserting no activation.intent_conflict - this exercises the ACTUAL mechanism (Store.Begin's existing-ID collision path) that was the site of the original defect, not a weaker string-inequality check on the ids alone. This closes the gap named in SOW-1 s1 with the right instrument, and the comment immediately above the test credits the independent reviewer by name."
    gate: "full read of legacy_reader_proof_test.go and seat_replacement_test.go lines 401-541 at work_repo b80221b; no execution, no go test run"
  - claim: real-old-binary-usage-passes-all-three-required-criteria-verified-against-master-supplied-identity
    state: FINDING
    commit: none
    check: "legacyBinary() (legacy_reader_proof_test.go:41-66) checked against Master's three criteria one by one. NO IMITATION: the function's sole path to the old reader is os.Getenv + exec.Command/CombinedOutput against a real binary path; no hand-written stand-in for latestProjectGeneration or advanceGeneration exists anywhere in this file or package. FAIL-CLOSED: `if path == \"\" { t.Fatalf(...) }` - t.Fatalf, never t.Skip, confirmed by reading the literal line; the file's own build tag (//go:build legacy_reader_proof) structurally excludes it from every ordinary go test/make verify run, which is a tooling guarantee not a promise. INSTRUMENT IDENTITY: sha256.Sum256 of the file bytes compared against the literal constant d5c1cfe7861bd906a1399cd5cdd763f4ed0591bd575e274301154240102a4843 - checked character-for-character against Master's message and it is an exact match; `go version -m` output checked for vcs.revision=35b7d99f29d065c33f9df055dfa4d5051e94f57b (exact match to the commit this whole review chain has read old bytes from since SOW-1) AND vcs.modified=false via a compiled regexp - all three checks run inside legacyBinary(t) as preconditions before the path is ever returned to a caller, so a stale, rebuilt or wrong-revision artifact fails the test before either proof scenario runs a single command."
    gate: "read of legacy_reader_proof_test.go:1-66 at work_repo b80221b, byte-for-byte comparison of the embedded sha256/revision constants against the literal strings in Master's task message; no execution"
  - claim: exclusive-seats-hypothesis-refined-correctly-by-the-owner-independently-reverified-still-open-by-execution
    state: FINDING
    commit: none
    check: "SOW-08 s3 (org@819ea425) sharpened my SOW-1 s2 HYPOTHESIS with two claims I had not made: workspace.py's create() cannot be a seat-replacement successor's registration path (structurally requires the destination NOT exist - `if dest.exists(): raise WorkspaceError`, confirmed at src/zero_employee/workspace.py:51, and a successor always reuses an existing allocation), and the actual path is cli.py's standalone `relay register` subcommand (confirmed at src/zero_employee/cli.py:~3370, a thin call into relay_mod.register with no retry). Both claims independently re-verified against the actual files this round, not accepted on the SOW's word. The underlying race (register()'s EXCLUSIVE_SEATS peer filter reads only `status`, never `last_heartbeat` staleness, against the same on-disk directory the Go side reconciles on a 10-second ticker) remains UNRESOLVED BY EXECUTION - no Python file changed in this diff, and none of the four go test commands named in SOW-08 s6 exercise it. This is correctly scoped, not a drift: the fix (or the proof that no fix is needed) requires either a Python-side code change outside this stream's declared files, or an execution-based race reproduction outside this review's charter - both are named as open in SOW-08's own restaufwand and I concur they belong to Principal's isolated worker or a separate owning stream, not to a second design round."
    gate: "read of src/zero_employee/workspace.py:1-70 and src/zero_employee/cli.py:3340-3400 at work_repo b80221b, independent of SOW-08's own citations; no execution"
  - claim: orphanedseatreplacements-is-a-structural-presence-detector-not-a-runtime-hazard-detector-the-pattern-master-asked-to-hunt-for-found
    state: FINDING
    commit: none
    check: "OrphanedSeatReplacements (seat_replacement.go) reports a finding whenever a SeatReplacementRecord FILE exists in a generation older than Plan.Generation - a pure structural/file-existence fact, checked against nothing about the successor's actual current runtime state. Proven by the tests THEMSELVES, not by reading the doc comment alone: TestOrphanedSeatReplacementsDetectsGenerationMismatch (seat_replacement_test.go:401-426) constructs the BENIGN case - the successor is properly booted, activated AND RETIRED (bootAndRetire) before AdvanceGeneration ever runs - and asserts OrphanedSeatReplacements STILL reports exactly one finding for it; TestOldBinaryScenarioBAdvancesBlindAndDetectionCatchesIt constructs the ACTUAL HAZARD - the successor is left ALIVE, unretired, unaware - and asserts the identical shape of finding (same fields, same mechanism). Both tests pass through the SAME code path and produce a structurally indistinguishable result. The function's own doc comment and SOW-06's runbook paragraph both frame this capability in hazard language ('the signature of an old-writer pair advance having run', 'silently invalidating the replacement') that the mechanism itself cannot support: an operator reading zeo project status's orphan list cannot tell, from that list alone, a properly-resolved historical replacement (zero risk) from an unretired successor an old binary just wrote past (the live incident SOW-05 s3 named). This is the exact presence-versus-behavior shape Principal found in the native unit's disabled-marker precondition, located this round in the replacement proofs as Master's message asked: a check that grades a FILE (does a replacement record exist in an old generation) where the operationally relevant claim is about RUNTIME STATE (is the successor this record names still running, unaware, un-reconciled). PROPOSED, NOT IMPLEMENTED: OrphanedSeatReplacements (or its projectStatus-surfaced consumer) should additionally query the successor's OWN terminal-activation state for each finding - Retired means benign history, anything else (Activated/ProviderStarted/absent-with-a-live-binding) is the live signature SOW-05 s3 actually named - so the two cases are distinguishable at the surface an operator actually reads, not only in a reviewer's trace of the source."
    gate: "read of seat_replacement.go's OrphanedSeatReplacements and both citing tests (seat_replacement_test.go:401-426, legacy_reader_proof_test.go's Scenario B) at work_repo b80221b, cross-referencing that both tests assert the same finding shape from opposite underlying conditions; no execution"
---

# SOW-2 — Grading the final diff and proof causality of implementation candidate `b80221b`

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** RULING-REQUESTED (lifecycle: ESCALATION)

Supersedes SOW-1 (append-don't-revert). **This is still not a Sparring
verdict** — see SOW-1 s0, unchanged, RULING-361 cited there and not
re-litigated here.

## 0 — Scope of this round

Master's coordinator message, received mid-session, ended the design-only
hold and commissioned a second, distinct grading task: the FINAL DIFF against
the design this stream accepted in SOW-1, and PROOF CAUSALITY for each
proof — does the asserted result have exactly one possible cause, or does the
fixture supply an alternative sufficient one. By the time this task was
picked up, the owner had already committed the candidate
(`b80221bd309edb85f36b235cea42dcde79d2255c`, `runtime-seat-replacement`
SOW-08, `org@819ea425`) — this round grades that exact commit, independently,
rather than SOW-08's own account of it.

**Verdict: the candidate holds.** Every property SOW-1 conditioned acceptance
on is either shipped correctly or correctly left open with an honest,
scoped reason. One new finding (§4 below) answers Master's "hunt the
replacement proofs for the same shape" instruction directly, and it is real.

## 1 — The diff against the design (§ledger claim 2)

Read the full `706d3d8..b80221b` diff (9 files) against SOW-05/06/07's text.
`latestProjectGeneration` is genuinely byte-identical to the pre-feature
function this stream itself read from `273dd90` in SOW-1 — re-verified this
round by direct comparison, not by trusting the commit message's own claim
of byte-identity. The sibling ledger, the generation-unconditional console
id, and the validated-lookup `ConsoleProject` fallback all match the settled
design.

**One positive refinement, named because an unexplained improvement is as
worth flagging as an unexplained regression:** `advanceGeneration`'s new
extension checks the successor's OWN retirement state rather than SOW-05
§3's literal "refuse unconditionally while any replacement record exists."
The shipped version is strictly better — SOW-05's literal text would have
permanently blocked ever rotating a project again after a single
replacement, even once the successor is properly retired through the
ordinary lifecycle. The code's own comment states this honestly as one
mechanism serving two purposes, not a silent deviation.

**Two minor, non-blocking drifts**, both detailed in the ledger claim above:
Scenario A's control fixture is looser than SOW-07 promised (never-launched
on both seats, rather than one-alive-one-retired), though it still
discriminates the claim under test because the refusing code path and error
string are identical either way; and the shared fixture's
replacedTarget/replacedSurvivor assignment is the mirror image of SOW-07's
own prose (Master replaced, Sparring survives, instead of the reverse) —
functionally inert per SOW-1's own order-independence finding, but worth
naming so it is a documented convention and not a silent contradiction.

## 2 — Proof causality (§ledger claim 3)

Both required scenarios were re-derived against the actual test source, not
accepted from SOW-08's description:

- **Scenario A** carries its control case and asserts the identical refusal
  string in both the replaced and the control fixture — the causal isolation
  SOW-07 designed is present in the code, not only in the prose.
- **Scenario B** demonstrates the hazard occurring (real binary advances,
  Generation moves) as one assertion, then detection catching it (the
  specific record, matched by seat and console id, not a bare non-empty
  list) as a second, independently-failing assertion.
- **The Edge-1 cross-generation gap** this stream named in SOW-1 is closed
  with the right instrument: the test calls `activation.Begin` directly on
  the second successor's real intent and asserts no
  `activation.intent_conflict`, exercising the exact mechanism that was the
  site of the original defect rather than a weaker id-string-inequality
  check.

## 3 — The real old binary's use (§ledger claim 4)

All three of Master's criteria are met, verified against the literal source
rather than the SOW's summary of it: no hand-written stand-in exists
anywhere in the file (every proof shells out to a real binary path);
`legacyBinary(t)` fails with `t.Fatalf` — never skips — when the environment
variable is unset; and the sha256 (`d5c1cfe7...4843`) and `vcs.revision`
(`35b7d99f...`) constants embedded in the test were checked character-for-
character against Master's task message and match exactly, with
`vcs.modified=false` also asserted via a compiled regexp before the binary's
path is ever handed to a proof.

## 4 — The pattern Master asked this review to hunt for, found

Master's note on the native side asked this stream to carry the
presence-versus-behavior pattern into its own scope: "any check that grades
a file where the claim is about runtime state." `OrphanedSeatReplacements`
is exactly that shape. It reports a finding purely from a replacement
record's existence in an older generation directory — a structural fact —
and the two tests that exercise it prove, by their own construction, that it
cannot tell a properly-resolved historical replacement (the successor was
retired first, through the ordinary lifecycle, before a normal rotation
happened — zero risk) apart from an unretired successor an old binary just
wrote past while unaware it existed (the live hazard this whole design
exists to detect). Both produce the identical finding shape through the
identical mechanism. An operator reading `zeo project status`'s orphan list
cannot distinguish the fire from the fire drill from that surface alone.

This is not a defect in what was asked for — detection, not prevention, was
always the stated scope (SOW-05 §3) — but the detector's own naming and the
runbook language built around it ("silently invalidating the replacement")
promise more discriminating power than the mechanism has. The fix is
additive and does not require redesigning the ledger: query the named
successor's own terminal-activation state for each orphan found — `Retired`
is benign history, anything else is the live signature actually worth an
operator's attention.

## 5 — Verdict

**ACCEPT** candidate `b80221b` against the design this stream conditioned
acceptance on in SOW-1. Outstanding, none of them blocking further
implementation:

1. Tighten Scenario A's control fixture to match one-alive/one-retired, per
   §1, so the causal isolation is exact rather than sufficient-but-loose.
2. `OrphanedSeatReplacements` should additionally check the successor's own
   terminal-activation state per finding, per §4, so the operator-facing
   surface can distinguish resolved history from a live, uncoordinated
   hazard.
3. The `EXCLUSIVE_SEATS` race remains open by execution, correctly scoped
   outside this stream and this review — owed to whoever owns
   `src/zero_employee/relay.py` or to Principal's isolated worker, not to a
   third design round.
4. Every proof in `legacy_reader_proof_test.go` and the ordinary
   `internal/terminalactivation` suite remains **unexecuted** by any party
   as of this SOW — this review's own charter bars running them, and SOW-08
   §5 correctly names all four as owed to Principal's isolated worker. This
   grading is of the proofs' construction and causality, not of a passing
   run, because no run has happened yet.

## 6 — restaufwand

1. Item 1 above (tighten the Scenario A control).
2. Item 2 above (successor-state check inside `OrphanedSeatReplacements` or
   its status surface).
3. Principal's isolated worker actually running the four commands SOW-08 §6
   names, against this exact hash.
4. The `EXCLUSIVE_SEATS` fix or an accepted operational workaround, owned
   outside this stream.
