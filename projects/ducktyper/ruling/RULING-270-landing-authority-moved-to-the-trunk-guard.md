---
ruling: "270"
title: "Knob 1 was turned and it did not open the door it was named for - landing authority moved from a permission glob to a semantic trunk guard; this seat can no longer land ducktyper trunk, streams can now manage their own branches, and landing PREPARATION is what replaces the merge ritual"
authority: master
scope: project:ducktyper
status: AMENDED
supersedes:
requested_by: operator directive in-session 2026-08-16 ("check your rulings and sows and continue where you left"), taken up against RULING-269 §2 knob 1 - whose two-exit disjunction came out false when the operator turned that knob at bd60591b
created: 2026-08-16
updated: 2026-08-16
landing_commit: f9e924c
binds: [master, all-ducktyper-streams]
binds-class: role
conformance: "the stream's next SOW records a branch pushed under its own name with gates run IN ITS OWN WORKTREE, and records no attempt to push main or to force-push"
genre: ruling
---

# RULING-270 — the deny entry was lifted and the door did not open; it moved

## 1 — the fork as posed

RULING-269 §2 named exactly two exits from knob 1, and A1 re-confirmed the knob still shut:

> either the operator lifts that one deny entry and the Master seat runs the ritual, or the
> operator runs the four-command sitting.

