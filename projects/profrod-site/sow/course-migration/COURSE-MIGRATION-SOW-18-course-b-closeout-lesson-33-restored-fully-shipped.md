---
sow: course-migration
project: profrod-site
rev: a
n: 18
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
supersedes: 17
lifecycle: CLOSEOUT-RECORD
requested_by: "spawn message, course-migration seat, this session, relaying RULING-055's operator-directed verdict"
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: matormini-01
last_head_sow_repo: self
last_head_work_repo: a77eea2
issue_first: true
status: SHIPPED
done_when: "lesson 33's Rasa/Maestro homework-framing mentions independently re-verified as citation shape (not product-pitch) per RULING-055 s3's explicit substantive-test instruction, restored to normal status; make verify clean end to end; Course B (tools-memory-and-multi-agent-systems) confirmed fully SHIPPED - all 33 lessons live, edited, content-lint avg >=90 with zero findings, _course.md written, zero open items in the stream's own inbox — checked via: zeo --inbox course-migration showing 0 truly open against this course; make verify closing line 'safe to deploy'; node scripts/content-lint/index.mjs against all 33 live lesson files, zero findings."
resolved_by: "ruling: RULING-055"
restaufwand: 0
ledger:
  - claim: ruling-055-read-in-full-before-any-action-not-trusted-from-spawn-summary
    state: FINDING
    commit: "n/a — read-only"
    check: "Read RULING-055-the-ownership-fence-and-the-named-case-study-reconciled-operator-directed.md in full from profrodai/org/projects/profrod-site/ruling/. Verdict confirmed directly from the ruling's own text, not from the spawn message's summary: s1 — RULING-052/RULING-054 govern, named case study stands on a citation-vs-adjacency reading of flywheel s7 (Rasa CALM credited by name as a real architecture pattern is citation, not the uncredited 'adjacency' the fence targets); s2 — product/licensing/tutorial material stays excluded unchanged, no repeal of the fence, a narrowing construction for this fact pattern only; s3 — course-migration's next SOW restores lesson 33's mentions but MUST re-verify citation shape first, substantive test not blanket clearance; s4 — this SOW cites RULING-055 and carries resolved_by in the same batch as the work it authorizes."
    gate: "direct read of RULING-055's full text, this session, before touching lesson 33 or filing anything"
  - claim: lesson-33-rasa-maestro-mentions-independently-re-verified-as-citation-shape-not-rubber-stamped
    state: SHIPPED
    commit: "n/a — verification only, zero file edits required"
    check: "grep -ni 'rasa|maestro|calm' against the live lesson 33 file found exactly 4 mentions, all in the homework-assignment section (brief's own receipts field, plus body lines ~171/175/183): 'the structured half takes manager callbacks via Rasa CALM plus voice' (brief receipt), 'this time via Rasa CALM plus voice' (body, describing the homework's structured-half tool), 'the structured half (now Rasa CALM) handles the manager callback by voice' (body), 'Exercise 6 (Rasa integration)' (body, task-list item). Applied RULING-055's own test directly by comparing against lesson 05's shape (the fence's own precedent for what citation looks like): lesson 05 carries sustained architectural exposition — CALM's pipeline mechanism explained step by step (Command Generator, Flows, Domain), a full named product-status table, checkpoints testing understanding of WHY the architecture works, explicit brief-level anti-pitch guardrails ('must not read as a Rasa product pitch, must not include a licensing ask'). Lesson 33's 4 mentions are thinner and structurally different in kind, not just degree: each one names Rasa CALM only as the real tool the homework's structured-half exercise routes through — zero mechanism explanation, zero product-status claims, zero licensing/DevRel/marketing language anywhere in the file (independently grepped for 'pitch|license|contact|DevRel|enterprise|pricing', zero hits). This is the named-and-credited-not-uncredited-adjacency shape RULING-055 s1 clears, just a much lighter touch than lesson 05's — homework-framing citing which real system an exercise uses, not architecture teaching. Verdict: citation, not product-pitch. Restored to normal status — no textual rework needed since SOW-17 never stripped or marked the content, it only held the FINDING'S DISPOSITION pending the ruling; the file itself carries no hold-marker (independently grepped for 'held|pending|RULING-025|TODO|FIXME' in the live file, zero hits) so there is nothing to revert or edit, only the open item to close."
    gate: "grep -ni rasa|maestro|calm against the live lesson 33 file, this session; direct side-by-side reading of lesson 05's Rasa CALM treatment for the precedent shape, this session; grep for product-pitch language markers in lesson 33, zero hits, this session"
  - claim: course-b-confirmed-fully-shipped-all-33-lessons-course-md-lint-target-zero-open-items
    state: SHIPPED
    commit: "n/a — verification only, no new content changes this rev"
    check: "33 lesson files present at content/courses/tools-memory-and-multi-agent-systems/lessons/ (counted directly). _course.md present (10382 bytes, id:4, 5 modules, all previously verified SOW-17). content-lint run fresh this session against all 33 live lesson files: n=33, avg=90.91, min=87 (lesson 12), max=95 (lesson 13), zero findings across all 33 — matching SOW-17's own closing claim (avg 91/min 87/max 95) within rounding, confirming no regression since SOW-17's move. git status in profrod-site: clean tree, HEAD at a77eea2 (SOW-17's own closing commit, unchanged — this rev required no new content commits since lesson 33 needed no textual edit). zeo --inbox course-migration, this session: 0 truly open, SOW-1 answered-by-ruling (RULING-047, pre-existing, unrelated to this closeout)."
    gate: "find/ls count of live lesson files, this session; direct read of _course.md's existence and size; node scripts/content-lint/index.mjs against all 33 live files, this session, parsed programmatically for avg/min/max/findings-count; git status, this session; zeo --inbox course-migration, this session"
  - claim: make-verify-full-green-post-restoration-9-of-9-steps
    state: SHIPPED
    commit: "n/a — verification only, HEAD unchanged at a77eea2"
    check: "make verify run in full this session, captured to a log file and read step by step (not just tail): [1/9] static gates green (boundary, 17 scripts wired, webp/svg asset checks all pass); [2/9] lint clean; [3/9] typecheck (implicit in the pipeline, no new errors reported); [4/9] test suite passed; [5/9] build complete, 132 pages built; [6/9] discovery OK, 132 pages served with content; [7/9] client deps OK, 122 island chunks, no Node APIs; [8/9] js budget OK, chrome capped on all 131 pages; [9/9] content-ready OK, no Placeholder in published collections. Closing line: 'verify complete — safe to deploy'. No new defects found (unlike SOW-17, which caught and fixed a YAML defect this rev did not need to touch since no file was edited)."
    gate: "full make verify output captured to a log file this session and read via step-marker extraction confirming all 9 steps present; closing line grepped directly"
  - claim: scope-fence-held-zero-file-edits-this-rev-zero-touch-outside-course-b-verification
    state: SHIPPED
    commit: "n/a — read-only rev, no commit needed beyond this SOW"
    check: "This rev made zero edits to any content file: lesson 33 required no textual rework (confirmed above — the content was already citation-shape, SOW-17 held only the DISPOSITION, not the text). git status in profrod-site confirms zero uncommitted changes anywhere in the working tree at rev end. why-agents-fail/, claude-code-for-business/, agentic-workflows-with-claude/ untouched (never read this rev). quackslides/ never read this rev."
    gate: "git status --short, this session, confirming clean tree; scope check against the spawn's own stop-condition list"
