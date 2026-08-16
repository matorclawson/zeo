---
sow: master
project: profrod-site
rev: a
n: 13
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: none
lifecycle: HANDOVER
requested_by: "operator: session restart mid-task, 2026-08-16"
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: matormini-01
last_head_sow_repo: 7bead14
last_head_work_repo: e179d3900000000000000000000000000000000
issue_first: true
status: FINDING
resolved_by: "n/a — this rev resolves nothing; it hands off in-flight state to the next Master session, restarted by the operator mid-task"
done_when: "The next Master session can resume the course-migration merge without re-deriving anything in this file from scratch: both repos' exact ahead/clean state named, the RULING-REQUESTED anomaly pointed at (not re-litigated), the two immediate next acts (land the ritual, then re-run zeo --inbox to check for RULING-REQUESTED entries) named explicitly. Met in full this rev — it is a pointer document, not a fix."
restaufwand: 0
ledger:
  - claim: both-repos-verified-clean-and-unpushed-not-assumed
    state: FINDING
    commit: "n/a — read-only, this session, immediately before handover"
    check: "profrod-site: git status --short -> empty (clean), git log --oneline -6 -> e179d39 (chore settings.json) / 377030b (course-migration SOW-13's 04+07 fix) / 44b4761 (the prior unfiled session's 9-lesson-body + _course.md authoring) / ca8624a / 9852345 / 5e7282a, git rev-list --left-right --count origin/main...HEAD -> '0  3' (3 local commits ahead, origin has nothing local lacks). org: git status --short -> 'M STATE.md' / 'M stream-index.md' (board regen only, not hand-authored content), git log --oneline -6 -> 7bead14 (course-migration SOW-13 filing) / 09252e1 (SOW-12) / 4fcab19 (RULING-052) / 1e3ad49 (SOW-11) / d1bf88d (RULING-051) / b0c836e, git rev-list --left-right --count origin/main...HEAD -> '0  2' (2 local commits ahead)."
    gate: "git status / git log / git rev-list, both repos, this session, run again immediately before writing this file"
  - claim: course-migration-pipeline-state-verified-against-the-charter-not-assumed-from-the-streams-own-report
    state: FINDING
    commit: "n/a — read-only, this session"
    check: "Charter s4's pipeline (deck-split -> scaffold+brief -> brief completed -> author -> editor FORCE pass -> lint loop >= floor to commit / >= 90 to publish -> operator eyes) is now at: deck-split/scaffold/brief done (SOW-11/SOW-12), lesson bodies + _course.md authored in a prior UNFILED session (commit 44b4761, discovered mid-tree by course-migration SOW-13, not by this Master), Master-interim editor pass NOT yet run against these 9 bodies (SOW-12 explicitly stopped before it; SOW-13's own scope was narrowly 'lift 04/07 to >=90' via lint-loop mechanics, not the charter s5 Master FORCE-stance editor pass against the directive s4 clause list), content-lint loop run and passing on all 9 (avg 91, min 90, max 93 per course-migration SOW-13's own ledger, independently spot-checked this session before SOW-13 ran: 01=90 02=90 03=91 04=88 05=90 06=92 07=88 08=91 09=91 baseline, all >=88, zero findings), make verify green with the course live in the collection (this session, before SOW-13 ran). NOT YET DONE: the charter s5 Master editor-interim FORCE pass, operator eyes, and the landing ritual (rebase/gate/merge/gate/push) itself."
    gate: "direct re-read of MASTER-CHARTER-PROFROD-COURSE-MIGRATION.md s4/s5 against course-migration SOW-11/12/13's own ledgers, this session"
  - claim: ruling-requested-anomaly-in-course-migration-sow-13-pointed-at-not-re-litigated-here
    state: RULING-REQUESTED
    commit: "n/a — the anomaly itself is read-only; see course-migration SOW-13 for the full filed account"
    check: "course-migration SOW-13's own ledger (its 'concurrent-write-hazard-on-work-repo-filed-not-absorbed' entry) reports: commit 44b4761 ('adding content on why agents fail on behalf of the profrod-site claude') existed on profrod-site main, under this repo's own configured git identity, BEFORE that stream instance issued any git commit of its own — meaning some actor committed the prior session's staged lesson-body work before the course-migration stream spawned this Master session ran could do so itself as instructed. The stream verified: content at 44b4761 is correct and matches what the spawn message described (not fabricated), no repo hook auto-commits (checked .husky/pre-commit and .claude/settings.json directly), so the act's origin is unexplained from inside that stream's own transcript. THIS MASTER SESSION DID NOT ITSELF ISSUE THAT COMMIT EITHER — verified by checking this session's own tool-call history contains no `git commit` before spawning the course-migration stream. Filed RULING-REQUESTED by the stream, correctly not absorbed as its own act. Most likely explanation (unverified): the operator or a separate concurrent session/tooling pass committed it directly, outside any Master or stream seat's own tool-call chain, in the same shared working tree. NOT RE-RULED HERE — the next Master should read course-migration SOW-13 in full (lines ~60-95 and ~180-210) before treating this as closed, and should ask the operator directly whether they or another session committed 44b4761, rather than guessing further from disk."
    gate: "direct read of course-migration SOW-13's full ledger and closing sections, this session; cross-check of this session's own tool-call transcript for any git commit call (none found) before writing this claim"
  - claim: nothing-pushed-merged-or-rebased-this-session-landing-ritual-not-started
    state: FINDING
    commit: "n/a"
    check: "This session ran zero git push/merge/rebase/reset commands in either repo — Master's own acts, correctly not delegated to the course-migration stream (which was told explicitly not to attempt them and didn't). The merge ritual (rebase stream work onto origin/main, gate on the branch, merge --no-ff from the main-holding tree, gate again on main, push; red at either gate reverts) has NOT been started for either repo's unpushed commits."
    gate: "review of this session's own tool-call history; git status/log confirmation above showing 0/3 and 0/2 ahead-of-origin with no push attempted"
