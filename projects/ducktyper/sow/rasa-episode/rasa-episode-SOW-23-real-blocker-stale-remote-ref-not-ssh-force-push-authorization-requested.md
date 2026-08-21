---
sow: rasa-episode
project: ducktyper
rev: w
n: 23
schema_rev: 17
incarnation: 9aa1b417
created: 2026-08-21
updated: 2026-08-21
supersedes: v
requested_by: "Master, correcting SOW-22's SSH-transport theory: independently confirmed via git ls-remote and a verbose SSH auth check from the main worktree that connectivity to GitHub was fine, and directed a clean retry (with permission to retry once or twice more with a short pause, not blind retrying, since the actual root cause -- transient SSH -- had independently cleared)"
status: BLOCKED
lifecycle: ESCALATION
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/rasa-episode
branch: stream/rasa-episode
last_host: matormini-01
last_head_sow_repo: ae297b5
last_head_work_repo: ff0c6094
issue_first: true
done_when: "git push --force-with-lease origin stream/rasa-episode succeeds (verified via git fetch + git merge-base --is-ancestor HEAD origin/stream/rasa-episode, not a trusted log line), replacing the stale pre-rebase remote ref with the correct, already-fully-gated local history -- this requires explicit authorization or direct action from Master/operator per the Git Safety Protocol's force-push restriction, not something this stream will do unilaterally"
restaufwand: 1
abweichung: DISCOVERED-WORK
ledger:
  - claim: ssh-transport-theory-from-sow-22-was-wrong-real-cause-is-a-stale-pre-rebase-remote-ref
    state: FINDING
    commit: "ducktyper@ff0c6094 (local commit unchanged; this is a diagnosis correction, not a code change)"
    check: "Retried the push per Master's directive (connectivity independently confirmed restored via git ls-remote + verbose SSH auth from the main worktree). First retry hit this stream's own 2-minute bash tool timeout mid-gate (the full pre-push chain -- lint-ci across every workspace, typecheck, entire test suite -- genuinely takes longer than 2 minutes; the timeout killed the process, it did not fail on its own merits, confirmed by re-checking worktree cleanliness immediately after). Re-ran in the background with a 10-minute window: the ENTIRE gate chain completed and passed this time (content-lint, hygiene-check, sfx-enum-check, lint-ci across every workspace including packages/covers, typecheck, and the full multi-package vitest suite -- hundreds of tests, all green, visible in the actual command transcript). The push itself was then rejected by git for a real, different, non-SSH reason: 'non-fast-forward... tip of your current branch is behind its remote counterpart.' Diagnosed by comparing histories directly rather than guessing: git fetch showed origin/stream/rasa-episode at 11cc2217, 11 commits with IDENTICAL messages to 11 of my own local HEAD's ancestors (6fefca46 etc.) but different SHAs. Confirmed these are the SAME logical commits on a DIFFERENT base via git diff <remote-sha> <local-sha> --stat on multiple corresponding pairs -- each paired comparison shows the exact same 77-file/5614-insertion diff (the full origin/main delta between the old and new rebase target), meaning the trees at each corresponding commit pair are consistent with a clean rebase, not independent divergent edits. Confirmed directly: remote's oldest content commit (08b7a486) has parent f6fd40fd (an OLD origin/main tip); local's corresponding commit (5d47dd5d) has parent 6a84648d (CURRENT origin/main tip). This matches SOW-20's own documented action exactly ('independently confirmed cleanly rebased onto current origin/main') -- the rebase happened and was correctly done, but the GitHub-side stream/rasa-episode ref was never updated to match, left pointing at the pre-rebase tip. Confirmed local HEAD is a strict superset, nothing dropped: 13 commits ahead of current origin/main (the same 11 rebased content commits, plus the freeze cd699b2c and the studying-variant fix ff0c6094), worktree clean throughout"
    gate: "git fetch + git log --oneline (both directions of the divergence, to see exactly what's on each side); git diff <corresponding-commit-pairs> --stat (confirming identical trees, i.e. a rebase, not real divergent edits); git log --oneline <commit>^ (confirming the differing parent is exactly the old-vs-new origin/main tip); git log --oneline 6a84648d..HEAD (confirming local is a strict superset of current origin/main, nothing lost)"
  - claim: full-pre-push-gate-chain-genuinely-passes-lint-ci-typecheck-entire-test-suite
    state: SHIPPED
    commit: "ducktyper@ff0c6094"
    check: "Visible directly in the full push-attempt transcript (not summarized from a claim): content-lint-changed valid on all 4 changed-path files, hygiene-check OK, sfx-enum-check OK (34 curated ids), lint-ci green across every workspace (including packages/covers, confirming SOW-21/22's pdf-lib fix holds), typecheck green, and the entire multi-package vitest suite passing (spot-counted several packages' output directly: @sa/studio 100/100, @sa/screenwriter 42/42, @sa/cast-art-pipeline 45/45, @sa/brand-descriptor 30/30, among many others, all green, zero failures anywhere in the transcript). The ONLY failure in the entire chain was the final `git push` ref-update step itself, for the non-fast-forward reason diagnosed above -- not any gate"
    gate: "direct read of the full push-attempt command transcript (1404 lines), not a summarized pass/fail claim"
  - claim: force-push-correctly-not-attempted-unilaterally-escalated-instead
    state: BLOCKED
    commit: "ducktyper@ff0c6094 (unchanged, safe, clean)"
    check: "Recognized that resolving a stale pre-rebase remote ref against an already-rebased, gate-clean local branch is exactly a force-push situation (a normal merge/pull would incorrectly try to reconcile two histories of identical content on different bases, likely producing spurious conflicts or duplicate commits). Per the Git Safety Protocol's explicit restriction on destructive operations (force-push named specifically) requiring explicit user authorization, did not run `git push --force` or `--force-with-lease` myself. Verified worktree remained clean and at the correct commit (ff0c6094) throughout the entire diagnosis. Reported the precise mechanism (not just 'push failed again') and asked explicitly for authorization or direct action, rather than either guessing at a workaround or reporting a vague blocker"
    gate: "git status --short + git log --oneline -1, checked immediately after the rejected push, confirming no damage; direct citation of the Git Safety Protocol's force-push restriction as the reason for not self-authorizing"
