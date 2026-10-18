---
sow: content-persona-review
project: profrod-site
rev: a
n: 22
schema_rev: 17
created: 2026-08-21
updated: 2026-08-21
supersedes: 21
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
issue_first: false
requested_by: "spawn message, this session, 2026-08-21, directing this stream to apply real
  editorial judgment (Tier-2/3, per operator's direct follow-up instruction relayed by Master,
  content-persona-review-SOW-6-operator-rewrite-strategy-decision-tier-1-2-3-tier-1-sequencing-
  approved.md) to nebius-token-factory-in-production lesson 03
  (03-reading-the-model-catalog-without-guessing.md), the course's last lesson, per ground-truth
  findings in /tmp/course_briefs/nebius-token-factory-in-production.json"
resolved_by: self
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site/.claude/worktrees/agent-afd2dbda8397ceeae
branch: worktree-agent-afd2dbda8397ceeae
last_host: rodbot
last_head_sow_repo: HEAD
last_head_work_repo: 0cdf8df7d7722c45fbf67de84e33a6d24280087f
done_when: "already satisfied: brief's ALL-PASS convergence verified independently against the
  live file and against this repo's own cross-referenced content (lesson 08's model string), no
  SOURCE-TRACEABILITY / HEADLINE-HEDGE / NARRATIVE-DEVICE fail found by this stream's own read,
  lint re-run and confirmed at 91/100 (floor 89) with zero edits, render-check confirmed HTTP 200
  on the live route. Nothing further owed on this lesson."
restaufwand: "None on lesson 03 itself — course-complete for this stream's Tier-2/3 pass (00, 01,
  02, 03 all now handled: 00 got a real editorial pass earlier today per SOW-21, 01/02 got the
  Tier-1 mechanical fix earlier today, 03 needed nothing per this SOW). Broader chain restaufwand
  carried forward unchanged from SOW-6/SOW-21: Tier-2/3 across the rest of the corpus (other
  courses, 13 articles, 28 notes never run through persona-review) remains open. SOW-7 (separate,
  unrelated escalation: zeo-itam-autumn-2026 live-course sign-off) remains open, untouched by this
  filing, different course, different blocker."
