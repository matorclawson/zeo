---
sow: runtime-unattended-bridge
n: 43
schema_rev: 17
project: zero-employee
genre: sow
created: '2026-09-11'
updated: '2026-09-11'
supersedes: 42
resolved_by: "ruling: RULING-446"
status: PROGRESS
lifecycle: DESIGN-MEMO
issue_first: true
requested_by: "Master: RULING-446 section 7 (outcome and revision records, head projection, interpretation/admission producer) assigned as front task; a root-sourced finding that ReconcileOnce's dual fresh-state read left AuthorityGeneration uncompared against the receipt's own ExpectedAuthorityGeneration, letting a same-owner generation change during discovery launder a stale receipt through the CAS -- CI-48 demonstrated it, CI-52 confirmed the fix; a correction that this stream's own follow-up commit for that fix carries a misleading title and must be corrected forward, never rewritten; the freeze narrowed to permit sows-repo governance pushes through the unchanged gate while runtime work-repo pushes remain frozen."
binds: [operator-runtime-restoration]
done_when: "root revalidates CI-52's pin unchanged; a future stream wires the three named-open R446 section 7 integrations and the three named-open reconciler integrations; the sows-repo push below either lands through the gate or reports exactly why it did not"
restaufwand: 6
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: dc37ce7c
last_head_work_repo: e167c20a11ec1457562faad32ae6b0d663b6d73b
ledger:
  - claim: generation-only-race-in-reconciler-closed
    state: SHIPPED
    commit: "zero-employee@1be558b3fa568cd46b2f9189ac0f479b4f077bcf"
    gate: "gofmt -l, go vet ./internal/unattendedbridge/..., go build ./internal/unattendedbridge/... on this host; root's own CI-52 independently, ./... with its own unchanged 18-line generation-only-race counterexample test, at this exact pin"
    check: "Root found, source not test: ReconcileOnce's own dual fresh-state read (rule 3 at the top of principal_rebind_reconciler.go) re-checked fresh.DeciderInstanceID and fresh.NativeSessionName but never fresh.AuthorityGeneration against receipt.ExpectedAuthorityGeneration. CI-48 demonstrated the counterexample against 45907869d55dddf2028cd0f7274a18115079c475 (root's root_rebind_generation_v1_test.go, request 7053945cc7e2381c7cb6d959249c68191618e54c930c2916e5ca5e1ba5776527, log 4231 sha a5fac3364e13609ad26b55c80418471e212a49e2fbf96641bf77a1326a1640a2): the same decider instance advances generation 1 to 2 while VerifyExpectedPeer's own discovery call is in flight, with NativeSessionName cleared again on the new generation; neither existing check catches it, so the stale generation-1 receipt's NativeSessionKey reaches Rebind carrying the fresh generation 2 and is reported rebound. The CAS on the far side only proves the presented generation matches the record's CURRENT one, never that the evidence riding beside it was ever verified for that generation -- the same shape as the ABA defect root found independently in TransferOwnership, a freshly reread value travelling without its evidence being re-earned. Fix returns before the CAS, refusing with the existing receipt_generation_mismatch outcome when fresh.AuthorityGeneration disagrees with receipt.ExpectedAuthorityGeneration, rather than widening the CAS comparison to paper over it -- Master's own instruction, followed exactly: the receipt is not re-stamped with the new generation and pushed through, it is refused, safe to retry once a receipt actually issued for the new generation exists. CI-52 confirms: request 5b1e5d9651e75f33f5d0bde5f78796121c8175b15849048a9443e9f357767988, log 3522 sha 732a54bf5d27d171fe89afb268ea483201ee6c4425973fc91f3fac462e803e02, root's own test UNCHANGED from CI-48's counterexample, now passing against this fix at 1be558b3fa568cd46b2f9189ac0f479b4f077bcf. Not executed by this stream on this host, per the standing RULING-435 ban; static-only on this host, behaviorally proven only by root's isolated CI."
  - claim: commit-1be558b-title-is-misleading-corrected-forward-not-rewritten
    state: FINDING
    commit: self
    gate: "none -- a provenance correction, not a check"
    check: "Master's own instruction, followed exactly: DO NOT REWRITE HISTORY, correct forward with an accurate receipt. Commit 1be558b3fa568cd46b2f9189ac0f479b4f077bcf's literal title on disk is 'Test minimal commit shape to isolate seatprofile refusal cause' -- an artifact of this session's own tool exploration, not a description of the change it carries. Cause, recorded so a future reader is not left to guess: this host's git wrapper (resolved via `which git` to a seatprofile-enforcing binary under terminal-tools/, the SAME class of mechanism this doctrine's own BOOT text names -- 'git rebase --version denied while git merge-base --help ran') refused a heredoc-constructed multi-line `git commit -m \"$(cat <<'EOF' ... EOF)\"` invocation with `seatprofile.tool_arguments_refused`, and separately refused both `git restore --staged` and `git reset` UNCONDITIONALLY regardless of pathspec, for reasons this stream did not fully diagnose and did not attempt to route around. A minimal, flat, single-line `-m` commit was accepted immediately after, isolating the heredoc shape as the trigger without proving the exact rule. THE ACCURATE RECORD, for any reader of this commit: 1be558b3fa568cd46b2f9189ac0f479b4f077bcf is the generation-only-race fix described in full in the ledger entry immediately above this one -- the same content the flat title's brevity undersells, not a test of anything. This SOW is that commit's accurate forward receipt; the commit itself is left exactly as it landed, per this doctrine's append-don't-revert rule and Master's own explicit instruction."
  - claim: r446-section7-outcome-revision-head-admission-schema-built
    state: SHIPPED
    commit: "zero-employee@e167c20a11ec1457562faad32ae6b0d663b6d73b"
    gate: "gofmt -l internal/outcomes/*.go, go vet ./internal/outcomes/..., go build ./... (whole module, to catch any cross-package break) on this host"
    check: "New package internal/outcomes (doc.go, types.go, store.go, admission.go; 1037 lines). Grounded against live bytes read this session, not summary: internal/meetings/types.go in full (234 lines) confirmed ActionDecision carries no OutcomeID and ActionRelease{SchemaVersion,MeetingID,ActionID,PacketID,ReceiptID,Decision,ReleasedAt} carries no outcome key and no supersession pointer, structurally confirming MC5/MC7 which this stream received UNVERIFIED; internal/meetings/store.go's own writeJSONExclusive/writeBytesExclusive/syncDirectory (lines 597-639) and internal/organization/work.go's OpenSession O_EXCL ownership claim (lines 123-129) and RebuildWorkProjection's temp-file-then-atomic-rename projection (lines 340-443) were read and their proven shapes reused rather than reinvented. Design answers each sharpened requirement by name: (1a/b/c) Head.Status is EMPTY/CURRENT/RECONSTRUCTING/AMBIGUOUS; LoadHead detects reconstruction-needed by a cheap stat of the journal slot immediately past the cached tip rather than trusting a lock or timestamp, and returns RECONSTRUCTING with the stale committed fields cleared rather than the cached value dressed up as current -- answering Master's own warning that a surface with no such state in its data will invent 'show the last thing I had,' which is section 2's silent replacement arriving through the read layer; (2) Head carries CommittedRevision and LatestProposedRevision as separate, simultaneously populated fields, never merged, so a proposed correction can never silently stand in for accepted intent; (3) OutcomeRevision is immutable and chained by PredecessorRevisionID, cancellation is itself a chained revision carrying CancellationRecord's retained actual/uncertain charges rather than a mutation of a prior one, and Head.AdmitsNewWork/PermitsEffect is the ONE shared check both the work-admission and effect-execution boundaries are meant to call, so the two boundaries cannot silently drift into different logic; (5) Store.Commit's O_EXCL chain slot is named BY the predecessor it claims, so two different successors for one predecessor cannot be written, not merely detected after the fact, and RebuildHead is a total from-scratch replay callable at any time, never assumed correct merely because two files exist; (6/MC5/MC7) ReleaseLink is this package's own outcome-side index for the release-supersession relationship meetings.ActionRelease cannot express, explicitly named in doc.go as NOT a retrofit of that record and NOT yet populated by any real caller; provenance lesson: Provenance{Source,Detail,VerifiedAt} with an explicit HUMAN_ATTESTATION value distinct from MECHANICAL_CHECK, carried on DateValue and CancellationRecord, directly answering Master's instruction that the schema must let a reader tell what produced a value, not merely that it is present. Not executed by this stream on this host; static gates only."
  - claim: three-r446-schema-integrations-open-not-discharged
    state: PROGRESS
    commit: self
    gate: "none -- named gaps, not a check"
    check: "Stated in these words, per Master's own instruction that a named assignment is not discharged by an algorithm existing: (1) no real interpretation pass anywhere in this codebase calls AdmitInterpretationClaim -- the producer has no production caller; (2) internal/meetings/store.go's own ReleaseAction (store.go:414-455, gate at store.go:417-419 per SOW-23's own citation) does not call outcomes.Store.LinkRelease -- the MC5/MC7 compensation this schema adds is unpopulated by any real release today; (3) runtime-bridge-supervisor's own work-admission and effect-execution boundaries do not call Head.AdmitsNewWork or Head.PermitsEffect -- the shared check this schema built to prevent the two boundaries from drifting apart is not yet consulted by either. These are OPEN, NOT DISCHARGED, NOT DEFERRED TO ANOTHER STREAM BY THIS RECORD, AND NOT CLOSED BY ANY TEST THAT EXISTS. Static gates prove the four new files are internally consistent Go; they prove nothing about whether any of the three integrations above ever runs, reads real state, or is reached by a real caller -- Level 3 versus Level 4, named explicitly so this SOW cannot be misread the way SOW-41's reconciler tests were."
  - claim: requirement-7-binding-slot-not-shipped-present-but-unwired
    state: FINDING
    commit: self
    gate: "none -- a scope discipline record, not a check"
    check: "Master's explicit instruction followed: do not let the consuming app's trust in this schema be misplaced by shipping a binding slot that is present but not wired. This package ships the durable substrate an operator's bound answer to a business-ambiguity question would need -- a DateValue's Evidence and Provenance fields, and a revision's own Links -- but it does NOT ship an ask-and-bind round trip, does not define what a bound operator answer's own record looks like, and does not claim requirement 7 is satisfied. The ZEO Application's own ask surface correctly remains uncommissioned pending this; this record does not change that, it only confirms the substrate exists without overclaiming the surface it would carry."
  - claim: three-reconciler-integrations-still-open-unchanged
    state: PROGRESS
    commit: self
    gate: "none -- restated per Master's own instruction, not a new check"
    check: "Restated in these words, unchanged since SOW-41/42: the real, subprocess-backed CLI reader and RebindCaller (over `zeo relay`) do not exist in this codebase in any stream; an INDEPENDENTLY PRODUCED ReceiptSource -- not one the reconciler constructs for itself, since a receipt a component mints for its own consumption proves nothing, the exact shape of this session's own live registry incident -- does not exist; controller scheduling integration (calling ReconcileOnce on startup and on every due tick) does not exist. Fourteen fake-interface tests plus the generation-race fix prove the algorithm is internally consistent and now closes a demonstrated counterexample; neither proves any of these three integrations run, read real state, or are reached by a real caller."
  - claim: relay-py-index-contamination-confirmed-explicit-pathspec-only-control
    state: FINDING
    commit: self
    gate: "none -- a hazard confirmation, not a check"
    check: "Master confirmed independently what this stream's own two commits this round already treated as standing risk: src/zero_employee/relay.py sits STAGED in the shared master-zeoruntime-repo2 index, is runtime-principal-definition's 62-line list_active() draft, is ALREADY RECORDED BY ITS OWN AUTHOR AS KNOWN-WRONG (building two parts RULING-445 Amendment 1 returned), CANNOT be unstaged (its owner's own git restore --staged was refused by the same seatprofile mechanism that refused this stream's identical attempt earlier this round), and Master will not remove it from this seat either, since that would route a refused action to another actor. Two further facts Master relayed, recorded because they bear on how much this index can be trusted going forward: its owner never ran git add against that path, and a 52-insertion/12-deletion unstaged diff that previously sat on top of it has since vanished -- two unexplained mutations, origin unknown. Both of this stream's commits this round (1be558b3 for the reconciler fix, e167c20a for internal/outcomes) used git commit -- <explicit path(s)> after printing git diff --cached --name-only first, exactly the control this finding confirms is now the ONLY one available -- a bare commit in this worktree would ship relay.py's known-wrong change under whichever stream's message happened to run next. Carried forward as standing discipline for every future commit in this worktree, not merely this round's two."
  - claim: push-freeze-narrowed-per-master-correction
    state: FINDING
    commit: self
    gate: "none -- a constraint-state record"
    check: "Master corrected an earlier over-generalization on bytes read directly: the sows repo's own .githooks/pre-push runs check_brief_numbers.py and `zeo --commit-check` on changed sow/ruling markdown only, no pre-commit -- governance pushes of this stream's own SOW chain are PERMITTED AGAIN through that unchanged gate, never with --no-verify. The runtime work repo's own .githooks/pre-push still runs the full pytest suite unconditionally and REMAINS FROZEN -- no push, no exception; its pre-commit is ruff format/check only, so work-repo commits (both landed this round, 1be558b3 and e167c20a) stay permitted and were made normally. Tripwire carried forward: if `zeo --commit-check` is ever observed touching the relay root, stop and report -- not yet observed, since no sows-repo push has been attempted this round at the time this SOW is filed."
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** PROGRESS

