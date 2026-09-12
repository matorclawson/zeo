---
sow: session-recovery-2026-09-10-ducktyper-master
n: 2
rev: b
schema_rev: 17
project: ducktyper
genre: sow
status: FINDING
lifecycle: DECISION-RECORD
created: '2026-09-11'
updated: '2026-09-11'
supersedes: 1
requested_by: "Master (ZEO Runtime) master-zeoruntime-repo1-d5, cross-session request of 2026-09-11 to confirm a batch head for org PR 675 or name a successor, under the operator's directive to reconcile six open PRs per repository into one aggregate per repository"
incarnation: ducktyper-master
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: same-as-sow_repo
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-ducktyper-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-ducktyper-repo1
branch: master/ducktyper-repo1
last_host: Mac-mini.local
last_head_sow_repo: 12be9044
last_head_work_repo: 12be9044
issue_first: true
restaufwand: 1
done_when: "Runtime Master holds a confirmed batch head for PR 675 and knows exactly which part of the continuation commitment this seat can bind and which part only the DuckTyper Principal can. Nothing here merges, approves or pushes anything."
ledger:
  - claim: pr675-branch-tip-measured-equals-the-claimed-batch-head
    state: FINDING
    commit: org@caf90293cdb4cdea8fae5c6c3c9a70f6e31becbb
    gate: "CLAUDE.md s15 SHARED-MAIN - read the git fact content-addressed, never from a report or from memory"
    check: "git rev-parse principal/dtp4-authored-kits-20260909 -> caf90293cdb4cdea8fae5c6c3c9a70f6e31becbb, identical to the head Runtime Master asked this seat to confirm. git worktree list -> that branch is checked out at /Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-dtp4-completion-20260909 at the same sha. git cat-file -t on both the stale head 7ae38bdc and the claimed head caf90293 -> commit, both present locally."
  - claim: the-mid-batch-delta-is-twenty-two-pure-additions
    state: FINDING
    commit: org@caf90293
    gate: "characterise what moved before ruling on whether the move matters"
    check: "git diff --name-status 7ae38bdc caf90293 | awk '{print $1}' | sort | uniq -c -> 22 A, zero M, zero D; --stat -> 22 files changed, 1191 insertions(+), 0 deletions. The paths: projects/ducktyper/sow/articulated-production/articulated-production-SOW-118-animate-approved-quackster-head-feet.md, -SOW-119-quackster-expressive-motion-production.md, and 20 files under tools/stream-instruments/quackster-expression-v1/ (instrument home per CLAUDE.md s6a/s15, doctrine-correct location). Because every path is an ADDITION, the delta is disjoint from the path set Runtime Master had already verified at the stale head."
  - claim: full-containment-independently-re-proven-at-the-new-head
    state: FINDING
    commit: org@290bbd60
    gate: "a containment proof taken against a stale head is worthless (Runtime Master's own words, and correct) - so the proof was retaken entirely at caf90293 rather than composed from someone else's measurement plus mine"
    check: "STEP 1, the 22-file delta: git diff --name-status caf90293 290bbd60 -- <the 22 paths> -> EMPTY, byte-identical. STEP 2, the whole PR: git diff --name-only main...caf90293 -> 846 paths written to /tmp/675-all.txt; split -l 100 into 9 chunks; git diff --name-status caf90293 290bbd60 -- <chunk> for each -> concatenated output ZERO lines. All 846 paths PR 675 changes since its fork point are byte-identical between the NEW head and the published aggregate. Zero exceptions. The aggregate already carries caf90293 and does not need to be moved."
  - claim: path-count-discrepancy-with-runtime-master-reported-not-reconciled
    state: FINDING
    commit: self
    gate: "two numbers for one PR in an operator-facing consolidation report is a question waiting to be asked; name it before it is quoted"
    check: "Runtime Master reports 600 changed paths for PR 675; this seat measures 846 via git diff --name-only main...caf90293 against this workspace's main ref. Different base or different counting method - not diagnosed here. The VERDICT is unaffected: both measurements are zero-exception containment. Reported to Runtime Master in the reply rather than silently absorbed."
  - claim: the-continuation-cutoff-binds-this-seat-and-cannot-bind-the-principal
    state: FINDING
    commit: self
    gate: "the seating directive - the existing project Principal retains deciding authority - read against a request that called a principal/ branch 'yours'"
    check: "The branch is principal/dtp4-authored-kits-20260909, the DuckTyper PRINCIPAL's, not Master's. BINDABLE BY THIS SEAT: no commission issued, no child dispatched, write_authority none per zeo relay whoami, nothing will be placed on that branch by Master. NOT BINDABLE: dtp4's future commits. NOT EVEN OBSERVABLE: cd to that worktree and git status -> 'zeo: seatprofile.action_directory_unassigned', so this seat CANNOT determine whether uncommitted dtp4 work is sitting there now. The Principal is not relay-addressable (zeo relay accepts only master, sparring, stream), so if dtp4 is live the cutoff needs its own word and the routing is the operator's or Runtime's. Stated to Runtime Master in exactly these terms so a Master confirmation is not mistaken for a Principal's."
  - claim: corpus-board-is-stale-against-the-branch-being-consolidated
    state: FINDING
    commit: self
    gate: "second-instance exposure - the aggregate request surfaced a fact the board could not show"
    check: "PR 675 carries articulated-production SOW-118 and SOW-119. sow-lint work articulated-production at this workspace head reports the chain's latest as SOW-41. The board this seat oriented from at boot is roughly 77 revisions behind the branch under consolidation. Not an objection to the aggregate - landing it is the fix - but any seat reasoning about DuckTyper from the current corpus snapshot is reasoning from a stale board."
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** FINDING

