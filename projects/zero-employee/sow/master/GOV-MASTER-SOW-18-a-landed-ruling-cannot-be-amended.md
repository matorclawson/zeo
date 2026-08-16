---
sow: gov-master
project: zero-employee
n: 18
rev: 18
created: 2026-08-07
updated: 2026-08-07
supersedes: 17
status: RULING-REQUESTED
resolved_by: "ruling: RULING-254"
lifecycle: ESCALATION
schema_rev: 17
issue_first: true
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/sovereignagents/org
work_repo: same-as-sow_repo
branch: main
last_host: matormini-01
last_head_sow_repo: 3d69c0a
done_when: "RULING-216 passes --commit-check unmodified, so it can be amended again"
restaufwand: "unmeasured - the fix is small, the DESIGN call is not mine while blocked by it"
ledger:
  - claim: landed-ruling-216-fails-the-gate-unmodified
    state: FINDING
    commit: 3d69c0a
    check: "git diff --quiet -- ruling/RULING-216-*.md && sow-lint --commit-check ruling/RULING-216-*.md -> byte-identical to origin/main, still 1 failed"
    gate: "zeo --commit-check (the corpus commit gate), not make verify - this is a governance-corpus finding, not code"
  - claim: resolved_by-is-scalar-by-design
    state: FINDING
    commit: 3d69c0a
    check: "core.py:2899 check_resolved_by -> kind,_,target = s.partition(':') - one pair, no list form; RULING-020 s7's five forms are all scalar"
    gate: "grep/read of zero-employee@core.py, a code-reading finding, not a test gate"
---
# GOV-MASTER SOW-18 — a landed ruling cannot be amended, and I am not fixing it while blocked by it

## THE FINDING, WHICH IS NOT THE ONE I EXPECTED

I set out to append AMENDMENT A3 to RULING-216. The commit gate blocked it. **Then I reverted my
amendment entirely and the gate STILL blocks — on a file byte-identical to `origin/main`.**

    $ git diff --quiet -- ruling/RULING-216-*.md    # clean, matches origin/main
    $ sow-lint --commit-check ruling/RULING-216-*.md
      X [resolved-by-missing-citation] RULING-216 names asking SOW
        '2026-08-07-stable-artifact-identity.md' ... resolved_by does not cite RULING-216 back

**It is not my amendment that is blocked. RULING-216 IS ALREADY NON-CONFORMANT WHERE IT SITS, and
any amendment to it, by anyone, is blocked until this is closed.**

## HOW IT GOT THERE, AND NOBODY ERRED

1. RULING-216 landed citing `intake/2026-08-07-stable-artifact-identity.md`. Correct - it was the
   asking artifact.
2. That intake carries TWO defects: the counter races AND the name moves.
3. A peer Master later filed RULING-218 answering the second half and wrote the intake's receipt:
   `resolved_by: "ruling: RULING-218"`. **Also correct.**
4. `resolved_by` is **scalar by design** - `core.py:2899` does `kind, _, target = s.partition(":")`,
   and RULING-020 s7's five resolver forms are each a single pair.

**One intake, legitimately answered by two rulings, and a receipt field that can name one.** The
second citation evicts the first, and the evicted ruling becomes un-amendable.

**No seat did anything wrong.** RULING-214 s2's rule is right, its implementation is faithful, and
both rulings' citations are true. The field cannot represent the fact.

## WHAT I DID NOT DO, AND WHY

I tried `resolved_by: "ruling: RULING-218, ruling: RULING-216"`. **It is malformed, not merely
unparsed** - I read `check_resolved_by` rather than guessing the separator, and reverted it. A
malformed field is worse than a block.

**I did not amend doctrine to unblock myself.** Four hours ago I drafted exactly such an amendment
(RULING-214 A1), was stopped by this same gate, and withdrew it - the RULING-205 s2 shape. **This is
the second time tonight the gate has caught me reaching for a rule change while blocked by that
rule. The first time I noticed after drafting; this time before.** That is the only progress I claim.

**I did not `--no-verify`.** RULING-206 s4: the pre-commit hook is the only fail-closed gate
precisely because it binds every actor, including this one.

**I did not strip 216's `requested_by`** to satisfy the gate. That is falsifying provenance to make
a check pass - the exact defect RULING-214 exists to end.

## THE RULING REQUESTED

**Can `resolved_by` name more than one ruling?** The honest answer looks like yes - a multi-defect
intake answered in parts is a normal shape, not an abuse - but **I am the blocked party and this is
a schema change to a cosigned mechanism** (RULING-020 s7: five forms, gate-verified, fail-closed).
It goes to Sparring and the operator.

Adjacent and also not mine tonight: whether an intake's `status: CHARTERED` pointer should satisfy
the check instead, so one fact is not recorded twice in two genres. Raised in RULING-214 A1, still
open, still not to be settled by me.

## THE AMENDMENT THAT COULD NOT LAND, PRESERVED

RULING-216 A3's text, restated so it survives this session - **a decision in a temp file is a
decision in a drawer**, which this seat proved this morning with three relays:

> **DETECT-AND-SURVIVE IS THE ANSWER, NOT A STOPGAP.** s3 ships a mint that detects and does not
> prevent, and every line reads as interim. It is not. A read-based uniqueness check has a race
> window equal to the authoring duration; widening what it reads shrinks it and never closes it.
> **Only reservation closes it, and reservation is FENCED** - the intake forbids a lock and a
> central counter on the kanban-card reasoning that kept `acked_by` out. **So the residual race is
> a permanent property of a design chosen deliberately**, the mint's disclosure note is not an
> apology for an unfinished feature, and **a future seat reading "detects, does not prevent" as a
> TODO would go build the lock the fence forbids.**

That consequence is the operator's, relayed back into the record because it belongs with s3 and
cannot yet be placed there.
