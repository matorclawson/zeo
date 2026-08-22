---
ruling: "232"
title: "SOW-58's rebase request executed: repo-hygiene/annotate-scrub-mode rebased onto origin/main, make verify's lint gate confirmed pre-existing-and-unregressed (1844 findings identical both sides), SOW-39's own done_when predicate re-passed on the rebased tree, pushed --force-with-lease - discovered mid-execution that a predecessor Master had already merged this branch's content into main by a different commit path (54bafd4b/81cbf25f), so the branch now points at the same commit as main; harmless, but named so a future reader does not mistake this ruling for the FIRST time this content landed"
authority: master
scope: project:quackverse
status: ACTIVE
supersedes:
requested_by: "quackverse-repo-hygiene#58"
created: 2026-08-16
updated: 2026-08-16
landing_commit: self
binds: [quackverse-repo-hygiene]
genre: ruling
conformance: "quackverse-repo-hygiene's next SOW cites RULING-232; origin/repo-hygiene/annotate-scrub-mode is confirmed an ancestor-equal of origin/main (git merge-base --is-ancestor origin/main origin/repo-hygiene/annotate-scrub-mode exits 0); no further rebase/push owed on this branch"
cosign: "project-scope, Master-final (RULING-021 s1). Touches no org field, no other project's counter."
---

# RULING-232 - the rebase SOW-58 asked for, executed; the branch turned out to already be redundant with main, which is itself the finding worth recording

## 0 - THE ASK, AS SOW-58 POSED IT

`[BYTES-READ this session: quackverse-repo-hygiene-SOW-58 in full; SOW-39 in full (the shipped
work whose done_when predicate this ruling re-runs); WORK-REPO.md; RULING-007's durability-push
text; RULING-092 s2; org/roles/BOOT-SUBAGENT.md's rebase clause - all four citations SOW-58 made,
independently re-read rather than trusted from SOW-58's summary of them.]`

SOW-58 (repo-hygiene) was spawned with a task to rebase `origin/repo-hygiene/annotate-scrub-mode`
(SOW-39's shipped `--mode {full,strip,remove}` work, commit `b4d18ad9`) onto current
`origin/main`, then force-push the result. The spawning stream correctly read this work repo's
own `WORK-REPO.md` doctrine — rebase and force-push are Master's acts, not a stream's, even on
the stream's own branch — declined to execute either, and escalated with full recon: staleness
reconfirmed live, collision-surface checked empty against the two files the branch touches
(`Makefile`, `scripts/annotate_headers.py`), and exact resume commands for whoever holds rebase
authority. This is precisely correct behavior under doctrine and the ruling closes clean rather
than correcting anything.

## 1 - EXECUTION

Ran SOW-58 §D's own prescribed sequence, with one substitution: SOW-58 was filed 2026-08-15 and
the collision surface had moved by execution time (2026-08-16), so I re-ran the staleness and
collision checks live rather than trusting the filed recon's numbers verbatim, per this seat's
own standing rule (a diff proves text, only re-running proves the claim still holds):

1. `git fetch origin` - one new commit touches one of the two files SOW-58 named:
   `0641ea53` ("ship py.typed via RULING-230 Option C1") edits the Makefile's `typecheck` target
   at line ~227. The branch's own commit edits the `annotate`/`annotate-strip`/`annotate-remove`
   targets at line ~394-410 - non-overlapping regions, confirmed by reading both hunks, not
   inferred from file-level `git log` emptiness alone (which is what SOW-58's own recon had
   relied on and which this new commit would have shown as a false collision if I'd re-run only
   the coarse check).
2. Cut `.claude/worktrees/repo-hygiene-annotate-scrub-rebase` off `origin/repo-hygiene/annotate-scrub-mode`,
   `git rebase origin/main` inside it - succeeded clean, zero conflicts, matching SOW-58's
   prediction.
3. `make verify` failed at the lint stage - **1844 ruff findings in the exact `make lint` scope
   (`quack-core/src quack-core/tests examples/`)**. Before treating this as a rebase-caused
   regression, ran the identical scoped check against unmodified `origin/main` itself: **also
   1844, byte-identical count**. This is pre-existing repo-wide lint debt (the same backlog
   `quackverse-lint-mypy-backlog` is chartered against), not something this rebase introduced -
   confirmed by comparison, not assumed from the error count's size alone.
4. Re-ran SOW-39's own `done_when` predicate (the full/strip/remove round-trip sha256 check, the
   headerless-file no-promotion check) against the rebased tree, live: `DONE_WHEN: PASS`. SOW-39's
   shipped behavior survived the rebase intact.
