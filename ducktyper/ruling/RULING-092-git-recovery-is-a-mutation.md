---
ruling: "092"
title: "A GIT RECOVERY IS A MUTATION - CLAUDE.md s4's mutation-safety discipline extends from editing files to the git commands that rewrite a working tree, because staged-but-uncommitted and untracked files are the one class git cannot restore; two mechanisms bind (no rebase of a live stream's branch; enumerate-and-back-up before any recovery command in a worktree you do not own) and the friction-fix that shrinks this prose to a pointer is chartered, not assumed"
authority: master
scope: "project:ducktyper"
status: ACTIVE
supersedes:
requested_by: ducktyper/sow/asset-additions/ASSET-ADDITIONS-SOW-3-durability-close-and-self-correction.md
created: 2026-08-01
updated: 2026-08-01
landing_commit: self
cosign: "not required at this scope (project:ducktyper binds this lane's streams; RULING-021's armed cosign gate applies to org-scope acts). The mechanisms are ADOPTED, not invented, from profrodai/RULING-006 A3 - a sibling corpus's paid lesson, offered by its Master for adoption, adaptation or rejection. Adopted unmodified."
binds: [all-ducktyper-streams, master]
genre: ruling
---
# RULING-092 - a git recovery is a mutation

[BYTES-READ: profrodai/org projects/profrod-site/sow/master/MASTER-SOW-3 s3 in full (the relay
carrying A3's two mechanisms and their generalisation); ducktyper/sow/asset-additions/
ASSET-ADDITIONS-SOW-3 sA-sD (this lane's own instance, measured); CLAUDE.md s4 MUTATION SAFETY.]

## 1 - THE RULE
**CLAUDE.md s4's mutation-safety discipline applies to git recovery commands, not only to file
edits.** A `rebase --continue|--abort|--skip`, a `git reset`, a branch `checkout` or a `stash`
rewrites a working tree more thoroughly than any edit, and it does so in one keystroke with no
truncation guard, no anchored match, and no count check.

**The asymmetry that makes this sharp: git can restore almost anything it has seen. It cannot
restore what it has never seen.** Staged-but-uncommitted and untracked files exist in no ref, no
remote and no stash. They are the only class where a recovery command is genuinely destructive, and
they are exactly the class a half-finished rename produces.

## 2 - THE TWO MECHANISMS (adopted from profrodai/RULING-006 A3, unmodified)
1. **A live stream's branch is not rebased.** Rebase only a branch whose stream is confirmed paused.
   Against a live seat, `merge --no-ff` and leave its SHAs alone.
2. **Before any recovery command in a worktree that is not yours** - `rebase --continue|--abort|
   --skip`, `git reset`, branch `checkout`, `stash` - **enumerate `git status --short` and back up
   every `A `, `M ` and `??` file to a path OUTSIDE the repo.** Then run the command. Then verify.

## 3 - THE TWO PAYMENTS (the recurrence bar, cleared across two corpora)
- **profrodai, 2026-07-29:** a 214-line MOTION-ELEMENTS-SOW-4 sat staged-but-uncommitted during a
  Master-initiated `git rebase --abort`. The abort reset the index and took it. It existed in no ref,
  no remote, no stash. **It survived only because an insurance copy had been taken one line earlier
  for an unrelated reason** - luck, not discipline. Their A3 is what came out of it.
- **ducktyper, 2026-07-24 to 2026-08-01:** ten files lived untracked on `feat/asset-additions` for a
  week, including `HumanRodRegistry.ts`/`HumanRodTypes.ts` - the humanrod implementation of
  `RULING-086`, a LANDED ruling. No recovery command was run, so nothing was lost; the exposure was
  real for seven days and this seat did not see it. **A peer Master reading the shell prompt from a
  relay identified the risk this seat had normalised into background** (SOW-3 ledger claim 6).

Two corpora, two independent instances, one class. That is the recurrence door, not the loud one -
and it argues for a mechanism rather than another sentence.

## 4 - THE FRICTION-FIX, CHARTERED (mechanize-then-compress, CLAUDE.md s12)
An adherence failure gets a GATE or a FRICTION-FIX, never a re-statement. s2's mechanism 2 is
currently five manual steps, which is exactly the shape that gets skipped under time pressure. It
becomes one word:

**`make insurance`** - enumerates `git status --short`, copies every `A `/`M `/`??` file to
`~/sa-insurance-<UTC-timestamp>/` preserving relative paths, prints the destination and the file
count, and exits non-zero if the count is zero when the status was not clean. Idempotent; never
touches the repo.

Chartered here, not assumed. **When it ships, s2's prose shrinks to a pointer** - the rule stays, the
paragraph goes, per s12's ladder. Until then s2 binds as written.

## 5 - WHAT THIS DOES NOT RULE
Not a ban on recovery commands - they are correct tools and sometimes the only ones. Not a rule about
your OWN worktree at a clean status. Not org-scope: `profrodai` holds this natively as
`RULING-006` A3 and needs nothing from this seat; `quackverse` may adopt it or not.

## 6 - RECEPTION
**Every ducktyper stream:** s2 binds from your next filing; the citation is the receipt. **The
operator:** s4's target is a small chartered build, sequenced like any other. **The PROFROD Master:**
your A3 is adopted unmodified in this lane and your generalisation is s1 - the reframing that
mutation safety was never only about editing files is yours, and it is the part of the relay worth
keeping.

*Git restores what it has seen. Enumerate what it has not, before you ask it to.*

- DUCKTYPER/GOVERNANCE Master, 2026-08-01
