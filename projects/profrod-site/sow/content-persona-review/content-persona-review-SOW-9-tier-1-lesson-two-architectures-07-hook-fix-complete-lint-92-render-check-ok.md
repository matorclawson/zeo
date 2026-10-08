---
sow: content-persona-review
project: profrod-site
rev: a
n: 9
schema_rev: 17
created: 2026-08-21
updated: 2026-08-21
supersedes: 8
status: SHIPPED
lifecycle: RECON
issue_first: false
requested_by: "spawn message, this session, 2026-08-21: 'Tier-1 rewrite batch, course:
  two-architectures... ONE lesson' naming
  content/courses/two-architectures/lessons/07-the-cost-of-stochastic-planning.md, citing
  content-persona-review-SOW-6 as authorizing filing (read in full first per the spawn
  message's own instruction), and explicitly warning not to expand scope to other lessons in
  this course (two-architectures is the corpus's weakest course, 42% ALL-FAIL per SOW-5, but a
  course-wide pass is separately named in SOW-6 as NOT authorized under this decision)"
resolved_by: "content-persona-review-SOW-6's Tier-1 authorization (27 non-live Category-A
  lessons cleared to start rewrite work) and SOW-5 section 3 (line 224) and section 4 (line 434)
  confirming this lesson's sole Category-A membership for two-architectures; SOW-3's gate model
  (full pipeline required before shipped) — this lesson carries no live-course rewrite hold
  (RULING-063 names only zeo-itam-autumn-2026's 02/04, a different course); RULING-212 section
  5's advisory-only fence on persona-review, unmodified"
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site/.claude/worktrees/agent-a04e83145d3cba8c9
branch: worktree-agent-a04e83145d3cba8c9
last_host: rodbot
last_head_sow_repo: 300cfe854d8735a5de5d5db8c0b6c974cceadd11
last_head_work_repo: f297790ed102b2da92355b9d9fe63a9c90f15c85
done_when: "satisfied by this filing. One of 27 non-live Tier-1 lessons rewritten per SOW-6's
  authorized fix pattern, full pipeline run (targeted edit, adversarial self-review,
  content-lint-loop, render-check), committed to this worktree's own branch
  (worktree-agent-a04e83145d3cba8c9) at work_repo commit 6142a31, then merged forward with local
  main (merge commit f297790) to pick up a sibling stream's unrelated commits. NOT merged to
  origin/main and NOT pushed by this stream — Master's review/merge per this stream's own spawn
  instruction."
restaufwand: "25 of the 27 non-live Tier-1 lessons still unstarted (SOW-8 shipped 1, this SOW
  ships a second, both independent single-lesson fixes with no overlap). The 2 live-course
  Tier-1 lessons remain blocked on SOW-7's still-open sign-off-filing gap (RULING-REQUESTED,
  unresolved as of this filing — not touched or affected by this SOW). The Tier-1
  re-verification persona-review pass (SOW-6 section 3) still blocked on all 27 non-live
  rewrites landing first — 2 down, 25 to go. Tier 2's 48 per-course briefs and Tier 3's 62
  lessons remain unauthorized to start, unchanged from SOW-6. A dedicated course-wide pass on
  two-architectures (named explicitly in SOW-6 as NOT authorized under this decision, despite
  being the corpus's weakest course at 42% ALL-FAIL) remains a named candidate for a future
  SOW's sequencing decision only — this SOW touches exactly the one Category-A lesson in that
  course and nothing else in it. The DURATION-HONESTY gap flagged in section 2 below (frontmatter
  still says '6 min read' against an estimated 7.4-8.1 min actual read, both before and after
  this edit) is NOT fixed by this SOW — out of the authorized fix pattern's scope (hook position
  and jargon, not duration retiming), flagged for a future decision rather than silently
  fixed or silently ignored."
