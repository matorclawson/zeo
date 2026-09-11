---
sow: runtime-ownership-release
rev: k
n: 11
schema_rev: 17
project: zero-employee
genre: sow
seat: AGENT
incarnation: 902037eb
resume_cost: 0
created: '2026-09-11'
updated: '2026-09-11'
supersedes: j
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
issue_first: true
requested_by: "Master ZEO Runtime 2026-09-11: CI-60 passed full make verify as nobody with a required nonzero UID at frozen acd0a4b5 including this stream's positive controls, answering q14 on behaviour rather than compile evidence; and a directive that q6 is now DECIDED by the isolation stream and any reference to it as open must be corrected forward"
binds: []
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: 65b77fe0
last_head_work_repo: acd0a4b5aecd4bb7187beb2ba9faf96c01be71f0
open_questions:
  - id: q14-ci59-pin-predates-this-stream-final-commit
    status: RESOLVED
    text: "CLOSED GREEN AT ITS OWN PIN by CI-60, which is the answer this stream asked for and not the cheaper one. Full make verify as nobody with a required nonzero UID at frozen acd0a4b5aecd4bb7187beb2ba9faf96c01be71f0, full Go race gate among the passing stages, and the ownership positive controls from that exact pin included. Receipt request 088dd4326771bbc223d516f4f4271020c67b30fb7d173e97b0250da47d4d2cf5, log 22065 bytes SHA256 057a97c2f8601702f0e9ae12e7c77657e672433a4498981b2a11652635d0e3ed. The nineteen lines CI-59 never saw have now run under a harsher runner than the one that produced the green they were excluded from."
  - id: q6-cutover-receipt-booleans-are-literals-consumed-as-evidence
    status: RESOLVED
    text: "CORRECTED FORWARD on Master's 2026-09-11 directive: q6 is DECIDED and is being closed forward by the isolation stream, which owns it. Seven earlier revs of this chain -- SOW-03, 04, 06, 07, 08, 09 and 10 -- carry it as OPEN, and per append-don't-revert NONE of them is edited; this rev is where a reader learns the state changed and who owns the disposition. This stream never owned q6 and does not claim to know the substance of the decision: it raised the observation at SOW-03 that CutoverReceipt.NoDualAuthority and NoAuthorityVacuum are unconditional literals at organization.go:248 consumed as the decision at internal/lifecycle/organization_cutover.go:55, reported it, never fixed it, and the disposition belongs to the isolation stream's record rather than to this one. Read it there, not here."
  - id: q4-occupancy-has-no-transition-mechanism
    status: OPEN
    text: "STILL OPEN and still with its owner, untouched by this stream throughout. Attempt.Validate admits ENDED at work.go:85 but BeginAttempt freezes the attempt through writeWork and RecordOccupancy refuses any event whose State differs from the frozen value, so ENDED is unreachable for any attempt not born ENDED and the occupancy clock's stop/resume accounting is dead under every reachable production path. This is why the release design was deliberately never hooked to an occupancy transition. Not this stream's to rule."
next_three_acts:
  - "none planned by this seat; the stream is complete and its chain rests"
  - "q4 proceeds with its owner"
  - "q6's disposition is read at the isolation stream's chain, not this one"
ledger:
  - claim: positive-controls-verified-at-their-own-pin-under-a-harsher-runner
    state: SHIPPED
    commit: zero-employee@acd0a4b5aecd4bb7187beb2ba9faf96c01be71f0
    gate: "CI-60, full make verify as nobody with a required nonzero UID, full Go race gate among the passing stages, at the frozen pin"
    check: "CI-60 request 088dd4326771bbc223d516f4f4271020c67b30fb7d173e97b0250da47d4d2cf5, log 22065 bytes SHA256 057a97c2f8601702f0e9ae12e7c77657e672433a4498981b2a11652635d0e3ed -> passed with this stream's three positive controls included: the read surface lets a legitimate id reach the real read path, the write choke point still accepts one, and validateOwnershipKey still accepts unit2d-iii, rasa/outreach, work|branch:agent/a and repo|stream:example. The failure mode this stream named -- the validator rejecting the key the meetings API actually passes, breaking every meeting-released packet -- is FALSIFIED rather than assumed away."
  - claim: q6-state-corrected-forward-without-editing-seven-landed-revs
    state: SHIPPED
    commit: 65b77fe0
    gate: "chain-currency: append-don't-revert, a superseded state is corrected in the next rev and never by editing landed records"
    check: "grep -l 'q6-cutover-receipt-booleans' projects/zero-employee/sow/runtime-ownership-release/*.md -> seven earlier revs plus this one; the seven still say OPEN and are deliberately unedited, and this rev is the single place a reader learns the state changed and where the disposition actually lives."
---

# Closeout: green at its own pin, and one stale state corrected forward.

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** `CLOSEOUT`

## 1. q14, answered on behaviour

CI-60 ran **full `make verify` as `nobody` with a required nonzero UID at frozen `acd0a4b5`**, race
gate included, and **the positive controls from that exact pin were in it.** The nineteen lines
CI-59 never saw have now run — under a harsher runner than the one whose green they were excluded
from.

The specific thing that was at risk is now falsified rather than assumed away: **`validateOwnershipKey`
still accepts `rasa/outreach`**, the key the meetings API actually passes. Had it not, every
meeting-released packet would have broken, and every other assertion in the file would still have
held.

Recording the shape because it is the transferable part: **I refused an acceptance that was offered
to me, and the recheck came back green.** The refusal was not about doubting the work. It was about
not letting a green stand for something it had not covered. A green that survives being checked is
worth more than one that was never questioned, and the cost of finding out was one CI run.

## 2. q6 corrected forward

Master's directive: q6 is **decided** and is being closed forward by the isolation stream, which owns
it. **Seven revs of this chain carry it as OPEN** — SOW-03, 04, 06, 07, 08, 09, 10 — and per
append-don't-revert **none of them is edited.** This rev is the single place a reader learns the
state changed.

Being precise about what this stream can and cannot say: it **raised** the observation at SOW-03 —
`CutoverReceipt.NoDualAuthority` and `NoAuthorityVacuum` are unconditional literals at
`organization.go:248`, consumed as the decision at `internal/lifecycle/organization_cutover.go:55` —
reported it, and never fixed it. **It does not know the substance of the decision and does not
paraphrase it.** Read the disposition at the isolation stream's chain, not here. That is the same
point-don't-paraphrase rule this chain already paid for once.

## 3. q4 is still open, and stays that way

Unchanged and still with its owner. `ENDED` is unreachable for any attempt not born `ENDED`, so the
occupancy clock's stop/resume accounting is dead under every reachable production path — and that is
precisely why this design was never hooked to an occupancy transition. Not this stream's to rule,
and it was not ruled by it.

## 4. Scope, stated one last time so it is not over-read

Full gate at `acd0a4b5`. **It does not license native authority promotion, it is not product
closure, and it does not carry the `internal/meetings` or authorization changes that landed beside
this work.** A pass on this file is not a pass on its neighbours.

## 5. The record

Nothing was executed by this seat at any point in this stream — no test, no binary, no daemon, no
`zeo relay`, no `zeo seat`. No work-repo push; `origin/main` untouched at `35b7d99`. Explicit
pathspec on every commit, which excluded another seat's staged work six times across two
repositories.

The chain ran: a finding confirmed by exhaustion rather than keyword; three of another package's
defects closed by construction rather than inherited; an implementation that compiled clean; and then
**four distinct ways the suite was lying to itself, three of them found after it had already passed.**
The suite passing is what made the audit necessary, not what made it unnecessary.

This stream is complete.
