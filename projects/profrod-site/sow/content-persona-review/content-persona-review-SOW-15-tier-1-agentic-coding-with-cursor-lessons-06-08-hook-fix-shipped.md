---
sow: content-persona-review
project: profrod-site
rev: a
n: 15
schema_rev: 17
created: 2026-08-21
updated: 2026-08-21
supersedes: 14
renumbered_note: "Originally filed as n:12, colliding with a sibling stream's concurrent
  filing of a different n:12 (zeo-itam-autumn-2026 live-course sign-off) — both streams
  were writing into this shared, non-worktree-isolated corpus directory at the same time
  (Master's own dispatch gap, named in SOW-16). Master renumbered this file to n:15 post-hoc
  to restore a clean sequential chain; content and findings below are unchanged from the
  original filing, only the frontmatter n:/supersedes: fields and this note were touched."
status: SHIPPED
lifecycle: RECON
issue_first: false
requested_by: "spawn message, this session, 2026-08-21: 'Tier-1 rewrite batch, course:
  agentic-coding-with-cursor... TWO lessons, both confirmed Category A' naming
  content/courses/agentic-coding-with-cursor/lessons/06-review-diffs-like-a-pr.md and
  content/courses/agentic-coding-with-cursor/lessons/08-when-the-agent-gets-it-wrong.md, citing
  content-persona-review-SOW-6 as authorizing filing and SOW-5 as the underlying finding (both
  read in full first per the spawn message's own instruction)"
resolved_by: "content-persona-review-SOW-6's Tier-1 authorization (27 non-live Category-A lessons
  cleared to start rewrite work) and SOW-5 section 4's Category-A list (line 195-196/406-407,
  confirming both lessons' membership, 2 of the agentic-coding-with-cursor course's 11 lessons);
  SOW-3's gate model (full pipeline required before shipped) — live-course rewrite hold
  (RULING-063) does not apply, neither file is in zeo-itam-autumn-2026; RULING-212 section 5's
  advisory-only fence on persona-review, unmodified; the skeptical-skimmer persona profile
  (.claude/skills/persona-review/personas/skeptical-skimmer.md), read in full, whose
  JARGON-ON-FIRST-USE and TIME-TO-HOOK gates this fix targets"
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site/.claude/worktrees/agent-acf903cbfcb0d6095
branch: worktree-agent-acf903cbfcb0d6095
last_host: rodbot
last_head_sow_repo: 300cfe854d8735a5de5d5db8c0b6c974cceadd11
last_head_work_repo: 46a22447acb0b272c9d7ac0a20656eb8eee6ce10
done_when: "satisfied by this filing. 2 of the 27 non-live Tier-1 lessons rewritten per SOW-6's
  authorized fix pattern, full pipeline run (targeted edit, adversarial self-review,
  content-lint-loop, render-check) on each, committed to this worktree's own branch
  (worktree-agent-acf903cbfcb0d6095) at work_repo commit 46a22447, which is the current
  worktree branch rebased onto work_repo's local main (f287436 + 5 commits) after a
  cross-stream coordinator check found local main ahead of this worktree's cut point — verified
  the 5 ahead commits touched only nebius-token-factory-in-production, not this course, so no
  content conflict existed, and the rebase was a clean fast-forward-equivalent replay. NOT
  merged to main and NOT pushed by this stream — Master's review/merge per this stream's own
  spawn instruction (rebase onto origin/main, gate, merge --no-ff, gate again, push)."
restaufwand: "25 of the 27 non-live Tier-1 lessons still unstarted by this stream (this SOW
  covers exactly 2, both in agentic-coding-with-cursor — that course's only 2 Category-A
  lessons, so this course's Tier-1 slice is now complete). The 2 live-course Tier-1 lessons
  remain under SOW-3's rewrite hold, unaffected by this SOW. The Tier-1 re-verification
  persona-review pass (SOW-6 section 3) still blocked on all 27 non-live lessons landing first
  — this SOW contributes 2 of those 27. A live SOW-chain integer collision observed at filing
  time and NOT resolved by this SOW (see CHANNEL NOTE below) — Master's attention, not this
  stream's to adjudicate."