ledger:
  - claim: lesson-confirmed-tier-1-category-a-membership-not-live-course-hold-not-verify-marker-file
    state: SHIPPED
    commit: "n/a — a recon finding, no code or content changed"
    check: "grep -n \"07-the-cost-of-stochastic-planning\" over SOW-5 confirmed this lesson
      listed at both line 224 (section 3 triage) and line 434 (section 4 full list) as the
      SOLE Category-A/Tier-1 lesson for two-architectures (1 of 29 corpus-wide). Confirmed NOT
      one of the 2 zeo-itam-autumn-2026 lessons under SOW-3's live-course rewrite hold (a
      different course entirely) — no separate operator sign-off needed beyond SOW-6's general
      27-lesson Tier-1 authorization. Confirmed NOT one of the 2 two-architectures files carrying
      a VERIFY: marker (SOW-5 section 5 names 02-the-anatomy-every-agent-shares.md and
      04-two-named-architectures-the-claw-family-and-rasa-calm.md — different lessons, different
      fix shape, out of scope here). Confirmed this filing does not constitute the 'dedicated
      pass on two-architectures' SOW-6 section 3 explicitly withheld authorization for — one
      Category-A lesson, not a course sweep."
    gate: "direct grep and read of SOW-5 sections 3, 4, and 5, this session; direct read of
      SOW-6 section 2 (tier boundaries) and section 3's explicit two-architectures
      not-authorized note, cross-checked against the single lesson this SOW touches"
  - claim: skeptical-skimmer-gate-failure-analyzed-against-persona-file-before-editing
    state: SHIPPED
    commit: "n/a — analysis, no code changed yet at this point"
    check: ".claude/skills/persona-review/personas/skeptical-skimmer.md read in full (absent
      from this worktree's own checkout at cut time — the persona-review skill landed on local
      main after this worktree was cut; read by absolute path from the shared checkout
      /Users/rodbot/code/profrodai/profrod-site/.claude/skills/persona-review/personas/skeptical-skimmer.md,
      read-only, before the mid-session merge below brought the file into this worktree
      properly). Original lesson opening: an info callout ('Before you start' — Lesson 06
      prerequisite framing), then a paragraph restating that prerequisite and naming
      'Headless + Stochastic' and 'Layer C' with no inline gloss, then an abstract
      'contract you signed' framing section — a direct TIME-TO-HOOK GATE fail per gate 1 (fail
      if the opening is theory/taxonomy/scene-setting before any concrete hook): python3 word
      count confirmed the first concrete hook (the ClawHub/CrowdStrike finding, originally under
      'Evidence 1') did not land until ~317 words in, more than double the ~150-word gate.
      'Headless + Stochastic' and 'Layer C' used unexplained in the first two paragraphs — a
      JARGON-ON-FIRST-USE GATE fail per gate 3, for a reader who lands on this lesson without
      having read Lessons 05-06's own quadrant-naming lessons."
    gate: "python3 word count of the pre-edit opening through the start of the 'Evidence 1'
      section (317 words), run this session, checked directly against skeptical-skimmer.md's
      gate 1 threshold (~150 words) and gate 3's jargon definition"
  - claim: targeted-edit-made-hook-moved-jargon-defined-evidence-1-redundancy-trimmed-no-content-lost
    state: SHIPPED
    commit: "6142a31"
    check: "The ClawHub/CrowdStrike finding (previously the opening of 'Evidence 1', ~317 words
      in) was moved to the lesson's opening sentence, landing the full concrete hook (named
      auditor, dated finding, specific numbers, named harms) within the first 79 words, ahead of
      the prerequisite callout. 'Skills' glossed inline parenthetically at first use
      ('bundles of markdown and code an agent can call at runtime'). 'Headless + Stochastic' and
      'Layer C' glossed in the immediately following sentence ('this course's name for an agent
      that decides its own next step from a list of tools, rather than following a path a human
      wrote in advance'). The prerequisite callout itself was kept, moved to after the new
      opening rather than deleted. Evidence 1's own reintroduction of the ClawHub/CrowdStrike
      numbers was trimmed from a full restatement to a one-sentence pointer back to the opening,
      to avoid padding/redundancy now that the numbers already landed once — the Trend Micro
      finding, the table, and the structural explanation paragraph in Evidence 1 are unchanged.
      Zero deletions elsewhere: Evidence 2, Evidence 3, both diagrams, the checkpoint, and the
      CTA are byte-identical to the pre-edit version. git diff --stat this session: 1 file
      changed, 6 insertions(+), 4 deletions(-)."
    gate: "git diff -- content/courses/two-architectures/lessons/07-the-cost-of-stochastic-planning.md
      run this session, showing exactly a 10-line-touched diff (2 opening paragraphs rewritten,
      1 Evidence-1 transition sentence trimmed) and nothing else; word count of the new opening
      hook paragraph counted by python3 this session (79 words to the end of the concrete-hook
      paragraph)"
  - claim: adversarial-self-review-checked-all-four-skeptical-skimmer-gates-plus-cross-persona-cost
    state: SHIPPED
    commit: "n/a — review, no code changed at this step"
    check: "TIME-TO-HOOK: concrete hook (CrowdStrike/ClawHub numbers) now lands in the opening
      sentence, 79 words — pass, well inside the ~150-word gate. JARGON-ON-FIRST-USE: 'skills'
      glossed parenthetically at first use; 'Headless + Stochastic' and 'Layer C' glossed in the
      next sentence, before any further unglossed use — pass. DURATION-HONESTY: frontmatter
      still states '6 min read'; body grew 1483 to 1610 words (+127, ~8.6%) — at a flat 200wpm
      that is an estimated 7.4 min pre-edit and 8.1 min post-edit against the 6-min label, a gap
      that PRE-DATES this edit and is not newly created by it (this edit added roughly 35
      seconds to an already-existing gap); NOT fixed here because duration retiming is outside
      the authorized fix pattern's scope (hook position and jargon, not frontmatter timing) —
      named in restaufwand rather than silently fixed or silently ignored.
      EARLY-EXIT-VIABILITY: a reader stopping after the first third now already has the
      ClawHub finding, the Snyk finding, and the core 'Headless + Stochastic' framing — a real,
      usable idea, improved from the pre-edit state where the first third was almost entirely
      abstract framing. Cross-persona cost check against cohort-buyer.md (RECEIPT GATE,
      WORKED-EXAMPLE-TO-THE-EDGE GATE, NO-SELL GATE, EARNED-LENGTH GATE): the hook now leads
      with MORE sourced receipt density up front (named auditor, dated finding, specific
      numbers), not less; Evidence 2 and Evidence 3's worked examples are untouched; no hype or
      urgency vocabulary added (plain sourced numbers only); net word growth is entirely
      gloss/framing doing the hook-and-jargon job, offset partly by trimming Evidence 1's
      redundant restatement — no new padding. No text removed or reworded that cohort-buyer's or
      org-embedded-practitioner's existing pass could depend on."
    gate: "manual gate-by-gate check against skeptical-skimmer.md's four numbered gates and
      cohort-buyer.md's four numbered gates, this session, plus a direct diff review confirming
      zero deletions from sections the other two personas' passes would depend on; full
      re-verification against all three personas' actual blind mechanism is explicitly NOT run
      by this SOW — that is SOW-6's own separate, later, batch-wide re-verification step, not a
      per-lesson requirement"
  - claim: content-lint-loop-run-92-before-92-after-no-regression-em-dash-count-held-at-baseline
    state: SHIPPED
    commit: "6142a31"
    check: "node scripts/content-lint/index.mjs <file> --json run before editing: score 92,
      floor 55 (courseLessons/full pack), findings: [], em-dash count 20 (13.49/1000 words).
      Same command immediately after the first draft of the edit: score 92 (unchanged),
      findings: [] (unchanged), but em-dash count had risen to 25 (craft 85->84) from three
      em dashes introduced in the new prose — reworded all three to commas/parenthetical
      structure per .claude/skills/avoid-ai-writing/SKILL.md's fix pattern, bringing the count
      back to exactly 20 (12.42/1000 words, lower rate than baseline purely from the higher word
      count), matching the pre-edit baseline count precisely. Final score: 92/100, findings: [],
      dimensions {seo:100,structure:87,richness:100,media:85,engagement:85,craft:84} — craft one
      point below the pre-edit 85 (unresolved: a new low-TTR nextAction at 0.398, 0.002 below the
      0.40 threshold, judged a natural side effect of the deliberate ClawHub/CrowdStrike/Snyk
      vocabulary now appearing in both the opening and Evidence 1 as intentional connective
      tissue across the moved content, not padding — not chased further per
      content-lint-loop's own rule against editing content to game a metric). Both the
      pre-existing em-dash finding and the new low-TTR finding are nextActions (informational),
      not findings (blocking) — ok: true throughout. 92/100 is well above the 89 floor named in
      the spawn message. Pre-commit hook independently re-ran content-lint at commit time and
      reported the identical 92/100, findings: [] result, confirmed in the commit's own terminal
      output. Re-ran once more after the mid-session merge with local main (below) as a final
      sanity check: still 92/100, findings: [], identical dimensions — the merge touched no
      overlapping file."
    gate: "three node scripts/content-lint/index.mjs --json executions this session (before
      edit, after first draft, after em-dash cleanup), a fourth post-merge sanity re-run, plus
      the .husky/pre-commit hook's own independent run at commit time — five total runs, all
      showing ok: true and a final 92/100 with zero findings"
  - claim: render-check-ok-after-dev-server-started-and-confirmed-ready-then-torn-down
    state: SHIPPED
    commit: "n/a — a verification step, no code changed"
    check: "First make render-check ROUTE=/courses/two-architectures/lesson/07-the-cost-of-stochastic-planning
      attempt failed (timeout, no listener on :8080 within 15s — cold-start too slow for the
      script's own wait window). Started npm run dev explicitly in the background, waited for
      the log's own 'ready in 413 ms' / 'Local http://localhost:8080/' readiness lines (confirmed
      by reading the log file directly, not by sleeping blind), then re-ran make render-check:
      'render-check OK: http://localhost:8080/courses/two-architectures/lesson/07-the-cost-of-stochastic-planning
      -> HTTP 200, real render confirmed (<title>Two Architectures: The 2x2 for Agent Design |
      Lesson | Prof Rod</title>, chrome markers present) [reused already-running dev server]'.
      Dev server process (confirmed via lsof -ti:8080) killed cleanly after the check; a
      follow-up lsof -ti:8080 returned empty, confirming clean teardown."
    gate: "make render-check ROUTE=... executed and its literal OK output captured this session;
      lsof -ti:8080 run both to identify the server PID and, after kill, to confirm the port was
      freed"
  - claim: worktree-currency-checked-mid-session-target-file-confirmed-not-stale-then-merged-forward
    state: SHIPPED
    commit: "f297790"
    check: "Mid-session, the coordinator flagged that this worktree (cut at work_repo commit
      6a4a382, matching origin/main's tip exactly per git merge-base --is-ancestor) sat 5 commits
      behind the LOCAL main branch (then at f287436: a fine-tuning-lesson-cut cross-reference
      fix, a Nebius Token Factory course addition across 2 commits, relationship-disclosure
      infrastructure, and the persona-review skill addition — the same skill this SOW's own
      analysis above had to read by absolute path from the shared checkout because it was one of
      the missing commits), and that org/ is a sibling directory reachable only by absolute path,
      not part of this git repo (both facts independently re-confirmed working correctly
      throughout this session, before the coordinator's message arrived). Checked directly:
      git log --oneline HEAD..main -- content/courses/two-architectures/ returned EMPTY — none
      of the 5 intervening commits touch this lesson's course directory at all, let alone this
      specific file. git diff --name-only HEAD main across all 5 commits confirmed zero overlap
      with the one file this SOW edited. Rather than leave the worktree based on a stale branch
      point, merged local main into this worktree's branch (git merge main --no-edit, merge
      commit f297790) — a conflict-free, purely-additive merge (16 files, all new files or files
      this stream never touched) that brought this worktree current with local main while
      preserving the lesson-07 commit (6142a31) unchanged. Re-ran content-lint after the merge as
      a final sanity check (see above) — unchanged."
    gate: "git fetch origin (no-op, already current with remote), git merge-base --is-ancestor
      HEAD origin/main (confirmed true), git log --oneline HEAD..main -- content/courses/two-architectures/
      (empty), git diff --name-only HEAD main (16 files, zero overlap with the edited file), and
      git merge main --no-edit (clean, no conflicts) — all run this session after the
      coordinator's message"
  - claim: commit-landed-on-own-worktree-branch-not-pushed-not-merged-to-origin
    state: SHIPPED
    commit: "6142a31"
    check: "git add -- content/courses/two-architectures/lessons/07-the-cost-of-stochastic-planning.md
      then git commit by the same explicit pathspec, on branch worktree-agent-a04e83145d3cba8c9,
      in work_worktree /Users/rodbot/code/profrodai/profrod-site/.claude/worktrees/agent-a04e83145d3cba8c9.
      git status --short clean immediately after, and again clean after the subsequent merge with
      local main (commit f297790). No git push run, no merge into origin/main run, no other
      branch touched — per this stream's own spawn instruction to report the branch/worktree path
      for Master's review/merge rather than land it directly."
    gate: "git log --oneline -3 (f297790 merge, 6142a31 lesson commit, f287436 prior main tip)
      and git status --short (clean) both run this session immediately after the merge, in this
      worktree only"
---

# CONTENT-PERSONA-REVIEW SOW-9 — Tier-1 lesson fixed: two-architectures 07 (the-cost-of-stochastic-planning), skeptical-skimmer hook/jargon gates addressed, lint 92/92, render-check OK, unmerged on worktree branch

**Created:** 2026-08-21 · **Status:** `SHIPPED` (this stream's own act — see restaufwand for
what remains open in the wider chain) · **Execution model: AGENT** (per this stream's own spawn
instructions; `RULING-206` and its sibling integers are recorded as absent from this corpus's
own binding-ruling set per `RULING-038`'s finding — cited here as inherited context, not
re-derived, not treated as binding authority by this filing).

## 0 — WHAT THIS SOW RECORDS

One Tier-1 targeted-edit cycle, complete: `content/courses/two-architectures/lessons/`
`07-the-cost-of-stochastic-planning.md`, the sole Category-A/Tier-1 lesson `SOW-6` authorized to
start in the two-architectures course — the corpus's weakest course overall (42% ALL-FAIL per
`SOW-5`), but this one lesson is a genuine bright spot, not representative of the whole course,
and this filing does **not** constitute the course-wide dedicated pass `SOW-6` explicitly
withheld authorization for. Full pipeline run (targeted edit, adversarial self-review,
`content-lint-loop`, `make render-check`), committed to this worktree's own branch, then merged
forward with local `main` mid-session per a coordinator currency check. **Not pushed, not merged
to origin** — per this stream's spawn instruction, reported here for Master's review/merge.

