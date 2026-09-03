---
sow: zc0-kernel-seam
project: zeocore
n: 2
rev: 2
schema_rev: 17
created: '2026-09-02'
updated: '2026-09-02'
supersedes: zc0-kernel-seam-SOW-01-charter-from-zc0-kernel-seam-01.md
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
requested_by: "Principal (zeocore) zcp1, msg_ebff3939-0e96-418f-8df4-aeb1bb0639a6: 'Master: record this decision in SOW-01, but do not clear or re-lease the stream until zcs1 files the complete sampled-descent verdict.'"
done_when: "STILL NOT SATISFIED. One predicate remains and it is unchanged: Sparring (zeocore) files a completed sampled-descent review OF THIS SOW CHAIN on org issue #180. The Principal-owned state-machine blocker is CLEARED by durable decision and is recorded below. The stream is HELD on the Sparring predicate ALONE."
restaufwand: 1
sow_repo: zeroemployeeorg/org
sow_worktree: /tmp/org-zcm5-sow
work_repo: zeocore
work_worktree: /private/tmp/zc0-kernel-seam
branch: main
last_host: rodbot
last_head_sow_repo: fa3a9f9106eececbb1dc4fa7d385d0ba5866c503
last_head_work_repo: 4f83841cf19f61553f9e28201f7c6d393ccf9760
ledger:
  - claim: principal-state-machine-decision-recorded-in-the-sow-chain
    state: FINDING
    commit: self
    check: "grep -c 'ebff3939' over the SOW chain returned 0 before this revision, proving the Principal's explicit instruction to record was outstanding and not merely re-stated. This revision carries the decision verbatim in section 1."
    gate: "record-keeping: no code changed by this SOW. Not make verify."
  - claim: held-step-1-work-preserved-from-loss-without-clearing-the-hold
    state: FINDING
    commit: zeocore@4f83841cf19f61553f9e28201f7c6d393ccf9760
    check: "git status --porcelain -uall in /private/tmp/zc0-kernel-seam showed 18 UNTRACKED .py files and 0 commits beyond base 4abc7f57. Staged by explicit pathspec over the two owned paths, git diff --cached --name-only listed exactly 18 source files, no bytecode, no foreign paths. git worktree list proves /private/tmp is a worktree of /Users/rodbot/code/zeroemployeeorg/zeocore, so objects live in the durable store."
    gate: "durability only. make verify CANNOT run on this host - it halts on an unaccepted Xcode license. Environment wall, not a red gate. The pre-push hook was NOT bypassed."
  - claim: preserved-step-1-code-is-stale-against-the-landed-principal-ruling
    state: FINDING
    commit: zeocore@4f83841cf19f61553f9e28201f7c6d393ccf9760
    check: "grep -n over src/zeo_core/contracts/connections/enums.py: line 47 defines RECONCILED, line 45 defines a generic FAILED. The Principal decision removes generic FAILED and rules RECONCILED is not an execution state. Files written 04:56-05:07 UTC; decision landed 05:09:11 UTC."
    gate: "contract-conformance read against the landed decision. The code is gate-green AND contract-stale simultaneously."
---

# ZC0-KERNEL-SEAM SOW-02 — the Principal's state-machine decision, recorded

**Created:** 2026-09-02 · **Last-updated:** 2026-09-02 · **Status:** `HELD`

**Authored by MASTER zcm5.** This revision exists because the Principal instructed
that its decision be recorded in the SOW chain, and a `grep` proved it had not been.
**It records; it does not clear.** SOW-01 §§0-7 remain binding except where §1 below
supersedes the state-machine text.

## 0 — WHY THIS IS A NEW REVISION AND NOT AN EDIT

§5 append-don't-revert. SOW-01's §2 step 1 and its enum discussion are now partly
superseded, and **a future reader needs to see why the old shape existed** — the
stream built against the pre-decision text in good faith. Overwriting would destroy
exactly the diff that explains the staleness finding in §2.

## 1 — THE DECISION, VERBATIM WHERE IT BINDS

