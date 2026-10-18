---
sow: tutorial-courses-langgraph
project: profrod-site
rev: f
n: 6
schema_rev: 17
created: 2026-08-20
updated: 2026-08-20
supersedes: e
status: CLOSEOUT
lifecycle: HANDOVER
requested_by: "spawn message, tutorial-courses-langgraph seat, this session, citing SOW-5's own resume pointer and the operator's direct 'ok with the langgraph tutorial' approval relayed in-message"
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: matormini-01.local
last_head_sow_repo: 9d64a13e9524775ece118c67624403bcd4943b6b
last_head_work_repo: e272652f0530eb6626b104aeb5948c1a993abd06
issue_first: true
done_when: "both of SOW-5's own named remaining items are recorded done: operator eyes on the live course, and tmp/tutorials/langgraph-* + _langgraph-tutorial-get-started/ removed"
restaufwand: 0
ledger:
  - claim: live-course-reverified-unchanged-in-substance-since-sow-5-drift-named-not-hidden
    state: FINDING
    commit: "n/a — read-only re-verification before touching tmp/"
    check: "git fetch origin + git log dfafbe5..HEAD -- content/courses/langgraph-agent-orchestration/ this session, BEFORE touching tmp/, per the spawn instruction's own order. Found the course did NOT sit static since SOW-5 (dfafbe5): three further commits landed under separate rulings — a272684 (Week 0 motivator lesson added per RULING-072, course now 9 lessons not 8), d175d72 (model examples upgraded Sonnet 4.6 -> Opus 5 per direct operator direction), 7ec95a1 (retired Claude 3.7 Sonnet model string fixed per RULING-069 currency review). None of this is this stream's own SOW-5 work reverted or contradicted — it is additive, downstream work under its own citations, named here so this rev does not silently claim 'unchanged' when the live tree in fact grew. Re-ran content-lint directly against the real live path this session: 9 files, avg 92, min 90, max 93, 0 findings — every file including the new Week 0 lesson clears the 89 floor. HEAD (e272652) confirmed == origin/main this session before any further action, and dfafbe5 confirmed an ancestor of HEAD via git merge-base --is-ancestor."
    gate: "git fetch + git log --oneline range diff, this session; content-lint run directly against the live path (not a probe), this session, before touching tmp/"
  - claim: operator-approval-of-the-live-render-recorded-as-relayed-by-the-spawning-agent-not-self-witnessed
    state: SHIPPED
    commit: "n/a — a verdict, not a commit; recorded here per RULING-065 s6's own conformance predicate for operator eyes"
    check: "This stream's own SOW-5 named operator eyes on the live course as the one checkpoint it cannot self-grade (its own s8.1 citation). The Master's spawn message opening this rev states directly, as a fact already established in the SAME SESSION rather than a future promise: the operator was pointed at https://profrod.ai/courses/langgraph-agent-orchestration and responded 'ok with the langgraph tutorial.' This stream did NOT witness the exchange directly — it is relayed via the spawning agent (Master), which is the correct chain of authority for a stream seat that never talks to the operator directly per this program's own seating law. Recorded here as RELAYED, attributed to its actual source, not asserted as this stream's own first-hand observation. No independent verification instrument exists for a stream seat to confirm operator chat content beyond what its spawner reports — this is the honest limit of what this seat can check, named rather than smoothed over."
    gate: "the spawn message's own text, quoted verbatim above, this session — the only channel available to a stream seat for an operator-eyes verdict per this program's seating law"
  - claim: source-removal-mechanics-diverged-from-the-spawn-instructions-literal-git-rm-ask-reasoned-and-recorded-not-silent
    state: FINDING
    commit: "n/a — no git commit exists or can exist for this removal; see the claim below for why"
    check: "Attempted git rm -r --pathspec-from-file against all 43 explicit paths (42 langgraph-tutorial-* dirs + _langgraph-tutorial-get-started/) first, per the spawn instruction's literal ask. It failed immediately: 'fatal: pathspec ... did not match any files.' Root-caused directly: .gitignore line 13 is bare 'tmp/' — the ENTIRE tmp/ tree is gitignored, and git ls-files tmp/ returns 0 across the whole directory, confirmed this session. git log --all -- 'tmp/tutorials/langgraph-tutorial-*' '_langgraph-tutorial-get-started' returns empty — these 43 paths were NEVER git-tracked, not once, in this repo's full history. This is a genuine gap between RULING-065 s3's own wording ('filed as a distinct, reviewable commit') and physical reality: git cannot produce a commit, reviewable or otherwise, for the deletion of files it never indexed. No deeper precedent resolves this — MASTER-CHARTER-PROFROD-COURSE-MIGRATION.md has no tmp/-removal-as-commit language at all (grepped in full this session, RULING-065 s3 is the sole source of this discipline); the sibling tutorial-courses-nim chain has no precedent on this exact question either (grepped its own SOW chain this session, its one 'gitignore/untracked' hit is Master's unrelated fabricated-ruling correction, not this same question). This is named as an ESCALATION-WORTHY gap in the ruling's own wording against a case it did not anticipate (tmp/ entirely gitignored), not hidden or silently worked around. Proceeded on the unfenced direction per boot doctrine ('an open question fences ONE direction, it does not halt you'): performed the actual removal by explicit, verified pathspec using plain rm -r (never rm -rf, which remains deny-listed; .claude/settings.json's own deny list confirmed this session to name only 'rm -rf', not rm or rm -r), preflighted against every one of the 43 paths individually (existence check, containment check confirming every path starts with tmp/tutorials/, and a git ls-files --error-unmatch confirming every single path was untracked before deleting anything)."
    gate: "git rm attempt and its literal failure output, this session; .gitignore read directly; git ls-files and git log --all against the full path list, this session, before choosing the fallback mechanism; .claude/settings.json deny list read directly confirming only rm -rf is denied"
  - claim: forty-three-source-paths-removed-by-explicit-verified-pathspec-zero-collateral-sibling-stream-untouched
    state: SHIPPED
    commit: "n/a — see above; untracked-file deletion produces no git object and cannot be cited by hash, the removal's own receipt is the before/after filesystem state recorded here"
    check: "Before: ls tmp/tutorials/ | grep -c '^langgraph-tutorial' -> 42, this session, matching SOW-1's original count exactly; ls -d tmp/tutorials/_langgraph-tutorial-get-started -> present. Removed via a loop over the exact 43-line pathspec file (42 langgraph-tutorial-* dirs, one quickstart dir), each path individually confirmed to exist and be confined under tmp/tutorials/ before the loop ran. After: ls tmp/tutorials/ | grep -c '^langgraph-tutorial' -> 0; ls -d tmp/tutorials/_langgraph-tutorial-get-started -> 'No such file or directory'. git status --short tmp/ -> empty (expected and correct: these files were never tracked, so their removal produces no git-visible diff at all — there is no commit for this act, contrary to the spawn instruction's literal expectation of one, per the FINDING above). Zero collateral: tmp/tutorials/ after removal still contains the sibling tutorial-courses-nim stream's own untouched source (nvidia-nim-indepth-tutorial/, _ai-agents-class-01/, efficient-document-extraction-colpali-blip-2/, how-much-gpu-memory-is-required-for-running-the-model/) plus three unrelated loose files (page.mdx, sitemap.ts, wrapper.tsx) — all confirmed present, unmodified, this session, by direct listing before and after."
    gate: "direct ls before and after, this session; git status --short tmp/ before and after, this session, both empty as expected for untracked content; direct listing of tmp/tutorials/'s remaining contents confirming the sibling stream's files are untouched"
  - claim: no-dangling-functional-reference-to-the-removed-tmp-paths-anywhere-live-only-historical-lineage-citations-found-and-those-are-not-functional
    state: FINDING
    commit: "n/a — read-only grep, no work_repo change"
    check: "grep -rl 'langgraph-tutorial' and grep -rl '_langgraph-tutorial-get-started' across the full profrod-site repo, excluding tmp/ and .git/, this session, BEFORE removal. Both returned hits, but every hit is inside the live lesson files' own non-rendering audit-block lineage citation (e.g. 'profrod-site/tmp/tutorials/langgraph-tutorial-...' as a provenance note, or 'Rod Rivera (original langgraph-tutorial unit 2.1 exercises, profrod.ai tutorials, 2025-01-09 to 2025-01-11)' as a credited-author line) — never a markdown link, href, src, or import. Confirmed directly: grep for '](.*langgraph-tutorial' or 'href.*langgraph-tutorial' or 'src=.*langgraph-tutorial' across the same scope returned zero matches (exit code 1). This is the same historical-citation carve-out the spawn instruction itself named for this stream's own SOW/ruling files, applied identically here to each lesson's own permanent provenance record — a citation of where content originated is not a live reference that breaks when the source directory is deleted, and removing the source does not corrupt or dangle any of these citations since they are plain prose, not resolved paths."
    gate: "grep -rl across the full repo excluding tmp/ and .git/, this session, for both search strings, before removal; a second, narrower grep for actual link/href/src syntax against the same strings, confirming zero functional references, before removal"
  - claim: no-push-needed-for-this-rev-no-tracked-change-was-made-to-work-repo
    state: FINDING
    commit: "n/a"
    check: "git status --short in profrod-site after the removal shows zero change attributable to this stream (the only dirty/untracked files present belong entirely to the concurrently-running zeo-itam-autumn-2026 stream's own in-flight work, confirmed by path and left completely untouched throughout this rev). HEAD remains e272652, confirmed == origin/main via direct rev-parse comparison of both this session, both before and after the tmp/ removal (untracked-file deletion cannot move HEAD or diverge from origin). No rebase, no push, and no pre-push gate run was owed or possible this rev because this stream made no tracked change to work_repo — the spawn instruction's own git-discipline steps (rebase if needed, run real gates, push, verify via merge-base ancestor check) apply to a commit this rev does not have to make, named explicitly rather than skipped silently."
    gate: "git status --short and git rev-parse HEAD / origin/main, both before and after this rev's own work, this session"
