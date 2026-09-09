---
sow: zeoorg-master-recovery-20260910
n: 2
schema_rev: 17
project: org
genre: sow
status: HELD
lifecycle: SELF-CORRECTION
created: '2026-09-10'
updated: '2026-09-10'
supersedes: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: same-as-sow_repo
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoorg-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoorg-repo1
branch: master/zeoorg-repo1
last_host: matormini-01
last_head_sow_repo: ff688901199935ffd9bccf37c540fa234a85febb
last_head_work_repo: ff688901199935ffd9bccf37c540fa234a85febb
issue_first: true
requested_by: "this seat's own SOW-01, whose relay-identity claim this rev corrects, and whose delivery this rev records"
restaufwand: 2
standdown_cause: GATE-CLOSED
standdown_ground: "Queue disposition is the Principal's; org-scope grammar amendment needs Sparring co-sign under RULING-021. Neither is this seat's to take."
done_when: "Principal disposes the three queue items in SOW-01 and Sparring returns a verdict on the prepared queue. This rev itself is complete: it records two corrections and two delivery receipts, all measured."
next_three_acts:
- On Principal disposition, file the closeout rev for org-super-pr-20260909-round2 against merged PR 671 and trunk e53a15ba
- On Sparring verdict, recompute the org-scope board from a trunk-current tree before any ruling
- Do not act on the relay delivery-lifecycle observation until one of its two readings is falsified
ledger:
  - claim: sow-01-relay-status-claim-corrected-file-was-stale-resolver-is-ground
    state: FINDING
    commit: self
    gate: "none - a correction of a prior claim of this seat's, filed rather than left in a message"
    check: "SOW-01's ledger claim relay-identity-and-single-pair-confirmed states that projects/zeoorg/relay/instances/zeoorg-sparring.json reads status faulted with last_heartbeat 0001-01-01T00:00:00Z. That was TRUE of the file as read. It is NOT the live state: zeo relay resolve --seat sparring --json returns the peer as status active with last_heartbeat 2026-09-09T23:25:51.483809Z. The flat file is the stale instrument; the resolver is the ground. SOW-01 is not edited - append-don-t-revert, section 5 - and its claim remains a true statement about what the file said. The peer was live, not faulted, and no seat needed recovering."
  - claim: readiness-delivered-twice-not-merely-filed
    state: FINDING
    commit: self
    gate: "none - delivery receipts; filing is not delivering"
    check: "Relay: zeo relay send --from zeoorg-master --to zeoorg-sparring --kind review-request -> QUEUED msg_3e46fc48ba8a477d, created 2026-09-09T23:49:46.952993Z. Because that lane only reports QUEUED, the same envelope was delivered a second way on the live session channel to sparring-zeoorg-repo1-cc ref ab04a3, accepted as msg 01d16374-f7b6-447e-b334-4020fe2018be. Both carry the artifact ref rather than a file copy. The peer was also told its own workspace will not contain SOW-01 until it fetches, and to read it at origin/master/zeoorg-repo1."
  - claim: sow-01-is-durable-on-the-remote
    state: FINDING
    commit: self
    gate: "none - remote ref readback, the section 15 durability tripwire"
    check: "git push origin master/zeoorg-repo1 created the branch; its pre-push hook gate printed 24 passed, 0 failed, 0 cannot-grade. gh api repos/rodriveracom/org-zeroemployeeorg/git/refs/heads/master/zeoorg-repo1 -> ff688901199935ffd9bccf37c540fa234a85febb, byte-equal to local git rev-parse HEAD. Permitted push shape is git push origin BRANCH; bare git push and git push -u are both refused by the seat profile."
  - claim: no-principal-address-exists-in-the-relay
    state: FINDING
    commit: self
    gate: "none - enumeration of the relay instance store"
    check: "zeo relay resolve --seat principal -> unknown seat type, use master, sparring, or stream. Enumerating projects/*/relay/instances/ across all 16 runtime projects returns only master and sparring records; no principal instance exists anywhere. The Principal that issued msg_ab0a5551 is therefore reachable only through the Operator envelope. Reported as a gap in the relay's address space, not routed around by inventing a destination."
  - claim: ruling-372-delivery-lifecycle-has-an-unrecordable-middle-state
    state: FINDING
    commit: self
    gate: "none - two competing readings enumerated, NEITHER falsified; the abstention is the honest verdict"
    check: "All 25 relay messages across 13 projects carry delivered_at null and delivery_attempts 0, INCLUDING five whose state is already acked (msg_9bb7da961eb3480d, msg_e795ce9da12c4353, msg_781b573961a14750, msg_275b602817564ee7, msg_7636114f872d45af). Reading A, benign: delivery is PULL-based via zeo relay receive and the two push fields are vestigial - consistent with this seat's own receive returning an empty list while holding no inbound mail. Reading B, alarming: nothing delivers and acks arrive by another path. This seat leans A and has falsified NEITHER, so it asserts neither. What holds under both readings, and is the filable part: RULING-372 mandates FILED -> DELIVERED -> ACKNOWLEDGED -> INCORPORATED, and this store transitions queued -> acked with no DELIVERED ever written, so the mandated middle state is unrecordable in the mechanism that is supposed to carry it. Routed to Sparring for falsification from the other side of the same channel; no act taken on it."
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