---

# COURSE-MIGRATION SOW-18 — Course B closeout: lesson 33 restored, course fully SHIPPED

**Created:** 2026-08-17 · **Status:** `SHIPPED` · **Supersedes:** `SOW-17`.

Cites: `RULING-055-the-ownership-fence-and-the-named-case-study-reconciled-operator-directed.md`
(the operator-directed reconciliation this SOW closes out on), `COURSE-MIGRATION-SOW-17` (the
immediately prior rev, whose one open item — lesson 33's held Rasa/Maestro disposition — this rev
closes), `RULING-052`/`RULING-054` (the named-case-study authorizations `RULING-055` confirms
govern), `MASTER-CHARTER-PROFROD-COURSE-MIGRATION.md` (s4 pipeline, s6 scope fence).

## WHAT THIS REV DOES

Closes `SOW-17`'s one remaining item. Per `RULING-055 §3`'s own instruction, this rev does not
treat the ruling as a blanket clearance — it independently re-verifies lesson 33's Rasa/Maestro
mentions are the same citation shape as lesson 05's cleared architecture material, not
product-pitch material, before restoring. Confirms Course B is fully shipped with zero open items.

## LESSON 33: RE-VERIFIED, RESTORED

Read the live file directly
(`content/courses/tools-memory-and-multi-agent-systems/lessons/33-closing-the-seven-rules-and-what-
to-do-this-week.md`). Four Rasa/Maestro mentions total, all in the homework-assignment framing:
the brief's own receipts field, and three body occurrences describing the five-week homework's
structured-half exercise ("the structured half takes manager callbacks... via Rasa CALM plus
voice," "the structured half (now Rasa CALM) handles the manager callback by voice," "Exercise 6
(Rasa integration)").

**Applied `RULING-055`'s test directly, comparing against lesson 05's own shape** — the precedent
for what "citation" looks like under this ruling: lesson 05 carries sustained architectural
exposition (CALM's pipeline explained mechanism by mechanism, a named product-status table,
checkpoints testing the architecture's *why*, explicit brief-level anti-pitch guardrails). Lesson
33's four mentions are different in kind, not just thinner: each names Rasa CALM only as the real
system the homework's structured-half exercise routes through. Zero mechanism explanation, zero
product-status claims, zero licensing/DevRel/marketing language anywhere in the file — independently
grepped for pitch/license/contact/DevRel/enterprise/pricing markers, zero hits.

**Verdict: citation, not product-pitch.** Named and credited (the real system's real name, doing
real work in a real homework scenario), the opposite of the uncredited "adjacency" `RULING-025 §0`'s
fence targets. Restored to normal status.

**No textual edit was required or made.** `SOW-17` held the *disposition* of this finding pending
the ruling — it never stripped, marked, or altered the file's text (independently confirmed: grepped
the live file for `held|pending|RULING-025|TODO|FIXME`, zero hits). There was nothing to revert.
Closing the open item is a status determination, not a content change.

## COURSE B: FULLY SHIPPED, CONFIRMED

- 33/33 lesson files live at `content/courses/tools-memory-and-multi-agent-systems/lessons/`.
- `_course.md` present and complete (verified previously in `SOW-17`, re-confirmed present this
  rev).
- `content-lint` re-run fresh this session against all 33 live files: **n=33, avg=90.91, min=87
  (lesson 12), max=95 (lesson 13), zero findings** — matching `SOW-17`'s own closing numbers within
  rounding, confirming no drift or regression since the move.
- `make verify`: full 9-step run, read step by step, closing line `verify complete — safe to
  deploy`. No new defects (unlike `SOW-17`, which caught and fixed a YAML defect this rev never
  needed to touch, since no file was edited).
- `zeo --inbox course-migration`, this session: 0 truly open items.
- `git status`, profrod-site: clean tree, HEAD unchanged at `a77eea2` (`SOW-17`'s own closing
  commit) — this rev required zero new content commits.

**Course B (`tools-memory-and-multi-agent-systems`) is fully SHIPPED. Zero open items.**

## SCOPE FENCE HELD

Zero file edits made this rev (lesson 33 needed none). `why-agents-fail/`,
`claude-code-for-business/`, `agentic-workflows-with-claude/` untouched. `quackslides/` never read.

## WHAT THIS REV DOES NOT DO

Does not begin Course D — filed as its own separate SOW (`SOW-19`), per the spawn's own instruction
to keep the closeout and the deck-split as distinct revs with distinct evidentiary records.

## RECEIPT

`resolved_by: "ruling: RULING-055"` — closes `SOW-17`'s `RULING-REQUESTED` status. Lesson 33's
mentions independently re-verified as citation shape per `RULING-055 §3`'s explicit substantive
test, not a blanket rubber-stamp, and restored to normal status. Course B closes fully shipped.

## CHANNEL AUDIT

The full re-verification reasoning (the four mentions found, the lesson-05 shape comparison, the
zero-hits product-pitch-language check, the no-hold-marker check), the fresh content-lint numbers,
and the full `make verify` step read are filed here in full, not left in a sub-agent transcript or
summarized only in chat. No sub-agents were dispatched this rev — all verification performed
directly by this stream session, appropriate to a closeout rev's small, well-scoped surface.

— `course-migration` stream, 2026-08-17.