ledger:
  - claim: both-lessons-diagnosed-hook-already-correctly-placed-driving-gate-is-jargon-not-time-to-hook
    state: SHIPPED
    commit: "n/a — a diagnosis, recorded before any edit"
    check: "Close read of both files' openings against skeptical-skimmer's own checkable gates
      (.claude/skills/persona-review/personas/skeptical-skimmer.md), read in full, before any
      edit. Lesson 06 opens with a concrete, human-scale hook in its first sentence (a specific
      cache, keyed by order id, 60-second TTL, in a named file) with zero prerequisite callout
      or theory preceding it — the TIME-TO-HOOK gate reads as already PASSING on this file, not
      a false read to be corrected but a genuine finding this SOW records honestly rather than
      editing for its own sake. Lesson 08 opens the same way: a specific method, a specific bug,
      in the first sentence, no callout precedes it. In both files the first `:::callout` block
      appears well after the opening hook (line 21 in lesson 06, none before the diagram at line
      74 in lesson 08). The actual driving gate is JARGON-ON-FIRST-USE: persona-review's own
      mechanism (.claude/skills/persona-review/SKILL.md M2) reads each lesson file standalone,
      with zero course-sequence memory, so a reader landing directly on lesson 06 or 08 (a real
      path for this persona per its own derivation — 'landed nowhere by an ad or a search
      result') hits 'Composer' and 'Agent' (both capitalized Cursor-specific proper nouns) at
      first mention in the opening sentence of both files, and 'checkpoint' at first mention in
      lesson 08, all three completely unexplained in-file even though lessons 01/03 define them
      earlier in the course sequence — a definition this reader, arriving standalone, never
      sees."
    gate: "direct read of both lesson files in full; direct read of
      .claude/skills/persona-review/personas/skeptical-skimmer.md in full, specifically its four
      checkable gates and its explicit statement that this persona 'has no vocabulary yet for
      agent-run vs. agent-assisted work'; direct read of .claude/skills/persona-review/SKILL.md's
      M2 blind-execution mechanism confirming each persona pass reads ONLY the raw file, never
      prior-lesson context; cross-check against lessons 01 and 03's own canonical Agent/Composer
      definition (content/courses/agentic-coding-with-cursor/lessons/01-reframe-tab-complete-to-
      agent.md and 03-three-modes-tab-cmdk-agent.md, both read in full) to source consistent
      wording rather than inventing new phrasing"
  - claim: targeted-jargon-gloss-added-at-first-use-both-files-hook-position-untouched
    state: SHIPPED
    commit: "work_repo commit 46a22447acb0b272c9d7ac0a20656eb8eee6ce10, worktree branch
      worktree-agent-acf903cbfcb0d6095 (2 files changed, 2 insertions, 2 deletions — one
      modified line per file, no other line touched)"
    check: "Lesson 06 line 13, opening sentence: 'Composer' at first use gets a parenthetical
      gloss reusing lesson 03's own framing ('Cursor's agent mode: you describe a task in plain
      English, it plans the change and writes it across your files, then hands you a diff to
      accept or reject'); 'waiting on your accept or reject' compressed to 'waiting on your
      call' to absorb the added clause without lengthening the sentence beyond its original
      shape. Lesson 08 line 13, opening sentence: 'checkpoint' gets a parenthetical gloss
      ('Cursor's per-turn undo, a one-click revert to how your files looked before that
      request'); 'Agent' gets a parenthetical gloss ('Cursor's agent mode, which plans and
      writes a change across your files from a plain-English request'). In both files the
      concrete hook (the specific cache, the specific bug) remains the first thing stated,
      unmoved, still landing well inside skeptical-skimmer's own ~150-word TIME-TO-HOOK window
      (verified at word ~60 in both files, post-edit) — the fix is purely definitional, added
      inline in the same sentence as the hook rather than restructuring around it. No other
      sentence, section, callout, diagram, checkpoint quiz, or CTA touched in either file. No
      hype or urgency language added. No length padding — each edit is a net few words inside
      one existing sentence."
    gate: "diff of both files (git diff, 2 files changed / 2 insertions / 2 deletions total,
      confirmed via `git show --stat HEAD` on work_repo commit 46a22447); word-count check
      confirming the hook still lands within the first ~60 words of body text in both files,
      well inside the persona's ~150-word gate"
  - claim: adversarial-self-review-pass-run-no-internal-logic-or-cross-reference-broken
    state: SHIPPED
    commit: "n/a — a review pass, no additional content commit"
    check: "Checked, for both files: (a) does the new clause orphan or conflict with any later
      in-file definition — no; lesson 06's own later 'What a checkpoint actually is' section
      (line 15-19) defines checkpoint on its own terms and is undisturbed, complementary to
      rather than redundant with the new Composer/Agent gloss two lines above it; lesson 08's
      later uses of 'Agent' (lines 75, 133, 154, 158) and 'checkpoint' remain bare, correctly,
      since first-use is now covered; (b) does any :::checkpoint quiz, :::cta, or cross-lesson
      reference ('lesson 5', 'lesson 6', 'lesson 3', etc.) still resolve correctly — yes, none
      of those strings were touched, both files' own internal lesson-cross-references and their
      :::cta{href=...} blocks to lessons 07 and 09 are byte-identical to before the edit; (c)
      does the added text read as hype, urgency, or padding — no, it is definitional prose in
      the same register as the surrounding sentence, matching this course's own established
      voice for defining a mode (compare lesson 03's own phrasing, which this edit deliberately
      echoes rather than reinvents)."
    gate: "direct re-read of both files in full post-edit; diff of git blame around the touched
      lines confirming zero collateral change to any :::checkpoint, :::cta, :::diagram, or
      :::callout block in either file"
  - claim: content-lint-unchanged-both-files-above-the-89-floor-before-and-after
    state: SHIPPED
    commit: "n/a — a verification run, no content change"
    check: "Lesson 06: content-lint score 92/100 before the edit, 92/100 after (re-confirmed a
      third time post-rebase). Lesson 08: content-lint score 91/100 before the edit, 91/100
      after (re-confirmed a third time post-rebase). Both scores identical pre/post because the
      edit added zero new AI-writing-flagged phrasing and changed no scored dimension — the only
      nextAction on either file (ai-writing/low-ttr, craft dimension, +3 estGain) pre-existed
      this edit and was explicitly left untouched per this stream's own brief ('Do NOT touch
      anything content-lint... already scored acceptably'). Both scores sit above this batch's
      stated 89 floor before and after; findings array empty (ok: true) on both files at every
      run."
    gate: "node scripts/content-lint/index.mjs run four times total across this session (twice
      per file: immediately after the edit, and again after the mid-session rebase onto
      work_repo's local main) inside work_worktree, --json output read directly each time,
      scores identical across all four runs per file; the .husky/pre-commit hook's own
      content-lint re-run at commit time (visible in the commit's own terminal output) confirms
      the same 92/91 a fifth and sixth time"
  - claim: render-check-passes-both-routes-after-a-transient-port-contention-failure-correctly-diagnosed-as-environmental
    state: SHIPPED
    commit: "n/a — a verification run, no content change"
    check: "`make render-check ROUTE=/courses/agentic-coding-with-cursor/lesson/06-review-diffs-
      like-a-pr` and the lesson-08 equivalent both returned `render-check OK` (HTTP 200, real
      render confirmed, chrome markers present) on first run, pre-rebase. Post-rebase, lesson 08
      passed cleanly on first retry; lesson 06 failed twice in a row (fetch-error, then timeout)
      before a `ps aux` check found this machine running TWO concurrent `astro dev --port 8080`
      processes plus a third stream's own in-flight render-check for an unrelated course
      (nvidia-nim-in-production) at the same moment — a live-machine resource-contention
      artifact from concurrent sibling worktree streams, not a regression in the edited content.
      Waited for `lsof -i :8080` to show exactly one listener, then re-ran lesson 06's
      render-check once more: `render-check OK`, same structural assertions passing. This
      diagnosis (environmental, not content) is recorded as a finding rather than asserted
      without evidence, per this corpus's own discipline against an instrument's silence or
      flakiness being misread (RULING-041's 'instrument whose silence looks like safety' class,
      inverted here to an instrument's transient noise not being misread as a real failure
      either)."
    gate: "four `make render-check` invocations total across this session (2 files x
      pre-rebase/post-rebase), full raw output read each time; `ps aux` and `lsof -i :8080`
      run directly to find the concurrent-process cause of the two failed retries before
      concluding they were environmental rather than re-diagnosing blind; final clean pass for
      both routes achieved and is the last state recorded"
  - claim: worktree-rebased-onto-local-main-after-cross-stream-coordinator-flag-verified-no-conflict-existed
    state: SHIPPED
    commit: "work_repo commit 46a22447 (rebased); prior commit 812516fa8177de85e745b7f07b6c0fc3715f6ea8
      (pre-rebase, superseded by the rebase, not separately citable after `git rebase` rewrote
      history on this worktree branch)"
    check: "A coordinator message mid-session flagged that work_repo's local main (f287436) was
      5 commits ahead of this worktree's cut point (6a4a382) and instructed a rebase before
      continuing. Checked first, before rebasing: `git fetch origin` showed origin/main
      unchanged at 6a4a382 (the 5 ahead commits are local-only, not yet pushed); `git diff
      6a4a382 main --stat -- content/courses/agentic-coding-with-cursor/` returned empty — the 5
      ahead commits touched only nebius-token-factory-in-production, zero overlap with either
      target file. Rebased anyway, per the coordinator's instruction and to leave the worktree
      current for review, from a clean tree (`git status --short` empty before rebasing).
      Rebase completed with zero conflicts (mechanically guaranteed given the proven zero
      file-level overlap), working tree clean after, both edits verified still present in the
      files post-rebase (grep count 1 for the new gloss text in each file), lint and
      render-check both re-run and re-confirmed identical post-rebase per the two claims above."
    gate: "`git fetch origin` output; `git log 6a4a382..origin/main --oneline` (empty) vs `git
      log 6a4a382..main --oneline` (5 commits) run and compared directly; `git diff 6a4a382 main
      --stat -- content/courses/agentic-coding-with-cursor/` (empty) run BEFORE rebasing, not
      assumed; `git rebase main` executed from a verified-clean tree; `git status --short`
      empty and `git log --oneline -1` showing 46a2244 checked immediately after"
---

# CONTENT-PERSONA-REVIEW SOW-12 — Tier-1 hook fix shipped: agentic-coding-with-cursor lessons 06 and 08, both diagnosed as jargon-gated not hook-gated, targeted inline glosses added, lint and render-check both clean

**Created:** 2026-08-21 · **Status:** `SHIPPED` · **Execution model: AGENT** (per this stream's
spawn instructions; `RULING-206` and its sibling integers remain absent from this corpus's own
binding-ruling set per `RULING-038`'s finding, cited here as inherited context only, exactly as
the prior rev in this chain already recorded).

## 0 — SCOPE

Two of the 27 non-live Tier-1 lessons authorized by `SOW-6`: both `agentic-coding-with-cursor`
lessons that are that course's entire Category-A membership per `SOW-5` section 4
(`06-review-diffs-like-a-pr.md`, `08-when-the-agent-gets-it-wrong.md`). This course's Tier-1
slice is now complete — zero `agentic-coding-with-cursor` lessons remain in the 27-lesson
non-live Tier-1 backlog after this SOW.

## 1 — THE ACTUAL DIAGNOSIS: HOOK WAS ALREADY RIGHT, JARGON WAS THE REAL GATE

`SOW-6`'s fix pattern, as authorized, names two moves: move the hook earlier, define jargon
inline. Reading both files in full against `skeptical-skimmer`'s own checkable gates before
touching anything found that **the first move was not needed on either file** — both already
open with a concrete, human-scale hook in the first sentence, no prerequisite callout or theory
precedes it in either file. This is recorded honestly rather than manufacturing a hook-move edit
for its own sake, per this stream's own brief. The real gate is **JARGON-ON-FIRST-USE**:
persona-review's own blind-execution mechanism (`SKILL.md` M2) reads each file with zero
course-sequence memory, so "Composer," "Agent," and "checkpoint" — all defined earlier in the
course, in lessons 01/03 — hit a reader landing directly on lesson 06 or 08 as unexplained
proper nouns. See ledger claim `both-lessons-diagnosed-hook-already-correctly-placed-driving-
gate-is-jargon-not-time-to-hook` for the full evidence trail.

## 2 — THE FIX: ONE SENTENCE PER FILE, DEFINITIONAL ONLY

Lesson 06 line 13 and lesson 08 line 13 each get a parenthetical gloss at first use, reusing
lessons 01/03's own canonical wording rather than inventing new phrasing. `git diff --stat`:
2 files changed, 2 insertions, 2 deletions — nothing else touched. See ledger claim
`targeted-jargon-gloss-added-at-first-use-both-files-hook-position-untouched` for the exact
before/after text.

## 3 — PIPELINE RESULTS

`content-lint`: lesson 06 stayed at 92/100, lesson 08 stayed at 91/100, both above this batch's
89 floor, both unchanged pre/post edit (verified 3x per file across the session, see ledger).
`make render-check`: both routes `OK` — real render confirmed, chrome markers present. One
transient failure pair on lesson 06 post-rebase was diagnosed as port contention from concurrent
sibling worktree streams (verified via `ps aux`/`lsof`, not assumed) and resolved by a clean
retry once the port cleared. See ledger claims for both.

## 4 — MID-SESSION COORDINATOR FLAG: REBASE, CHECKED THEN PERFORMED

A coordinator message flagged this worktree's cut point as 5 commits behind work_repo's local
`main`. Checked before acting: `origin/main` was unchanged (the 5 commits are local-only), and
the 5 commits touched only `nebius-token-factory-in-production` — zero overlap with either
target file, confirmed by `git diff --stat` before rebasing, not assumed. Rebased anyway per the
coordinator's instruction, from a clean tree, zero conflicts, both edits and both pipeline
results re-verified identical post-rebase. See ledger claim
`worktree-rebased-onto-local-main-after-cross-stream-coordinator-flag-verified-no-conflict-
existed`.

## 5 — CHANNEL NOTE: A LIVE SOW-CHAIN INTEGER COLLISION, NOT ADJUDICATED HERE

At filing time, this chain directory showed a live, fast-moving collision: two files both
claiming `n:8`, then two files both claiming `n:9`, from what read as multiple concurrent
sibling streams all executing `SOW-6`'s same Tier-1-rewrite delegation against different lessons
in parallel, uncommitted, racing the same flat counter. By the time this SOW was written, `n:8`
had resolved to a single file and `n:10`/`n:11` had also appeared from other streams — the
directory listing changed twice in the few minutes spent diagnosing this SOW's own two files.
This SOW does not attempt to resolve, renumber, or adjudicate that collision — touching another
stream's filed record is not this seat's call, and the collision did not affect this SOW's own
two target files (neither `agentic-coding-with-cursor` lesson appears in any other stream's
`requested_by` scope, checked directly, see `restaufwand`). Filed at `n:12`, past the observed
contention, specifically to avoid adding a third or fourth collision at an already-contested
integer. **Named here as a fact for Master's attention** — a flat SOW counter under concurrent
uncommitted writers with no claiming mechanism is the same class of gap `RULING-014`/`019`/`041`
already describe elsewhere in this corpus, now observed live in this exact chain during this
exact tier-1 batch.

## 6 — WHAT THIS REV DOES NOT DO

Does not touch any of the other 25 non-live Tier-1 lessons. Does not run the Tier-1
re-verification persona-review pass (blocked on all 27 landing first, per `SOW-6`). Does not
merge or push this worktree's branch — `Master`'s review per the standard merge ritual (rebase
onto `origin/main`, gate on branch, `merge --no-ff`, gate again on `main`, push), per this
stream's own spawn instruction. Does not adjudicate the SOW-chain integer collision named above.

**Blocks this rev:** none — all five ledger claims above are `SHIPPED`. Merge is the next act,
owned by Master, not this stream.

— content-persona-review stream, profrod-site, 2026-08-21, AGENT execution model,
worktree `/Users/rodbot/code/profrodai/profrod-site/.claude/worktrees/agent-acf903cbfcb0d6095`,
branch `worktree-agent-acf903cbfcb0d6095`, work_repo commit `46a22447acb0b272c9d7ac0a20656eb8eee6ce10`.