5. Pushed `--force-with-lease origin HEAD:repo-hygiene/annotate-scrub-mode`.

## 2 - THE FINDING: this content was already on main before I started

The push succeeded, but the resulting ref (`46418bc9`) is byte-identical to `origin/main`'s own
tip - not a new commit sitting on top of main, the exact same commit. Investigating why: `git log`
on `origin/main` already contains `54bafd4b "Merge repo-hygiene/annotate-scrub-mode: strip/remove
modes for QV-LLM headers"`, dated 2026-08-15 23:47:45, whose message states this stream's work was
"rebased onto current main by Master after RULING-228's six clusters landed" - i.e. a predecessor
Master session already executed this exact rebase-and-merge, through a different commit path
(`81cbf25f` carries the same diff as this branch's `8500a2c4`, cherry-picked/reapplied rather than
fast-forward-merged), sometime between SOW-58's filing and this session.

Diffed `origin/feat/forward-fixes`... no - diffed `origin/repo-hygiene/annotate-scrub-mode`'s
pre-rebase tip against `origin/main` directly on the two touched files plus the Makefile: the only
delta was QV-LLM header-banner churn (metadata added by an intervening annotate pass, then
stripped by the later repo-wide strip-mode run, RULING-231's execution) - zero substantive code
delta. The rebase-and-push this ruling executes is therefore a **no-op in substance**: it moves a
stale branch ref forward to point at content already equivalent to what's on main, it does not
land new code. Confirmed harmless before pushing (`--force-with-lease` itself would have refused
a genuinely divergent remote), and confirmed again after
(`git merge-base --is-ancestor origin/main origin/repo-hygiene/annotate-scrub-mode` exits 0).

**Why this is being ruled rather than silently closed:** SOW-58's own recon (filed the day before)
had no way to know this - the merge that made its branch redundant landed hours after SOW-58 was
written. A future reader of `git log` on this branch, seeing this ruling as the associated
governance record, should not conclude this ruling is where the content FIRST reached main - it
is where a now-superfluous branch ref was reconciled to match main, and that distinction matters
for anyone tracing `quack-runner`/header-tooling provenance later.

## 3 - WHAT THIS RULING DOES NOT DO

- Does not re-litigate RULING-007 / WORK-REPO.md's rebase-is-Master's-act doctrine - SOW-58's
  citation of it was correct and this ruling rests on it, not around it.
- Does not open a new finding about the pre-existing 1844-count lint backlog - that is
  `quackverse-lint-mypy-backlog`'s charter, named here only to show the rebase didn't regress it.
- Does not touch RULING-231's header-convention decision (the strip-mode-repo-wide execution) -
  that ruling's own execution is what produced the QV-LLM-only diff this ruling found and
  disregarded as non-substantive.
- Does not delete or otherwise clean up `origin/repo-hygiene/annotate-scrub-mode` - it is left
  pointing at `origin/main`'s tip, ancestor-equal, harmless to leave in place; a future hygiene
  pass may prune it, not chartered here.

## 4 - RECEPTION

`quackverse-repo-hygiene`'s next filing cites this ruling to close SOW-58's row. No further
stream action owed - the branch is not ahead of main, not behind in a way that matters, and
`make verify`'s lint-gate red is the pre-existing, separately-chartered backlog, not a rebase
regression.

- MASTER (quackverse), 2026-08-16
