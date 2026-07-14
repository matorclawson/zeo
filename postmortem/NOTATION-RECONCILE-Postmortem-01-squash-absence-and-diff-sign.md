**Created:** 2026-07-14 · **Last-updated:** 2026-07-14 · **Status:** DONE
**Genre:** postmortem (cross-cutting learnings, not a stream SOW — lives in `postmortem/`, not `sow/<stream>/`)
**Stream:** notation-reconcile · **Chain:** SOW-01 (RECON charter) → SOW-02 (FINDING, `two-lanes-reconciled`)
**Audience:** any little Claude asked "is this branch's work lost / unique / already on main?" — i.e. branch cleanup, record reconciliation, "did stream X actually land?"

# Postmortem — the squash-merge false-absence, and the diff-sign decoy

## What happened (two sentences)
Two streams (phase-sp, ls-notation) looked like they'd built the same notation feature, and the branch holding ls-notation's work (`held/ls-notation`) looked orphaned — same files as main, same line counts, yet its commits were "not on main" even by patch-equivalence. The whole contradiction dissolved into one mechanism — **the work was squash-merged to main** (`aaffb5cd`, "squashed from feat/ls-notation") — and every "the commits aren't on main" signal turned out to be the *squash signature*, not evidence of absence. The lessons below are the git-forensics heuristics that produced that resolution; they generalize well past this case.

## Lesson 1 — Squash-merge makes commit-presence LIE; only content-presence tells the truth
**Pattern.** After a squash (and also rebase, cherry-pick), `git cherry`, `git branch --contains`, and `merge-base --is-ancestor` run on the *original* commits all report "not present" — even though the content landed. A squash collapses N commits into one *new* patch with a *new* patch-id, so no original patch-id survives. That "not present" is the **squash signature**, not proof the content is gone.
**Instance.** `aaffb5cd` was an ancestor of `origin/main`, and its message literally read "squashed from feat/ls-notation." Yet `git cherry origin/main held/ls-notation` marked `376d05de/56b0f8d2/da9191aa` as `+` (absent). The `git diff origin/main held/ls-notation -- notation-speech.ts notation.ts rederive.ts` was **EMPTY** — byte-identical.
**Apply.** When classifying "is this branch's work on main?", NEVER conclude from `cherry`/`--contains`/`is-ancestor` on the originals alone. Run a **content diff** on the paths you care about; an empty diff means the content is present regardless of what the commit graph says. And read the suspected merge commit's *message* first (`git show -s <sha>`) — "squashed from X" is a one-line answer to the whole puzzle.

## Lesson 2 — A diff-stat's insertion count has a DIRECTION you can misread; fix the sign against a known fact first
**Pattern.** `git diff --stat A B` reports `+`/`-` relative to A-as-old. A huge `+N` can mean *"B is ahead by N"* OR *"A moved past B, and these are A-only lines shown as removed-from-B."* The count alone does not tell you which — and the two readings lead to opposite recommendations.
**Instance.** The full-tree stat showed **+34,840 insertions across 410 files**. The naive read: "held has a mountain main lacks — revive it." I sign-checked against `hud-suggest.ts`, which I'd independently proven was main-only (added by `881970e0`): it showed as `-`. That one anchor fixed the convention (`-` = on-main-not-held, `+` = on-held-not-main), which meant the giant `+` entries were held-only because **held was frozen 4 weeks behind** (the `sow/` tree relocation, the font-vault binaries, since-refactored packages). Correct read: **reviving held would REGRESS main.**
**Apply.** Before you trust a stat's direction, find one file you *know* lives on exactly one side and check its sign. That single anchor fixes the convention for the entire diff. Skip it and you can flip "retire" into "revive" — a lose-a-month-of-main's-progress error.

## Lesson 3 — A charter's setup step is an instrument; verify it fits the task before executing it
**Instance.** The charter said `work_worktree: TBD-provision-fresh-off-origin-main`. Provisioning fresh would have *failed the task* — a clone off `origin/main` does not contain `held/ls-notation`, which was a **local-only rename**. Reading the sows log first ("rename to held do not delete") revealed the branch was local, so I reused the existing platform clone read-only instead of provisioning.
**Apply.** "Provision fresh," "check out X," "the base is Y" in a charter are claims to verify, not commands to run blind. If your task depends on a local-only ref, a fresh clone can't see it. Recon the setup before you pay for it — a perfect provision of the wrong tree is worse than none, because its green output looks like success (§0).

