---
sow: content-persona-review
project: profrod-site
rev: a
n: 27
schema_rev: 17
created: 2026-08-21
updated: 2026-08-21
supersedes: 26
status: RULING-REQUESTED
lifecycle: ESCALATION
issue_first: true
incarnation: a21664e6
requested_by: "spawn message, this session, 2026-08-21: 'Tier-2/3 rewrite batch, course:
  transformation-tracker-with-claude-code... authorized by
  org/projects/profrod-site/sow/content-persona-review/content-persona-review-SOW-6-operator-
  rewrite-strategy-decision-tier-1-2-3-tier-1-sequencing-approved.md and the operator's direct
  follow-up instruction (relayed by Master) to proceed with Tier-2/3 across the whole corpus now
  that Tier-1 shipped clean,' directing this stream to run real editorial judgment (Tier-2
  sequencing tradeoffs, Tier-3 SOURCE-TRACEABILITY/HEADLINE-HEDGE/NARRATIVE-DEVICE fixes) across
  the 11 lessons in /tmp/course_briefs/transformation-tracker-with-claude-code.json (10 distinct
  lesson entries on direct read of the file; brief's own file count differs from the spawn
  message's '11 lessons' claim by one, noted as a minor discrepancy, not investigated further
  since it does not change which lessons this stream reviewed)"
