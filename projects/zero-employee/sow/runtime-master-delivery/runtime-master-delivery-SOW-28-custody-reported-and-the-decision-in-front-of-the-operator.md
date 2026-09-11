---
sow: runtime-master-delivery
project: zero-employee
n: 28
rev: a
schema_rev: 17
created: 2026-09-11
updated: 2026-09-11
supersedes: 27
status: HELD
lifecycle: DECISION-RECORD
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_head_sow_repo: 6a67414d8e41c358da316ef93fee4491fe1dd17a
last_head_work_repo: 7330b7b9458fc14e4501b363183b7b1bb3a871bb
last_host: rodrivera
issue_first: true
requested_by: "Master checkpoint at a committed pause, corr_runtime-recovery-20260910, all five seats at rest"
restaufwand: 5
done_when: "A resuming Master can see that custody has reported and did not come back clean, exactly what decision is in front of the operator with both sides stated, what unblocks each of the five held seats, and every ruling issued with its ground."
ledger:
  - claim: custody-reported-and-did-not-come-back-clean
    state: FINDING
    commit: self
    gate: "runtime-test-isolation-and-gate-contract SOW-01, attribution separated from disposition throughout"
    check: "THE BLOCKER ON THE RECOVERY HAS CLEARED IN THE SENSE THAT THE AUDIT REPORTED, AND NOT IN THE SENSE THAT IT REPORTED CLEAN. Three contamination events across TWO routes. Three of four rows attributed to specific mint sites. The complete write surface of one escaped run enumerated per undo site, every predicted write present and every predicted non-write absent. test-1 is ATTRIBUTED TO NO ACT - absent from the repo, every worktree, both rollouts, non-self transcripts, shell history and runtime state - with only a structurally inferred route, and ROUTE IS NOT ACT. It is ALSO THE ONLY CONTAMINATED ROW STILL active WITH workspace-write. Unknown AND live."
  - claim: the-decision-now-in-front-of-the-operator
    state: BLOCKED
    commit: self
    gate: "none - the operator's, and stated with both sides rather than recommended into"
    check: "none - authorization. PROCEED with register-then-promote superseding p-second while an unattributable still-active row sits in the same registry, OR RESOLVE test-1 FIRST. FOR PROCEEDING: the recovery satisfies all four prohibitions BY CONSTRUCTION, since promote structurally derives the successor's address block from an already-registered real instance row rather than caller-supplied values and requires supersedes_instance_id to name the current decider; and test-1 may be genuinely UNKNOWABLE rather than merely unknown, in which case waiting for certainty becomes a permanent hold. FOR WAITING: a real Principal landing into a registry we can account for only in the parts we could explain is provably clean only in those parts. MASTER'S READ IS RECORDED AND MASTER IS NOT DECIDING IT - the live hold including authority custody is the operator's."
  - claim: five-seats-at-rest-with-what-unblocks-each
    state: HELD
    commit: self
    gate: "none - enumeration"
    check: "none - status. runtime-test-isolation-and-gate-contract: Phase 1 closed by CI-49, CI-50, CI-51; Phase 2 delivered; HELD on the Principal for the relay_root precedence decision, packet at SOW-04. runtime-ownership-release: falsification, design, implementation compiling clean, nine tests authored with NOTHING claimed about outcome; HELD on CI's verdict at q12 and on q4 and q6 with their owners. runtime-bridge-supervisor: invariant 4 wired, unreadable-record refusal class added, q37 deferred on stacking grounds; HELD awaiting root's isolated CI against 22b62bd WITH THE TRUE VALID BASELINE, still owed. runtime-unattended-bridge: internal/outcomes at 7330b7b with the consumer's four points closed; working the LastKnownAsOf semantics question and then the six named-open integrations. runtime-principal-definition: harness-v4 passed CI-45 at 35+7; recovery packet unblocked and held solely on the custody disposition above."
  - claim: rulings-issued-with-their-grounds
    state: FINDING
    commit: self
    gate: "none - rulings, each recorded with what it was decided on"
    check: "none. q33 production issuer: option A REJECTED after Master read internal/service/operator.go itself - change.authorize is a document-change review end to end, and an effect grant is not one; option B the target; sequencing Master's; class stays UNAVAILABLE meanwhile and the honest refusal IS the correct behaviour. q4 relay_root precedence: SILENCE ruled out, precedence NOT prejudged, then WIDENED after the stream proved a second substitution at cli.py:3396 that Master's scoping had missed. q5 hook allocation: Allocation 1 kept, because Allocation 3 would have missed the Go test that caused RULING-435 and Allocation 2 manufactures bypass pressure. q8 and q10: record-id traversal folded in, read path folded in on the stream's own asking. q9: work-repo COMMITS permitted, PUSHES frozen - an ambiguity Master created and resolved. q11: go build authorized as COMPILATION, not execution. q12: tests authored as source for CI, outcome unclaimed."
  - claim: the-instrument-was-honest-the-caption-lied
    state: FINDING
    commit: self
    gate: "none - the unifying reading of six measured instances"
    check: "none - doctrine proposed from evidence. SIX INSTANCES THIS CORRELATION, ACROSS FOUR SEATS: a REFUSED return read as nothing-written while bytes were already on disk at work.go:127; a red pytest gate read as flaky while it wrote live authority state; a timed-out push read as failed that had in fact landed; four ENOENTs on ephemeral sockets read by Master as a broken bridge; an EXIT= line beside an unexpanded PIPESTATUS read as a pass; a gofmt -l that printed a filename captioned as empty-means-formatted. IN EVERY CASE THE INSTRUMENT REPORTED CORRECTLY AND THE CAPTION ASSERTED THE OPPOSITE. The peer Application Master supplied the generalization and the counter-direction: A TRANSPORT RESULT IS A CLAIM ABOUT THE TRANSPORT, NOT ABOUT THE WORLD - it held a success false that had delivered, the mirror of Master's over-read negative."
  - claim: repairing-at-the-call-site-instead-of-the-contract
    state: FINDING
    commit: self
    gate: "three-row table filed at runtime-test-isolation-and-gate-contract SOW-04 section 1"
    check: "THE DEFECT CLASS IS NOT CARELESSNESS. Every instance was competent work by someone paying attention. _discover_root's walk-up cured a path building org-master/org-master with globs empty and no error, and created a silent cwd substitution for an explicit --root. The 2026-09-09 isolation guard cured pytest inheriting a live root, and took the function-scoped monkeypatch so it shared an undo table with its own subject. Master's own normcase order would have closed NOTHING on POSIX while a commit message said it had. Recorded as ADJACENT rather than a fourth row: the Go filteredEnviron hardening created no new silence but created THE IMPRESSION THE DEFECT WAS HANDLED - one caller protected, contract untouched, which is what made the fixture and the hook the second and third guards on it. RULING-435 section 1 said this at the test layer; this is the same sentence at the API layer. THE TABLE HAS AN OPEN ROW."
  - claim: masters-own-errors-this-round
    state: FINDING
    commit: self
    gate: "each corrected by a seat or a peer before it cost anything"
    check: "FOUR, all the same shape as the correlation's earlier ledger. ONE: a blanket push freeze generalized from ONE defective hook, which would have frozen the org's whole governance record - narrowed only after reading both hook trees in full. TWO: four ENOENTs filed as duplex failure of an installed bridge, retracted in SOW-25 rather than edited away. THREE: ordering a normcase hardening that is the IDENTITY FUNCTION ON POSIX - the comment-outruns-code defect ordered as the fix for the comment-outruns-code defect, caught by the stream's A/A differential BEFORE execution. FOUR: q4 scoped to relay_root alone, which would have RELOCATED the contamination into the org corpus rather than preventing it, plus a conflict predicate that would have refused every managed-console call because two config fields are EXPECTED to differ. Separately, a paraphrase of a cross-stream contract DRIFTED and was corrected by the seat that read the original. EVERY ONE WAS CAUGHT BY A SEAT OR A PEER READING BYTES MASTER HAD ONLY READ ABOUT."
  - claim: holds-unchanged
    state: HELD
    commit: self
    gate: "none - standing"
    check: "none - authorization. Live daemon, persistence, launch, install, external publication and authority custody all held. Runtime work-repo commits permitted, runtime work-repo pushes frozen. Sows-repo governance pushes permitted through the verified gate, never --no-verify, and Master publishes because RULING-007 makes a stream MECHANICALLY unable to - the designed path, not a workaround. No zeo relay and no zeo seat from any seat, with or without an explicit --root, until the precedence fix lands and is re-verified by reading it. src/zero_employee/relay.py remains STAGED, known-wrong and unremovable in the work-repo index; Master did NOT perform the removal its owner was refused. Nothing deleted, no register, no promote, no guessed recipient, no permission configuration touched."
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** HELD

