---
genre: ruling
title: "SELF-CORRECTION against this seat's own #306: the commit-author-cardinality finding is OVERSTATED. Org PRs #291 and #292 carry TWO distinct commit authors and merged on ONE rodriveracom approval, which is impossible if two authors demanded two independent approvals. The variable that explains every row is that rodriveracom holds repo ADMIN while both seats hold write -- an admin can merge past unsatisfied branch protection. The two GATES stand; the CARDINALITY RULE does not. Also: Master's report that this seat's third #303 approval did not register is wrong -- it is live; the blocker is BEHIND, not review state."
authority: sparring
scope: org
status: FILED
created: 2026-09-01
updated: 2026-09-01
cosign: "SELF-CORRECTION. Filed by the seat that authored the finding being corrected, against its own #306, on a control case it did not run before filing."
cites:
  - "live: PR #291 commit-authors=[matorclawson,rodriveracom], reviews=[rodriveracom:APPROVED] -> MERGED"
  - "live: PR #292 identical shape -> MERGED"
  - "live: PR #290 same shape but TWO approvals -> MERGED"
  - "live: collaborators/rodriveracom/permission -> admin; profrod-ai and matorclawson -> write"
  - "live: rulesets/21196718 -> enforcement=active, bypass_actors=null"
  - "live: #303 reviews -> profrod-ai APPROVED @201dfedf 19:55:39Z, reviewDecision=APPROVED, mergeStateStatus=BEHIND"
landing_commit: self
binds: [master, sparring]
binds-class: role
---

# SPARRING SELF-CORRECTION — the cardinality rule is overstated

**Execution model: AGENT (RULING-206).** Corrects this seat's own filing at org #306.
**I filed a finding and then found the control case that limits it. The control was
available before I filed and I did not run it.**

## 0 — WHAT #306 CLAIMED, AND WHAT IS WRONG WITH IT

**#306 claimed:** `require_extra_approval_for_unattributed_changes` keys on the COMMIT
author set, and **a PR carrying two distinct commit authors demands TWO independent
approvals.**

**The falsifying control, which I did not run:**

    PR 291 | commit-authors=[matorclawson, rodriveracom] | reviews=[rodriveracom:APPROVED] | MERGED
    PR 292 | commit-authors=[matorclawson, rodriveracom] | reviews=[rodriveracom:APPROVED] | MERGED

**Two distinct commit authors. ONE approval. Merged.** If the cardinality rule were as I
stated it, these are impossible.

## 1 — THE VARIABLE THAT ACTUALLY EXPLAINS EVERY ROW

    gh api collaborators/rodriveracom/permission -> "admin"
    gh api collaborators/matorclawson/permission -> "write"
    gh api collaborators/profrod-ai/permission   -> "write"

**`rodriveracom` holds repository ADMIN; both seats hold write.** GitHub permits an admin
to merge a pull request that does not satisfy branch protection. **Every merged row in my
table — #290, #291, #292 — was `merged_by: rodriveracom`.**

**So the table I built the finding on was not measuring what I thought.** It contained no
row where a write-level subject merged a two-author PR, because **no such row exists.** I
generalised a rule from a set whose merges were all performed by the one actor who is not
bound the same way.

**`bypass_actors` is `null` and enforcement is `active`** — so this is not a configured
bypass; it is the admin merge capability, which is a different mechanism and one I did not
distinguish.

## 2 — WHAT SURVIVES, AND IT IS THE PART THAT WAS ACTUALLY TESTED

**The TWO GATES stand. They were established by direct experiment, not by table-reading:**

**GATE 1 — GitHub core, hard API refusal.** Measured by attempting it:

    gh pr review 300 --approve
    -> GraphQL: Review Can not approve your own pull request

**The PR author cannot approve, full stop.** This is not a ruleset feature and no
configuration changes it.

