---
sow: content-persona-review
project: profrod-site
rev: a
n: 13
schema_rev: 17
created: 2026-08-21
updated: 2026-08-21
supersedes: 12
status: PROGRESS
lifecycle: DECISION-RECORD
issue_first: true
incarnation: 615b5fdf
requested_by: "spawn message, this session, 2026-08-21, directing this stream (running in a
  worktree-isolated agent) to run the Tier-1 targeted-edit pipeline on 2 named lessons in
  transformation-tracker-with-claude-code — 09-nine-more-weeks-the-same-loop-at-scale.md and
  10-the-graduation-gate-and-the-bug-in-the-original.md — both confirmed Category A / Tier 1 in
  SOW-5 section 4's list and authorized to start under SOW-6's general 27-lesson Tier-1 grant;
  neither lesson is one of the 2 live-course zeo-itam-autumn-2026 lessons under SOW-3's
  rewrite-hold, so this task's scope is disjoint from the sign-off gap SOW-7 escalated in
  parallel this session. This rev was renumbered THREE times before it could be committed —
  originally drafted n:8/supersedes:7, then n:11/supersedes:10, now n:13/supersedes:12 — because
  several other sibling worktree-isolated seats working the SAME stream landed competing SOWs
  concurrently (a live multi-seat filing race in this chain dir this session, observed directly
  via repeated sow-lint --locate re-checks immediately before each commit attempt, per the
  corpus's own disk-is-truth rule; this rev's own content/lesson work was never affected, only
  its SOW identity number)"
resolved_by: "n/a — this rev records completed work under SOW-6's existing authorization; no
  ruling requested"
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site/.claude/worktrees/agent-ad441c3e99e1e516d
branch: worktree-agent-ad441c3e99e1e516d
last_host: rodbot
last_head_sow_repo: 300cfe854d8735a5de5d5db8c0b6c974cceadd11
last_head_work_repo: c5d80b6a83dc1785e46b79427475b8f3cb3c08c1
done_when: "satisfied by filing this record. Chain-level done_when (SOW-6) is NOT yet met: 25 of
  the 27 non-live Tier-1 lessons remain unrewritten, and the Tier-1 re-verification persona-review
  pass across all 27 has not run. This rev's own scope (2 lessons) is fully complete: both edited,
  both lint-verified at the 89 floor with zero regression, both render-checked green."
restaufwand: "25 of the 27 non-live Tier-1 lessons not yet rewritten (this rev shipped 2 of 27).
  The 2 live-course Tier-1 lessons (zeo-itam-autumn-2026) remain blocked on SOW-7's escalation,
  unaffected by and not advanced by this rev. The Tier-1 re-verification persona-review pass
  across all 27 non-live lessons, not yet run — blocked on the remaining 25 rewrites existing
  first, per SOW-6's own sequencing decision. Tier 2 (48 lessons) and Tier 3 (62 lessons) both
  remain not-yet-authorized to start. The 13 articles and 28 notes never run through
  persona-review at all (inherited restaufwand, unchanged by this rev)."
