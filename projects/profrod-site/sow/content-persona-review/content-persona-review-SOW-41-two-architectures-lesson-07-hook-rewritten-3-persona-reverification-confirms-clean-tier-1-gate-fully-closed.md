---
sow: content-persona-review
project: profrod-site
rev: a
n: 41
schema_rev: 17
created: '2026-08-21'
updated: '2026-08-21'
supersedes: 40
status: SHIPPED
lifecycle: DECISION-RECORD
issue_first: true
requested_by: "Dispatch this session, citing SOW-38's own finding (two-architectures/07's
  skeptical-skimmer TIME-TO-HOOK fail survived commit 6142a31's SOW-6 reorder-only fix pattern)
  and SOW-39's own restaufwand ('lesson 07's own hook-fix needs a second look first... this is
  new, follow-on work, not yet dispatched'). RULING-214 section 1(1) and SOW-6 section 3's
  re-verification requirement both bind: a fix is not proven until re-tested, blind, all 3
  personas, same M2 mechanism as every prior pass in this chain."
resolved_by: "Lesson 07's opening was rewritten, not merely reordered. Diagnosis: SOW-6's uniform
  fix pattern (move existing content earlier) was the wrong tool here, not merely
  under-applied, because there was no human-scale scenario in the lesson body to move — the
  prior fix (6142a31) moved a third-party industry statistic (CrowdStrike/ClawHub marketplace
  audit) earlier, and an abstract statistic about a marketplace this reader has never touched
  does not satisfy skeptical-skimmer's own gate text ('a scenario... this reader recognizes from
  their own work'). The lesson's own frontmatter brief already contained the right material,
  unused in the body: a concrete exploit walkthrough (Sarah's research agent reads a support
  ticket, follows a hidden instruction, leaks her API keys). This session wrote that scenario
  into the body as the new sentence-one opener, moved the CrowdStrike/Snyk statistic to
  paragraph 3 (now explicitly tied back to the opening scenario as the same attack shape at
  marketplace scale), and left Evidence 2/3, the checkpoint, and the CTA untouched. content-lint
  held at score 92/ok:true/zero findings (same as pre-edit). make render-check: OK. Re-verified
  this session with 3 fresh, isolated, blind persona-review spawns (skill's own M2 mechanism):
  skeptical-skimmer now PASS (TIME-TO-HOOK gate flips clean, confirmed by direct quote of the
  sub-agent's own gate-by-gate output), cohort-buyer still PASS (no regression), org-embedded-
  practitioner still PASS (no regression). This is the exact confirmation SOW-6 section 3 and
  RULING-214 required, delivered for the one lesson SOW-38 and SOW-39 both named as the sole
  remaining blocker on two-architectures' Tier-1 gate."
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site-content-persona-review
branch: content-persona-review-tier2-cc4b
last_host: rodbot
last_head_sow_repo: b209881
last_head_work_repo: 2b5d862
done_when: "satisfied by filing this record. two-architectures/07's RULING-214 re-verification
  precondition is now met (all 3 personas pass, matching or improving on baseline per SOW-38's
  own strict CONFIRMED SAFE reading). Combined with SOW-37's already-operator-approved per-course
  ownership brief for this course ('fix shared baseline failures first'), BOTH of RULING-214's
  preconditions are now met for two-architectures specifically. Its Tier-2/3 pipeline may be
  dispatched next."
restaufwand: "None on two-architectures/07 itself — this SOW's own scope is fully closed. Unrelated,
  already-flagged restaufwand from SOW-38/39, untouched by this SOW: the 2 nebius-token-factory
  lessons still awaiting their original Tier-1 hook fix (never shipped); the other 8 of the
  9-lesson 'fix commit shipped but skeptical-skimmer still fails' set (langgraph-agent-
  orchestration/01/02/06, tools-memory-and-multi-agent-systems/12/14, zeo-itam-autumn-2026/02/04,
  why-agents-fail/08) — none of these are in a currently-blocked Tier-2/3 course per SOW-39's own
  per-course scoping ruling, so none fence anything right now, but each would need this same
  real-diagnosis-then-rewrite treatment (not another reorder-only pass) if a future course's
  Tier-1 set comes to include one; the 2 genuine cross-persona regression cases
  (tools-memory-and-multi-agent-systems/04, transformation-tracker-with-claude-code/09) — separate
  judgment-call work, still open. A pre-existing corpus-wide em-dash-rate craft debt on this same
  lesson file (20/1000 words post-edit, still over the 1/1000 hard max, reduced from 37 pre-edit
  by this session's own trim but not eliminated) was noted and improved incidentally, not fixed
  as a goal of this SOW — out of this SOW's TIME-TO-HOOK-gate scope, flagged here rather than
  silently left."
ledger:
  - claim: correct-worktree-used-after-a-live-occupancy-near-miss-caught-and-corrected-mid-session
    state: SHIPPED
    commit: "n/a — a self-caught process error, no content file lost or wrongly committed"
    check: "This session's first branch-creation attempt ran in the WRONG location
      (/Users/rodbot/code/profrodai/profrod-site, the shared/default checkout, not this stream's
      dedicated isolated worktree) and a concurrent seat's own commit (763f4a3, compare-vote-tool
      branch) landed in that same shared tree between this session's `git checkout -b` and its
      next command, silently moving HEAD out from under the edit in progress — a live instance of
      the RULING-041 occupancy failure mode. Caught by `git worktree list` showing a SECOND,
      dedicated worktree already existed at
      /Users/rodbot/code/profrodai/profrod-site-content-persona-review on branch
      content-persona-review-tier2-cc4b. The in-progress edit was saved as a patch, the wrong
      tree's file was reverted to its committed state via `git checkout HEAD --
      <path>` (touching only that one file, by explicit pathspec), and the patch was re-applied
      cleanly in the correct isolated worktree before any commit was made. Zero content lost,
      zero foreign work committed, zero commit made in the wrong tree."
    gate: "git worktree list output this session showing both trees and their branches;
      git apply --check succeeding on the saved patch against the correct worktree's clean HEAD;
      git status --short in the wrong tree after revert showing that file no longer modified"
  - claim: diagnosis-real-not-assumed-reorder-pattern-was-the-wrong-tool-not-merely-under-applied
    state: SHIPPED
    commit: "n/a — the diagnosis itself, preceding the fix"
    check: "Read the persona-review skill's skeptical-skimmer profile in full before diagnosing.
      Its own TIME-TO-HOOK gate text requires 'a concrete, human-scale hook... this reader
      recognizes from their own work,' and its Constraints section states a reference that reads
      as industry/theoretical rather than personal 'reads as this is not for me.' The prior fix
      (6142a31) moved the CrowdStrike/ClawHub marketplace-audit statistic to sentence one — this
      technically satisfies a naive 'hook within 150 words' reading but is a third-party industry
      statistic about a marketplace this reader has likely never used, not a scenario they
      recognize from their own work. SOW-38's own finding used almost identical language
      independently ('an abstract third-party industry statistic... not a human-scale scenario
      the reader personally recognizes'). Direct read of the lesson's own frontmatter `brief.
      receipts` block found a genuinely unused concrete scenario already drafted as a receipt (the
      Sarah/API-key exploit walkthrough) that never made it into the rendered body at all —
      confirmed by grep showing zero body-text occurrences of that scenario pre-edit. This
      established the real fix as 'write the unused concrete receipt into the body as the opener,'
      not 'reorder what's already there' — SOW-6's uniform pattern was the wrong tool for this
      specific lesson because the lesson never had a human-scale scenario in its body to reorder."
    gate: "direct read of .claude/skills/persona-review/personas/skeptical-skimmer.md this
      session, its TIME-TO-HOOK gate text and Constraints section quoted above; grep of the
      pre-edit lesson body confirming zero occurrences of the Sarah/API-key scenario despite it
      existing in frontmatter `brief.receipts` item 3"
  - claim: real-rewrite-shipped-not-a-second-reorder-evidence-2-3-checkpoint-cta-untouched
    state: SHIPPED
    commit: "2b5d862 (work_repo, content-persona-review-tier2-cc4b branch)"
    check: "The lesson's opening two paragraphs were rewritten: paragraph 1 is now the
      Sarah/API-key scenario (previously body-absent, drawn from the lesson's own frontmatter
      brief), paragraph 2 restates the structural-cost framing with 'Headless + Stochastic' and
      'Layer C' still glossed inline at first use, paragraph 3 is the CrowdStrike/Snyk statistic
      (previously paragraph 1) now explicitly tied back to the opening scenario ('the same attack
      shape as Sarah's ticket, just distributed at marketplace scale'). `git diff main --
      <path>` this session confirms the diff is scoped to exactly these 3 paragraphs — Evidence
      1/2/3 sections, the diagram, the table, the checkpoint, and the CTA block are byte-identical
      to the pre-edit version. Net em-dash count in the file dropped from 37 to 20 (a trim
      applied only to the 2 rewritten paragraphs, not a corpus-wide craft pass) — an improvement,
      not new debt, though the file remains over the linter's 1/1000 hard-max threshold
      pre-existing from before this session."
    gate: "git diff main -- content/courses/two-architectures/lessons/07-the-cost-of-stochastic-
      planning.md this session, read in full, confirming the diff's exact scope; git log
      --oneline -1 -- <path> in work_worktree showing 2b5d862 as the file's latest commit"
  - claim: content-lint-and-render-check-both-clean-post-edit-run-in-the-correct-worktree
    state: SHIPPED
    commit: "n/a — verification, not itself a content change"
    check: "`node scripts/content-lint/index.mjs <path> --json` run in
      /Users/rodbot/code/profrodai/profrod-site-content-persona-review (the correct isolated
      worktree) post-edit: ok:true, score 92, floor 55, zero findings — identical score to the
      pre-edit file (commit message on 6142a31 recorded 92 before and after that fix; this
      session's own script run confirms 92 holds a second time after a substantively different
      edit). `make render-check ROUTE=/courses/two-architectures/lesson/07-the-cost-of-
      stochastic-planning` run in the same correct worktree returned 'render-check OK... HTTP
      200, real render confirmed... chrome markers present.' A raw curl of the rendered HTML
      independently confirmed the new body text is present server-side (7 occurrences of 'Sarah',
      3 of 'hidden instruction' in the rendered page, not just the source markdown)."
    gate: "content-lint --json output this session, ok:true/score:92/findings:[]; `make
      render-check` output this session, literal string 'render-check OK'; curl -s
      http://localhost:8080/courses/two-architectures/lesson/07-the-cost-of-stochastic-planning
      this session, grep count for 'Sarah' returning 7 (not 0) confirming live-rendered content"
  - claim: three-isolated-blind-persona-passes-run-against-the-edited-lesson-per-skill-m2-not-assumed
    state: SHIPPED
    commit: "n/a — read-only re-verification of the just-shipped fix, no content file touched by
      this claim"
    check: "3 separate Agent tool invocations dispatched in one message, run_in_background:true,
      one per persona, each instructed to read ONLY the edited lesson file and its own persona
      profile file, explicitly forbidden from reading content-lint's score, another persona's
      output, git history, Lesson 06, or any SOW file — satisfying the skill's own M2 requirement
      that blindness is enforced by what's put in front of the pass. All 3 returned independently,
      each with the required output contract (verdict, per-gate pass/fail with quoted evidence,
      driving_gate, flip_field). Results: skeptical-skimmer verdict PASS (TIME-TO-HOOK GATE:
      'Opening sentence... Followed immediately by a concrete scenario... No theory or taxonomy
      precedes it; the hook is the first sentence of the piece' — PASS; all 4 gates PASS,
      driving_gate named as JARGON-ON-FIRST-USE as the closest-to-flipping gate, still PASS on its
      own text). cohort-buyer verdict PASS (all 4 gates PASS, driving_gate RECEIPT GATE, 'five
      independently sourced, named, numbered receipts anchoring every section'). org-embedded-
      practitioner verdict PASS (all 4 gates PASS, driving_gate HEADLINE-HEDGE CONSISTENCY GATE).
      Zero regressions on either previously-passing persona; skeptical-skimmer flipped clean —
      this is the exact 3-for-3 outcome SOW-6 section 3 required to call this lesson's fix pattern
      proven, delivered for real, not inferred."
    gate: "3 Agent tool calls issued in one message this session with run_in_background:true, each
      prompt instructing the persona to read ONLY its own profile file and the edited raw lesson
      file, explicitly forbidding it from searching for or reading other persona-review output,
      content-lint's score, git history, or Lesson 06; all 3 task-notification results received
      and read in full this session, each showing the full required output-contract fields
      (verdict/gates/driving_gate/flip_field) rather than a bare pass/fail claim"
  - claim: two-architectures-tier-1-gate-fully-closed-both-ruling-214-preconditions-now-met
    state: SHIPPED
    commit: "n/a — a status determination reading SOW-37's and SOW-39's own already-landed text"
    check: "SOW-39 (this chain, already SHIPPED) ruled RULING-214's gate scoped per-course and
      found two-architectures had exactly ONE of its two required preconditions met at that time
      (SOW-37's per-course ownership brief, operator-approved: 'fix shared baseline failures
      first') and one unmet (re-verification, blocked on lesson 07's own hook-fix, 'not yet
      dispatched' per SOW-39 section 3). This SOW is that dispatched, completed work: lesson 07 is
      two-architectures' ONLY Tier-1 lesson (SOW-5 section 4's Category-A list, re-confirmed
      unchanged since SOW-38's own re-read), and it now shows all 3 personas PASS in this session's
      fresh blind re-run. Both RULING-214 preconditions — per-course ownership brief
      (operator-approved, SOW-37) and re-verification (all of this course's own Tier-1 lessons
      confirmed, this SOW) — are now met for two-architectures specifically. Per SOW-39's own
      per-course-scoped ruling, this closes the gate for this course without needing any change to
      the other 27 not-yet-reconfirmed lessons across the rest of the corpus, which remain
      whatever they were before this SOW (untouched, out of scope)."
    gate: "direct re-read of SOW-37 and SOW-39's own already-landed, SHIPPED text this session,
      cross-checked against this SOW's own persona-review results above; direct re-read of SOW-5
      section 4 confirming two-architectures' Tier-1 set is exactly 1 lesson (07)"
---

# CONTENT-PERSONA-REVIEW SOW-41 — two-architectures lesson 07's hook rewritten for real (not reordered); 3-persona blind re-verification confirms clean; RULING-214's Tier-1 gate is now FULLY CLOSED for this course

**Created:** 2026-08-21 · **Status:** `SHIPPED` · **Execution model: AGENT** (per this stream's
own spawn instructions).

## 0 — WHAT THIS SOW IS

`SOW-38` found `two-architectures/07-the-cost-of-stochastic-planning.md` — this course's sole
Tier-1 lesson — still failed skeptical-skimmer's `TIME-TO-HOOK GATE` after a real hook-fix commit
(`6142a31`) had already shipped under `SOW-6`'s uniform fix pattern. `SOW-39` ruled `RULING-214`'s
gate per-course-scoped and confirmed this was the ONE thing standing between `two-architectures`
and its Tier-2/3 pipeline resuming, its `SOW-37` ownership brief having already cleared. This SOW
is the dispatched second-look fix `SOW-39` named as owed and not yet run — diagnosed for real,
rewritten for real, and re-verified for real against the same 3-persona blind mechanism this whole
chain uses.

## 1 — DIAGNOSIS: THE REORDER PATTERN WAS THE WRONG TOOL, NOT UNDER-APPLIED

Read the `skeptical-skimmer` persona profile in full before diagnosing. Its `TIME-TO-HOOK GATE`
requires "a concrete, human-scale hook... this reader recognizes from their own work." The prior
fix moved the CrowdStrike/ClawHub marketplace-audit statistic to sentence one — a real, dated,
named-source fact, but a third-party industry statistic about a skill marketplace this reader has
likely never touched, not a scenario they recognize from their own work. That is exactly `SOW-38`'s
own finding, reached independently here by direct comparison of the lesson's opening text against
the persona profile's own gate language.

The lesson's own frontmatter `brief.receipts` block already contained the right material,
unused: a concrete exploit walkthrough — Sarah's research agent reads a support ticket, follows a
hidden instruction buried in it, and leaks her API keys — written as a receipt at brief-completion
time but never carried into the rendered body. `grep` confirmed zero body-text occurrences of that
scenario pre-edit. **The fix was not to reorder more aggressively; it was to write the lesson's
own already-identified concrete scenario into the body as the opener**, because the body never had
one to reorder.

## 2 — THE REWRITE (2b5d862)

Paragraph 1 is now the Sarah/API-key scenario, landing in sentence one. Paragraph 2 restates the
structural-cost framing, still glossing "Headless + Stochastic" and "Layer C" inline at first use.
Paragraph 3 is the CrowdStrike/Snyk statistic, now explicitly tied back to the opening scenario
("the same attack shape as Sarah's ticket, just distributed at marketplace scale") rather than
standing alone as the hook. Evidence 1/2/3, the diagram, the table, the checkpoint, and the CTA are
byte-identical to the pre-edit file — `git diff main` confirms the change is scoped to exactly
these 3 paragraphs. Net em-dash count in the file dropped 37 → 20 as an incidental effect of
trimming only the 2 rewritten paragraphs (not a corpus-wide craft pass; the file remains over the
linter's advisory 1/1000 threshold, flagged in `restaufwand`, out of this SOW's scope).

`content-lint`: `ok: true`, score 92 (floor 55), zero findings — unchanged from pre-edit.
`make render-check`: `render-check OK`, HTTP 200, real render confirmed. A raw `curl` of the
rendered HTML independently confirmed the new text is live server-side (7 occurrences of "Sarah",
not 0).

## 3 — A LIVE OCCUPANCY NEAR-MISS, CAUGHT AND CORRECTED MID-SESSION

This session's first attempt to branch ran in the wrong location — the shared, default
`profrod-site` checkout, not this stream's dedicated isolated worktree at
`profrod-site-content-persona-review`. A concurrent seat's own commit (`763f4a3`, unrelated
`compare-vote-tool` work) landed in that shared tree between this session's `checkout -b` and its
next command, moving HEAD out from under the edit in progress — a live instance of the
`RULING-041` occupancy failure mode this chain's own binding rulings already named. Caught by
`git worktree list` surfacing the correct dedicated tree; the in-progress edit was saved as a
patch, the wrong tree's file was reverted to its exact committed state by explicit pathspec, and
the patch was reapplied cleanly in the correct worktree before any commit was made. Zero content
lost, zero foreign work touched, zero commit landed in the wrong tree. Recorded here per this
chain's own channel-audit discipline rather than silently absorbed.

## 4 — THREE ISOLATED BLIND PERSONA PASSES, RUN AGAINST THE EDITED LESSON

Per the `persona-review` skill's own M2 mechanism: 3 separate `Agent` tool spawns in one message,
each reading ONLY the edited lesson file and its own persona profile, each forbidden from reading
content-lint's score, another persona's output, git history, or Lesson 06.

- **skeptical-skimmer: PASS.** TIME-TO-HOOK GATE: "the hook is the first sentence of the piece" —
  PASS. All 4 gates PASS. `driving_gate`: JARGON-ON-FIRST-USE, named as the closest-to-flipping
  gate but still passing on its own text (no jargon precedes the hook).
- **cohort-buyer: PASS** (no regression). `driving_gate`: RECEIPT GATE, "five independently
  sourced, named, numbered receipts anchoring every section."
- **org-embedded-practitioner: PASS** (no regression). `driving_gate`: HEADLINE-HEDGE CONSISTENCY
  GATE.

3-for-3, clean — the exact outcome `SOW-6` section 3 required and did not assume.

## 5 — WHAT THIS CLOSES

`SOW-39` found `two-architectures` had 1 of `RULING-214`'s 2 preconditions met (`SOW-37`'s
operator-approved ownership brief) and 1 unmet (re-verification, blocked on this lesson). This SOW
delivers the unmet precondition. **Both `RULING-214` preconditions are now met for
`two-architectures` specifically. This course's Tier-2/3 pipeline may be dispatched next**,
per `SOW-37`'s own already-operator-approved lean: "fix shared baseline failures first."

This does NOT reopen or re-confirm any of the other 27 not-yet-reconfirmed Tier-1 lessons across
the rest of the corpus — per `SOW-39`'s own per-course-scoped ruling, those remain exactly where
`SOW-38` left them, fencing only the specific courses whose Tier-1 sets include them.

## CHANNEL AUDIT

This fix, its diagnosis, and its 3-persona re-verification exist only in this session's work until
filed. `RULING-214`, `SOW-6` section 3, `SOW-38`, and `SOW-39` are cited above as this task's
binding authority and requesting instrument, per this chain's own citation discipline.

**Blocks this rev:** none. Next act: `two-architectures`' Tier-2/3 pipeline may be dispatched, per
`SOW-37`'s operator-approved brief, now that both `RULING-214` preconditions are confirmed met for
this course.

— content-persona-review stream, profrod-site, 2026-08-21, AGENT execution model.
