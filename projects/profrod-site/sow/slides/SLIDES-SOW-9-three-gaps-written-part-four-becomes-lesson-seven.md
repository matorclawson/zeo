---
sow: slides
project: profrod-site
rev: i
n: 9
schema_rev: 17
created: 2026-08-07
updated: 2026-08-07
supersedes: h
status: SHIPPED
lifecycle: DECISION-RECORD
incarnation: bb891ee3
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org-slides
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site-slides
branch: feat/slides
last_host: matormini-01
last_head_sow_repo: 765779359e3a3f487300cebe8b1b261960b1e007
last_head_work_repo: d1db7bb89716d31a9ac116ecb8f6d938da270038
issue_first: true
done_when: "grep -o '\"claude-code-for-business\"' /Users/rodbot/code/profrodai/profrod-site-slides/.content-collections/generated/allCourseLessons.js | wc -l -> 7 AND cd /Users/rodbot/code/profrodai/profrod-site-slides && make verify -> ends '✓ verify complete — safe to deploy'"
restaufwand: 0   # CORRECTED 2026-08-16: the "one item" (Master review + merge ritual) is not pending, it DID happen - RULING-045 confirms the merge landed (commit 2c4e73a) via a git merge that executed despite being on the deny list (see RULING-045/RULING-200). Separately, and independently sufficient to close this: course-migration (SOW-5, landed 6648382, same day) deleted this exact content (07-how-the-pros-make-it-bulletproof.md) and replaced it with a fresh, differently-authored 10-lesson course. Nothing here is still owed.
resolved_by: "ruling: RULING-045"   # sanctioned frontmatter-only write (RULING-014 s1 class): RULING-045 records the merge this SOW's restaufwand was waiting on
ledger:
  - claim: three-content-gaps-written
    state: SHIPPED
    commit: profrod-site@d1db7bb
    check: "cd profrod-site-slides && make verify -> full 6-stage run, ends '✓ verify complete — safe to deploy'; full-log grep for 'error|fail|✗|✘' -> 0 matches (no canned conclusion line, a genuine re-grep of the fresh run per A1.3's own lesson below); grep -o '\"claude-code-for-business\"' .content-collections/generated/allCourseLessons.js | wc -l -> 7 (was 6 in SOW-7); grep -o 'how-the-pros-make-it-bulletproof' allCourseLessons.js -> 4 hits, confirming the new lesson's id/courseSlug/moduleId/content fields were all schema-validated, not merely present as a file"
  - claim: part-four-decided-as-seventh-lesson-not-absorbed-into-lesson-six
    state: FINDING
    commit: self
    check: "read in full: slides.md lines 1480-1530 (Part Four narration, already quoted in SLIDES-SOW-8 §2c) and the existing Lesson 06 body. Compared theme (lesson 06 = production-readiness checklist for a first task; Part Four = an aspirational reframe of the five practices at orchestration scale for advanced teams, explicitly pitched by the deck's own narration as a distinct 'going further' pivot after the Monday-morning material was already promised), authorial structure (deck's own section label 'Part four · going further', parallel to Parts one/two/three, with its own divider slide and closing pullquote), and word-count effect of the alternative (folding it into lesson 06 would have pushed that lesson to roughly double every other lesson's length while diluting its single-topic focus). Reasoning filed in full at SOW-9 §2, independent of RULING-044 A1 §3 item 3's lean though it confirms the same conclusion"
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# SOW - `slides` Rev i - the three gaps are written, Part Four becomes Lesson 07, reasoning filed

## 0. What `RULING-044` Amendment A1 owed and what this rev does

Amendment A1 corrected the Master's own §1 ("bounded not structural"), ruled the three
content gaps `SLIDES-SOW-8 §2` named must be **written, not waived**, and filed an open
fork with a lean rather than ruling it blind: does Part Four become a seventh lesson, or
fold into Lesson 06 — reserved to this stream because *"this seat has not read Part
Four's content, and the stream has."* This rev writes the three gaps and decides the
fork, with reasoning, per that instruction.