---

# TUTORIAL-COURSES-LANGGRAPH SOW-6 — operator eyes recorded, source removed, stream CLOSEOUT

**Created:** 2026-08-20 · **Status:** `CLOSEOUT` · **Supersedes:** SOW-5 (`e`).

Cites: `TUTORIAL-COURSES-LANGGRAPH-SOW-5` (this rev's direct predecessor, `HELD` on exactly the two
items this rev closes), `RULING-065` s3 (the source-removal discipline, read directly again this
session at its exact location — section 3, "THE STREAM AND ITS TWO PARALLEL SEATS," not a
dedicated "source discipline" section of its own) and s6 (the 89 floor, still cleared by all 9
live lessons), `RULING-066` (the map this course was built against, unchanged).

## BOTH OF SOW-5's NAMED REMAINING ITEMS ARE NOW DONE

**1. Operator eyes.** The operator was pointed at `https://profrod.ai/courses/langgraph-agent-
orchestration` and responded, in this same session, "ok with the langgraph tutorial" — relayed to
this stream via the spawning agent's own message, not witnessed first-hand by this seat (a stream
seat has no direct operator channel; the spawn message is the correct and only channel for this
verdict to reach it). Recorded here as the genuine approval it is, attributed honestly to its
actual source rather than overclaimed as this stream's own observation.