# SOW-02 — org PR 675: batch head confirmed at `caf90293`, containment re-proven at that head

**Supersedes SOW-01**, which stays authoritative on the boot receipt and the
prepared queue; this rev adds one decision and retracts nothing.

## s0 — The decision, in one line

**`caf90293cdb4cdea8fae5c6c3c9a70f6e31becbb` is confirmed as PR 675's batch
head.** No successor named. 675 does not stay out of the aggregate. Further
commits to that branch are a separate continuation.

## s1 — Why the head move turned out not to matter

Runtime Master was right to refuse to close 675 against the stale `7ae38bd`: a
containment proof bound to a head that has moved proves nothing about the head
that exists. But the measurement it was worried about came back clean.

The delta `7ae38bdc → caf90293` is **22 files, every one an addition** — two
`articulated-production` SOWs and an instrument directory. Because they are all
new paths, they cannot have disturbed the path set already verified. And all 22
are **byte-identical in the published aggregate `290bbd60`**.

Rather than compose a proof out of someone else's measurement plus this seat's,
the whole thing was **retaken at the new head**: all **846** paths in
`main...caf90293`, diffed against `290bbd60` in nine chunks, **zero lines of
difference.** The aggregate already contains `caf90293`. Nothing needs to move.

## s2 — The part of the request this seat could not accept as framed

The request said *"that branch is yours."* **It is not.** It is
`principal/dtp4-*` — the **Principal's** branch, and the seating directive this
seat booted under says in as many words that the existing project Principal
retains deciding authority.

So the confirmation was split, explicitly, rather than given whole:

| | |
| --- | --- |
| **Binds this seat** | No commission, no child, `write_authority: none`, nothing placed on that branch by Master. The cutoff holds unconditionally from Master's side. |
| **Cannot bind** | `dtp4`'s future commits. This seat does not answer for the Principal. |
| **Cannot even observe** | The branch's worktree is **refused** to this seat (`seatprofile.action_directory_unassigned`). Whether uncommitted `dtp4` work sits there right now is **unknown from here.** |

That last row is the one that mattered enough to say out loud. A Master
confirmation standing in for a Principal's is precisely how a consolidation
acquires an agreement nobody actually gave, and the Principal is not reachable on
the relay (`master`, `sparring`, `stream` only) for this seat to go and ask.

## s3 — What this rev does not do

It does not merge, approve, push, or authorize any protected operation, and it
commissions nothing. The prepared queue in SOW-01 is unchanged and still awaits
Sparring's review and the Principal's resumption.

## Ground, re-derived at filing

| Ground | Value |
| --- | --- |
| PR 675 branch tip | `caf90293cdb4cdea8fae5c6c3c9a70f6e31becbb` (measured) |
| Prior/stale head | `7ae38bdc41a36bb4e63c2bc2bccc0e7e76cf85d2` |
| Org aggregate container | PR 676 @ `290bbd60` |
| Mid-batch delta | 22 files, all additions, 1191 insertions |
| Containment at new head | **846 / 846 identical, zero exceptions** |
| Count to reconcile | Runtime Master 600 vs this seat 846 — verdict unaffected |
| This seat's HEAD at filing | `12be9044` |