## 1 — THE GATE FAILURE AND THE FIX

`skeptical-skimmer` failed TIME-TO-HOOK (the concrete ClawHub/CrowdStrike finding didn't land
until ~317 words in — more than double the ~150-word gate — behind a prerequisite callout and an
abstract "contract you signed" framing) and JARGON-ON-FIRST-USE (`Headless + Stochastic` and
`Layer C` used unexplained in the first two paragraphs). `cohort-buyer` and
`org-embedded-practitioner` already passed. Fix: moved the ClawHub/CrowdStrike hook to the
opening sentence (lands within 79 words), glossed `skills` inline parenthetically and
`Headless + Stochastic`/`Layer C` in the very next sentence, kept the prerequisite callout but
moved it after the new opening, and trimmed Evidence 1's now-redundant restatement of the same
numbers to a one-sentence pointer. Zero deletions elsewhere.

## 2 — VERIFICATION

`content-lint`: **92/100 before, 92/100 after** (five total runs across the session, all
`ok: true`, zero `findings`). Three em dashes introduced by the new prose were reworded to hold
the em-dash count at exactly the pre-edit baseline (20). One residual: craft dipped 85→84 and a
new low-TTR nextAction appeared (0.398 vs 0.40 threshold) — judged a natural side effect of
intentional repeated vocabulary connecting the moved hook to Evidence 1, not padding, and not
chased further per the rule against editing content to game a metric. `make render-check`
(dev server started explicitly, readiness confirmed by reading its log, then torn down cleanly):
**OK**, HTTP 200, real render confirmed, chrome markers present.