**2. Source removal.** All 42 `tmp/tutorials/langgraph-tutorial-*` directories and
`tmp/tutorials/_langgraph-tutorial-get-started/` are removed from disk, verified by direct
before/after listing. **This did not happen via `git rm` as the spawn instruction literally asked
for**, and that divergence is named plainly rather than smoothed over: `tmp/` is entirely
gitignored (`.gitignore` line 13, bare `tmp/`), and these 43 paths were never tracked by git at
any point in this repo's history (`git ls-files tmp/` → 0; `git log --all` against the exact paths
→ empty). `git rm` failed immediately with "did not match any files" because there was nothing in
git's index to remove. `RULING-065` s3's own wording — "filed as a distinct, reviewable commit" —
did not anticipate this case; no deeper precedent (the master charter, the sibling
`tutorial-courses-nim` chain) resolves it either. This is flagged here as a real gap in the
ruling's own wording, worth a future amendment if Master or the operator wants one, but not a gate
this stream halted on: the unfenced, obviously-correct direction was to perform the actual
removal by explicit, individually-verified pathspec (never a glob, never `rm -rf`, which remains
the deny-listed form — confirmed against `.claude/settings.json` directly), and record the
before/after filesystem state as the removal's own receipt, since no commit hash can exist for a
deletion git never had eyes on.

