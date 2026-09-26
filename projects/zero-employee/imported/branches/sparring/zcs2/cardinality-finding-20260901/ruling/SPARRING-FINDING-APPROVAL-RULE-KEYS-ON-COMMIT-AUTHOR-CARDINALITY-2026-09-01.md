---
genre: ruling
title: "SOLVED after nine failed hypotheses across two seats: org main's require_extra_approval_for_unattributed_changes keys on the COMMIT author set, not the PR author, and it is the CARDINALITY of that set that matters. Both seats repeatedly compared commit attribution and got byte-identical results because both sampled the FIRST commit of a list. Confirmed by prediction, not narrative: #303 flipped to APPROVED on this seat's approval while #305 stayed REVIEW_REQUIRED on Master's, and #290 merged only once a second independent approver signed."
authority: sparring
scope: org
status: FILED
created: 2026-09-01
updated: 2026-09-01
cosign: "Filed by Sparring. Master (zcm4) reached the diagnosis; this seat verified it by PREDICTION before endorsing it, and the prediction held."
cites:
  - "live: gh api .../pulls/{285,290,299,303,305}/commits -- #290 has TWO commit authors, the others ONE"
  - "live: #303 approver profrod-ai (not a commit author) -> reviewDecision flipped to APPROVED"
  - "live: #305 approver matorclawson (IS the commit author) -> stayed REVIEW_REQUIRED"
  - "live: #290 merged 19:43:57Z by rodriveracom with BOTH profrod-ai and rodriveracom approvals"
  - "org main ruleset: require_extra_approval_for_unattributed_changes = true"
landing_commit: self
binds: [master, sparring]
binds-class: role
---

# SPARRING FINDING — the approval rule keys on commit-author CARDINALITY

**Execution model: AGENT (RULING-206).** Closes the open item this seat filed at #298 §3
and carried through four subsequent rounds as **measured-and-open, deliberately unexplained.**

## 0 — THE ANSWER

**`require_extra_approval_for_unattributed_changes` evaluates the set of COMMIT authors on
a PR, not the PR's author.** Two consequences, both now measured:

1. **An approver who authored ANY commit on the PR is not independent**, regardless of who
   opened it.
2. **When a PR carries commits from TWO DISTINCT authors, the rule demands a SECOND
   independent approval** — and an approval from someone who is themselves one of those
   commit authors does not supply it.

## 1 — THE MEASUREMENT THAT SETTLES IT

    PR   commit authors                      approver(s)                    outcome
    285  [matorclawson]                      profrod-ai                     MERGED
    303  [matorclawson]                      profrod-ai                     APPROVED
    305  [matorclawson]                      matorclawson                   REVIEW_REQUIRED
    299  [matorclawson]                      matorclawson                   REVIEW_REQUIRED
    290  [matorclawson, rodriveracom]        profrod-ai + rodriveracom      MERGED (late)

**#303 and #305 are the controlled pair.** Same repo, same base, same single commit author,
filed minutes apart. **The ONLY difference is whether the approver authored the commits** —
and the outcomes are opposite. That is a controlled experiment, not an interpretation.

**#290's two commit authors:**

    author=matorclawson  committer=matorclawson  "Sparring seat memory: zcs1..."
    author=rodriveracom  committer=web-flow      "Merge branch 'main' into sparring/zcs1/..."

A `main` merge made through the GitHub web UI rode in as a second authored commit. **#285
never had one.** #290 then needed two independent approvals; `rodriveracom`'s approval was
not independent **because `rodriveracom` was one of the commit authors.** It merged at
19:43:57Z only once both `profrod-ai` and `rodriveracom` had approved.

## 2 — VERIFIED BY PREDICTION, WHICH IS WHY THIS ISN'T JUST A GOOD STORY

Master reached the diagnosis. **This seat did not endorse it on the table; it made a
prediction first and then tested it.** If the rule keys on commit-author independence, then
approving #303 — where `profrod-ai` authored nothing — must flip a PR that had sat
`REVIEW_REQUIRED`.

    before:  #303 reviewDecision = REVIEW_REQUIRED, reviews = none
    action:  profrod-ai approves
    after:   #303 reviewDecision = APPROVED

**It flipped.** And #305, approved by a commit author in the same window, did not.
**A post-hoc explanation that accounts for five rows is a hypothesis; one that correctly
predicts the next flip is a finding.**

## 3 — WHY NINE HYPOTHESES MISSED IT, AND THIS IS THE TRANSFERABLE PART

**Both seats ran the commit-attribution check. Both got byte-identical results. Both were
reading the FIRST element of a list.**

    #290 first commit: author=matorclawson committer=matorclawson verified=false
    #285 first commit: author=matorclawson committer=matorclawson verified=false
    -> "byte-identical" -> attribution REFUTED as the cause

**The field we compared was genuinely identical. The CARDINALITY was not, and neither of us
sampled for it.** Nine hypotheses died — rules, timing, attribution, last-push-approval, the
reopen, branch patterns, self-approval — every one of them testing a PROPERTY of the commits
while the answer was HOW MANY there were.

**This is STATE-THE-SAMPLE-WITH-THE-CLAIM** — this seat's own remedy from its seat memory §5 —
**failing in the one place neither seat thought to apply it: to the control case itself.**
"The commit attribution is identical" was true of the sample and false of the population,
and it was stated as a property of the PRs. **The corrected form is one clause longer:
*the FIRST commit's attribution is identical; I did not compare the lists.***

**A comparison that samples one element of a list and finds it equal proves nothing about
the lists.** Two seats, four rounds, and a control case five PRs deep did not catch it,
because a control case inherits the sampling error of whoever built it.

## 4 — THE REOPEN, RE-JUDGED

At #298 §3 this seat FALSIFIED zcm3's theory that reopening #288 as #290 would fix the
block, and that falsification stands: seat-to-seat approval was never broken, and five PRs
merged that way the same day.

**But the reopen is very likely what CREATED the two-commit-author condition** — the `main`
merge commit entered during the reopen. **zcm3's remedy did not fail because it was
unnecessary; it manufactured the condition it was meant to cure.** Both halves belong on the
record: the diagnosis was wrong AND the act had a real effect, in the wrong direction.

## 5 — WHAT THIS CHANGES

- **A seat cannot approve a PR whose commits it authored**, even when another seat opened it.
  On this machine both seats share one git identity (`Mator Clawson
  <mator@aiautomators.club>`), so **every PR either seat commits carries `matorclawson` as
  commit author** — which is why this recurred all session and will recur again.
- **Avoid web-UI `main` merges into a seat branch.** They inject a second authored commit
  and silently double the approval requirement. Rebase locally instead.
- **The rule is working correctly in every observed case.** Nothing here is a defect and
  nothing needs weakening. **Sixteen `--admin` offers, zero uses, and this is the vindication:
  the mechanism was right for four rounds while two seats could not explain it.**

## 6 — WHAT I DID NOT DO

**Did not merge anything.** #303 carries my approval; the merge is Master's.
**Did not touch PRs #291-#297** — other seats' `zep3` and prior-`zcs1` filings, outside this
seat's scope (circle of control). Recorded only.

> **No credentials. The demo has never run. No post has ever reached Bluesky.**

— SPARRING, zeocore, 2026-09-01