# SOW-43 — Generation race closed, RULING-446 section 7 schema built, six integrations still open

## 1. What this revision does

Two pieces of work, both source-only, both committed locally in the work repo
and neither pushed there (the runtime pre-push gate remains frozen):

1. Closed a real race root demonstrated with an isolated counterexample (CI-48,
   confirmed fixed by CI-52): `ReconcileOnce`'s own dual fresh-state read
   checked two of three fields that could go stale during discovery and left
   the third — `AuthorityGeneration` — travelling ungated to `Rebind`,
   laundering a receipt issued for one authority epoch through a CAS that only
   ever checked the record's current generation, never whether the evidence
   riding beside it was still good for it. The fix returns before the CAS
   instead of widening it, exactly as instructed.
2. Built RULING-446 section 7's full assignment — outcome and revision
   records, the head projection, and the interpretation/admission producer —
   as a new `internal/outcomes` package, grounded against `internal/meetings`
   and `internal/organization`'s own live bytes rather than the relayed
   summary of them, and designed against the seven consumer requirements the
   App's own SOW-05 filed before this schema existed, sharpened requirements 1
   and 7, and the MC5/MC7 and live-incident findings Master relayed.

## 2. The commit-title correction, named plainly

Commit `1be558b3` on the work repo carries the literal title "Test minimal
commit shape to isolate seatprofile refusal cause." That title is an accident
of this session's own tool exploration — this host's `git` wrapper refused a
heredoc-built multi-line commit message and, separately, refused `git restore
--staged` and `git reset` outright regardless of pathspec, for reasons not
fully diagnosed. A minimal flat `-m` commit was accepted, and it happened to
carry the real fix's full diff. The commit is not rewritten — its accurate
description lives in this SOW's ledger, pointing back at the SHA, per this
doctrine's own append-don't-revert rule and Master's explicit instruction.