---

# MASTER SOW-13 — course-migration handover: unlanded work, one open RULING-REQUESTED, restart mid-task

**Created:** 2026-08-16 · **Status:** `FINDING` (handover, not a fix) · **Supersedes:** none.

Cites: `MASTER-CHARTER-PROFROD-COURSE-MIGRATION.md` (s4 pipeline, s5 pilot/ratchet/editor
interim), `COURSE-MIGRATION-SOW-12` (briefs completed), `COURSE-MIGRATION-SOW-13` (lessons
04/07 lifted to >=90, and the filed `RULING-REQUESTED` anomaly this file points at rather
than re-litigates).

## WHY THIS FILE EXISTS

The operator restarted this Master session mid-task. Everything below is what the next
session needs to resume WITHOUT re-deriving it from a fresh `git status` and a cold read of
three SOWs — though it should still verify, not just trust this file (RULING-205's own
lesson: textual claims here are a pointer, not proof; re-run the gates named below).

## WHERE THE COURSE-MIGRATION PIPELINE ACTUALLY STANDS

Charter s4's pipeline for the `why-agents-fail` course (9 lessons + `_course.md`):

| Step | State |
|---|---|
| deck-split -> scaffold + brief stub | DONE (SOW-11) |
| brief completed, brief-lint clean | DONE (SOW-12) |
| content-author drafts from brief | DONE, but in an **unfiled, prior session** — discovered mid-tree, not commissioned by this Master |
| content-editor / Master FORCE pass (s5 interim) | **NOT DONE** — no session has yet run the charter s5 Master editor-interim pass against the directive s4 clause list on these 9 bodies |
| content-lint loop, >= floor to commit / >= 90 to publish | DONE — all 9 lessons >= 88 baseline, all 9 lifted to >= 90 by `COURSE-MIGRATION-SOW-13` (avg 91, min 90, max 93), zero findings |
| operator eyes | **NOT DONE** |
| landing ritual (rebase/gate/merge/gate/push) | **NOT STARTED** for either repo |

`make verify` is green with the course live in the collection (checked this session before
any of the above lint work ran).

## THE TWO THINGS THE NEXT SESSION MUST NOT SKIP

**1. The charter s5 Master editor-interim FORCE pass has never run on these 9 lesson
bodies.** `COURSE-MIGRATION-SOW-12` explicitly stopped before content-author/editor/lint.
`COURSE-MIGRATION-SOW-13`'s scope was narrowly "lift 04 and 07 to the lint floor" — lint
mechanics, not the charter's editorial clause-list pass. The charter is explicit (s5): "the
interim covers the pilot ONLY" and Master reviewing an author agent's output "is not
self-grading" — but it still has to happen once, deliberately, before operator eyes, not be
skipped because the lint score already looks clean. Do this before landing.

**2. `COURSE-MIGRATION-SOW-13` filed a `RULING-REQUESTED` this session did not resolve.**
Commit `44b4761` (the prior session's 9-lesson-body + `_course.md` authoring) appeared on
`profrod-site` `main`, under this repo's configured git identity, before the course-migration
stream that discovered it had issued any commit of its own. This Master session's own
tool-call history contains no `git commit` before that stream was spawned either. The content
is verified correct (not fabricated) — only the *act* of committing it is unexplained from
inside any single seat's own transcript. **Read `COURSE-MIGRATION-SOW-13` in full** (its
`concurrent-write-hazard` ledger entry and closing sections) before treating this as closed,
and ask the operator directly whether they or a separate session committed `44b4761` — do not
guess further from disk, and do not silently absorb it as "fine, the content's right" without
naming that the authorship question is still open.

## WHAT IS SAFE TO DO NEXT, IN ORDER

1. Re-run `zeo --inbox course-migration /Users/rodbot/code/profrodai/org` and
   `zeo --inbox master /Users/rodbot/code/profrodai/org` fresh — do not trust this file's
   snapshot if time has passed.
2. Resolve the `RULING-REQUESTED` above (ask the operator; do not rule on your own authorship
   from inside the same seat that might be implicated).
3. Run the charter s5 Master FORCE editor pass against all 9 lesson bodies, findings not
   rewrites, per the directive s4 clause list.
4. Operator eyes on the rendered course (charter s4's own last pipeline step) — this is a
   render/perceptual checkpoint, one of doctrine's three, not something Master or a stream
   can discharge alone.
5. Only then: the landing ritual for both repos' unpushed commits (profrod-site 3 ahead, org
   2 ahead + uncommitted `STATE.md`/`stream-index.md` board regen) — rebase onto
   `origin/main`, gate on the branch, `merge --no-ff`, gate again on `main`, push. A red at
   either gate reverts rather than pushes.

## WHAT THIS FILE DELIBERATELY DOES NOT DO

Does not re-run or re-verify the lint/verify gates (already fresh in `COURSE-MIGRATION-SOW-13`
and this file's own ledger, timestamped this session). Does not resolve the `RULING-REQUESTED`
— that is the operator's or a following ruling's act, not a handover's. Does not attempt the
landing ritual — deliberately left for the next session once steps 2-4 above are actually
done, not skipped to get the commits pushed sooner.

— Master, profrod-site, 2026-08-16, filed on operator-directed session restart.