A DURATION-HONESTY gap pre-dates this edit and is **not fixed here**: frontmatter still says
"6 min read" against an estimated 7.4-8.1 min actual read at 200wpm (before/after). This edit
added roughly 35 seconds to an already-existing gap; retiming the duration label is outside the
authorized fix pattern's scope (hook position and jargon, not frontmatter timing) and is named in
restaufwand rather than silently fixed or silently ignored.

## 3 — MID-SESSION CURRENCY CHECK AND FORWARD MERGE

A coordinator message flagged this worktree sat 5 commits behind local `main` and that `org/` is
a sibling directory, not part of this git repo (both already being handled correctly — absolute
paths for `org/`, and the persona-review skill was already being read by absolute path from the
shared checkout for exactly this reason). Checked directly: none of the 5 intervening commits
touch `content/courses/two-architectures/` at all. Rather than leave the branch point stale,
merged local `main` in (conflict-free, 16 files, zero overlap with the edited file) — this
worktree is now current with local `main` while the lesson-07 commit is preserved unchanged.

## 4 — WHAT THIS REV DOES NOT DO

Does not touch the other 26 non-live Tier-1 lessons. Does not touch the 2 live-course Tier-1
lessons (blocked on `SOW-7`'s still-open sign-off gate, unrelated to and unaffected by this
filing). Does not run the Tier-1 batch-wide re-verification persona-review pass (blocked on all
27 non-live rewrites landing first — this is 2 of 27, alongside `SOW-8`). Does not touch either
of the two-architectures `VERIFY:`-marker files (a different fix shape, Tier-3/20-file-fix
territory). Does not constitute or authorize a dedicated course-wide pass on two-architectures.
Does not fix the pre-existing duration-label gap. Does not push or merge this commit to
`origin/main`.

## CHANNEL AUDIT

This lesson-level work-record exists so the specific edit, its verification evidence, and the
mid-session currency check are re-discoverable by `sow-lint --inbox` and any future stream's boot
sequence, rather than only in this session's own transcript — consistent with `RULING-014`
("the corpus is the only channel," cited as inherited context, not re-derived).

**Blocks this rev:** none — all eight ledger claims above are `SHIPPED`. The next act in this
chain is Master's review/merge of commit `6142a31` (merged forward to `f297790`) on branch
`worktree-agent-a04e83145d3cba8c9`, then continuing the remaining 25 non-live Tier-1 lessons
(separately from `SOW-7`'s still-open live-course sign-off gate, which this filing does not
resolve).

— content-persona-review stream, profrod-site, 2026-08-21, AGENT execution model.