ledger:
  - claim: worktree-current-course-present-SOW-8-blocker-resolved-by-elapsed-time-not-by-this-stream
    state: SHIPPED
    commit: "0cdf8df7d7722c45fbf67de84e33a6d24280087f (this worktree's HEAD at session start,
      unchanged — a verification finding, not a code/content change)"
    check: "This session's worktree (agent-afd2dbda8397ceeae) differs from the SOW-8 filing's
      worktree (agent-aaebae62ba758c738, now presumably retired/merged). git log -1 --oneline:
      0cdf8df ('Merge editorial fix: nebius-token-factory-in-production lesson 00 (Week 0)').
      git fetch origin && git rev-parse HEAD == git rev-parse origin/main: identical, fully
      current, nothing to rebase. git ls-tree -r HEAD --name-only -- content/courses/nebius-
      token-factory-in-production/ returned all 4 lesson files (00-03) plus _course.md, present
      and populated — the exact gap SOW-8 found absent is now present. git log --oneline for that
      path shows f287436 (the commit SOW-8 found only on a sibling worktree's unpushed local
      main) IS now in this branch's history, along with a5e2902 (lessons 01-02 add),
      97ec46d/a5e2902 (course add), and two later fix commits (bf13bab, 559f093) for lesson 00.
      This confirms SOW-8's blocker was real at the time it was filed and has since resolved by
      the ordinary push this stream's own SOW-8 predicted as Option A (the sibling worktree's
      local main reaching origin) — not by any action this stream took. git status --short: clean
      at session start and at filing time."
    gate: "git log -1 --oneline; git fetch origin (safe, read-only); git rev-parse HEAD and
      git rev-parse origin/main (both 0cdf8df, identical); git ls-tree -r HEAD --name-only --
      content/courses/nebius-token-factory-in-production/; git log --oneline -10 -- same path;
      git status --short — all run this session, in this worktree"
  - claim: lesson-03-brief-read-ground-truth-is-ALL-PASS-no-fail-to-fix
    state: SHIPPED
    commit: "n/a — a read, not a change"
    check: "/tmp/course_briefs/nebius-token-factory-in-production.json read in full: single entry,
      lesson 03, convergence ALL-PASS, three personas (cohort-buyer, skeptical-skimmer, org-
      embedded-practitioner) each pass on their respective driving gate (RECEIPT GATE, TIME-TO-
      HOOK GATE, HEADLINE-HEDGE CONSISTENCY GATE respectively). No SOURCE-TRACEABILITY fail, no
      HEADLINE-HEDGE fail, no NARRATIVE-DEVICE fail recorded anywhere in this brief — unlike the
      lesson-00 brief this same stream fixed earlier today (SOW-21), which had real ALL-FAIL
      findings to act on."
    gate: "Direct read of /tmp/course_briefs/nebius-token-factory-in-production.json, this
      session"
  - claim: independent-editorial-verification-confirms-ALL-PASS-not-just-rubber-stamped
    state: SHIPPED
    commit: "n/a — a read/verification, no content changed"
    check: "Full 204-line lesson file read directly, not sampled. Checked the load-bearing receipt
      independently rather than trusting the brief's citation: grep -n
      'Llama-3.3-70B-Instruct' content/courses/tools-memory-and-multi-agent-systems/lessons/08*.md
      confirmed the exact model string IS present in this site's own shipped lesson 08 (line 46,
      frontmatter; line 147, body prose: 'model=\"meta-llama/Llama-3.3-70B-Instruct\"') — the
      lesson's central cross-site claim is real, not invented, checkable against this repo's own
      bytes rather than an external, unverifiable vendor page. Checked HEADLINE-HEDGE: the section
      heading 'The proof is this site's own code' (line 115) is followed immediately by the
      confident, sourced claim, and the hedge ('works now, dated expiration, fix not yet applied,
      not broken and not safe forever,' line 130) sits in the SAME checkpoint block as the claim,
      not deferred to a later section — no heading in the piece overclaims past its body. Checked
      NARRATIVE-DEVICE: the 'this course caught its own drift' framing (lines 192-199) rests on
      two verified-real facts (the deprecation notice, the lesson-08 cross-reference) and states
      the deprecation date is in the future, explicitly declining to overstate urgency ('does not
      claim this site's own lesson 08 is currently broken today,' frontmatter line 99) — no
      manufactured jeopardy. Checked SOURCE-TRACEABILITY generally: both deprecation notices
      (August 2026, June 2026) and the list-models API spec are named by exact URL in the
      frontmatter brief.source field, dated, and distinguished from each other (different model
      lists, different consequence — named-replacement vs. no-replacement) rather than blurred
      into one generic 'Nebius updates things' claim. Conclusion: this stream's own independent
      read agrees with the brief's ALL-PASS. No edit made — an edit here would be intervention
      without cause, the same anti-pattern content-lint-loop's skill names for gaming a metric,
      applied to persona-review instead of lint."
    gate: "Read of full lesson file (204 lines) and full frontmatter brief block, this session;
      grep -n 'Llama-3.3-70B-Instruct' content/courses/tools-memory-and-multi-agent-systems/
      lessons/08*.md, this session, in work_worktree"
  - claim: vendor-honesty-adversarial-check-no-relationship-friend-softening-found
    state: SHIPPED
    commit: "n/a — an adversarial-review finding, no content changed"
    check: "RULING-211 read in full this session (not re-derived from memory). Applied its s4
      stranger test directly: does this lesson read editorially indistinguishable in stance from
      RULING-067's NIM course (the unsponsored control)? Yes — the lesson actively undercuts its
      own course's authority ('Treat a course's model name — this one included — as a starting
      point, not a fact,' line 181-185) rather than promoting Nebius or this course as reliable by
      default; it names a real vendor gap (the June notice's 'no automatic reroute, no named
      replacement' worst case, lines 151-154) without softening it; it does not claim urgency the
      dated facts don't support (explicitly states lesson 08 is not currently broken). This is the
      opposite of a friend-softened review: a sponsored-content pattern would suppress the 'catch
      our own site's drift' admission or bury the 'no automatic reroute' warning, and this lesson
      leads with both. No RULING-211 s3 banned pattern present (no copy control, no softened
      claim, no omitted limit, no undisclosed placement — this lesson is not in a recommendation/
      registration surface). relationship: field on this course (checked at _course.md, set
      earlier today per RULING-211/course-add commits) unaffected by this filing since no edit was
      made."
    gate: "Direct read of RULING-211 in full, this session; direct read of lesson 03's full text
      against RULING-211 s3 (banned-buy list) and s4 (stranger test), this session"
  - claim: lint-and-render-check-both-run-clean-with-zero-edits
    state: SHIPPED
    commit: "0cdf8df7d7722c45fbf67de84e33a6d24280087f (unchanged — verification only)"
    check: "node scripts/lint-content.mjs content/courses/nebius-token-factory-in-production/
      lessons/03-reading-the-model-catalog-without-guessing.md: score 91/100 (floor 89 target
      per this stream's spawn instructions, 55 hard floor per RULING-065 s6), well above both.
      make render-check ROUTE=/courses/nebius-token-factory-in-production/lesson/03-reading-the-
      model-catalog-without-guessing: HTTP 200, real render confirmed, chrome markers present, dev
      server started and stopped cleanly by the check itself. git status --short at filing time:
      clean, zero files touched this session."
    gate: "node scripts/lint-content.mjs <path> output this session; make render-check ROUTE=...
      output this session; git status --short, this worktree, at filing time"
---

# CONTENT-PERSONA-REVIEW SOW-22 — nebius-token-factory-in-production lesson 03: ALL-PASS confirmed independently, no edit needed, course complete for this stream's Tier-2/3 pass

**Created:** 2026-08-21 · **Status:** `SHIPPED` · **Execution model: AGENT** (per this stream's
own spawn instructions; `RULING-206` and its sibling integers remain recorded as absent from this
corpus's own binding-ruling set per `RULING-038`'s finding, inherited unchanged from
SOW-6/7/8/21 — cited here as inherited context, not re-derived).

## 0 — WHAT THIS SOW RECORDS

This stream was spawned to apply real editorial judgment (Tier-2/3, per the operator's
corpus-wide go-ahead relayed via Master, `SOW-6`) to
`nebius-token-factory-in-production/lessons/03-reading-the-model-catalog-without-guessing.md`, the
course's last lesson — 00 having gotten a real editorial pass and 01/02 the Tier-1 mechanical fix
earlier today. The ground-truth brief at `/tmp/course_briefs/nebius-token-factory-in-production.json`
recorded a single entry for this lesson: **convergence ALL-PASS**, all three personas passing on
their respective gates (RECEIPT GATE, TIME-TO-HOOK GATE, HEADLINE-HEDGE CONSISTENCY GATE), with no
SOURCE-TRACEABILITY, HEADLINE-HEDGE, or NARRATIVE-DEVICE fail recorded anywhere.

Rather than accept that verdict on the brief's word alone, this stream independently re-verified it
against the live 204-line file and against this repo's own bytes (see ledger). The verification
confirmed the brief: the lesson's central cross-site claim (`meta-llama/Llama-3.3-70B-Instruct`
appearing in this site's own `tools-memory-and-multi-agent-systems` lesson 08, on Nebius's
deprecation list) is real and checkable by `grep`, not invented; the hedge language sits in the same
block as the confident claim, not walked back later; no heading overclaims past its body; the
narrative framing rests on two verified facts and explicitly declines to overstate urgency.

## 1 — DECISION: NO EDIT

Per this stream's own spawn instructions — *"If the fail reflects a genuine correct choice, leave
it and record why"* — extended here one step further, since there was no fail at all to weigh:
**this lesson is left unedited.** Editing a lesson that independently verifies as ALL-PASS would be
intervention without cause, the same anti-pattern the `content-lint-loop` skill names for editing
content to game a metric, applied here to persona-review instead of the linter. `lint-content.mjs`
confirms 91/100 (floor 89 target, 55 hard floor), and `make render-check` confirms a clean HTTP 200
render on the live route — both run with zero bytes changed.

## 2 — VENDOR-HONESTY CONFIRMATION (RULING-211)

`RULING-211` was read in full this session. Applying its s4 stranger test (editorially
indistinguishable in stance from `RULING-067`'s unsponsored NIM course): this lesson passes without
qualification. It actively undercuts its own course's authority (*"Treat a course's model name —
this one included — as a starting point, not a fact"*) rather than promoting Nebius or itself as
reliable by default. It surfaces the worst-case vendor behavior (the June notice: no named
replacement, no automatic reroute, callers "simply start failing") without softening it. It does
not overstate urgency (explicitly states lesson 08 is not currently broken, only dated to become
so). No `RULING-211` s3 banned pattern — no copy control, no softened claim, no omitted limit, no
undisclosed placement — is present. This is the opposite of a friend-relationship-softened review:
a sponsored pattern would suppress the "we caught our own site's drift" admission; this lesson leads
with it.

## 3 — SOW-8'S BLOCKER, RESOLVED BY ELAPSED TIME, NOT BY THIS STREAM

Noted for the record since it's directly relevant to this same course: `SOW-8` (filed earlier this
session in an earlier worktree) found this exact course entirely absent from that worktree's branch,
with the marker commit `f287436` sitting only on a sibling worktree's unpushed local `main`. This
session's worktree (`agent-afd2dbda8397ceeae`, a fresh worktree, not the one SOW-8 filed from) is
fully current with `origin/main` (`0cdf8df`, verified identical by `git fetch` + `git rev-parse`)
and has the complete course — `f287436` and every subsequent commit (the lessons 01-02 add, the
lesson 00 editorial fixes) are now in this branch's own history. This confirms `SOW-8`'s finding was
correct at the time and its Option A (wait for the ordinary push) is exactly what happened — no
cross-worktree merge was needed or attempted by this stream. `SOW-8` itself is not superseded by
this filing (different worktree, different chain position); it stands as a correct historical record
of a real, since-resolved blocker.

`SOW-7` (the separate, unrelated `zeo-itam-autumn-2026` live-course sign-off escalation) remains
open and untouched — different course, different question, not addressed by this task.

## CHANNEL AUDIT

All decisions this session are filed in this SOW: yes. The no-edit decision, its full reasoning,
the independent verification steps, and the vendor-honesty adversarial check are all recorded above
in full, not left in any transcript. No content bytes were changed this session;
`git status --short` in `work_worktree` is clean at filing time, HEAD unchanged at `0cdf8df`.

**Blocks this rev:** nothing. **Next act:** Master reviews/merges this worktree
(`/Users/rodbot/code/profrodai/profrod-site/.claude/worktrees/agent-afd2dbda8397ceeae`, branch
`worktree-agent-afd2dbda8397ceeae` — no content changes on this branch beyond what it already
carried at spawn, since this task's conclusion was "no edit needed"); the corpus-wide Tier-2/3 pass
continues to the remaining courses/articles/notes named in `SOW-6`'s restaufwand, not part of this
specific filing.

— content-persona-review stream, profrod-site, 2026-08-21, AGENT execution model.