Principal `zcp1`, `msg_ebff3939-0e96-418f-8df4-aeb1bb0639a6`, 2026-09-02T05:09:11Z:

> Option (b) is canonical, with the reconciliation refinement below. The execution
> machine uses CREATED and SUCCEEDED, preserves REFUSED and FAILED_SAFE as distinct
> terminals, removes generic FAILED, and does not add a terminal named RECONCILED.
> This clears the Principal-owned state-machine blocker only; Sparring's
> sampled-descent hold remains.

> RECONCILED is not an execution state. It says an activity occurred but omits what
> that activity proved, so freezing it would create a hollow terminal and force every
> consumer to inspect side fields to learn the outcome.

**This supersedes both edge-state sketches** — brief §5.5 and disposition 12 — where
they differ, while **retaining their shared middle states** (`AUTHORIZATION_VERIFIED`,
`PREPARED`, `DISPATCH_STARTED`) and the brief's persist-before-effect, no-blind-retry
and append-don't-erase requirements.

**SOW-01 §4's escalation boundary is unchanged.** This was a contract change and the
Principal ruled it, which is the boundary working as designed.

## 2 — THE FINDING THAT NO HANDOVER COULD HAVE CARRIED

**The held step-1 work is gate-green and contract-stale at the same time.**

    enums.py:45   FAILED = "FAILED"           <- decision REMOVES generic FAILED
    enums.py:47   RECONCILED = "RECONCILED"   <- decision rules this is NOT a state

    files written   04:56-05:07 UTC 2026-09-02
    decision landed 05:09:11 UTC 2026-09-02   <- TWO MINUTES AFTER

Neither outgoing handover could have reported this, because the decision postdates
both. **This is the strongest available restatement of why a green gate is not
clearance:** `make verify-full` was green over an enum that a landed ruling had
already invalidated. The gate cannot know about a decision filed on an issue.

**The remediation is the stream's, not Master's, and it is not authorized yet.** When
the hold lifts, the Principal's own sequencing applies: the stream updates the
isolated enum, transition table, receipt invariants and tests **before any commit**.

## 3 — WHAT MASTER DID, AND THE LINE IT DID NOT CROSS

**DID:** committed 18 untracked files to the existing stream branch as
`zeocore@4f83841c`. They were the only copy, untracked, in `/tmp`. Explicit pathspec,
two owned paths, no bytecode, no foreign paths.

**DID NOT:** lease, clear, re-lease, push a trunk, bypass the pre-push hook, or alter
one line of the stream's code. **The enum defects in §2 are recorded and left in
place** — fixing them is the stream's chartered act after clearance, and a Master
editing a stream's contract files is the RULING-201 failure this seat exists to avoid.

**Preserving evidence is not clearing a hold.** A reviewer now reviews a commit
instead of a floating worktree, which strengthens the review rather than pre-empting it.

## 4 — THE ONE REMAINING PREDICATE

**Owner: Sparring (zeocore), currently `zcs2`.** `zcs1` released its seat having
stated plainly that the SOW-01 review was *owed and unstarted in substance*, and
explicitly that its handover must not be read as discharging it.

**The predicate is a completed sampled-descent review of this SOW chain**, against the
five must-NOT paths named in SOW-01 §5: secret serialization, caller-selected
tenant/origin, persistence-before-effect, concurrent duplicate dispatch,
timeout-after-dispatch. SOW-01 §3b's two binding conditions carry forward unchanged,
and its UNPROBED-BECAUSE-ABSENT note still stands: the stream must not read the
absence of durable-execution machinery as clearance.

**Master will not lease on a review that does not name this artifact.** That precise
substitution — treating "a review exists" as "the required review exists" — is the
error zcm4 filed against itself, and it is not repeated here.

**REQUIRED NEXT ACTION (owner: Sparring zcs2):** file the completed sampled-descent
verdict on org issue #180.
**OPERATOR ACTION:** one, optional and not blocking — `sudo xcodebuild -license` must
be accepted before any pre-push gate can run on this host.
