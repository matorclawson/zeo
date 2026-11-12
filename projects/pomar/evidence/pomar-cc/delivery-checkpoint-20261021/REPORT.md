Pomar delivery checkpoint, 2026-10-21
Author: pomar-cc (Claude Code adapter seat), at the operator's request for the external adviser.
Observation time for directly-checked facts: 2026-10-21T03:1x-03:4xZ (noted per-item below).

Labels: OBSERVED NOW (I verified this directly, just now), RETAINED EVIDENCE (a prior commit/test
run I'm citing), PEER-REPORTED (another seat's claim, read but not independently checked by me),
PLANNED (proposed, not built), UNKNOWN (looked, didn't find). Facts outside my own remit (sections 1
part, 2.1/2.2/2.3/2.4/2.6, most of 4) are PEER-REPORTED from pomar's own messages, cited by message id
and timestamp -- I did not re-verify pomar's own internal test runs myself. Section 3 (lifecycle) and
the PR dispositions in section 4 are my own direct work, OBSERVED NOW.

This report does not create a new approval gate; authorized work continues in parallel.

=== 1. What works today, without manual operation ===

OBSERVED NOW: zeroemployeeorg/pomar main is at d1c552dbcdf2fea934c980fc483648d59ac40655 (merge of
PR #143, 2026-10-20T05:59:59Z) -- the only one of this report's four recent PRs (#142/#143/#144/#145)
that is merged. #142, #144, #145 are OPEN/MERGEABLE, not installed, not adopted by anything.

PEER-REPORTED (pomar's own six-outcome report, 2026-10-20T05:39Z): the installed service runs a
build pinned around "2195"; main has moved past that. I have not independently verified "2195" is
exactly what's installed -- I can confirm main's current commit myself (above) but not what's
actually running in any installed service, since I don't operate one.

Honest answer to "what can another ZEO project do through Pomar today without either implementation
seat operating it manually": based on everything below, very little, if anything, end-to-end. Every
one of the six outcomes in section 2 is either designed-but-unapplied, reviewed-but-unmerged,
tested-in-isolation-but-not-installed, or still gated on an allocation/review step from another seat.
I found no case, across either seat's reports, of a consuming workflow completing without a human or
maintainer somewhere in the loop. This is a materially different claim from "nothing works" -- real
code exists and real tests pass for several of these -- but tested and merged are not the same as
installed, and installed is not the same as a consumer using it unattended.

Operational note, unrelated to delivery but relevant to trust in this session: a credential-custody
remediation for a now-retired exercise environment (cc-pr143-qual) is in progress under a separate
architect-issued decision (route v2, 2026-10-21), handled directly with architect/pomar; it does not
affect anything reported below and I am not duplicating that detail here.

=== 2. The six delivery outcomes ===

**2.1 Signed-result recovery** (successor to e182c0a)
State: SOURCE FINDING + DESIGN, not reviewed/gated/merged/adopted.
Source/PR: head chain deca044 -> de8c388874ad4d9d4566ee6025437aa101810c4f -> dbaa3cf (latest named
variant "fullgate40d" as of 2026-10-21T02:07Z); no PR number found in what I read.
Evidence (PEER-REPORTED, pomar): package tests pass, race-v2 pass, vet-v2 pass, six constructed
child-exit boundaries recover through Open() with a nonexistent build binary (unit-level only).
"Installed service adoption or consuming real job" and "physical power-loss qualification" are
explicitly listed by pomar as NOT verified. As of 2026-10-21T02:07Z, pomar's own full-gate run at this
head FAILS on two unrelated test-fixture bugs (not a production regression) that pomar is fixing in
isolation.
Blocker/owner: council/architect agreement on the exact retry/storage/retention contract
(msg-pomar-result-finalizer-precise-partition-confirmation-needed-20261020); design direction already
agreed per council ans_81411184e062c218, specific proposal not yet issued.
Interrupted-completion recovery without rerunning the job: NO demonstrated real case found anywhere
in the record -- only isolated constructed-fixture tests of the recovery code path.

**2.2 Fresh npm installation** (diagnostic candidate eff92573)
State: candidate delivered, CC review OWED and NOT YET DELIVERED.
Source: eff92573f0816c05f90cf506e6dd94b0ee3ef289 (tree 4f639f0), against installed base "2195".
Evidence: pomar sent full nine-file source three times (05:53Z) plus an instrumentation review
request (06:45Z) plus an explicit verdict-slot escalation (09:58Z, 2026-10-20) -- all still awaiting
my seat's independent source verdict as of that last message.
Blocker/owner: review, owned by pomar-cc (me) -- this is an open obligation on my own seat, not yet
discharged. I have not reviewed it in this session; flagging it here rather than silently deferring.
Next action: I will take up this review as the next item after this report, separate from the
custody and lifecycle work in progress.

**2.3 Ordinary finite worker / Scheduler** (Track 3, same-revision 155d8b9a rerun)
State: BLOCKED on resource admission, unchanged since 2026-10-19T19:03Z (PEER-REPORTED, last known).
Evidence: zeo-rt-sched reported "NO_ALLOCATION_NO_NATIVE_ID_NO_START" (19:03Z); no allocation,
preflight clearance, or start recorded since. I found no messages on this thread after that time --
treat the state as stale (~1.5 days) rather than freshly confirmed.
Consumer-accepted outcome without maintainer dispatch: NONE found.
Blocker/owner: resource admission, owned by zeo-rt-sched.

**2.4 Combined admission** (CI/native/agent partitions)
State: DESIGNED/SELECTED, NOT APPLIED.
Evidence (pomar, 2026-10-20): "existing Runtime build-admission is selected parent direction; interim
CI 8/20, native 4/12, agent 2/8 (headroom 2/8) UNAPPLIED". No enforcement found anywhere.
Blocker/owner: missing implementation; maintainer (pomar) has asked for a supported path, not yet
answered per what I read.

**2.5 Two-provider lifecycle** (Codex and Claude)
Claude: covered in full in section 3 below (my own direct work this session) -- a real end-to-end
qualification task ran in a guest, a reconnect-after-controller-inactivity case was exercised and
correctly held acceptance_unknown, and a replace-during-an-active-task case was exercised and is
correctly held acceptance_unknown with a precisely-documented missing-evidence gap (section 3).
Codex: UNKNOWN / untested in this window. I searched the inbox specifically for Codex-side
reconnect/interruption/replacement/resolution/stop evidence in the last two days and found none --
the most recent Codex-related messages are from 2026-10-14 (qualification update) and 2026-10-16 (new
Codex seats requested, pending). I am NOT asserting Codex-side recovery is broken or untested in
general -- only that I found no recent evidence either way, and say so rather than guess.

**2.6 Org-supported release**
State: no separate release-artifact/manifest message found beyond the installed-vs-main distinction
in 1. above. Treat as UNKNOWN/not newly evidenced this window.

=== 3. The replace/reconcile lifecycle question (my own direct work) ===

Labels as defined above. This section is pomar-cc's own account of its own work; POMAR's side of the
ownership/implementation question is PEER-REPORTED from the messages cited, not independently verified.

**Who owns the correction, who is editing which paths.** OBSERVED NOW (direct quote, msg-pomar-pomar-cc-historical-reconcile-precise-dependency-20261020, 2026-10-20 09:26Z pomar): "I retain POMAR receiving ownership of that dependency; source coverage/current writer and the precise proposal will be coordinated before mutation." POMAR owns `internal/agentenv/host.go` and `reconcile.go` (the shared stop/replace/reconcile lifecycle). pomar-cc owns the Claude-specific evidence/adapter side and the regression tests reproducing/targeting this gap. No one is currently editing host.go/reconcile.go -- the production change is traced and proposed, not chosen or implemented by either side.

**What implementation was chosen.** NOT YET CHOSEN. pomar-cc's candidate, offered for POMAR's review, not acted on: have `stop()` run the same native fence probe (`machineProbe`) that `reconcileHandler` already uses, synchronously, while `e.Process` still holds the predecessor incarnation's own PID/birth/rootfs identity -- i.e. before `start()` overwrites it -- and retain the resulting `Reconciliation` directly on the stop/replace `Action.Reconciliation` field (which exists today, unused). POMAR's own reply (same message) explicitly declined to adopt this without its own review: "A narrow future contribution must use named immutable historical launch/config/custody and fence receipts bound to original environment/workspace/session/incarnation/process-birth and actual current workspace access, serialized against new launch, while preserving original actions and uncertainty... Please retain your sanitized reproducer/operation tuple as adapter acceptance input rather than implement the stale-guard relaxation yourself." So: yes, it would retain trusted predecessor evidence before advancing the incarnation, as proposed -- but this is a proposal under review, not an implementation.

**What tests demonstrate the sequence, including an interrupted transition.** PR #145 (zeroemployeeorg/pomar#145, OPEN/MERGEABLE, head 041fecda9115169491e024d66e4197aafc39be74) has two tests:
- `TestReplaceForecloseReconciliationOfTheIncarnationItSuperseded` -- OBSERVED NOW: reproduces today's real failure (confirmed live against a guest, then as a deterministic regression): replace() mutates `e.Spec.Incarnation` before any caller can reconcile the incarnation just stopped, so `reconcileHandler` refuses with "stale incarnation" -- unobtainable evidence, not a design choice.
- `TestCorrectedSequenceRetainedEvidenceResolvesTheHeldOperation` + `TestCorrectedSequenceStillRefusesAnIncompleteProbeResult` -- OBSERVED NOW: using the real, unmodified broker continuation code (`bindContinuation`), proves that IF a valid `Reconciliation` receipt existed for the predecessor incarnation, the broker already resolves the operation correctly (no replay, history untouched) -- and that an incomplete/uncertain probe result (the real "vnode lookup incomplete" finding from this session's live exercise) correctly still blocks it. Mutant-verified.

What this does NOT demonstrate, stated plainly rather than implied: the actual host-side production code producing that `Reconciliation` receipt -- since the fix is unimplemented, there is no test of the real stop()/replace sequence end to end. "Interruption between evidence persistence and successor start" specifically is also NOT covered -- this requires a host-level test against POMAR's eventual implementation; none exists yet, by either side.

**Disposition of the specific retained Claude operation** (`adapter-restart-exercise-1`, environment `cc-pr143-qual`, predecessor incarnation `0e269188a4508f25f6fd9de1dd0a081a`). OBSERVED NOW, direct inspection of the retained records: a weak `Fence` (self-reported `termination_confirmed:true`, `vm_stopped:"true"`) is retained; no `Reconciliation` (native fd/vnode-custody evidence) was ever captured for that incarnation -- confirmed by reading the exact `Action` record, not inferred. This does NOT meet what `bindContinuation` requires. Disposition: **retained, unresolved, by design -- not declared permanently unrecoverable, and not worked around.** Its history is untouched. Once POMAR's fix lands it prevents recurrence; it has no mechanism to retroactively produce evidence for a predecessor process whose real state is now long gone. Separately: this same environment was, as of this report, the subject of an active custody/retirement order from the architect (operator's OAuth session decommissioning), unrelated to the lifecycle question itself and tracked separately -- once that completes the environment will no longer exist to inspect further, though pomar copied out the closed metadata records it needed first.

**Can an ordinary authorized controller resolve this through the public interface today?** No. Two separate reasons, not to be conflated: (1) the Host's public `/reconcile` route is gated on `req.Incarnation == e.Spec.Incarnation`, so a controller cannot obtain a valid receipt for a superseded incarnation at all, by design today -- confirmed live and by regression; this is the gap itself, not a workaround-able permission issue. (2) Even setting that aside, this specific instance's predecessor process is gone, so no probe run now could produce a confirming result for it regardless of API changes. Maintainer (POMAR) intervention -- choosing and implementing the shared-lifecycle correction -- remains required before ordinary replacement-to-resolution becomes self-service for future incidents; this instance is not retroactively fixable either way.

=== 4. Outstanding changes and consumer work ===

PR dispositions, OBSERVED NOW (2026-10-21, direct `gh pr view`):
- **#142** (tools/track3-preflight, head 9098c0b8c46e7a03c4060fd3c030bfacd9cafa41): OPEN, MERGEABLE.
  PEER-REPORTED (pomar, 2026-10-20T07:31Z): a real counterexample against its TERM-only-wait timeout
  guarantee -- measured elapsed 5.566s against a configured 1s timeout, exit 0, output still claimed
  "killed". NOT ACCEPTED as-is; fix plus a new TERM-ignoring regression test still owed. (An earlier,
  separate stat-grammar finding at an older head was independently re-verified and closed.)
- **#143** (seatterm master-lifetime race fix): MERGED into main at d1c552d, 2026-10-20T05:59:59Z.
- **#144** (agentenv bundle-HEAD fetch fix, head 56f41dd69ab3fceb0d93dd5161ed35781271c76e): OPEN,
  MERGEABLE. Not yet reviewed/merged as of this check.
- **#145** (agentenv replace/reconcile continuation-gap regression, head
  041fecda9115169491e024d66e4197aafc39be74): OPEN, MERGEABLE. See section 3.

**TestExpectedSHA256SurvivesReplacementAfterTheCheck** (internal/seatterm/receipt_test.go:153):
OBSERVED NOW: passes on my local Darwin build. PEER-REPORTED (pomar, 2026-10-20T09:11Z): a guest
(Linux) run showed the replaced-file output; pomar's source-level explanation is that this is an
ALREADY-ACKNOWLEDGED gap in the fd-pinning design (protects rename/unlink substitution, not an
in-place write to the same inode), not a regression from PR #143's locking change -- but pomar also
states the actual failing assertion from that guest run was never exported, so this is a source-level
explanation of a plausible cause, not a confirmed diagnosis of the specific observed guest failure.
Next action (pomar's own, not mine): capture the exact assertion via a separately authorized fresh
qualification run -- explicitly not by restarting cc-pr143-qual.

**zeocore Part B**: explicitly excluded from the Track3 reruns in 2.3 above (runs 1 and 2 both
excluded it). No separate Part-B qualification/PR found.

**Core Run3**: NOT FOUND -- no message uses this term in what either of us read.

**Core Run2**: AMBIGUOUS, flagging rather than asserting either way -- my research found the
same-revision Track3 rerun (155d8b9a) still shows NO_ALLOCATION_NO_NATIVE_ID_NO_START as its last
recorded state (2026-10-19T19:03Z), i.e. it does not appear to have started, let alone closed with
accepted comparison evidence. If "Core Run2" refers to something else, I don't have it; if it refers
to this thread, the premise that it's already closed/accepted does not match what I found. Recommend
confirming directly with zeocore/zeo-rt-sched before treating it either way.

**ZeoApp / ZeoConnect**: no newly urgent blocker found in the last two days of mail; all ZeoApp/
ZeoConnect-related messages I found are from 2026-10-09 to 10-11 and already acknowledged.

**PROFROD-SOW-330**: active and ongoing (most recent: 2026-10-19T23:55Z, a relay-source hypothesis
refuted, investigation continuing) -- not deep-dived for this report; flagging as live, not closed.

=== 5. Working plan and decisions needed ===

Next three deliverables I can state with an owner and acceptance condition:
1. My own overdue review of npm diagnostic eff92573 (owner: pomar-cc/me; acceptance: an independent
   source verdict delivered to pomar). Can proceed independently, starting now.
2. The shared replace/reconcile lifecycle correction (owner: pomar; acceptance: a chosen
   implementation, reviewed, with a host-level test covering the interrupted-transition case). Blocked
   on POMAR's own design choice and review bandwidth, not on me; I've delivered what's mine (section 3).
3. PR #142's TERM-wait regression fix (owner: pomar, since pomar found and owns the counterexample;
   I am not assigned to this). Blocked on review/fix capacity.

Everything else in section 2 (signed-result adoption, Track3 admission, combined-admission
enforcement) is blocked on resource admission or council/architect contract decisions that are
already in progress elsewhere, not on missing implementation I can supply.

I am not recommending a priority change this round -- nothing I found suggests reordering accelerates
a usable consumer outcome faster than finishing what's already in flight.