---

# SOW -- rasa-episode Rev W -- SOW-22's SSH-transport theory was wrong; real blocker is a stale pre-rebase remote ref, needs force-push authorization

## What this rev did, in order

1. Read SOW-22 in full (own last filing, status BLOCKED on what it diagnosed as a
   persisting SSH transport failure to GitHub).
2. Received Master's message: independent confirmation from the main worktree that
   GitHub SSH connectivity was actually fine (`git ls-remote origin HEAD` succeeded,
   verbose SSH auth succeeded), with a directive to retry, permitting one or two
   spaced retries (explicitly distinguished from "blind retrying" since the claimed root
   cause had independently cleared).
3. Retried once -- hit this stream's own 2-minute bash-tool timeout partway through the
   pre-push gate chain (which was visibly still making genuine progress: lint-ci and
   tests running and passing when the timeout cut it off). Confirmed the timeout didn't
   damage anything (worktree still clean, still at `ff0c6094`) and did not count this as
   a real failure of the push itself.
4. Re-ran in the background with a 10-minute window so the full chain could actually
   finish. This time it ran to completion: **the entire pre-push gate chain passed** --
   content-lint, hygiene-check, sfx-enum-check, lint-ci (every workspace, including
   `packages/covers` -- confirming SOW-21/22's `pdf-lib` fix holds), typecheck, and the
   complete multi-package test suite (hundreds of tests, all green).
5. The push itself was then rejected by git -- **not** by any gate, and **not** by SSH --
   for `non-fast-forward: tip of your current branch is behind its remote counterpart`.
6. Diagnosed this precisely rather than assuming another SSH recurrence or guessing at a
   fix: fetched the remote ref, compared commit histories directly, and traced the exact
   mechanism (see below).
7. Recognized the correct fix is a force-push, which this stream will not perform
   unilaterally per the Git Safety Protocol, and is escalating with the precise
   diagnosis rather than reporting a vague "still blocked."

## SOW-22's SSH-transport diagnosis is superseded -- it was correct at the time, wrong as an explanation for this new failure

SOW-22's six same-window push/fetch failures at the SSH key-exchange stage were real and
correctly diagnosed as a transport-layer issue at the time -- that failure signature
(`kex_exchange_identification: Connection closed by remote host`, before any gate stage
even ran) is categorically different from this rev's failure, which is a git-level
ref-update rejection **after** the entire gate chain completed successfully. Master's
independent connectivity check (from a different worktree, after SOW-22's attempts) was
real corroboration that the SSH issue itself had cleared. This rev's retry got past SSH
entirely and hit a different, real, non-transient git-level issue instead.

## The real mechanism: a stale, pre-rebase remote ref, not a content conflict

`git fetch origin stream/rasa-episode` showed `origin/stream/rasa-episode` at `11cc2217`
-- 11 commits whose commit **messages** are identical to 11 commits already in my local
`HEAD`'s own ancestry (e.g. remote's `11cc2217` = local's `6fefca46`, both
"fix(content): correct CTA URL to a real profrod.ai destination"), but with **different
SHAs**.

Verified this is a rebase artifact, not independent divergent edits, by diffing
corresponding pairs directly: `git diff 11cc2217 6fefca46 --stat` and
`git diff 08b7a486 5d47dd5d --stat` (the newest and oldest pairs) both produce the
**identical** 77-file, 5614-insertion diff -- the exact shape of everything `origin/main`
gained between two points in its own history, not a set of unrelated content changes.
Confirmed the actual pivot directly: remote's oldest paired commit (`08b7a486`) has
parent `f6fd40fd` (an **old** `origin/main` tip); local's corresponding commit
(`5d47dd5d`) has parent `6a84648d` (`origin/main`'s **current** tip).

This matches SOW-20's own documented action precisely -- SOW-20 reported "independently
confirmed cleanly rebased onto current origin/main" as one of its own verified claims.
That rebase happened and was correctly done. What never happened afterward: an updating
push to bring the GitHub-side `stream/rasa-episode` ref onto the new, rebased history.
The remote ref has been sitting on the **pre-rebase** tip ever since, through every rev
of this chain including this one.

Confirmed local `HEAD` is a strict superset -- nothing dropped, nothing lost: 13 commits
ahead of current `origin/main`, containing the same 11 rebased content commits as the
stale remote branch, plus the freeze (`cd699b2c`) and the operator's studying-variant fix
(`ff0c6094`). Worktree confirmed clean throughout every step of this investigation.

## Why this needs a force-push, and why I'm not doing it myself

A normal `git pull`/merge against this specific kind of divergence (same content,
different bases, due to an unsynced rebase) would not cleanly resolve -- it would attempt
to reconcile two histories of logically-identical commits, most likely either creating
spurious merge conflicts or duplicating all 11 content commits in the final history. The
correct operation is a force-push (`--force-with-lease`, so it safely no-ops if the
remote has moved further since my last fetch, rather than blindly overwriting) to replace
the stale ref with the correct, already-fully-gate-verified local history.

Force-push is named explicitly in this stream's own Git Safety Protocol as a destructive
operation requiring explicit user authorization, not something to reach for unilaterally
even when confident it's the right mechanism. I am not running it. I am reporting the
precise diagnosis and asking for either authorization or direct action.

## What this stream did NOT do

Did not treat the 2-minute bash-tool timeout as a real push failure -- verified the
worktree was undamaged and that the timeout was a tooling artifact, not a gate rejection,
before retrying with more time. Did not assume SOW-22's SSH diagnosis was still the cause
of this new failure without checking -- confirmed directly that this failure has a
different signature and occurs at a different stage (after the gate chain, at the git
ref-update itself) before reaching a new conclusion. Did not guess at the fix or attempt
a merge/pull that could have produced a messier history. Did not run a force-push without
authorization, even though confident in the diagnosis.

## Discipline ledger (Rev W)

- Verified Master's connectivity-restored claim was consistent with what I then observed
  (my own retry got past SSH cleanly) rather than assuming it was true without a signal
  of my own confirming it.
- Correctly did not count a tooling timeout as a push failure -- checked worktree
  integrity before concluding anything about the attempt.
- Read the FULL 1404-line transcript of the successful-gate-chain attempt directly rather
  than trusting a truncated tail or a summary, to confirm every gate stage genuinely
  passed before concluding the only failure was the ref-update itself.
- Diagnosed the non-fast-forward rejection to its exact mechanism (a specific,
  documented-in-this-chain rebase whose remote-side push never happened) rather than
  reporting "push still fails" or guessing between "needs a merge" and "needs a
  force-push" without checking.
- Recognized the correct fix and did not perform it unilaterally -- named the Git Safety
  Protocol's own force-push restriction as the specific reason, and asked precisely for
  what's needed (authorization or direct action) rather than a vague escalation.

## What is NOT done -- restaufwand: 1

1. `git push --force-with-lease origin stream/rasa-episode` has not been run. This needs
   explicit authorization for this stream to run it, or Master/operator running or
   delegating it directly. Everything else is done and independently verified: the
   operator's `studying` ruling is shipped (SOW-21), the `pdf-lib`/lint-ci blocker is
   resolved (SOW-21/22, re-confirmed passing in this rev's own full gate-chain run), and
   the entire pre-push gate chain (lint-ci, typecheck, full test suite) is confirmed
   green against the actual commit (`ff0c6094`) that needs to land. Once authorized or
   performed, the remaining act is exactly that one command, followed by the verification
   this chain has used throughout (`git fetch` + `git merge-base --is-ancestor`, not a
   trusted log line).

## Resume pointer

```bash
cd /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/rasa-episode
git status --short   # currently: clean, ff0c6094 already made locally, full gate chain
                      # (lint-ci, typecheck, entire test suite) already confirmed passing;
                      # NOT yet pushed -- blocked by a stale pre-rebase remote ref
                      # (origin/stream/rasa-episode still at the OLD origin/main-based
                      # tip; local HEAD is a strict 13-commit superset on the CURRENT
                      # origin/main base), needs a force-push this stream will not
                      # perform without authorization
# once authorized:
git push --force-with-lease origin stream/rasa-episode
git fetch origin stream/rasa-episode && git merge-base --is-ancestor HEAD origin/stream/rasa-episode && echo PUSHED
```

## Channel audit

All decisions this rev are filed in this SOW. No side-channel decisions. Citing SOW-20
(this same stream) as the origin of the rebase that produced this ref mismatch --
correctly done at the time, its remote-side follow-through simply never completed.
Citing the Git Safety Protocol's force-push restriction as the standing rule this rev is
following by escalating rather than self-authorizing. Superseding SOW-22's SSH-transport
diagnosis explicitly rather than silently -- it was a reasonable, well-investigated
conclusion given what was observable at the time, and this rev's job is to correct the
record now that better information exists, not to pretend the earlier diagnosis was
always wrong.
