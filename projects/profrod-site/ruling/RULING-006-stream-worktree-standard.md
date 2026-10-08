---
ruling: "006"
title: "The stream worktree standard - every stream works in its OWN git worktree, one per repo it WRITES to and none for repos it only READS; branch and path naming fixed; streams push their own branch and the Master alone rebases, merges and pushes trunk"
authority: master
scope: program:profrod-site
status: SUPERSEDED
superseded_by: "470"
supersedes:
requested_by: projects/profrod-site/sow/build/BUILD-SOW-3-lineage-ruled-and-page-disposition.md
created: 2026-07-27
updated: 2026-10-08
landing_commit: self
binds: [all-profrod-site-streams, master]
genre: ruling
---
# RULING-006 - where a stream works, and who merges it

[BYTES-READ: CLAUDE.md Rev 16 §1 (Boot Block 1 and provisioning), §4 (APPLY != COMMIT,
§SOW-COMMIT), §10 (the worktree ritual), §15 (the identity block: `sow_worktree` and
`work_worktree` as SEPARATE fields, ONE work_repo per SOW, §SHARED-MAIN); `roles/BOOT-LITTLE-
CLAUDE.md` §4 (what a stream owes and does not); `profrodai/RULING-003 §3` (no write authority in
another org's repo). Core rule: the operator's instruction of 2026-07-27 - each work stream gets
its own worktree and the Master rebases and merges them. Mechanics below are the Master's
implementing detail, overridable by the operator at any time.]

## 1 - THE RULE

**Every stream works in its own git worktree. Never in the operator's primary checkout.** A
stream that edits the checkout the operator is standing in makes the operator's shell a shared
mutable surface and makes two streams' work indistinguishable in a diff.

**One worktree per repo the stream WRITES to. None for repos it only READS.**

| the stream's relation to a repo | worktree? | frontmatter field |
|---|---|---|
| files its SOWs there | **YES, always** | `sow_worktree` |
| changes code there | **YES** | `work_worktree` |
| `work_repo: same-as-sow_repo` (changes no code) | **ONE worktree total** | both fields name it |
| reads it as recon ground | **NO** | named in prose, never worktree'd |

**The read-only case is a fence, not an optimisation.** Reading needs no worktree, and creating
one in a repo you have no write authority over is itself an act in another org's corpus
(`profrodai/RULING-003 §3`). A recon stream reads the ground in place, at a stated SHA, and cites
`file:line`.

## 2 - NAMING (fixed, so a resuming Claude derives paths instead of remembering them)

    branch:    feat/<stream>
    worktree:  <repo-parent>/<repo>-<stream>
    cut from:  origin/main

Worked, for `motion-elements` in the records repo:

    branch    feat/motion-elements
    worktree  /Users/riverar/repos/profrodai/profrodai/org-motion-elements

Worked, for a code stream needing two:

    sow_worktree   /Users/riverar/repos/profrodai/profrodai/org-<stream>        (branch feat/<stream>)
    work_worktree  /Users/riverar/repos/profrodai/profrodai/profrod-site-<stream> (branch feat/<stream>)

Both name the SAME branch name in their own repos. Two repos, two branches, one stream id - so a
merge on either side is findable by the same string.

## 3 - PROVISIONING IS ONE STEP PER BLOCK (CLAUDE.md §1, not compressible)

    git -C <repo> worktree add ../<repo>-<stream> -b feat/<stream> origin/main

then, as a SEPARATE block, assert it landed: `cd` to it, `git rev-parse --show-toplevel`,
`git rev-parse --abbrev-ref HEAD`, `git log --oneline -1`. **A records repo needs nothing further
- no install, no build, no make.** The five-step ritual of CLAUDE.md §10 is a CODE-repo ritual;
applying it to `org` is cargo cult. A code worktree follows its own repo's documented ritual.

## 4 - WHO PUSHES WHAT (the seam that loses work when it is vague)

- **The stream pushes its OWN branch, at every committed pause.** Standing clearance,
  `sovereignagents/RULING-007`. A committed pause with no push is a filing violation - a commit on
  one laptop is one hardware failure from gone (the SOW-13 loss).
- **The stream NEVER pushes trunk, merges, rebases a shared base, or force-pushes anything.**
- **The Master alone integrates**, from the main-holding checkout: rebase the stream branch onto
  `origin/main`, run the repo's gate, merge `--no-ff`, push. **Before every trunk push:**
  `git log --oneline @{u}..HEAD` - a commit that is not the Master's own is a STOP-and-report,
  never a merge (adopted from `quackverse/RULING-001` via `roles/BOOT-MASTER.md` §11).
- **`§SOW-COMMIT` is unchanged and is not a trunk push:** a stream commits its own SOWs
  IMMEDIATELY by explicit path on its own branch. APPLY != COMMIT governs code, not reports.
- **After a merge lands:** the Master removes the worktree (`git worktree remove`) and deletes the
  branch. A stale worktree is a second live copy of the corpus, and §SHARED-MAIN's failure - a
  git-fact stated from memory or position - gets easier with every one left standing.

## 5 - CONSEQUENCE FOR THE SOW SCHEMA

`sow_worktree` and `work_worktree` in every SOW's identity block name the stream's OWN worktrees
from now on, not the primary checkout. A SOW naming the operator's primary path is non-conformant
under this ruling. `last_head_sow_repo` and `last_head_work_repo` are read from those worktrees.
ONE work_repo per SOW is unchanged: a stream spanning two code repos is two streams, and now also
two sets of worktrees, which is the friction telling you the same thing §15 already said.

## 6 - WHAT THIS DOES NOT DECIDE

- It does not change any stream's SCOPE, charter, or deliverable.
- It does not settle **whether an in-flight stream must migrate.** A stream that began in the
  primary checkout continues, commits and pushes its own branch, and takes a worktree at its next
  natural pause; mid-block relocation risks more than it fixes. The Master states the migration
  point in that stream's next SOW.
- It does not rule the upstream corpora's conventions - other orgs, other Masters, cited qualified.
- **Scope note:** filed `program:profrod-site` because those are the only streams that exist, and
  `RULING-003 §5`'s interim counsels keeping org-scope acts minimal while no Sparring is seated.
  **When a second project seats a stream, this ruling should be widened to `org` or re-filed.**
  Recorded so the narrow scope is a deliberate act and not an oversight to be discovered later.

## 7 - RECEPTION

Every stream: your next SOW's identity block names your worktrees, and cites `profrodai/RULING-006`
- the citation is the receipt. `motion-elements`: provision per §2-§3 before your first read block.
The operator: §4 assigns you nothing new - the Master issues merge blocks and you run them, as with
every other command.

- PROFROD Master, 2026-07-27, implementing the operator's instruction of the same day

## AMENDMENT A1 (2026-07-28) - the §3 provisioning command sets a TRUNK upstream; §3 gains an unset step

[BYTES-READ: the live output of block PM-WT-14, 2026-07-28:
`git -C .../org worktree add ../org-motion-elements -b feat/motion-elements origin/main`
printed `branch 'feat/motion-elements' set up to track 'origin/main'.`]

Appended under the mutable-field spec: this amendment **changes no decision**. §1, §2, §4, §5, §6
and §7 stand verbatim. §3 gains one step, because the command §3 prescribes silently configures
the branch in a way §4 forbids.

**The defect.** Cutting a branch from a remote-tracking ref makes git set the new branch's
upstream to that ref - here, `origin/main`. Two consequences, both of them the failure this ruling
was filed to prevent:

1. **A bare `git push` from the stream's worktree pushes `feat/<stream>` INTO `origin/main`.**
   §4's prohibition on stream trunk pushes is defeated by a default, with no warning at any point.
2. **§4's own push-scope guard is silently wrong.** `git log --oneline @{u}..HEAD` compares
   against main, so it reports the stream's own commits as drift and the real check - is there a
   foreign commit on my branch - is never made. A guard that reads the wrong ref is worse than no
   guard: it returns confident output.

**§3 GAINS THIS STEP, binding, immediately after `worktree add` and before the stream's first
block:**

    git -C <repo> branch --unset-upstream feat/<stream>

**and the stream's first push is explicit and sets its own upstream:**

    git push -u origin feat/<stream>

**Verify before trusting either:** `git rev-parse --abbrev-ref feat/<stream>@{u}` must name
`origin/feat/<stream>` after the first push, or FAIL with "no upstream" before it. **It must never
name `origin/main`.** That single command is the whole check and it belongs in every provisioning
block from now on.

**Recorded as the rule-owner's own miss, not tidied away.** The block that provisioned
`motion-elements` created exactly the hazard this ruling forbids, in the same hour the ruling
landed. It was caught by reading the command's own output rather than assuming success - a green
"Preparing worktree" line and a clean `git status` would both have passed while the trap sat in
`.git/config`. This is CLAUDE.md §6's instrument-versus-ground at the provisioning layer: the
success message was not the state.

- PROFROD Master, 2026-07-28

## AMENDMENT A2 (2026-07-28) - FOUR PAID FAILURES IN ONE SESSION, ALL THE MASTER'S; §1, §3 and §4 GAIN MECHANISMS

[BYTES-READ: the live output of blocks `PM-MERGE-23`, `PM-DROP-24`, `PM-RECOVER-21`, `PM-DIAG-26`
and `PM-DIAG-27`, 2026-07-28; `profrodai/RULING-008 §0` for payment 3's full disposition.]

Appended under the mutable-field spec. **This amendment changes no decision.** §1's rule, §2's
naming, §4's push scope and §5's schema consequence all stand. Three sections gain mechanisms,
because four rules that were CORRECT AS PROSE failed to gate anything in practice.

`CLAUDE.md §12` admits doctrine through a named paid failure. **These are four, in one session,
every one of them the rule-owner's** - which is the condition §5 of the canonical warns about: the
Master is the least-checked seat.

### PAYMENT 1 - the push-scope guard was an ECHO, and echoes do not gate

`§4` says the guard is a STOP-and-report. The block implementing it read
`echo "expect EMPTY" && git log --oneline @{u}..HEAD` - and `git log` **exits 0 whether or not it
prints.** At `PM-MERGE-23` it printed a commit the Master had not examined, the chain continued,
and the push carried that commit to trunk. Benign in outcome; the mechanism did nothing.

**§4 GAINS, binding:** the guard is a `test` that kills the chain.

    test -z "$(git log --oneline @{u}..HEAD)"

**A pass-condition written as an unconditional echo is not a verdict.** Independently and in the
same session, the BUILD stream named this exact defect class in its own SOW-5 §4 - a banner
reading `A-END-empty-means-X-is-current` printed directly beneath a NON-empty result. Two seats,
one session, one disease: `§12`'s recurrence bar cleared twice over.

### PAYMENT 2 - `test` alone is SILENT, and a silent gate costs a round-trip

At `PM-DROP-24` the corrected guard fired and stopped everything - correctly. But `test` prints
nothing, so it reported THAT it fired and not WHAT it found, costing a full diagnostic block to
discover the answer.

**§4 GAINS:** **print, then gate.** Diagnostics on `;`, the assertion on `&&`:

    echo "=== ahead of origin ==="; git log --oneline @{u}..HEAD
    test -z "$(git log --oneline @{u}..HEAD)" && <continue>

The `;` before the diagnostic is deliberate and is `CLAUDE.md §2`'s read-only exception: the
operator sees the evidence whether or not the gate passes.

### PAYMENT 3 - THE MASTER DOES NOT COMMIT A STREAM'S UNCOMMITTED WORKING FILES (the expensive one)

At `PM-RECOVER-21` the Master found two untracked files in the primary checkout, **assumed they
were a filed artifact**, and relocated, committed, merged and pushed them. They were a session's
work in progress. Consequences: a draft was published as a filed SOW; a `§8` its author was still
correcting went to trunk and had to be retracted there; and a duplicate `n: 1` fenced two sessions
on an identity question neither had created (`profrodai/RULING-008`).

**§3 GAINS, binding:** **untracked files in a checkout are IN PROGRESS until their stream commits
them** (`CLAUDE.md §SOW-COMMIT`). The recovery from a wrong-tree write is **RELOCATE AND HAND
BACK** - `mv` the files into the stream's worktree, **leave them uncommitted**, and tell the
stream. Never `git add`, never merge, never push another seat's unfinished work.

**The generalisation, which is the part worth keeping:** a Master's helpfulness is a mutation like
any other, and it obeys the same law - **verify what a thing IS before acting on it.** "Two files
appeared where they should not be" is an observation; "they are a filed SOW" was an inference, and
it was wrong.

### PAYMENT 4 - nothing detected a SECOND LIVE SESSION on one stream id

Two sessions ran `motion-elements` concurrently for roughly forty minutes. Neither seat could see
the other; the board could not show it; `sow-lint` passes both files; the collision surfaced only
after both had filed. `CLAUDE.md §10`'s one-active-location rule governs machines, not seats.

**§1 GAINS:** **ONE STREAM ID, ONE LIVE SESSION.** Before seating a stream the Master verifies no
session is already live on that id - enumerate the worktree (`git worktree list`), the branch
(`git branch -vv`), and the stream's SOW directory. Two seats on one id is a MULTI-SEAT stream,
which is a chartered act carrying `seat:` values with both seats knowing (`sow-authoring-SKILL.md`
`:49`, `:179`) - never an accident discovered afterwards.

**No mechanical gate is proposed here, and that is stated rather than papered over:** nothing in
git or the linter can see a second Claude. The check is the Master's, before the spawn, and its
only enforcement is this line.

### WHAT THIS AMENDMENT DOES NOT DO

It does not revise `RULING-008`'s disposition, revert any commit, or attach a finding to any
stream. **All four payments were the Master's.** They are recorded here rather than in a diary
alone because three of them modify how a block is written, and a rule that only lives in fleet
memory is a rule the next Master re-pays.

- PROFROD Master, 2026-07-28

## AMENDMENT A3 (2026-07-29) - §3 and §4 GAIN TWO MECHANISMS PAID IN ONE HOUR: a git recovery is a MUTATION, and a live stream's branch is not rebased

[BYTES-READ: the live output of blocks PM-MERGE-40, PM-DIAG-41, PM-ABORT-42, PM-MERGE-43 and
PM-RESTORE-44, 2026-07-29; `git status --short` on the stream's worktree before and after each.]

Appended under the mutable-field spec. **No decision changes.** §1, §2, §5, §6 and both prior
amendments stand. §3 and §4 gain one mechanism each.

### PAYMENT 5 - A LIVE STREAM'S BRANCH IS NOT REBASED

§4 mandates rebase-then-merge. **It silently assumes the stream is PAUSED.** At PM-MERGE-40 this
Master rebased `feat/motion-elements` while that stream's session was demonstrably live - a file
had gone from `??` to `A ` in its worktree within four minutes, which only its own seat could have
done. Rebasing rewrites every SHA on a branch a working seat is standing on.

**§4 GAINS, binding:** **rebase ONLY a branch whose stream is confirmed paused.** Against a live
stream, **merge without rebasing** - `git merge --no-ff <branch>` from the main-holding checkout.
The merge commit costs nothing this corpus values and it leaves the stream's SHAs untouched.
Confirm the pause by asking the operator, not by reading a clean `git status`: a stream between
blocks looks identical to a stream that has stopped.

### PAYMENT 6 - A GIT RECOVERY IS A MUTATION, AND MUTATION SAFETY APPLIES TO IT

At PM-DIAG-41 the stream's `MOTION-ELEMENTS-SOW-4` sat **staged but never committed** - in the
index, in no ref, no remote, no stash. This Master reasoned correctly that `git rebase --continue`
would sweep it into an unrelated diary commit (`PM-RECOVER-21`'s error, automated), chose
`--abort`, and **did not reason about what `--abort` does to the same file.** It resets the index,
and the file went with it. The only surviving copy was an insurance backup taken one line earlier
for a different reason.

**One command, two failure paths. Only one was evaluated, and the block declared the other safe.**

**§3 GAINS, binding:** **before ANY `git rebase --continue`, `--abort`, `--skip`, `git reset`,
`git checkout` of a branch, or `git stash` in a worktree that is not yours: enumerate
`git status --short` and BACK UP every file reading `A `, `M ` or `??` to a path outside the
repo.** Staged-but-uncommitted and untracked files exist in NO ref - they are the one class git
cannot restore, and a recovery command is exactly where they die.

**And the generalisation, which is the part worth keeping:** CLAUDE.md §4's mutation safety -
truncation guards, count-checked edits, refuse-or-idempot - has always read as being about editing
FILES. **A git recovery command is a mutation of the working tree**, frequently a larger one than
any edit, and it earns the same discipline: know what it touches, back up what it can destroy,
verify after. A Master reaching for `--abort` under time pressure is the same actor the truncation
guard exists to protect against.

### WHAT THIS AMENDMENT DOES NOT CLAIM

It does not fix the underlying condition: **an uncommitted file has no durability**, and no Master
mechanism can give it one. `§SOW-COMMIT` already binds streams to commit their own SOWs
immediately; A2 §3 already forbids the Master committing them on the stream's behalf. Those two
rules together mean **there is a window in which a stream's work exists only in a working
directory, and only the stream can close it.** The mechanisms above make that window survivable,
not shorter.

Six payments now, across A2 and A3, every one the rule-owner's. Recorded together because they
share a root: **acting on another seat's working state as though it were the record.**

- PROFROD Master, 2026-07-29