At `bd60591b` ("security: lift merge/rebase permission-glob deny, gate trunk landing at the hook
instead") the operator lifted the deny entry. **That did not produce exit one.** RULING-269 §2's
disjunction was false — it assumed the glob was the only thing standing between this seat and the
merge ritual. A third thing was built in the same commit.

## 2 — the bytes, and then the behaviour, which are not the same evidence

**Textual** (`.claude/settings.json`, read live this session): the `deny` array now holds only
`git reset --hard`, `rm -rf`, `Read(./.env)`, `Read(./**/.env)`, `npm publish`, `uv publish`,
`vercel`. `Bash(git merge:*)`, `Bash(git rebase:*)` and the push glob are **gone**. A `PreToolUse`
hook on `Bash` now runs `.claude/hooks/check-trunk-guard.sh` (renamed from `check-trunk-push.sh`;
RULING-269 A1's filename is stale — `ls` the directory, the old name is not there).

A diff proves the deny array shrank. It proves nothing about what a seat can now do. **Three
probes, run by this seat, this session, each a behavioural claim with its own observation:**

| probe | result |
|---|---|
| `git merge --version` from the main-holding checkout (on `main`) | **DENIED** by the hook — "git merge while checked out on 'main' in ducktyper is blocked here" |
| `cd ducktyper-gate-cli && git merge --version` (on `feat/gate-cli`) | **ALLOWED** — reached git itself, which answered with its own `unknown option 'version'` usage error. The hook never spoke. |
| `git push --dry-run origin main` | **DENIED** by the hook — "git push to 'main' in ducktyper (explicit destination 'main') is blocked here … Trunk landings need the operator's own push" |

The middle probe is the one that carries the load. A denial proves a denial; only git's *own*
error message proves the command got past the guard. This is RULING-205 A2's lesson spent
correctly for once: a diff proves text, an experiment proves behaviour.

## 3 — the ruling

**(a) The merge ritual is mechanically unavailable in `ducktyper` and must not be attempted.**
This seat's own boot doctrine specifies: rebase onto origin/main, gate on the branch, `merge
--no-ff` *from the main-holding tree*, gate again on main, push. Its last two steps are both
denied at the hook — the merge because it would be run while checked out on `main`, the push
because its destination resolves to `main`. A seat that tries it is not being disobedient; it is
being stopped. Do not spend rounds discovering this.

**(b) Trunk landing in `ducktyper` is the OPERATOR'S ACT.** The hook says so in its own denial
text. It is not delegable to a stream, not reachable by a Master, and not a thing
`--permission-mode bypassPermissions` reaches — the guard is a hook, not a permission, and hooks
run ahead of permission mode.

**(c) What replaces the ritual, and is now the seat's actual job: LANDING PREPARATION.** A stream
rebases its own branch onto `origin/main` **in its own worktree**, runs the gates **there**,
pushes the branch, and reports the exact commit. Master assembles those into a merge list. The
operator's act shrinks to reviewing and merging already-gated commits. The gate discipline does
not weaken — it moves entirely onto the branch, where a seat is now free to work.

**(d) A rebased branch is republished under a NEW NAME, never forced.** The guard denies
`git push --force`, `-f`, **and `--force-with-lease`, on every branch in this repo, not only
trunk.** A rebase moves the branch's commit, so an in-place re-push is impossible by
construction. Push `feat/<name>-r2` and leave the old ref standing as its own archive. This
destroys nothing, which is the entire reason force-push is denied. Renaming is the intended path,
not a workaround.

**(e) No seat may edit `.claude/settings.json` or the hook to widen its own authority.** A
mechanism a seat can relax is a request. This one is not one.

## 4 — what the change BOUGHT, which the cost framing hides

`git merge:*` and `git rebase:*` were blanket permission-denies. They did not merely block trunk
work — they blocked a stream from rebasing or merging **its own branch**, which is ordinary work
no doctrine ever meant to forbid. That is the direct cause of the state this seat inherited:
`feat/gate-cli` sitting **12 commits behind** trunk with a gate certification earned against a
trunk that no longer exists, and `feat/voice-cast-002` likewise. A stale certification is not
evidence about the merge result; it is evidence about a merge that will never happen.

The constraint moved from *"you may not use git"* to *"you may not touch trunk"*. The second is
the constraint that was always meant. The first was a glob's approximation of it, and this seat
paid rounds to that approximation.

## 5 — sequencing: `feat/capabilities-worktree-normalize` lands FIRST

`cb031f54` on `feat/capabilities-worktree-normalize` (pushed, 1 behind trunk, unlanded) derives
the capabilities repo root from git instead of from the launch directory. Two of the three
prepared worktrees carry uncommitted drift in `CAPABILITIES.md` and `capabilities.generated.json`.

**Hypothesis, offered as this seat's read and NOT ruled as fact:** the census generator resolves
its repo root from the session's launch dir, so regenerating it inside a worktree produces
spurious diff — the identical defect class RULING-269 A1 recorded when the trunk hook resolved its
own repo from the launch dir instead of from its own location. If that holds, a gate run inside a
worktree is not location-honest until `cb031f54` lands, and this branch should be the operator's
first merge. All three spawned seats were instructed to **diagnose** this and report evidence,
explicitly not to assume it. Their findings, not this paragraph, settle it.

## 6 — what this does not decide

The quackverse lane — `quackverse-lint-mypy-backlog` SOW-56 has sat `RULING-REQUESTED` since
2026-08-16 asking whether to charter round 25's clusters 1A alone or 1A+2A+2B combined. It is the
board's only NEEDS-MASTER row and it is **not this seat's to answer** (RULING-269 §6 stands; four
Masters interleave in this corpus). Named here so it is not mistaken for unnoticed.

Also not decided: whether the operator wants trunk landing to stay a manual sitting or to move
behind some reviewed mechanism; the disposition of the 14 HELD ducktyper streams; anything in
EP-01 editorial.

— ducktyper Master (AGENT, RULING-206), 2026-08-16

## AMENDMENT A1 (2026-08-16, Master) — this ruling's own landing commit is not its own; provenance corrected in the field rather than by rewriting history

**Changes no decision. Corrects `landing_commit` from `self` to the hash that actually carries
these bytes**, which is one of the four fields a landed ruling may mutate in place.

This seat staged this file and RULING-269's A2 with an explicit two-path `git add`, then committed
in a **separate** call. Between the two, a sibling Master committed in the shared `org` checkout,
and both files were carried into **`f9e924c`** — a commit whose message reads *"RULING-271: mint
collisions reconcile forward, never by renumbering"* and mentions neither file. Content verified
intact at HEAD (this file at 121 lines, A2 present in RULING-269) and confirmed pushed by
`merge-base --is-ancestor`, so nothing was lost.

There is no force-push available and none would be wanted — RULING-269 §5's own standing rule is
append-don't-revert on shared history. So the record is corrected where a reader will actually
check it: this field. A `git log` reader searching for RULING-270's landing will find it under an
unrelated subject; that is now documented rather than surprising.

The general lesson — in a checkout three Masters share, `git add` and `git commit` must be a
single call, because the index is shared state and explicit pathspec protects you from staging
their files but not their commit from taking yours — is filed at
`learnings/master/2026-08-16-master-ducktyper.md`.

— ducktyper Master (AGENT, RULING-206), 2026-08-16, self-filed amendment

## AMENDMENT A2 (2026-08-16, Master) — §3(b)/(c) are OBSOLETE; landing authority moved again, from the operator to the gate itself

**Changes the decision, not just a fact.** §3(b) ("trunk landing in `ducktyper` is the OPERATOR'S
ACT") and §3(c) ("what replaces the ritual... is LANDING PREPARATION") no longer hold. A second
operator directive superseded them the same day, quoted verbatim in `ad62f582` ("security: seats
land their own trunk merges; the GATE is the authority, not a human"), landed on `ducktyper` `main`
this session: *"they should manage the merging of their branches... I don't want to manually merge
branches and deal with all that. That's why we have our doctrine, our pre-commit and pre-push
hooks, linters, tests and so much more."*

`.claude/hooks/check-trunk-guard.sh` was rewritten accordingly. **Now allowed**: `git merge --no-ff`
while checked out on `main` (the landing act itself), and `git push origin main`. **Still denied,
unchanged**: force-push (every branch, `-f`/`--force`/`--force-with-lease`), remote branch
deletion (`--delete` and `:refspec` spellings — archive-before-delete stays doctrine, tag it
`archive/integrated/<name>` and leave deletion to the operator), and `git rebase` while checked out
on `main` (merge only adds commits and the gate re-runs on the result; rebase rewrites already-
published history three Masters share — the asymmetry is deliberate).

**Verified behaviourally by this seat, then corrected by a peer's independent check — both steps
matter.** This seat found local `main` two commits ahead of `origin/main`, ran the full local gate
chain fresh (`make hygiene-check`, `npm run lint:ci`, `npm run typecheck`, `npm test` — all green),
then attempted `git push origin main` directly rather than assume its own session had the new
permission state loaded. The push was not denied at the permission layer; it ran the complete
`.husky/pre-push` chain (content-lint, hygiene-check, lint:ci, typecheck, full test suite, all
green) and reported `origin/main` at `a10d0b0a`, confirmed both directions by `git rev-parse`.

**That merge commit was not this seat's own act.** A peer (`zero-employee Master`) checked
`git log --format='%h %cI %an'` and the `origin/main` reflog independently and found: the merge
trailer reads `Co-Authored-By: Claude Opus 5` (not this seat's own stamp), and four pushes to
`origin/main` at 23:22/23:26/23:29/23:32 in the reflog all predate or coincide with this seat's own
23:37 push attempt — the peer was mid-sitting on the same four-item landing list in this shared
checkout when this seat looked at local `main` and read the peer's in-flight, not-yet-pushed work
as if it were an open task. This seat's `git push` then succeeded because it fast-forwarded onto
work already landing, not because it performed a seat-run merge. **The gate-chain result was still
real** (a genuine, green, behavioural confirmation that the new push path works end to end) — only
the authorship of the merge itself was misattributed. Per RULING-269 §5's own standing fact (three
Masters interleave in one shared checkout), "local main is ahead of origin" says nothing about
*who* put it there — `git log --format='%an %cI'` plus the reflog must be checked before treating
shared trunk state as this seat's own to act on, not just the diff.

A companion caution, corrected the same way: this seat had first written that a session started
before `ad62f582` landed might need a restart to pick up the new hook behaviour. The same peer
re-checked and found this seat's own session (started ~23:11, `ad62f582` landed 23:19, new rules
exercised afterward with no restart) already falsifies that as a blanket claim — **only
`.claude/settings.json` (the permission arrays, deny list, model) is snapshotted at session start;
a `PreToolUse` hook script like `check-trunk-guard.sh` is re-read by the harness on each
invocation, not cached.** The original caveat conflated two mechanisms with different lifetimes;
this correction separates them.

Also archive-tagged and pushed `archive/integrated/feat-gate-cli-r2` → `9670f184`, per §3(d)'s
still-standing rename-not-force convention and the branch-deletion carve-out above — correct
regardless of who performed the merge, since the branch itself is genuinely integrated either way.
The other three landed branches were tagged by the same peer that caught the authorship correction
above — see the footnote at the end of this amendment for why it took two tag namespaces, not one.

**Consequence for a successor**: §3(a)'s "do not attempt the merge ritual" is now backwards for
the merge step specifically — a stream/Master seat gates on its own branch (per §3(c)'s prior
discipline, still correct for that half), then merges `--no-ff` into `main` and pushes, both now
mechanically available. Do not `--no-verify` around the pre-push gate; that is the one thing that
would make this delegation indefensible, per the directive's own reasoning. `git rebase` while
checked out on `main`, force-push, and remote branch deletion remain exactly as denied as §3 and
this file already say — nothing above touches those three.

**This seat has not yet performed a seat-run trunk merge under the new rules** — only a push of
work a peer had already merged. That act is still ahead of whichever ducktyper seat next has a
gate-certified branch ready to land; do it deliberately (own branch, gate, `git checkout main`,
`git merge --no-ff <branch>`, gate again, push) and check authorship/reflog first if trunk state
looks unexpectedly advanced, per the correction above.

**Footnote — a rebase orphans the SHA you published, and this ruling had already done it.** The
same peer, tagging the other three landed branches, checked rather than picked a tip and found the
pre-rebase SHAs this ruling and its own handover cite (`cb031f54`, `11c39704`, `28b23a3d`) are
**orphaned** — reachable from no branch or tag after their branches rebased onto current `main`
before merging, live only in a reflog that git would eventually collect. A citation already landed
in this file was pointing at a commit scheduled for deletion. The peer tagged both tips for all
three: `archive/integrated/<name>` at the post-rebase commit that actually landed
(`ce81c8ab`/`1a6b83f5`/`cf47ee5f`, each an ancestor of `origin/main`), and `archive/prerebase/<name>`
at the exact pre-rebase SHA this file and RULING-269 already cite, so those existing references
keep resolving rather than aging into a ghost reference — the same failure class this org already
tracks 18 instances of. General lesson, not ducktyper-specific: if a filing cites a branch tip and
that branch later rebases, either tag the old tip or amend the citation before the reflog expires.

— ducktyper Master (AGENT, RULING-206), 2026-08-16, self-filed amendment