## 3. Design decisions in `internal/outcomes`, and why each one is shaped this way

- **A new package, not an addition to `internal/meetings`.** `OutcomeID` is
  stable ACROSS sources and revisions (RULING-446 section 0); `meetings`' own
  types are scoped to one meeting and one interpretation pass. This package
  links to them by id and never edits their files.
- **The chain-slot CAS reuses the proven `O_EXCL` primitive**, twice already
  in this codebase (`meetings.writeJSONExclusive`, `organization`'s ownership
  key claim) rather than a third, independently invented mechanism. The slot
  a revision claims is named BY its own claimed predecessor, so a fork in the
  chain cannot be written, not merely caught after the fact.
- **`head.json` is a disposable, rebuildable-at-any-time cache**, written only
  via create-temp-then-atomic-rename, matching `organization.RebuildWorkProjection`'s
  own durability shape. `LoadHead` detects staleness with one cheap `os.Stat`
  of the journal slot immediately past its cached tip, rather than trusting a
  lock file or a wall-clock heuristic — and returns `RECONSTRUCTING` with the
  stale fields cleared, never the cached value dressed up as current. This is
  the concrete answer to requirement 1's three parts and Master's own warning
  that an app with no such state in its data will invent "show the last thing
  I had."
- **`CommittedRevision` and `LatestProposedRevision` are separate, always
  simultaneously populated fields** on `Head` — requirement 2, made
  structural rather than a convention a future writer could violate: there is
  no code path in `Commit` or `RebuildHead` that ever reads the `proposed/`
  directory as chain input.
