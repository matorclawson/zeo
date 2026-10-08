---
sow: content-persona-review
project: profrod-site
rev: a
n: 47
schema_rev: 17
created: '2026-08-21'
updated: '2026-08-21'
supersedes: 46
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
issue_first: false
requested_by: "spawn message this session, citing RULING-214, SOW-37 section 3 (the
  two-architectures per-course ownership brief: 'fix shared baseline failures first,' not a
  persona-preference tradeoff course), and SOW-41/SOW-42 (two-architectures lesson 07's
  Tier-1 fix merged to origin/main at 54f77bf, re-verified 3-for-3 clean — both RULING-214
  preconditions confirmed met for this course before this session began)."
resolved_by: "self — the 10-lesson batch (00, 01, 02, 03, 04, 06, 08, 09, 10, 11) drafted,
  self-reviewed against each lesson's own brief findings, content-lint-loop'd to 88-93/100
  (floor 55, zero findings on any lesson), render-check'd (all 10, HTTP 200, real render
  confirmed), and committed to this stream's own dedicated worktree/branch — NOT merged to
  origin/main, reserved to Master per this chain's standing discipline (Master
  independently re-verifies and merges, does not trust a stream's self-report, per
  SOW-42's own precedent on this exact course)."
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site-two-architectures-tier23
branch: content-persona-review-two-arch-tier23
last_head_work_repo: 7dcce19
last_head_sow_repo: e234346
done_when: "satisfied by this filing for the 10 lessons shipped. Master independently
  re-verifies (content-lint re-run directly, live render check, diff review for
  RULING-211 vendor-honesty and anti-fabrication compliance) before any merge to
  origin/main, per this chain's own standing discipline. Lesson 05 (already ALL-PASS,
  correctly left untouched) and lesson 07 (just fixed under Tier-1 via SOW-41/42, no new
  issue found here, correctly left untouched) require no further action for
  two-architectures' Tier-2/3 pass to be considered complete once Master accepts this
  batch."
restaufwand: "None outstanding for two-architectures' 10 assigned lessons — all 10 were
  completed through the full pipeline in this session, none deferred. Merge to
  origin/main is Master's act, not done here. This stream's dedicated worktree
  (/Users/rodbot/code/profrodai/profrod-site-two-architectures-tier23) and branch
  (content-persona-review-two-arch-tier23) remain uncleaned pending Master's merge
  decision — do not delete until Master confirms the merge landed, per SOW-42's own
  precedent of verifying byte-identical content survives any rebase before trusting a
  pre-merge content-lint result still applies post-merge."