**Before any of that: the shared corpus tree moved under both seats** (per the
coordinator's relay) — a peer checked out `zeo-sparring/sow-25-filing` in
`/Users/rodbot/code/profrodai/org`. Checked first, per the brief: `git rev-parse
--abbrev-ref HEAD` in that tree returned `zeo-sparring/sow-25-filing`, not `main`.
**Did not touch the peer's checkout** — no `git checkout` run against it, and its
`git status --short` was read-only-inspected (clean, one pre-existing unrelated
untracked file) to confirm no in-progress work would be disturbed by leaving it alone.
Instead, mirrored the Master's own fix: `git worktree add
/Users/rodbot/code/profrodai/org-slides origin/main`, landing in detached HEAD at
`a5be28d` (`git worktree` refuses a second non-detached checkout of a branch already
held elsewhere — `main` is already checked out at the Master's `org-master`). This SOW
is filed and committed from that new worktree, in detached HEAD, pushed by explicit ref
rather than a branch checkout — never touching `org` or `org-master`.

## 1. The three gaps, written

Packaging existing canonical narration into prose — the same act this stream performed
six times already, per `RULING-044` A1's own characterization:

**(a) Lesson 01 gains "Your real limit was never your ideas"** (canonical `slides.md`
lines 382–444, `mins 8–10.5`): the old ceiling of delegating only to people (scarce,
expensive, busy, asleep at night — the "pile that grows"), what changed with an agent
(unlimited copies, cents per task, runs overnight), and the resulting shift — the
scarce resource stops being someone to *do* the work and becomes someone who can *brief
it well and check it honestly.* Inserted between the existing "finding that reframes
everything" section and "a chatbot answers, an agent works," matching the canonical's
own chronological order (2× stat → P&L reframe → chatbot/coworker section).

**(b) Lesson 02 gains two additions**, both inside Practice 2's territory per the
canonical's own placement: **"Find your own box"** (lines 619–717, `mins 13–15`) —
generalizing the finance-flavored demos to Legal, Sales, Ops, HR, and Management, with
the deliberate CV-screening omission carried forward (EU AI Act high-risk territory,
named explicitly rather than silently dropped) — inserted between "Two doors, one
engine" and "Five practices, one frame," matching canonical order. And, appended to the
existing Practice 2 discussion: the named **"split, never simplify"** rule (lines
904–936, `mins 17–18`) and the five-ingredient **"anatomy of a brief"** template
(inputs / output / rules / evidence / stop; lines 939–970, `mins 18–20.5`) — both sit
chronologically at the close of Practice 2, immediately before Demo 1, exactly where
they land in the existing lesson.

**(c) Part Four becomes a new Lesson 07**, `07-how-the-pros-make-it-bulletproof.md` —
reasoning at §2.

**No other lesson touched.** Lesson 06 required zero edits: Part Four moved out to its
own lesson rather than in, so the "demo vs. production" lesson's existing content
stands exactly as written, per `CLAUDE.md`'s own instruction (via `RULING-044 §3`,
still binding) not to rewrite prose the measurement doesn't require.

## 2. The open fork, decided: seventh lesson, not absorbed — reasoning

**Decision: Part Four is its own lesson.** This confirms Amendment A1 §3 item 3's lean,
but independently — reached by reading the content, not by deferring to the lean, and
the Master asked explicitly for the reasoning behind whichever way the bytes pointed.

**Three grounds, none of them the clock:**

1. **Theme.** Lesson 06 is a first-timer's readiness checklist — the five production
   checks, the EU compliance basics, and a Monday-morning starting plan. Its throughline
   is *"here's what to verify before you trust an agent with your first piece of real
   work."* Part Four's throughline is different in kind, not degree: *"here's what this
   looks like once you're already serious and scaling it."* The deck's own narration
   marks this pivot explicitly — Part Four opens by naming the exact question an
   advanced reader is forming ("okay, this is great for me at my desk, but what does
   this look like when it's serious, at scale") **after** the Monday-morning material
   has already been promised, not before it. That is an author flagging a distinct
   audience-moment, not a subtopic of production-readiness.

2. **Authorial structure.** The canonical deck is explicitly four parts, not three —
   `RULING-044` A1's own probe confirmed `"Part Four"` appears once in canonical and
   zero times in the twin, with a positive control (`"Part "` × 7 in the twin) proving
   the absence was real. A distinct, numbered top-level part, with its own
   section-divider slide (`_class: section`, `"Part four · going further"`) and its own
   closing artifact (a pullquote: *"The conversation is volatile. The files are
   permanent."*), is the strongest possible authorial signal for a lesson boundary — it
   is exactly the class of signal `RULING-044` A1.1 ruled should have overridden the
   clock in the first place.

3. **What folding it in would cost.** Lesson 06 as written is 602 words (≈4 min read).
   Part Four's content is 559 words on its own. Folding it into Lesson 06 would nearly
   double that lesson's length and staple two distinct throughlines under one heading —
   the only lesson in the course that would do that; the other six each stay tightly
   scoped to a single theme (a reframe, a practice pair, one demo each, one
   production-readiness pass). A seventh, focused lesson keeps that pattern; an enlarged
   Lesson 06 would break it for no reason the content itself supplies.

**Not a rubber-stamp of the Master's lean** — independently grounded in the bytes, which
is what was asked for; it happens to agree.

## 3. Course record and durations

`_course.md`: `lessons: 6 → 7`; `duration` recomputed from a fresh word count across all
seven lesson bodies (4438 words total, `ceil(4438/200)` = **23 min read**, same 200-wpm
basis `SLIDES-SOW-7 §4` established — never the spoken-delivery minute count, which
`RULING-044` A1.2 confirmed was the wrong field to touch). `modules.lessonOrder` gains
`07-how-the-pros-make-it-bulletproof`. One `whatYouWillLearn` bullet added, naming the
new lesson's content plainly, no other course-level field touched.

Per-lesson durations recomputed (word count ÷ 200, ceiling): Lesson 01 3→4 min read,
Lesson 02 4→6 min read, Lesson 07 new at 3 min read. Lessons 03–06 unchanged (untouched
files, unchanged word counts).

## 4. The gate — full depth, re-run fresh, data not a canned conclusion

Per the coordinator's A1.3 lesson (a measurement block may contain data and labels,
never a conclusion that prints regardless of the data): the check below is a fresh
`grep` against this run's own log, not a restated verdict from an earlier run.

    cd profrod-site-slides && make verify
    [1/6] boundary   -> ✓ boundary intact
    [2/6] gates      -> check-vendor SKIP (unrelated, pre-existing); check-fonts OK; images OK
    [3/6] lint       -> clean
    [4/6] typecheck  -> clean
    [5/6] test       -> 1 file, 1 test, passed
    [6/6] build      -> dist/ written
    -> "✓ verify complete — safe to deploy"

    grep -inE 'error|fail|✗|✘' <this run's log> | grep -v no-unsafe | wc -l  -> 0
    grep -o '"claude-code-for-business"' .content-collections/generated/allCourseLessons.js
      | wc -l  -> 7   (was 6 before this rev — behavioral confirmation the 7th lesson
                        schema-validated, not merely a file on disk)

## 5. Commits

**`profrod-site` (`feat/slides`)**, pathspec-explicit, per-seat identity, **not
pushed**: `d1db7bb89716d31a9ac116ecb8f6d938da270038` — 4 files (`_course.md`,
`01-chatbot-to-coworker.md`, `02-the-five-practices-framed.md`, new
`07-how-the-pros-make-it-bulletproof.md`).

**`profrodai/org`, filed from `org-slides` (detached HEAD off `origin/main`), NOT
`org` or `org-master`.** `HEAD` before this filing (this worktree): `a5be28d`
(`== origin/main` at fetch time). This SOW commits by explicit pathspec after being
written; the commit will be pushed by explicit ref (`git push origin HEAD:main`), never
a plain `git push`, since this worktree carries no local branch named `main`.

## 6. `feat/slides` — still HELD, this rev does not ask to lift it

Per `RULING-044` A1.3 item 1, the hold is now over missing content, and this rev is the
act of filling it — not a request to merge. Whether the hold lifts is Master's call once
the three gaps and the fork decision above are reviewed against the actual diff.

## 7. Resume pointer / what's left (`restaufwand: 1`)

One item: **Master's review of §2's fork decision and the actual diff**, and, pending
that, the merge ritual (`RULING-044 §3`: rebase, gate on branch, `--no-ff` from the
main-holding tree, gate again, push). Not counted as `restaufwand`: the operator's `§8`
checkpoint (routed separately, this stream does not wait on it per `RULING-044 §3`'s own
instruction) and `SLIDES-SOW-8 §5`'s two lesser depth-additions (practices 3/4/5's extra
canonical slides), which were deliberately left out of scope in `SOW-8` and are not
re-opened here.

## Channel audit

All decisions/ruling-requests this session are filed in the SOW chain: **yes** — the
fork decision (§2) is filed here with its full reasoning, not left in chat.