# SOW-02: Delivery receipts, and two things SOW-01 got wrong or could not settle

Execution model: **AGENT**. Seat `zeoorg-master`. Supersedes SOW-01 as the chain's
resting rev; SOW-01's queue findings stand unretracted.

## Why a second rev exists at all

Two reasons, and neither is new work.

**First, SOW-01 filed a claim that a live read contradicts.** Its ledger says the
peer Sparring instance is `faulted` with a zero heartbeat, cited from
`projects/zeoorg/relay/instances/zeoorg-sparring.json`. The file does say that.
`zeo relay resolve` says the peer is `active`, heartbeat `23:25:51Z`. The flat
file was the stale instrument and the resolver is the ground — the same
instrument-versus-ground move SOW-01 spent a whole claim warning about, paid once
more by the seat that wrote the warning. SOW-01 is **not edited**; the claim
remains a true statement about what the file said, and this rev carries the
correction forward (§5, append-don't-revert). The operational upshot is
reassuring: no peer needed recovering.

**Second, delivery is not filing.** SOW-01 existing in the corpus is not the
Principal or Sparring having received it. The relay accepted the review-request
as `QUEUED` — not delivered — so the same envelope went a second way on the live
session channel, and both receipts are in the ledger. A ruling the asking seat
never receives is a decision in a drawer; so is a readiness report.

## The one thing this seat will not resolve

Every relay message in the fleet — 25 of them, 13 projects — has `delivered_at:
null` and `delivery_attempts: 0`, and **five are already `acked` anyway.** That
pattern has a benign reading (delivery is pull-based; those two fields are
vestigial) and an alarming one (nothing delivers; acks come from elsewhere). This
seat leans benign and has falsified **neither**, so it asserts neither — an
honest abstention beats a confident guess, and a fleet-wide claim about the
communication substrate is exactly the wrong place to guess.

What survives both readings is filable and is the point: **RULING-372 mandates
`FILED → DELIVERED → ACKNOWLEDGED → INCORPORATED`, and this store goes `queued →
acked` with no `DELIVERED` ever written.** The mandated middle state is
unrecordable in the mechanism meant to carry it. Sparring sits on the other end
of the same channel and can falsify one reading cheaply; it is routed there, and
nothing is acted on until it is.

## Standing down, and on what

`standdown_cause: GATE-CLOSED`. Both remaining acts belong to seats above this
one: the queue disposition is the Principal's, and amending `roles/ORG-CHART.md`'s
handle grammar is an org-scope act needing Sparring's co-sign (RULING-021). This
seat has prepared the queue, delivered it, and stopped — which is the shape the
recovery directive asked for.