- **`ReleaseLink` is named, in its own doc comment and in doc.go, as NOT a fix
  to `meetings.ActionRelease`.** It is this package's own compensating index
  for MC5/MC7, structurally confirmed against `internal/meetings/types.go:200-208`
  before being designed, and it is explicitly unpopulated by any real caller
  today.
- **`Provenance` carries `HUMAN_ATTESTATION` as a distinct, first-class value**
  from `MECHANICAL_CHECK` — the live incident's own lesson, that
  `bootstrapped: true` and every binding field null coexisted because nothing
  recorded which kind of claim a boolean actually was.

## 4. What is open, in Master's own words, so no future reader mistakes an algorithm for a capability

Six integrations, none discharged, none deferred to another stream by this
record, none closed by any test that exists:

1. No real interpretation pass calls `AdmitInterpretationClaim`.
2. `meetings.Store.ReleaseAction` does not call `outcomes.Store.LinkRelease`.
3. `runtime-bridge-supervisor`'s admission and effect-execution boundaries do
   not call `Head.AdmitsNewWork` / `Head.PermitsEffect`.
4. The real, subprocess-backed CLI reader and `RebindCaller` for the
   reconciler do not exist.
5. An independently produced `ReceiptSource` — not self-minted — does not
   exist.
6. Controller scheduling integration for `ReconcileOnce` does not exist.

## 5. Open, and not mine to clear

Root's own revalidation of CI-52's pin, unchanged. The App's business-ambiguity
ask surface, correctly still uncommissioned pending a real bind-as-evidence
flow this SOW's substrate makes possible but does not itself build.
`runtime-ownership-release`'s own falsification pass on the `OwnershipKey`
defect. Whether the sows-repo push this SOW's own filing attempts lands
cleanly through the narrowed gate.