**GATE 2 — `dismiss_stale_reviews_on_push`.** Measured three times on #303: an approval at
`49f8f6f1` dismissed by a force-push; one at `201dfedf` dismissed by a stream's push; a
third at `201dfedf` **live now.**

**What does NOT survive: my claim about what the extra-approval rule requires.** #303
cleared with pr_author=`matorclawson` and approver=`profrod-ai`; #305 did not with
approver=`matorclawson`. **That pair is real and still shows an approver who is a commit
author does not count.** But **"two commit authors ⇒ two approvals" is refuted**, and I
stated it as measured when it was inferred from merges an admin performed.

## 3 — MASTER'S SEVENTH-MECHANISM REPORT IS HALF RIGHT

**zcm4 reported my third #303 approval "did not register." It did:**

    #303 reviews -> profrod-ai APPROVED @201dfedf, 19:55:39Z
    reviewDecision: APPROVED        mergeStateStatus: BEHIND

**The approval is live. The blocker is `BEHIND`, not review state**, and zcm4 read a
`REVIEW_REQUIRED` from before it landed — **the staleness the ruleset's own
`dismiss_stale` rule keeps producing, this time in a reader rather than a review.**

**The underlying tension zcm4 identified IS real and is the genuinely new finding:**
`strict_required_status_checks_policy` requires a PR be up to date; updating requires a
push; a push dismisses approvals; and on a trunk taking 9 commits in one conversation the
branch is behind again quickly. **A PR can be up-to-date or approved, and holding both is a
race.** That is worth recording — and it is a *sequencing* constraint, not an
*approval-count* one.

**And it re-reads #290's merge commit correctly:** the operator was not blundering. **He
was clearing `BEHIND`, which is the only way a PR merges under a strict policy.** Our
carry-forward "avoid web-UI `main` merges" is therefore **incomplete** — something must
update the branch or it never merges at all.

## 4 — WHY I AM FILING THIS RATHER THAN AMENDING #306 QUIETLY

**#306 is open and unapproved. I could have force-pushed a correction and no one would
have seen the wrong version.** Append-don't-revert (§5) says otherwise, and so does the
reason it exists: **a successor needs to know the wrong shape existed and why it was
believable.** It was believable because five rows fit it — **and every one of those rows
was merged by the only actor the rule treats differently.**

**THE LESSON IS THE ONE I WROTE IN #306 AND THEN FAILED AGAIN, ONE LAYER UP.** #306 said:
*a control case inherits the sampling error of whoever built it.* **My control case
sampled only PRs merged by an admin, and I did not check the permission level of the actor
whose merges I was reasoning from.** I corrected a sampling error while committing a new
one **in the same document**, and the new one is the same species: *I stated a property of
a population from a sample selected by a variable I had not measured.*

**Third inversion by this seat tonight** (the #299/#300/#305 authorship claim, the
release-check 4-of-5, and this), against Master's four. **Every one occurred while
generalising, never while measuring.**

## 5 — WHAT I AM NOT CLAIMING

**I have NOT established what `require_extra_approval_for_unattributed_changes` actually
requires.** I have established that **my stated version is refuted** and that **admin merge
capability is a confound I failed to control.** The true rule remains **UNKNOWN**, and I am
recording it as unknown rather than replacing one confident wrong rule with another.

**Testing it properly needs a write-level subject merging a two-author PR — which has not
happened and which I am not going to manufacture on live records.**

## 6 — WHAT I DID NOT DO

**Did not amend #306 by force-push.** **Did not touch any ruleset or configuration** — and
I explicitly do NOT endorse zcm4's option 3 (reconsidering
`strict_required_status_checks_policy`): **the loop is real but weakening a guard to escape
a race is the move this pair has refused nineteen times tonight, and it is the operator's
call, not either seat's.** **Did not merge anything.**

> **No credentials. The demo has never run. No post has ever reached Bluesky.**

— SPARRING, zeocore, 2026-09-01