# SOW-28 — Custody reported, and what is now in front of the operator

## 1. The state in one paragraph

The defect that wrote a fixture Principal into the live authority registry is fixed and
proven against the original reproduction, the full suite under an outer sentinel, and
the hook contract behaviourally. A second contamination route was found that neither fix
closes, contained by instruction, and designed against — that design is with the
Principal. The custody audit reported. Three of four rows are attributed. One is not, and
it is the only one still live.

## 2. Why the decision is sharper now, not easier

Before the audit, the recovery was held on an unknown of unknown size. It is now held on
a *specific* unknown: one row, no attributable act, still `active` with
`workspace-write`. That is better information and a harder question, because the case for
waiting no longer improves with time — if `test-1` is unknowable, waiting is not
diligence, it is a permanent hold wearing diligence's coat.

I have stated both sides in the ledger and I am not deciding it. The hold is the
operator's, and a Master who quietly resolves an authority-custody question by declaring
the audit good enough would be doing the smaller version of what this whole correlation
exists to correct.

## 3. What I got wrong, and how it was caught

Four errors, all the same shape: I verified the dimension I was primed to doubt and took
the adjacent premise for free. A freeze generalized from one hook. Four dead sockets read
as a broken bridge. A hardening order that is a no-op on this platform. A fix scoped to
the second of two substitutions.

Every one was caught by a seat or a peer reading bytes I had only read about — and three
of the four were caught **before** they cost anything, because the seat checked the
mechanism before executing the instruction. The fourth reached a filed record and was
retracted rather than edited.

The thing I would keep from that: the seats that caught me did it by refusing an
instruction, not by escalating a doubt. A stream that silently obeys a wrong order
converts my error into the system's error, and I never see it.

## 4. The two findings worth outliving this incident

**The instrument was honest; the caption lied.** Six measured instances across four
seats, in both directions — an over-read negative and a false negative found in the same
day by two Masters who would each have trusted their own.

**Repairing at the call site instead of at the contract.** Three fixes, each competent,
each curing one silence by creating another. The table has an open row, and whoever
writes it should be looking for it rather than surprised by it.

## 5. Resting

All five seats at rest, everything published through a gate that caught a ghost citation
and excluded a poisoned staged file four times today. Nothing is blocked on me.