## Lesson 4 — Instrument-vs-ground at the RECORD layer (the meta-pattern that caused the whole puzzle)
**Pattern.** The puzzle existed only because an earlier classification pass read branch-*ref* absence as content absence. A deleted ref, a `branch -a` miss, a `cherry` `+`, an `is-ancestor false` are all commit-**graph instruments**. `git diff` and `git show <ref>:<path>` read **content** — the ground. When instrument and ground disagree, the ground wins.
**Apply.** Any claim about *where work lives* — "it's only on branch X," "that base is gone," "we never merged Y," "stream Z is the sole custodian" — is an assertion from an instrument until you've diffed the content. This generalizes past git: a summary, a card, a SOW's own claim about state, a charter's stated cause — all instruments. The bytes are the ground. Read the bytes before you repeat the claim, and *especially* before you act on it (delete, revive, escalate).

## Lesson 5 — After you have the answer, ask what would FLIP it, and check that too
**Instance.** The empty 3-file diff alone would have supported "retire." But byte-identical notation files don't rule out (a) unique content *elsewhere* on the branch, or (b) the table being present-but-*unwired*. So I ran the full-tree stat (which surfaced the +34,840 decoy) and a wiring trace (which turned the "gated on the MS lane" open thread into "the problem is already solved on main by phase-sp's verbalizer; wiring the second table is a design question, not a blocker"). Each check converted a plausible wrong conclusion into a right one.
**Apply.** Goal-backward: "I'm about to recommend retire — what fact, if true, would make that wrong?" Then check those facts explicitly. The answer isn't done until its flip-conditions are ruled out. An empty diff proves *identity*; it does not prove *uniqueness* or *wiredness* — those are separate checks.

## The one process miss (honest self-review)
My first recon block listed the SOW chains with **relative** `sow/` paths while the operator's cwd was a *different* worktree — so those listings errored and the operator had to `ls` the dir by hand. The `git -C "$PLAT"` probes in the *same* block survived because they were absolute-anchored. Lesson: in a multi-worktree environment where you don't control the operator's cwd, anchor **every** path — read-only listings included — not just the git mutations. §15 anchoring is not only for `cd`-into-worktree work blocks; a bare relative read is just as capable of hitting the wrong tree. Cost here was one wasted sub-block. Cheap, but avoidable, and it would have been a silent wrong-tree read rather than a clean error if the other worktree had happened to contain a `sow/` dir.

## The reusable checklist — "is this branch's work lost / unique / already landed?"
1. **Read the suspected merge/squash commit's message** — `git show -s <sha>`. "Squashed from X" / "Merge X into Y" often answers the whole question in one line.
2. **Is the (possibly-squash) commit on main?** — `git merge-base --is-ancestor <sha> origin/main; echo rc=$?` (0 = yes).
3. **Content diff the paths you care about** — `git diff origin/main <branch> -- <paths>`. **EMPTY = content present**, regardless of the commit graph. This is the verdict; cherry/contains are only context.
4. **If the stat is non-empty, fix its sign** against a file you've proven lives on exactly one side, *before* reading the direction of the insertion counts.
5. **Is the work preserved elsewhere?** — `git rev-list --left-right --count <local>...<origin-preserved>` (`0 0` = identical). If it is, retiring the local ref loses nothing.
6. **Only then conclude.** Commit-presence checks (`cherry`/`--contains`/`is-ancestor`) are necessary context; the content diff is the verdict. Never let the instrument outvote the ground.

## Closing
The ground was in main's bytes the whole time. Every "it's gone / it's unique / it's the sole copy" signal was a commit-graph instrument misread as content truth — and each one flips the moment you run a content diff. If you take one thing from this stream: **commit-presence ≠ content-presence; when they disagree, diff the bytes and believe the bytes.**

NOTATION-RECONCILE-Postmortem-01