ledger:
  - claim: worktree-collision-hazard-avoided-fresh-dedicated-worktree-created-per-spawn-instruction
    state: SHIPPED
    commit: "n/a — a setup verification, no content changed"
    check: "git worktree list run first, before touching any file, per the spawn message's
      explicit instruction. Found TWO pre-existing worktrees already in a hazardous
      state: the shared main checkout (profrod-site) had UNCOMMITTED changes on an
      unrelated branch (581be53, compare-vote-tool), and the existing
      profrod-site-content-persona-review worktree had a DIFFERENT course's uncommitted
      edits sitting in its tree (claude-code-for-business, 9 files, unrelated to this
      task) on branch content-persona-review-tier2-cc4b. Neither was touched. A fresh
      worktree was created instead: git worktree add
      /Users/rodbot/code/profrodai/profrod-site-two-architectures-tier23 -b
      content-persona-review-two-arch-tier23 origin/main, landing at 54f77bf — confirmed
      to be exactly the merged Tier-1 fix commit SOW-42 reported, matching the spawn
      message's own claim about origin/main state."
    gate: "git worktree list output, this session, both before and after creating the
      new worktree; git log -1 in the new worktree confirming HEAD = 54f77bf, matching
      SOW-42's own reported merge commit"
  - claim: authorization-chain-verified-against-live-disk-before-any-edit
    state: SHIPPED
    commit: "n/a — a verification record, no content changed"
    check: "RULING-214, SOW-37, SOW-41, and SOW-42 all read in full this session before
      touching any file. SOW-37's own per-course lean for two-architectures ('fix shared
      baseline failures first... not a genuine two-persona tradeoff to arbitrate') was
      the operative instruction, distinct from the other 2 blocked courses' leans (which
      differ from each other per that SOW's own text) — confirmed this course was NOT
      to be treated as a blanket persona-preference rewrite."
    gate: "direct read of all 4 cited documents this session; cross-check of SOW-37's
      raw tally (cohort-buyer 4/11, skeptical-skimmer 1/11, org-embedded-practitioner
      3/11) against this session's own read of /tmp/course_briefs/two-architectures.json,
      confirmed matching"
  - claim: ten-lessons-edited-per-lesson-brief-findings-read-in-full-before-drafting
    state: SHIPPED
    commit: "7dcce19 (profrod-site, on content-persona-review-two-arch-tier23, NOT
      origin/main)"
    check: "Lessons 00, 01, 02, 03, 04, 06, 08, 09, 10, 11 each individually read in full
      (both the live file and /tmp/course_briefs/two-architectures.json's own
      driving_gate/driving_evidence/flip_field for all 3 personas) before any edit.
      Lesson 05 confirmed ALL-PASS in the brief and left untouched (git diff shows zero
      change). Lesson 07 confirmed as just-fixed under Tier-1 (SOW-41/42) — read for a
      possible new issue, none found, left untouched (git diff shows zero change). git
      diff --stat this session: exactly the 10 assigned files changed, 60
      insertions/44 deletions total, no other file touched."
    gate: "git diff --stat content/courses/two-architectures/lessons/ output, this
      session, confirming exactly 10 files changed and matching the assigned lesson
      list; git status --short confirming lessons 05 and 07 do not appear"
  - claim: dominant-fix-pattern-was-source-traceability-not-persona-preference-rewrite-per-sow-37s-lean
    state: SHIPPED
    commit: "7dcce19"
    check: "9 of the 10 lessons' org-embedded-practitioner fail was SOURCE-TRACEABILITY
      (an unsourced sweeping claim, or a number stated as settled fact with sourcing
      status hidden in an invisible HTML VERIFY comment or absent entirely) — the
      dominant, corpus-wide ALL-FAIL pattern SOW-5 already flagged for this course.
      Every flagged figure was checked directly against the original source deck
      (~/code/ducktyper-ai/quackslides/weeks/two_architectures/slides.md, confirmed
      present on disk this session) before editing, not assumed or invented: the
      context-window percentage table, the 70%+ MCP-schema figure, the 164-619 token
      snowball, the 4x/15x multipliers, the 50K-token context-rot threshold and its
      GPT-5.2/Claude 4.6/Gemini 2.5 cross-model claim, the Karpathy/Chase/Anthropic
      quotes, the Claw-family LOC table, and the Steinberger 'pure vibe coding' quote —
      all confirmed verbatim in the deck. The fix in every case was making the existing
      sourcing status visible and honestly scoped in rendered text ('this course's own
      measurement,' 'per this course's own source material,' 'not a universal constant')
      rather than either leaving it invisible (the pre-existing VERIFY-comment pattern)
      or fabricating a new external citation that doesn't exist."
    gate: "grep against the source deck for each specific figure, this session, output
      captured per-lesson before editing (context-window %s, token-snowball numbers,
      4x/15x, 50K threshold, three quotes, LOC table, Steinberger quote, migration-
      pattern claim, team-shape table, 40/20/20/10/10 split — each individually verified
      present in the deck text, not merely assumed); grep -n VERIFY confirming zero
      remaining unresolved VERIFY comments in lesson 02 and lesson 04 after editing"
  - claim: two-unresolvable-claims-hedged-honestly-not-fabricated
    state: SHIPPED
    commit: "7dcce19"
    check: "Lesson 08's 'first documented real-world prompt injection attacks in 2026
      targeted developer agents' claim and the mcp-remote CVE's specific identifier both
      traced to the source deck, where they ALSO carry no external citation or CVE
      number — the deck itself never names a report, study, or CVE ID. Per this
      session's own anti-fabrication instruction, no CVE number or citation was invented
      to fill that gap. Both were instead rewritten as this course's own explicit
      reading of a reported pattern ('this course's own read of the 2026 incident
      pattern,' 'check the package's own advisory listing for the specific identifier
      before citing it'), consistent with this corpus's own valued precedent of
      streams catching and flagging their own fabrication risk rather than shipping an
      invented receipt."
    gate: "grep against the source deck for 'CVE', 'documented real-world', and
      'mcp-remote' this session, confirming the deck itself names no CVE identifier or
      external report for either claim; diff review confirming the lesson text now
      states this explicitly rather than presenting either as a settled, sourced fact"
  - claim: one-genuine-cross-persona-tradeoff-found-cohort-buyer-tie-break-applied-at-the-margin-only
    state: SHIPPED
    commit: "7dcce19"
    check: "Lesson 01 was the one lesson in this 10-lesson batch where
      org-embedded-practitioner already passed cleanly (HEADLINE-HEDGE gate) and the
      remaining cohort-buyer/skeptical-skimmer split was a genuine, irreducible
      sequencing tradeoff per both personas' own flip_field text — matching SOW-37's
      own description of when the cohort-buyer tie-break should apply ('only if a
      genuine per-lesson tradeoff still surfaces after baseline work'). Applied the
      tie-break at the margin: added one worked edge-case paragraph to Sarah's brief
      using a channel (live chat) already named in that lesson's own table, not
      inventing a new scenario or a full rewrite toward cohort-buyer's gate at
      skeptical-skimmer's expense. Lesson 06's cohort-buyer RECEIPT GATE fail was
      structurally different (Sarah's system has no external citable receipt available
      even in the source deck, since it's a pedagogical composite) — fixed by making
      that composite status explicit rather than treating it as the same kind of tie-
      break case."
    gate: "direct comparison of lesson 01's brief (org-embedded-practitioner: pass) against
      the other 9 lessons' briefs (org-embedded-practitioner: fail in all 9), this
      session, confirming lesson 01 was the one structurally different case; diff
      review confirming the added paragraph draws only on content already present in
      the lesson (the live-chat/email/web-form table) rather than a new invented
      scenario"
  - claim: full-pipeline-run-per-lesson-content-lint-render-check-eslint
    state: SHIPPED
    commit: "7dcce19"
    check: "content-lint-loop run per lesson via node scripts/lint-content.mjs after
      every edit, iterated where craft-dimension issues (em-dash rate, mostly from this
      session's own added sentences) were cheap to fix, stopped at diminishing returns
      per the loop's own discipline once floor was comfortably cleared and no findings
      remained. Final scores: 00=91, 01=88, 02=89, 03=88, 04=90, 06=88, 08=90, 09=93,
      10=88, 11=92 (floor 55 throughout, zero findings on any file). make render-check
      run per lesson against the real route (default port 8080, no contention found —
      DEV_PORT override not needed): all 10 returned HTTP 200 with 'real render
      confirmed' and chrome markers present. npm run lint:ci (ESLint strict,
      max-warnings=0) run once at the end: clean, zero output. Pre-commit hook
      independently re-ran content-lint on all 10 staged files at commit time and
      reproduced the same scores."
    gate: "node scripts/lint-content.mjs output captured per lesson, this session (10
      separate runs plus one final --all sweep showing avg 90, min 88, max 93); make
      render-check output captured per lesson, this session (10 separate HTTP 200
      confirmations); npm run lint:ci output, this session, zero warnings/errors;
      pre-commit hook's own content-lint re-run at commit time, output captured in the
      commit's own terminal output, scores matching the pre-commit manual runs exactly"
  - claim: vendor-honesty-ruling-211-check-no-limitation-softened
    state: SHIPPED
    commit: "7dcce19"
    check: "Named-vendor references this session's edits touched: OpenClaw, NanoClaw,
      IronClaw, NemoClaw, Rasa CALM, mcp-remote (npm package), Snyk. git diff reviewed
      line-by-line for all vendor-touching edits: no edit softened an accurate
      limitation to make a product read better. Several edits went the other direction —
      explicitly flagging OpenClaw's star-count and growth-curve figures as
      self-reported rather than independently audited, explicitly telling the reader to
      verify the mcp-remote CVE identifier rather than presenting an unverified number as
      settled, explicitly scoping the GPT-5.2/Claude 4.6/Gemini 2.5 context-rot finding
      to the models this course actually tested rather than implying a universal claim
      about all models."
    gate: "git diff for lesson 04 and lesson 08 (the two lessons with the most
      vendor-touching edits) read in full this session; each edit checked individually
      against whether it tightened or loosened an accuracy/limitation claim — none
      found loosened"
  - claim: not-merged-to-origin-main-reserved-to-master-per-standing-discipline
    state: SHIPPED
    commit: "7dcce19 exists only on content-persona-review-two-arch-tier23, not on
      origin/main"
    check: "This stream does not merge to origin/main — reserved to Master, per the
      spawn message's own explicit instruction and this chain's own standing
      discipline (SOW-42's own precedent: Master independently re-verifies content-lint
      and live render before merging any stream's self-report on this exact course).
      git log origin/main this session still shows 54f77bf as HEAD (the Tier-1 merge),
      confirming this batch has not been merged by anyone else either."
    gate: "git log --oneline origin/main -1 run this session, showing 54f77bf, not
      7dcce19; git branch -a confirming content-persona-review-two-arch-tier23 exists
      only as a local branch in this stream's dedicated worktree, not pushed"
---

# CONTENT-PERSONA-REVIEW SOW-47 — two-architectures Tier-2/3 judgment pass: 10 of 11 lessons shipped to isolated worktree, not merged

**Created:** 2026-08-21 · **Status:** `SHIPPED` · **Execution model: AGENT**

## 0 — WHAT THIS SOW RECORDS

Per `RULING-214`'s two-precondition gate — both already met for `two-architectures` before
this session began, per `SOW-37`'s operator-approved per-course ownership brief and
`SOW-41`/`SOW-42`'s merged, re-verified Tier-1 fix — this session executed
`two-architectures`' Tier-2/3 judgment pass: 10 of the course's 11 lessons (00, 01, 02, 03,
04, 06, 08, 09, 10, 11), each drafted, self-reviewed, `content-lint-loop`'d, and
`render-check`'d through the full pipeline. Lesson 05 (already `ALL-PASS`) and lesson 07
(just fixed under Tier-1) were correctly left untouched. Committed to this stream's own
dedicated worktree and branch. **Not merged to `origin/main`** — reserved to Master.

## 1 — WORKTREE HYGIENE: A FRESH, DEDICATED WORKTREE, NEITHER PRE-EXISTING ONE TOUCHED

Before touching any file, `git worktree list` found two pre-existing worktrees already in a
hazardous state: the shared main checkout had uncommitted changes on an unrelated branch, and
the existing `profrod-site-content-persona-review` worktree had a *different* course's
uncommitted edits (`claude-code-for-business`) sitting in its tree. Neither was touched. A
fresh worktree was created instead —
`/Users/rodbot/code/profrodai/profrod-site-two-architectures-tier23`, branch
`content-persona-review-two-arch-tier23`, based at `54f77bf` — confirmed to be exactly the
merged Tier-1 commit `SOW-42` reported, verifying the spawn message's own claim about
`origin/main` state against live disk before proceeding.

## 2 — THE DOMINANT FIX PATTERN: SOURCE-TRACEABILITY, NOT A PERSONA-PREFERENCE REWRITE

`SOW-37`'s own per-course lean for this course was explicit: **"fix shared baseline failures
first... not a genuine two-persona tradeoff to arbitrate."** That held up under this session's
own per-lesson brief reading — 9 of the 10 lessons' `org-embedded-practitioner` fail was
`SOURCE-TRACEABILITY`: a sweeping claim with no attribution, or a number stated as settled
fact with its sourcing status hidden in an invisible HTML `VERIFY` comment or absent entirely.
This matches `SOW-5`'s own corpus-wide finding that `SOURCE-TRACEABILITY` dominates this
course's `ALL-FAIL` pattern.

Every flagged figure was checked directly against the original source deck
(`~/code/ducktyper-ai/quackslides/weeks/two_architectures/slides.md`, confirmed present on
disk this session) before any edit — not assumed, not invented. All were confirmed present in
the deck verbatim: the context-window percentage table, the 70%+ MCP-schema figure, the
164→619 token-snowball progression, the 4x/15x multipliers, the 50K-token context-rot
threshold, the three named "agent" definitions, the Claw-family LOC table, and the
Steinberger quote. The fix in every case was making that existing sourcing visible and
honestly scoped in the rendered text a reader actually sees ("this course's own measurement,"
"not a universal constant") — resolving the gap between what the deck itself asserted and
what a reader could check, rather than inventing a new external citation.

## 3 — TWO CLAIMS COULD NOT BE RESOLVED TO A SOURCE — HEDGED, NOT FABRICATED

Lesson 08's "first documented real-world prompt injection attacks in 2026" claim and the
`mcp-remote` CVE's specific identifier both trace to the source deck, where they **also**
carry no external citation or CVE number — the deck's own text never names one either. Per
this session's own anti-fabrication discipline, no CVE number or study citation was invented
to fill that gap. Both were rewritten as this course's own explicit reading of a reported
pattern, with an explicit instruction to the reader to verify the CVE identifier
independently before citing it — flagging the gap rather than papering over it.

## 4 — ONE GENUINE CROSS-PERSONA TRADEOFF: THE COHORT-BUYER TIE-BREAK, APPLIED AT THE MARGIN

Lesson 01 was the one lesson in this batch where `org-embedded-practitioner` already passed
cleanly and the remaining `cohort-buyer`/`skeptical-skimmer` split was a genuine, irreducible
sequencing tradeoff per both personas' own `flip_field` text — exactly the case `SOW-37`
described for when the tie-break should apply ("only if a genuine per-lesson tradeoff still
surfaces after baseline work"). Applied narrowly: one worked edge-case paragraph added to
Sarah's brief, built from a channel (live chat) already named in that lesson's own table, not
a full rewrite toward `cohort-buyer`'s gate at `skeptical-skimmer`'s expense.

## 5 — PIPELINE RESULTS, PER LESSON

| Lesson | content-lint score (floor 55) | Findings | render-check |
|---|---|---|---|
| 00 | 91/100 | 0 | HTTP 200, real render confirmed |
| 01 | 88/100 | 0 | HTTP 200, real render confirmed |
| 02 | 89/100 | 0 | HTTP 200, real render confirmed |
| 03 | 88/100 | 0 | HTTP 200, real render confirmed |
| 04 | 90/100 | 0 | HTTP 200, real render confirmed |
| 06 | 88/100 | 0 | HTTP 200, real render confirmed |
| 08 | 90/100 | 0 | HTTP 200, real render confirmed |
| 09 | 93/100 | 0 | HTTP 200, real render confirmed |
| 10 | 88/100 | 0 | HTTP 200, real render confirmed |
| 11 | 92/100 | 0 | HTTP 200, real render confirmed |

`npm run lint:ci` (ESLint strict, `max-warnings=0`): clean. Default port 8080 used throughout,
no contention found, `DEV_PORT` override not needed.

## 6 — VENDOR HONESTY (RULING-211): NO LIMITATION SOFTENED

Named-vendor edits (OpenClaw, NanoClaw, IronClaw, NemoClaw, Rasa CALM, `mcp-remote`, Snyk)
reviewed line-by-line. No edit softened an accurate limitation to make a product read
better — several tightened accuracy instead (flagging OpenClaw's growth figures as
self-reported, telling the reader to verify the CVE independently, scoping the context-rot
finding to the specific models tested).

## 7 — WHAT THIS REV DOES NOT DO

Does not merge to `origin/main` — reserved to Master, per this chain's own standing
discipline (`SOW-42`'s own precedent on this exact course: Master independently re-verifies
before merging, does not trust a stream's self-report). `git log origin/main` still shows
`54f77bf` as `HEAD`. Does not touch lesson 05 (already `ALL-PASS`) or lesson 07 (just fixed
under Tier-1) — both confirmed untouched by `git diff`. Does not clean up this stream's
worktree or branch — left in place pending Master's merge decision.

## CHANNEL AUDIT

Every figure this session verified against the source deck was checked with a direct `grep`
against that file, output captured before editing, not narrated from memory. Every
content-lint and render-check result was captured from a real command run, not asserted. The
two unresolvable claims (lesson 08) are named explicitly rather than silently left as they
were or silently fabricated a source for.

**Blocks this rev:** Master's independent re-verification and merge decision, per standing
discipline. Next act: Master reviews this diff, re-runs content-lint and a live render check
directly (not accepted from this report alone), and merges to `origin/main` if both pass —
completing `two-architectures`' full Tier-2/3 pass across all 11 lessons (10 from this batch
plus lesson 05's pre-existing `ALL-PASS` and lesson 07's separately-merged Tier-1 fix).

— content-persona-review stream, profrod-site, 2026-08-21, AGENT execution model.