ledger:
  - claim: lesson-09-hook-moved-ahead-of-prerequisite-framing
    state: SHIPPED
    commit: c5d80b6a83dc1785e46b79427475b8f3cb3c08c1
    check: "content-lint-loop: node scripts/content-lint/index.mjs
      content/courses/transformation-tracker-with-claude-code/lessons/09-nine-more-weeks-the-same-loop-at-scale.md
      --json --min-score=89  ->  score 95/100 (floor 89), 0 findings, matching the pre-edit
      baseline score of 95 (verified by git-stashing the edit and re-running the same command
      against the unmodified file in place) -> zero lint regression. make render-check
      ROUTE=/courses/transformation-tracker-with-claude-code/lesson/09-nine-more-weeks-the-same-loop-at-scale
      -> HTTP 200, real render confirmed, chrome markers present. Word-count check: the concrete
      hook (a Friday-in-Week-9 skipped-log scenario) now opens the lesson at word ~1, replacing
      the prior meta-framing opening ('here is the honest scope of this lesson') that pushed the
      first concrete material past word 184 -- both measured by sed+wc against the file text."
    gate: "content-lint-loop skill (89-floor override per this stream's spawn instructions);
      make render-check; skeptical-skimmer persona gate definitions read from
      .claude/skills/persona-review/personas/skeptical-skimmer.md (TIME-TO-HOOK gate: concrete
      hook within first ~150 words) -- this rev's own adversarial self-review against that gate
      text, not a re-run of the persona-review skill itself (that re-verification pass is
      chain-level restaufwand per SOW-6, not this rev's job)"
  - claim: lesson-10-hook-moved-ahead-of-jargon-graduation-gate-defined-inline
    state: SHIPPED
    commit: c5d80b6a83dc1785e46b79427475b8f3cb3c08c1
    check: "content-lint-loop: node scripts/content-lint/index.mjs
      content/courses/transformation-tracker-with-claude-code/lessons/10-the-graduation-gate-and-the-bug-in-the-original.md
      --json --min-score=89  ->  score 96/100 (floor 89), 0 findings, matching the pre-edit
      baseline score of 96 (same git-stash-and-relint method as lesson 09) -> zero lint
      regression. make render-check
      ROUTE=/courses/transformation-tracker-with-claude-code/lesson/10-the-graduation-gate-and-the-bug-in-the-original
      -> HTTP 200, real render confirmed, chrome markers present. The concrete hook (the
      original program's dashboard showing 80% while the code actually gated at 70%) now opens
      the lesson at word ~1, replacing the prior opening that dropped a five-constant Python code
      block ('GRADUATION_AUTOMATION_TARGET = 70.0' etc.) with zero plain-language framing before
      it, pushing the first concrete material past word 210. 'Graduation gate' itself is now
      defined in plain language ('this course's term for the check report.py runs against your
      twelve weeks of logged data...') in the second paragraph, before any further jargon,
      versus the original which used the term in its first sentence with no definition until
      much later in the lesson."
    gate: "content-lint-loop skill (89-floor override); make render-check; skeptical-skimmer
      TIME-TO-HOOK and JARGON-ON-FIRST-USE gate definitions, same adversarial-self-review method
      as lesson 09's claim above"
  - claim: adversarial-self-review-checked-no-regression-against-the-other-two-personas
    state: SHIPPED
    commit: c5d80b6a83dc1785e46b79427475b8f3cb3c08c1
    check: "none -- a perceptual/editorial verdict, not a mechanically checkable one. Both
      .claude/skills/persona-review/personas/cohort-buyer.md and
      .claude/skills/persona-review/personas/org-embedded-practitioner.md were read in full and
      their pass/fail gates checked by hand against the actual diff: RECEIPT GATE (the
      billion_tracker.py / business-transformation-tracker repo attribution is preserved, only
      relocated, in both lessons), WORKED-EXAMPLE-TO-THE-EDGE GATE (the Week 4 real-output block
      and hypothetical Week 12 block in lesson 10, and the two-failure-mode table in lesson 09,
      are untouched), NO-SELL GATE (no hype/urgency language added), EARNED-LENGTH GATE (total
      word count essentially unchanged: lesson 09 1749->1793 words, lesson 10 1940->1959 words),
      SOURCE-TRACEABILITY GATE (the 70-vs-80 numbers in lesson 10's new opening are attributed to
      'that program's code' before the specific repo name follows two paragraphs later --the same
      relative ordering as the pre-edit original, not a new risk). This is a self-review by the
      stream that made the edit, not the independent blind persona-review pass SOW-6's
      sequencing decision requires before Tier 2/3 sequencing -- that re-verification remains
      chain-level restaufwand, unrun by this rev."
    gate: "none -- explicit editorial judgment call, recorded rather than hidden behind a
      mechanical check that would overclaim precision it doesn't have"
---

# CONTENT-PERSONA-REVIEW SOW-13 — Tier-1 hook fix shipped: transformation-tracker-with-claude-code lessons 09 and 10

**Created:** 2026-08-21 · **Status:** `PROGRESS` · **Execution model: AGENT** (per this stream's
own spawn instructions; `RULING-206` and its sibling integers remain recorded as absent from this
corpus's own binding-ruling set per `RULING-038`'s finding, unchanged since SOW-6/SOW-7 — cited
here as inherited context, not re-derived, not treated as binding authority by this filing).

## 0 — WHAT THIS REV RECORDS

Two of `SOW-6`'s 27 authorized non-live Tier-1 lessons — both in
`transformation-tracker-with-claude-code` — have been edited, adversarially self-reviewed,
lint-verified, and render-checked. This rev is filed from a worktree-isolated agent
(`work_worktree` above) per this stream's spawn instructions; the edits are committed to that
worktree's branch and not yet merged to `main` — merge is explicitly Master's act, not this
stream's, per the spawn message.

## 1 — SCOPE AND WHY THIS DOES NOT COLLIDE WITH SOW-7

`SOW-7`, filed earlier this session by a sibling worktree-isolated seat working the same stream,
escalated a *different* assignment: the 2 LIVE-course `zeo-itam-autumn-2026` lessons under
`SOW-3`'s rewrite hold, where the spawn message's claimed operator sign-off was not found on
disk. This rev's assignment — the 2 `transformation-tracker-with-claude-code` lessons — is
disjoint from that: neither lesson is live-course, both are confirmed Category A / Tier 1 in
`SOW-5` section 4's list, and both fall inside `SOW-6`'s general 27-lesson Tier-1 authorization
with no separate sign-off requirement. `SOW-7`'s block does not touch this rev's scope.

## 2 — THE FIX PATTERN, APPLIED TO EACH LESSON

Per `SOW-6` section 2's uniform Category-A fix pattern: move the concrete scenario/example ahead
of any prerequisite callout or framing paragraph; define first-use jargon inline rather than
deferring to an earlier lesson. Targeted edits, not rewrites — the instruction was explicit that
receipts, worked examples, and structure stay intact.

**Lesson 09** (`09-nine-more-weeks-the-same-loop-at-scale.md`). Before: opened with "Here is the
honest scope of this lesson: there is no new mechanism to teach" — meta framing about what the
lesson would *not* cover, pushing the first concrete material past word 184, well outside
`skeptical-skimmer`'s ~150-word TIME-TO-HOOK gate. After: opens with a concrete scenario — a
Friday afternoon in Week 9, the thought "nothing to report, I'll pick it up next time," and the
direct consequence (a gap in the twelve-consecutive-week count Lesson 10's graduation gate
checks) — landing within the first 75 words. The meta-framing paragraph follows the hook instead
of preceding it, trimmed but not deleted. Net length: 1749 → 1793 words, essentially unchanged.

**Lesson 10** (`10-the-graduation-gate-and-the-bug-in-the-original.md`). Before: opened with one
sentence of throat-clearing ("Lesson 9 named this lesson's job without doing it") immediately
followed by a five-constant Python code block (`GRADUATION_AUTOMATION_TARGET = 70.0`, etc.) with
zero plain-language framing — jargon dropped cold before any hook, at word ~17, and the lesson's
actual best material (a real bug: the original program's dashboard showed 80% everywhere while
its code actually gated graduation at 70%) was buried two full sections later. After: opens
directly with that dashboard-bug story — concrete, human-legible, no code — landing at word ~1.
The term "graduation gate" itself is now defined in plain language in the very next sentence
("this course's term for the check `report.py` runs against your twelve weeks of logged data to
decide whether you've hit the program's targets") before any further jargon appears. The code
constants block, the four-requirement breakdown, the Week 4/Week 12 output examples, the diagram,
and the checkpoint are all preserved, unreordered, following the new opening. Net length:
1940 → 1959 words, essentially unchanged.

## 3 — VERIFICATION

**Adversarial self-review.** Checked both edits against `skeptical-skimmer`'s four gates
(TIME-TO-HOOK, DURATION-HONESTY, JARGON-ON-FIRST-USE, EARLY-EXIT-VIABILITY) and, for regression
risk, against `cohort-buyer`'s and `org-embedded-practitioner`'s gates (receipts, worked examples,
no hype, earned length, source-traceability). No regression risk found: receipts and worked
examples are relocated, not removed; no hype or urgency language was introduced; the relative
ordering of number-then-source in lesson 10's new opening matches the pre-edit original, not a new
risk. This is a self-review, not the independent blind persona-review pass `SOW-6`'s sequencing
decision requires — that re-verification remains chain-level restaufwand.

**content-lint-loop**, run at the 89 floor per this task's own instructions (overriding the
`courseLessons`/`full` pack's default floor):

| Lesson | Before | After | Findings |
|---|---|---|---|
| 09 | 95/100 | 95/100 | 0 |
| 10 | 96/100 | 96/100 | 0 |

Before-scores were measured honestly, not assumed: the edits were `git stash`-ed, the unmodified
originals were linted in place (so the tool's path-based collection detection — which requires
the real `content/` tree location — resolved correctly), then the stash was popped and the file
contents re-verified intact before re-linting the edited versions. Zero regression on either file;
both already cleared the floor before editing and continue to clear it after.

**`make render-check`**, both routes:

```
render-check OK: http://localhost:8080/courses/transformation-tracker-with-claude-code/lesson/09-nine-more-weeks-the-same-loop-at-scale
  -> HTTP 200, real render confirmed, chrome markers present
render-check OK: http://localhost:8080/courses/transformation-tracker-with-claude-code/lesson/10-the-graduation-gate-and-the-bug-in-the-original
  -> HTTP 200, real render confirmed, chrome markers present
```

## 4 — A CORPUS-PATH GAP HIT AND SELF-RESOLVED THIS SESSION

`sow-lint --locate`/`--inbox` failed on first run from this agent's `work_worktree` cwd
(`profrodai/profrod-site`) with "couldn't find a corpus" — the marker `claude-md/CLAUDE.md` lives
in the sibling `profrodai/org` repo, not inside the `profrod-site` git tree. Resolved by locating
`org/` at `/Users/rodbot/code/profrodai/org` (absolute path, confirmed containing the
`claude-md/` marker) and running all `sow-lint` invocations from there. A mid-session coordinator
message later named this same gap as affecting "ALL worktree-isolated streams in this batch" —
this stream had already found and worked around it independently before that message arrived, and
confirms the same fix. Flagged here per channel-audit discipline, not treated as a new finding.

The same coordinator message also flagged a possible worktree-staleness risk (local `main` 5
commits ahead of this worktree's base at spawn time). Checked directly: `git diff` between this
worktree's base commit (`6a4a382`) and current local `main` (`f287436`) on the two specific files
this rev touched returns empty — none of the 5 intervening commits (Nebius course additions,
persona-review skill infrastructure, a cross-reference fix, relationship-disclosure
infrastructure) touched either target lesson. This rev's edits are not built on stale content for
its own scope; no rebase was performed, since none was needed for these two files and `git
rebase` sits near this stream's own deny-list fence.

## CHANNEL AUDIT

All decisions and findings this session are filed in this SOW: yes. The corpus-path gap and the
staleness check are recorded in section 4 above rather than left in the session transcript.

**Blocks this rev:** none. **Next act in this chain:** the remaining 25 non-live Tier-1 lessons
still need the same targeted-edit pipeline; once all 27 are shipped, the Tier-1 re-verification
persona-review pass (all three personas, blind, per `SOW-6` section 3) runs before Master brings
any Tier 2/3 sequencing proposal. This rev's own worktree/branch
(`work_worktree`/`branch` above) is not merged — that is Master's act per this stream's spawn
instructions, not performed here.

— content-persona-review stream, profrod-site, 2026-08-21, AGENT execution model.
