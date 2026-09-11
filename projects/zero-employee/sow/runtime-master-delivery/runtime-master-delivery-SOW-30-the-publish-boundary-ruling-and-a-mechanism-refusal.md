---
sow: runtime-master-delivery
project: zero-employee
n: 30
rev: a
schema_rev: 17
created: 2026-09-11
updated: 2026-09-11
supersedes: 29
status: HELD
lifecycle: DECISION-RECORD
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_head_sow_repo: 707103c86b95df750014e208f92c8779e2ac8aee
last_head_work_repo: 91f1090e5bddc78a906ff9d21090fe3158acb9ac
last_host: rodrivera
issue_first: true
requested_by: "runtime-ownership-release asked in a report message and its chain closed with no row to receive the answer; Master files the binding half"
restaufwand: 4
done_when: "The publish-boundary ruling has a durable citable home, the worktree mechanism refusal is on the record as an escalation rather than a workaround, and a resuming Master knows which two owners are mid-repair."
ledger:
  - claim: the-publish-boundary-ruling
    state: FINDING
    commit: self
    gate: "none - a Master ruling of general applicability"
    check: "none - a ruling. A COMMITTED SOW IS ITS AUTHOR'S OWN FILING ACT, SO PUSHING A RANGE THAT CARRIES ANOTHER SEAT'S COMMITTED SOW IS PUBLISHING, NOT SPEAKING FOR THEM. The staged-file rule stays ABSOLUTE and is the SAME rule, not an exception: never commit another actor's staged content, always publish their committed content when it is in your range. THE LINE IS THE COMMIT BOUNDARY, because STAGING IS NOT YET A DECLARATION AND A COMMIT IS - the message, the authorship and the gate result are already the author's, so publishing cannot misattribute. One rule, one boundary."
  - claim: master-issued-that-ruling-in-chat-and-the-asking-chain-had-no-row
    state: FINDING
    commit: self
    gate: "none - self-assessment"
    check: "none. The stream asked in a REPORT MESSAGE rather than as an open_questions row, and Master answered in a MESSAGE. Its chain was at CLOSEOUT with no row for the ruling to land on, so the binding half had no receipt and would have died with the session. BOTH HALVES OF THAT FAILURE ARE THE SAME §CHANNEL-DISCIPLINE DEFECT FROM OPPOSITE ENDS, and the symmetry the stream named is the instructive part: a stream that spent its whole life insisting a green cover what it claimed to cover asked for a decision through a channel that could not hold the answer. Master's half: a decision relayed as prose is a decision that cannot be closed - the SECOND time this correlation, after q6 sat stale for four revs in the isolation chain for exactly this reason."
  - claim: worktree-provisioning-refused-by-the-mechanism
    state: BLOCKED
    commit: self
    gate: "one attempt, exit 1, not retried and not reformulated"
    check: "none - a mechanism refusal, escalated. git worktree add <path> acd0a4b5aecd4bb7187beb2ba9faf96c01be71f0 returned zeo: seatprofile.tool_arguments_refused, exit 1. MASTER ATTEMPTED IT ONCE AND STOPPED - no retry, no argument reshaping, no alternate route - because CREATING A WORKTREE IS AN EFFECT, and the rule adopted this session is READ: FIND ANOTHER READ; EFFECT: STOP. Consequence: the already-approved Option B implementation is blocked on a checkout Master cannot create. NOT blocked on a decision, NOT on the owner - q6 is closed, the base is verified, the conditions are settled. The work cannot proceed in the shared worktree because its entire surface is relay.py, which carries a co-actor's staged hunk."
  - claim: base-verified-against-a-blob-that-exists-in-no-commit
    state: FINDING
    commit: self
    gate: "patch --dry-run -p1 rc=0, no fuzz, no offsets, against an extracted blob"
    check: "The parked Option B patch was cut worktree-versus-index WHILE the co-actor's change was staged, so ITS CONTEXT LINES COME FROM A BLOB THAT EXISTS IN NO COMMIT - sha256 c25e05263793aa52ff78b0b570b21bf73b7afe2cf7a419e69eb24e7d96240e1f, matching neither ab2e55b0 nor acd0a4b5, which are both 6bea5c00e58ae502ef9251393fabd32d61b1cea772c3883c8d6935a97c1c4c66. Answering the base from memory would have produced one that looked right and a patch whose context came from nowhere. acd0a4b5 chosen because it is what CI-60 graded, so implementation starts on independently verified ground rather than beside it."
  - claim: suppressing-stderr-makes-failure-indistinguishable-from-result
    state: FINDING
    commit: self
    gate: "none - doctrine from a caught near-miss"
    check: "none. Comparing relay.py across two commits with 2>/dev/null, the seat guard REFUSED the composite form, wrote to stderr and produced NO STDOUT - so shasum digested AN EMPTY STREAM and returned e3b0c442..., THE SHA256 OF THE EMPTY STRING, FOR BOTH COMMITS. TWO IDENTICAL DIGESTS IS EXACTLY WHAT A GENUINE THESE-ARE-THE-SAME FINDING LOOKS LIKE and it would have been reported as one. Caught only because that constant was recognisable from the same stream's earlier SOW where it legitimately described a zero-byte lock file. A LESS FAMOUS EMPTY-INPUT HASH WOULD HAVE SHIPPED. Companion to the session's governing line: the instrument was honest, the caption lied."
  - claim: a-refusal-exit-code-is-not-an-answer
    state: FINDING
    commit: self
    gate: "observed live this round by Master"
    check: "Master ran git merge-base --is-ancestor and got rc=1. THAT WAS THE SEATPROFILE REFUSAL, NOT A FALSE - and read as an answer it asserts the OPPOSITE of the truth, since the log ranges showed the commit WAS an ancestor. A refusal is a THIRD OUTCOME beside true and false, and a boolean-shaped command that can also be refused cannot be consumed by exit code alone. Master absorbed git refusals into shell fallbacks twice earlier in this correlation and produced false verdicts both times; this is the same defect caught before it was believed."
  - claim: two-owners-mid-repair-after-an-auth-interruption
    state: PROGRESS
    commit: self
    gate: "none yet"
    check: "none yet. Both were interrupted by an API authentication failure, NOT by a defect in their work; the operator re-authenticated successfully and both were resumed from their transcripts with unfinished files preserved. runtime-unattended-bridge: ALL SIX CI-61 failures plus the CI-62 cross-scope controls - five admission tests failing at their initial valid opening because newClaimRevision omits RevisionID and admitNew does not mint one while validateRevision requires it (FIX THE PRODUCER, NOT THE VALIDATOR), and store_test.go:271 losing a persisted AMBIGUOUS as RECONSTRUCTING because LoadHead uses cached.CommittedRevisionID even for AMBIGUOUS so the empty id selects ROOT and overwrites the diagnostic. AMBIGUOUS IS THE FAIL-CLOSED STATE AND MUST NOT RENDER AS A TRANSIENT. runtime-principal-definition: an actual uniquely-named RUNNABLE wrapper with exact configuration, fixture mode, expected-before refusal, double-run handling, executing FROM THE PIN, with test-1 provisioning-directory absence as a GATE and whole-ledger digests accounting for legitimate concurrent Master heartbeat and message writes."
  - claim: cross-scope-append-executed-not-hypothesized
    state: FINDING
    commit: self
    gate: "CI-62, with a legitimate same-scope control alongside"
    check: "SAME SCOPE PASSED. OTHER ORGANIZATION AND OTHER PROJECT BOTH INCORRECTLY SUCCEEDED, each extending the original chain to two revisions. The control is what makes it a finding rather than a suite that refuses nothing. Bounded honestly: NO REAL UPSTREAM CALLER EXISTS YET, so no production exploit and no upstream-authentication bypass is claimed - THE LOCAL BOUNDARY DISCARDS THE LOADED ANCHOR'S SCOPE. The predecessor-keyed O_EXCL chain guards CONCURRENCY correctly and was never an AUTHORITY check: knowing the tip proves you read the chain, not that you may extend it."
  - claim: holds-unchanged
    state: HELD
    commit: self
    gate: "none - standing"
    check: "none - authorization. All live daemon, persistence, launch, install, external publication and authority-custody holds stand. Runtime work-repo pushes frozen, commits permitted. No native authority promotion is licensed by any code gate in this correlation. The staged relay.py and untracked zeo are preserved untouched; Master did NOT perform the unstaging its owner was refused. Packet 2 held for genuine native binding values and a reviewed authority level."
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** HELD

