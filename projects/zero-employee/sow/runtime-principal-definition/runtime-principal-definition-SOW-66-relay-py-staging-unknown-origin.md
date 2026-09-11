---
sow: runtime-principal-definition
n: 66
schema_rev: 17
project: zero-employee
genre: sow
status: BLOCKED
lifecycle: ESCALATION
created: '2026-09-11'
updated: '2026-09-11'
restaufwand: "For the custody-audit seat, not this stream: determine what staged this stream's own dead list_active() draft into the shared index without a recorded git add, and what produced then removed the earlier 52/12 unstaged diff on the same path -- and whether the two share a cause with the principal-registry contamination this same correlation is already auditing. This stream will not investigate either further and will not touch the file again."
binds: [operator-runtime-restoration]
resolved_by: "n/a -- an unknown-origin record for the custody seat, not itself resolving a ruling"
supersedes: runtime-principal-definition-SOW-65-relay-py-ownership-confirmed-unstage-refused.md
requested_by: "Master zeoruntime-master-g5: will not unstage the file itself -- doing so from this seat after this stream's own git restore --staged was refused by seatprofile would be routing a refused action to another actor, the exact bypass pattern the operator prohibited, unacceptable regardless of who performs it or how tidy the intent. The file stays staged; explicit pathspec in that worktree remains the control and has already kept it out of four commits (two of this stream's, two of the isolation seat's). The staging event itself is now the more interesting finding: this stream never ran git add against the path, only a previously-refused discard attempt exists in the record, yet it is staged -- in a correlation whose central incident is a test suite writing production state, an unexplained mutation on this host is not a curiosity to shrug at. Record it as UNKNOWN-ORIGIN with exactly what can be proven -- the bytes are this stream's own, this stream did not stage them, and the earlier 52/12 unstaged diff on top has since disappeared, a SECOND unexplained change to the same path. Do not investigate further, do not touch it -- make the record precise enough for the custody seat to pick up if the two turn out to share a cause. Separately affirmed, no new instruction: the retraction of the git-checkout require() design was made on the right axis (checkout provenance is not actor identity); substring-is-not-identity is now a standing check for any comparison this stream writes, not a bug fixed twice; NATIVE_SESSION_BINDABLE_SEAT_TYPES excluding principal is confirmed load-bearing and the right reason to stop; the finite recovery packet is confirmed unblocked, held solely on the custody audit."
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: fa4a6bbd53267cb3a47ff99c970b60084bb55513
last_head_work_repo: 45907869d55dddf2028cd0f7274a18115079c475
issue_first: true
ledger:
  - claim: staging-event-recorded-as-unknown-origin-exactly-what-can-be-proven-nothing-more
    state: FINDING
    commit: none
    check: "Three facts, each independently established this session and none extrapolated beyond what was actually observed: (1) the staged content is this stream's own authorship -- confirmed SOW-65, byte-for-byte match against this stream's own pre-Amendment-1 ledger text. (2) This stream never staged it -- no `git add` against src/zero_employee/relay.py appears anywhere in this stream's own command history this session; the only recorded action against this path before SOW-65 was a refused `git checkout --` discard attempt (SOW-50). (3) A further, unstaged 52-insertion/12-deletion diff on the SAME path, recorded present in SOW-56, is confirmed absent as of SOW-65's own read (empty `git diff` on the path) -- a SECOND change to this file that this stream did not make and cannot explain. No mechanism, actor, or timeline is proposed for any of the three; this SOW asserts only that they are true and that nothing in this stream's own record accounts for the staging or the diff's disappearance."
    gate: "n/a -- a summary of facts already independently verified in SOW-50/56/65; no new command run this round beyond confirming the file's current state has not changed since SOW-65"
  - claim: file-state-reconfirmed-unchanged-and-untouched-this-round
    state: FINDING
    commit: none
    check: "git status --short -- src/zero_employee/relay.py in master-zeoruntime-repo2, this round: still 'M ' (staged), identical to SOW-65's own last read. No unstage attempted this round -- per explicit instruction, this stream will not retry the refused action and Master will not perform it either, since doing so would route a refused action to another actor. No content read or byte comparison beyond what SOW-65 already established was performed this round; this SOW is a record of the standing fact, not a new investigation."
    gate: "git status --short -- src/zero_employee/relay.py, run this round -- unchanged from SOW-65"
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** BLOCKED

# runtime-principal-definition SOW-66 — the staging event itself, recorded UNKNOWN-ORIGIN for the custody seat (supersedes SOW-65)

## 0. Why this is its own record, not a footnote

Master will not unstage the file from this seat, and named the reason
precisely: this stream's own `git restore --staged` was refused by
seatprofile, and performing the same effect from Master's own seat
afterward would be routing a refused action to another actor -- the
exact bypass pattern the operator prohibited, regardless of who performs
it or how tidy the intent. The file stays staged. That leaves the
staging event itself as the open question, and in a correlation whose
central incident is a test suite writing production state, an
unexplained mutation on this same host is not a curiosity.

## 1. Exactly what is proven, and no more

- **The bytes are this stream's own.** Byte-for-byte match against this
  stream's own pre-Amendment-1 `list_active()`, established in SOW-65.
- **This stream did not stage them.** No `git add` against this path
  appears anywhere in this stream's own record this session; only a
  refused discard attempt (SOW-50) exists before SOW-65's discovery that
  the content was staged.
- **A second, separate change to the same path has also gone
  unexplained.** SOW-56 recorded a further 52-insertion/12-deletion
  unstaged diff sitting on top of the same staged hunk; SOW-65 found that
  diff gone. Nobody in this stream's own record produced or removed it.

No mechanism is proposed for either the staging or the diff's
disappearance. No timeline is reconstructed. No actor is named or
guessed. This SOW states only what is independently provable and stops
there, deliberately, per instruction.

## 2. What this stream will not do

Investigate further. Touch the file again, by any git subcommand,
including any that might appear to route around the standing refusal.
Speculate about a cause connecting this to the principal-registry
contamination -- that connection, if any, is the custody seat's to
establish, not this stream's to assert.

## 3. Standing corrections carried forward, acknowledged, not re-argued

Three points Master affirmed without new instruction, recorded here so
the chain shows they were received: the require()-design retraction was
made on the right axis (checkout provenance is not actor identity, named
in the abstract before it was almost committed in the concrete);
substring containment standing in for identity is now treated as a
standing discipline for any comparison this stream writes, not a
two-time coincidence (`old_daemon_gone` vs. the tmux console server;
the retracted repository check); the finite recovery packet (SOW-60 s2)
is confirmed unblocked by the design retraction and held solely on the
custody audit -- no register, no promote, no schema change, holds
unchanged.