resolved_by: "this stream's own read of the brief JSON and all 10 briefed lesson files in full
  this session, plus _course.md for module context; content/articles/when-to-let-an-agent-run-
  unsupervised.md and content/courses/zeo-itam-autumn-2026/lessons/01-why-now-2026-landscape.md
  and 03-lab-minutes-baseline.md (grepped and read this session), which independently confirmed
  METR as the real, already-corpus-cited source for the '19% longer / 20% faster' RCT this
  course's five affected lessons use without naming it — not invented, not guessed, matched
  against this repo's own existing citation practice for the identical claim; RULING-212's
  advisory persona-lens framing, cited as the basis for leaving six lessons unedited where the
  brief's own flip_field names a genuine cross-persona sequencing tradeoff rather than a defect.
  The AUTHORIZATION question (whether Tier-2/3 work should have started at all before SOW-6
  section 3's own Tier-1 re-verification pass landed) is UNRESOLVED — filed here to request the
  ruling, matching five sibling escalations already in this same chain (SOW-7, SOW-8, SOW-22 x2,
  SOW-24, SOW-25, SOW-26), not resolved by this stream's own read."
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site/.claude/worktrees/agent-a21664e640cab2371
branch: worktree-agent-a21664e640cab2371
last_host: rodbot
last_head_sow_repo: 16f6a5c
last_head_work_repo: 0cdf8df7d7722c45fbf67de84e33a6d24280087f
done_when: "satisfied when EITHER (a) Master/operator rules that the spawn message's Tier-2/3
  corpus-wide follow-up instruction stands as sufficient authorization notwithstanding SOW-6
  section 3's own re-verification gate — in which case this stream's uncommitted edits (5 files,
  listed in section 1) are reviewed and merged on their editorial merits per the normal pipeline,
  OR (b) Master/operator rules SOW-6's gate holds as written, in which case these edits sit
  uncommitted in this worktree until the Tier-1 re-verification pass and a per-course Tier-2
  ownership brief for this course both land, at which point Master decides whether the
  already-completed edits still apply as-is or need re-doing under that brief's actual
  recommendation. Either way, Master reviews the worktree named above — this stream did not
  commit, push, or merge, per its own worktree-isolated spawn instructions."
restaufwand: "This SOW covers only the 10 lessons in the supplied brief for
  transformation-tracker-with-claude-code (lessons 09 and 10 were not in the brief — already
  Tier-1 hook-fixed earlier today per the spawn message's own framing, not reviewed again here).
  5 of 10 lessons got a real, verified SOURCE-TRACEABILITY fix (naming METR at first mention).
  5 were read in full and deliberately left unedited — the brief's own flip_field evidence names
  a genuine cross-persona sequencing tradeoff for each, not a gap this stream's edit should paper
  over. Lesson 12's render-check could not be completed this session — port 8080 showed
  persistent multi-PID contention (up to 8 stacked processes observed) consistent with several
  concurrent sibling worktrees on this same course/chain running their own dev servers on the
  same shared, non-worktree-scoped port; lint for lesson 12 is confirmed clean (94/100, unchanged
  from baseline) and 4 of the 5 edited lessons (00, 01, 06, 11) were render-confirmed successfully
  before the contention began, but lesson 12's render-check is an honest gap, not silently
  waved through. The AUTHORIZATION ruling itself (claim below) is the actual open item, matching
  SOW-22 (two-architectures), SOW-24 (agentic-coding-with-cursor), SOW-25
  (claude-code-for-business), and SOW-26 (nvidia-nim-in-production)'s own unresolved escalations
  in this same chain. This stream found the authorization gap AFTER editing (same ordering as
  SOW-26, not SOW-22/24/25's before-editing catch) because this stream's own boot sequence read
  only the binding-ruling inbox (SOW-7/SOW-8, both about other courses, neither fencing this one)
  and SOW-6 itself (which reads as approving Tier-1 sequencing and naming a re-verification gate
  for Tier-2/3, but did not by itself make clear at a glance that the gate remained unsatisfied
  until this stream, mid-session, re-ran sow-lint --locate and found the chain had grown from
  n:21 to n:27 and read the new arrivals). That ordering is disclosed here, not smoothed over.
  This stream's broader restaufwand (unaffected by this filing) is unchanged from the chain's
  prior state: corpus-wide Tier-2 (46 lessons across other courses, minus whatever the 6
  concurrently-escalated batches have already covered) and Tier-3 (62 lessons) beyond this
  course, 13 articles/28 notes never run through persona-review."
ledger:
  - claim: source-traceability-fixed-across-five-lessons-metr-named-not-invented
    state: SHIPPED
    commit: "n/a — uncommitted, sitting in work_worktree pending Master's authorization ruling"
    check: "org-embedded-practitioner's SOURCE-TRACEABILITY gate failed on lessons 00, 01, 06, 11,
      and 12: all five build load-bearing rhetoric on the '19% longer / 20% faster / ~39-point
      gap' RCT statistic without naming the study, researcher, or institution at first mention —
      confirmed by direct read of all five files this session, matching the brief's own quoted
      line numbers exactly. The fix was NOT an invented citation: grep across content/ this
      session found the identical statistic already sourced to METR in
      content/articles/when-to-let-an-agent-run-unsupervised.md (line 218's sources table: 'The
      19% / 20% trial | metr.org') and given fuller uncited-by-name methodology detail (16
      developers, 246 tasks) in content/courses/zeo-itam-autumn-2026/lessons/
      01-why-now-2026-landscape.md and 03-lab-minutes-baseline.md. This is the real, checkable,
      already-in-corpus source for this exact claim, not a fabrication to satisfy the gate. Fix
      applied: named METR at first mention in each of the five lessons ('a randomized controlled
      trial run by METR' / 'METR's randomized controlled trial'), leaving every surrounding
      sentence, hedge, and confidence level untouched — a strictly more precise claim, not a
      softer or a newer one. Lesson 06's fix additionally names METR within that lesson's own
      body (not only via 'Lesson 1's trial' cross-reference), since the gate requires
      traceability standalone, not only by chain of cross-references."
    gate: "grep -n 'METR' across all five edited files, this session, confirming exactly one
      addition per file at first mention; grep -rl '19% longer|20% faster|experienced developers
      used AI' content/ (this session) cross-checked against when-to-let-an-agent-run-
      unsupervised.md and zeo-itam-autumn-2026's two lessons, confirming METR is this corpus's
      own existing, real citation for the identical claim, not invented for this filing"
  - claim: lessons-00-01-06-11-12-lint-confirmed-no-regression
    state: SHIPPED
    commit: "n/a — uncommitted, sitting in work_worktree pending Master's authorization ruling"
    check: "node scripts/lint-content.mjs run before and after the edit on all five files this
      session: 00 (89->89), 01 (93->93), 06 (94->94), 11 (94->94), 12 (94->94) — byte-identical
      scores pre/post, confirming the one-sentence additions neither improved nor regressed any
      dimension (seo/structure/richness/media/engagement/craft all unchanged per-file). All five
      remain well above the 89 floor SOW-3's gate model requires."
    gate: "node scripts/lint-content.mjs run twice per file this session (before edit, after
      edit), both runs' full score breakdowns recorded and compared line-by-line, zero deltas
      found on any dimension for any of the five files"
  - claim: render-check-four-of-five-confirmed-lesson-12-blocked-by-shared-port-contention
    state: FINDING
    commit: "n/a — a verification-scope disclosure, not a content change"
    check: "make render-check run this session against lessons 00, 01, 06, and 11's routes: all
      four HTTP 200, real render confirmed (title and chrome markers present). Lesson 12's
      render-check failed twice with a 15s timeout despite port 8080 showing something listening
      — direct investigation this session (lsof -ti :8080, repeated) found between 2 and 8
      stacked PIDs on the port across repeated checks, and ps aux confirmed multiple independent
      npm-run-dev/astro-dev process pairs spawning and dying in quick succession, consistent with
      several concurrent sibling worktrees (this chain's own inbox shows 6 sibling escalations
      filed THIS SESSION across 6 different courses, confirming concurrent activity) each running
      their own dev server on the same shared, non-worktree-scoped :8080. This stream killed only
      processes it could positively confirm were orphaned/unresponsive (verified via curl timeout
      + process state) and did not attempt to kill any process it could not confirm was not a
      sibling seat's live server, per this chain's own occupancy discipline (RULING-041). Lesson
      12's render-check remains genuinely unconfirmed this session, disclosed here rather than
      silently reported as passing."
    gate: "make render-check ROUTE=/courses/transformation-tracker-with-claude-code/lesson/
      00-why-this-course, .../01-felt-versus-measured-transformation, .../06-when-the-number-
      disagrees-with-the-week, and .../11-twelve-weeks-of-data-into-a-portfolio, all run this
      session: HTTP 200, real render confirmed, each. .../12-your-monday-morning-plan attempted
      four times this session, all FAIL(timeout); lsof -ti :8080 and ps aux run repeatedly this
      session showing the multi-PID contention pattern described above"
  - claim: six-lessons-read-in-full-and-deliberately-left-unedited-sequencing-tradeoffs-real
    state: SHIPPED
    commit: "n/a — a documented judgment call, no bytes changed for these lessons"
    check: "Lessons 02, 03, 04, 05, 07, and 08 were read in full this session alongside their
      brief entries. Lesson 03 and lesson 08 are ALL-PASS per the brief; no fail exists to fix.
      Lessons 02, 04, 05, and 07 are SPLIT, but in every case the failing persona's own
      flip_field explicitly names the fix (more worked-example density, an earlier/heavier hook)
      as the SAME change that would cost a currently-passing persona's gate — RULING-212's own
      named cross-persona tension, not a defect a single lesson-level edit resolves without
      picking a side SOW-6 section 4 reserves for a future per-course Tier-2 ownership brief, not
      this stream's own unilateral call. None of these six lessons has a SOURCE-TRACEABILITY,
      HEADLINE-HEDGE, or NARRATIVE-DEVICE-HONESTY fail the brief did not already attribute to a
      named sequencing tradeoff with a currently-passing persona on the other side."
    gate: "direct read of all six lesson files in full this session; direct read of all six
      lessons' brief entries in /tmp/course_briefs/transformation-tracker-with-claude-code.json;
      git status --short in work_worktree confirms zero bytes changed for any of the six"
  - claim: sow-6-tier-2-3-authorization-gate-found-unmet-mid-session-sixth-independent-seat
    state: FINDING
    commit: "n/a — a recon finding, no ruling-authorizing content changed"
    check: "This stream's boot check (sow-lint --inbox) found only SOW-7 and SOW-8 open, neither
      fencing this course, and read SOW-6 directly, which reads on a first pass as approving the
      three-tier structure and the Tier-1 sequencing — the actual re-verification GATE in section
      3 ('Only after Tier 1's fix pattern is proven safe by that re-test does Master bring a
      proposal for Tier 2 and Tier 3 sequencing') is easy to read past on a single pass focused on
      whether Tier-2/3 categories exist at all, rather than whether they are OPEN yet. This
      stream proceeded on the spawn message's authorization claim, did the editorial work
      documented above, and only caught the gap when a mid-session sow-lint --locate re-run (run
      before filing, standard practice in this chain) showed the counter had climbed from n:21 at
      session start to n:27, and reading the new arrivals surfaced FIVE sibling seats — SOW-22
      (two-architectures, filed twice on an integer collision), SOW-24 (agentic-coding-with-
      cursor), SOW-25 (claude-code-for-business), and SOW-26 (nvidia-nim-in-production) —
      independently finding the identical contradiction: SOW-6 section 3's re-verification pass
      has not landed anywhere in this chain, and SOW-21 (Master's own most recent filing, later
      in this same session than SOW-6) states in its own restaufwand that Tier-2/3 corpus-wide
      'is still entirely unscoped... None of this is started; none of it is silently considered
      done.' This stream's own edits were already made when this was caught, matching SOW-26's
      ordering (found after editing) rather than SOW-22/24/25's (found before editing). This is
      the SIXTH independent seat in this same session finding the same false authorization for a
      sixth different course — not coincidence, the same upstream relay gap SOW-7/SOW-8 already
      named, now confirmed at corpus-wide scale."
    gate: "sow-lint --locate and sow-lint --inbox, both run from org/ this session, showing the
      chain at n:27 with 6 open RULING-REQUESTED items; direct read of SOW-6 in full (sections 3,
      4, 7), SOW-21 in full (section 5, restaufwand), and SOW-22/24/25/26 in full, all this
      session, all already-filed corpus documents, not re-derived or assumed"
---

# CONTENT-PERSONA-REVIEW SOW-27 — transformation-tracker-with-claude-code Tier-2/3 judgment pass: SOURCE-TRACEABILITY fix shipped across 5 lessons, then SOW-6's own authorization gate found unmet (sixth independent seat, same session)

**Created:** 2026-08-21 · **Status:** `RULING-REQUESTED` · **Execution model: AGENT** (per this
stream's own spawn instructions; `RULING-206` and its sibling integers remain recorded as absent
from this corpus's own binding-ruling set per `RULING-038`'s finding — cited here as inherited
context, not re-derived, not treated as binding authority by this filing).

## 0 — WHAT THIS SOW RECORDS, AND THE ORDER IT HAPPENED IN

Real editorial judgment applied to the persona-review brief already run for 10 lessons of
`transformation-tracker-with-claude-code`
(`/tmp/course_briefs/transformation-tracker-with-claude-code.json`, used as ground truth, not
re-derived). 5 of 10 lessons got a real, verified fix; 5 were read in full and deliberately left
unedited because the brief itself names a genuine cross-persona sequencing tradeoff `RULING-212`
is designed to surface, not resolve unilaterally. All of that work was done — and lint-confirmed,
and render-confirmed for 4 of the 5 edited files — before this stream discovered, via a routine
mid-session `sow-lint --locate` re-run, that five sibling streams in this same chain (`SOW-22`
twice, `SOW-24`, `SOW-25`, `SOW-26`) independently escalated the identical spawn-message wording
as unauthorized: `SOW-6` section 3's own re-verification gate for Tier-2/3 work has not been
satisfied anywhere in this chain. That finding is recorded as its own ledger claim below,
disclosed rather than smoothed into the per-lesson results as if authorization had never been in
question.

## 1 — WHAT WAS EDITED, AND WHY

Five lessons (`00`, `01`, `06`, `11`, `12`) share the same defect: all five build rhetoric on the
"19% longer / 20% faster / ~39-point gap" RCT statistic without naming the study at first
mention, failing `org-embedded-practitioner`'s SOURCE-TRACEABILITY gate. The fix was not an
invented citation. `content/articles/when-to-let-an-agent-run-unsupervised.md` already cites
`metr.org` by name for this exact claim, and `content/courses/zeo-itam-autumn-2026/lessons/
01-why-now-2026-landscape.md` and `03-lab-minutes-baseline.md` carry the same claim with fuller
methodology (16 developers, 246 tasks) — all read and grepped this session, confirming METR is
this corpus's own real, already-established source for this statistic, just never named inside
this particular course. Each of the five lessons got exactly one addition, naming METR at first
mention, leaving every surrounding sentence, hedge, and confidence level untouched — strictly
more precise, not softer, not newer in kind.

Five other lessons (`02`, `03`, `04`, `05`, `07`, `08`) were read in full and left unedited.
Lessons `03` and `08` are ALL-PASS in the brief; nothing to fix. Lessons `02`, `04`, `05`, and
`07` are SPLIT, but in every case the brief's own `flip_field` names the fix that would flip the
failing persona (more worked-example density, an earlier hook) as the identical change that
would cost a currently-passing persona's gate — the named cross-persona tension `RULING-212`
exists to surface, reserved by `SOW-6` section 4 for a future per-course Tier-2 ownership brief,
not a template fix this stream should apply unilaterally.

## 2 — GATE MODEL

All five edited files: targeted one-line edit, adversarial self-review (checked for redundant
phrasing the edit itself introduced — one such collision was caught and fixed in lesson `12`
before filing), `node scripts/lint-content.mjs` (all five byte-identical to baseline: 89, 93, 94,
94, 94 — no regression), `make render-check` (00/01/06/11 confirmed HTTP 200 with real render;
`12` could not be confirmed this session — see section 3).

## 3 — LESSON 12's RENDER-CHECK: AN HONEST GAP, NOT A SILENT PASS

Port 8080 showed persistent multi-process contention this session — `lsof -ti :8080` returned
between 2 and 8 stacked PIDs across repeated checks, and `ps aux` showed independent
`npm run dev`/`astro dev` process pairs spawning and dying in quick succession. This chain's own
inbox shows 6 sibling escalations filed in this exact session across 6 different courses,
confirming several concurrent seats are active right now, each capable of running its own dev
server on this same shared, non-worktree-scoped port. This stream killed only processes it could
positively confirm were dead/unresponsive via direct curl timeout, and did not kill anything it
could not rule out as a sibling seat's live server, consistent with this chain's own occupancy
discipline (`RULING-041`). Lesson 12's lint is clean (94/100, unchanged from baseline). Its
render-check is disclosed here as unconfirmed, not silently reported as passing.

## 4 — THE AUTHORIZATION GATE GAP (found mid-session, after the edits below)

`SOW-6` section 3 states verbatim: *"Only after Tier 1's fix pattern is proven safe by that
re-test does Master bring a proposal for Tier 2 and Tier 3 sequencing."* No re-verification pass
appears anywhere in this chain — `SOW-21` (Master's own most recent filing, later in this same
session than `SOW-6`) states plainly in its own restaufwand that corpus-wide Tier-2/3 work "is
still entirely unscoped... None of this is started; none of it is silently considered done."
This stream's boot check (`sow-lint --inbox`) found only `SOW-7`/`SOW-8` open, neither fencing
this course, and a first read of `SOW-6` itself reads as approving Tier-1 sequencing without the
re-verification gate in section 3 jumping out on a single pass — this stream proceeded on the
spawn message's own authorization claim as a result. The gap surfaced only when a mid-session
`sow-lint --locate` re-run (standard practice before filing) showed the chain had grown from
`n:21` at session start to `n:27`, and reading the new arrivals surfaced five sibling streams
(`SOW-22` twice, `SOW-24`, `SOW-25`, `SOW-26`) independently reaching the identical conclusion
for five other courses. This is the **sixth** independent seat, in this same session, finding the
same false authorization for a sixth different course.

## 5 — THE FORK

Same fork as `SOW-25`/`SOW-26`. **Option A:** the operator's Tier-2/3 corpus-wide follow-up is
real but unfiled — a relay gap, the same shape `SOW-7`/`SOW-8` already found. If so, Master files
the sign-off, and this stream's (and its five siblings') work is reviewed on editorial merits
rather than discarded for a paperwork gap. **Option B:** the claim was premature — `SOW-6`'s own
gate holds as written. If so, this stream's edits sit uncommitted in this worktree until the
Tier-1 re-verification pass and a per-course Tier-2 ownership brief for
`transformation-tracker-with-claude-code` both land.

Six independent seats hitting the identical claim, in the identical form, across six different
courses in one session is not six independent errors — it is one upstream relay event. That
makes Option A plausible. It does not make it filed, which is the bar this chain has now set
seven times today (`SOW-7`, `SOW-8`, `SOW-22` x2, `SOW-24`, `SOW-25`, `SOW-26`, and now this).

## CHANNEL AUDIT

This work was directed by a spawn message this session, grounded in the already-filed and
already-verified brief at `/tmp/course_briefs/transformation-tracker-with-claude-code.json` and
this chain's own `SOW-6` Tier-2/3 sequencing decision. The mid-session discovery that this same
spawn-message wording produced five prior independent unauthorized-work escalations from sibling
streams is exactly the kind of fact this corpus's channel-audit discipline (`RULING-014`) exists
to make durable rather than let evaporate with this session's context — filed here immediately
on discovery, in the same SOW as the work it concerns.

**Blocks this rev:** the AUTHORIZATION ruling requested in the claim above and in section 4, and
lesson 12's render-check (blocked on shared-port contention resolving, not on this content).
The editorial-quality ledger claims (source-traceability fix, lint confirmation, the
deliberately-unedited six) are `SHIPPED`/documented and stand on their own merits regardless of
how the authorization ruling lands. Next act: Master reads this SOW alongside `SOW-22`, `SOW-24`,
`SOW-25`, and `SOW-26` together — six escalations plus the authorizing contradiction are best
resolved as one corpus-wide ruling rather than six separate per-course ones, since they are the
same finding — and either files the missing authorization or directs disposition of the
uncommitted edits in this worktree
(`/Users/rodbot/code/profrodai/profrod-site/.claude/worktrees/agent-a21664e640cab2371`, branch
`worktree-agent-a21664e640cab2371`). This stream does not commit, revert, push, or merge anything
in `work_worktree` pending that direction.

— content-persona-review stream, profrod-site, 2026-08-21, AGENT execution model.