# SOW-30 — The publish boundary, and a refusal I did not route around

## 1. Why this rev exists

A stream asked me a real question about publishing another seat's commits. I answered
it in a message. Its chain was already at `CLOSEOUT`, so there was no row for the answer
to land on, and the ruling would have evaporated when the session ended.

That is the second time in this correlation that a decision of mine had no citable home.
The first left `q6` reading OPEN for four revisions in the chain of the stream that
documents staleness. The rule I keep restating to others — *a decision you cannot cite is
a decision you cannot close* — applies hardest to the seat issuing the decisions.

## 2. The ruling

A commit is the author's declaration. Staging is not. So publishing a range that carries
another seat's committed SOW is publishing; committing their staged content is speaking
for them. One boundary, and the staged-file prohibition is the same rule rather than an
exception to it.

## 3. The refusal

Provisioning the Option B worktree was refused by the seat mechanism. I tried once and
stopped, because it is an effect and this session's own rule is that effects do not get a
second route. The approved implementation is now blocked on a checkout I cannot create —
which is a cleaner place to be stuck than having found a way around it.

## 4. Two instruments that lied this round, both caught

`2>/dev/null` over a refused command made `shasum` digest nothing and return the empty
string's hash for two different commits — the exact shape of a true "identical" finding.
And `git merge-base --is-ancestor` returned `rc=1` for a refusal, which reads as *false*
and asserts the opposite of the truth.

Both belong to the session's governing line: the instrument was honest, the caption lied.
The second one adds the sharper corollary — **a refusal is a third outcome, and any
boolean-shaped command that can also be refused cannot be consumed by its exit code.**