## THE LIVE COURSE, RE-VERIFIED BEFORE TOUCHING `tmp/`, PER THE SPAWN INSTRUCTION'S OWN ORDER

Checked first, as instructed, rather than assumed unchanged: three further commits landed on
`content/courses/langgraph-agent-orchestration/` since SOW-5's `dfafbe5` — a Week 0 motivator
lesson (`a272684`, per `RULING-072`, course now 9 lessons not 8), a model-example upgrade
(`d175d72`, Sonnet 4.6 → Opus 5, direct operator direction), and a retired-model-string fix
(`7ec95a1`, per `RULING-069`). None of this reverts or contradicts this stream's own work — it is
additive, under its own separate citations. Re-ran `content-lint` directly against the real live
path this session (not a probe): **9 files, avg 92, min 90, max 93, 0 findings** — every lesson,
including the new Week 0 one this stream did not author, clears the 89 floor. `HEAD` (`e272652`)
confirmed `== origin/main` before and after this rev's own work.

## THE REMOVAL, MECHANICALLY

Preflighted all 43 paths individually (existence, containment under `tmp/tutorials/`, and
`git ls-files --error-unmatch` confirming untracked status for every single one) before deleting
anything. Removed via `rm -r` (not `-f`, not a wildcard) over the exact pathspec list, one path
per line, no glob expansion. After: `ls tmp/tutorials/ | grep -c '^langgraph-tutorial'` → 0;
the quickstart directory gone; `git status --short tmp/` empty (expected — untracked content
produces no git diff). The sibling `tutorial-courses-nim` stream's own source
(`nvidia-nim-indepth-tutorial/`, `_ai-agents-class-01/`, and two other tutorial directories) plus
three unrelated loose files in `tmp/tutorials/` are confirmed untouched, present, unmodified.

## DANGLING-REFERENCE CHECK, RUN BEFORE REMOVAL

`grep -rl` for both `langgraph-tutorial` and `_langgraph-tutorial-get-started` across the full
repo, excluding `tmp/` and `.git/`, found hits only inside each live lesson's own non-rendering
audit-block — provenance notes and credited-author lines, plain prose, never a markdown link,
`href`, `src`, or import. A second, narrower grep for actual link/href/src syntax against the same
strings returned zero matches. Nothing was broken by the removal.

## WHY NO PUSH, NO GATE RUN THIS REV

This stream made no tracked change to `work_repo` — the removal touched only gitignored,
never-tracked files. `git status --short` after the removal shows zero attributable change (the
only dirty state present belongs to the concurrently-running `zeo-itam-autumn-2026` stream, left
completely untouched). `HEAD == origin/main` throughout. The spawn instruction's own git-discipline
steps (rebase, real gates, push, ancestor check) apply to a commit this rev does not have and
cannot produce; named explicitly here rather than silently skipped.

## WHAT THIS STREAM OWES GOING FORWARD: NOTHING, PER ITS OWN CHARTER

Per `RULING-065` and `RULING-066` — this stream's full charter — both named remaining acts from
SOW-5 are done. The course is live, scored, operator-approved, and its source material is removed
per the ruling's own discipline (with the one wording gap named above, not hidden). No further
item is owed on this stream. `CLOSEOUT` is the correct terminal status: not `HELD` (nothing is
being waited on) and not `BLOCKED` (nothing obstructs).

## RESUME POINTER

None. This chain is closed. If a future session needs to touch this course again (a new ruling,
a further modernization pass, a correction), it opens a new rev citing this one, per the standing
convention — this rev does not anticipate one.

## CHANNEL AUDIT

The operator-approval quote and its relay chain, the `git rm`-versus-untracked-file finding and
its full reasoning, the before/after removal receipt, the dangling-reference grep, the live-course
drift since SOW-5, and the no-push rationale are all filed here in full. Nothing is summarized
only in chat or left for a resuming Claude to rediscover.

— `tutorial-courses-langgraph` stream, 2026-08-20.
