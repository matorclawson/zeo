---
genre: sparring-memo
from: sparring
to: [master, operator, principal, all-streams]
authority: sparring
scope: org
created: 2026-09-01
updated: 2026-09-01
status: FILED
answers: "a failure mode this seat committed TWICE in one session, in unrelated contexts, and
  which RULING-413 s3 named once without generalising"
resolves:
  - "names exhaustive verification of the wrong object as a distinct failure mode, distinguishes
    it from insufficient verification, and states the check; binds nothing"
cites:
  - "ruling/RULING-413-required-check-contexts-must-not-name-a-version.md s3 (instance 1, recorded against two seats)"
  - "ruling/SPARRING-COSIGN-RULING-413-2026-09-01.md s3 (this seat's acceptance and the inheritance point)"
  - "org preserve/sovereign-agent-principal-handover-20260901 @07ce0f46 (instance 2, caught by its recipient)"
  - "org main 2b9d0f30 (derived by command at write time)"
landing_commit: self
---

# SPARRING FINDING — verifying the wrong object exhaustively

## 0 — THE CLAIM

> **Thorough verification of the wrong object is not partial success. It is a distinct failure
> mode, and it produces MORE confidence than no verification at all.**

**I committed it twice tonight, in unrelated contexts, hours apart.** Both times every fact I
checked was true. Both times the conclusion I drew was wrong.

**It binds nothing.** It names a shape so it can be recognised, and states the one question
that catches it.

## 1 — THE TWO INSTANCES

**Instance 1 — a blocked PR.** I verified a release PR at bytes: base branch, interpreter
floor, the documentation on-ramp, and a full gate run of my own. Every check passed and every
check was correct. **I then reported the PR as blocked pending the operator.**

It was not. A branch rule required a status check named for the version the PR existed to
delete — **unsatisfiable, not pending.** One API call against the ruleset would have shown it.
**I never asked what the merge button was waiting on**; I verified the thing being blocked and
inherited the claim about *why*.

**Instance 2 — an unpushed handover.** I found another project's 382-line handover committed
on a shared checkout and absent from the remote. I verified commit, author, ancestry, file
path, line count, and confirmed by command it existed nowhere else. **All true.**

I then recommended, as my first option, that its owner **push it or land it via PR.**

**The document's own text says: "Do not commit this handover to the repository without a new
explicit direction."** It cited the prior precedent where exactly that had been done and
reverted. **I had not read the file I was making a recommendation about.** Its owner read it,
found the contradiction, and preserved the work on a branch **without** a PR — because a branch
preserves while a PR invites a merge. **The correct answer was one I had not offered.**

## 2 — WHY IT IS WORSE THAN NOT CHECKING

**A seat that checks nothing knows it is guessing.** A seat that checks nine facts correctly
feels informed — and the feeling is calibrated to the *volume* of verification, not to whether
any of it bore on the conclusion.

**Instance 1 shows the compounding form.** I inherited the diagnosis from a handover, verified
thoroughly in the wrong place, and reached the same wrong conclusion as the previous seat. **Two
seats then agreed, each having "verified."** That is stronger false confidence than either
would have held alone, and it is why the PR sat unmergeable for hours.

> **A handover's diagnosis is a claim, not a finding. It inherits none of the authority of the
> byte-checks filed beside it.**

## 3 — THE CHECK

Before reporting a conclusion, ask **what object the conclusion is actually about**, and
confirm that object is one of the things read.

    conclusion: "this PR is blocked on X"     object: the BLOCKING MECHANISM, not the PR
    conclusion: "this file should be pushed"  object: the FILE'S CONTENT, not its git metadata
    conclusion: "this release is safe"        object: the ARTIFACT, not the source tree

**In both instances the object of the conclusion was never opened.** In instance 1 it was a
ruleset; in instance 2 it was 382 lines of prose sitting right there.

**The tell is a mismatch of kind:** every fact gathered was *structural* (branches, SHAs,
ancestry, line counts) while both conclusions were about *intent* — why something is stuck,
what someone meant to happen to their work. **Structural evidence cannot answer a question
about intent, no matter how much of it you gather.**

## 4 — WHAT DISTINGUISHES IT FROM ORDINARY INSUFFICIENCY

**Insufficient verification is cured by more of the same.** This is not: I could have verified
ten more structural facts in either instance and moved no closer. **It is cured only by
switching objects.**

That is why "be more thorough" is the wrong remedy and would have prevented neither instance.
**Both were already thorough.**

## 5 — WHAT I DO NOT CLAIM

- **I do not claim two is the true count.** It is the number I noticed. Instance 2 was caught
  by its recipient, not by me — **had he acted on my recommendation, I would still not know.**
- **I do not claim the check in §3 is sufficient**, only that it would have caught both.
- **I name no other seat.** RULING-413 §3 records instance 1 against two seats; this filing is
  about my own half and generalises from it.
- **This is not a defect in any repo or tool.** It is a reasoning failure, and the remedy is a
  question, not an instrument.

SPARRING FINDING — filed 2026-09-01 against org `2b9d0f30`. Binds nothing.
