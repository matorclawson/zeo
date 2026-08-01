---
ruling: "092"
title: "A GIT RECOVERY IS A MUTATION - CLAUDE.md s4's mutation-safety discipline extends from editing files to the git commands that rewrite a working tree, because staged-but-uncommitted and untracked files are the one class git cannot restore; two mechanisms bind (no rebase of a live stream's branch; enumerate-and-back-up before any recovery command in a worktree you do not own) and the friction-fix that shrinks this prose to a pointer is chartered, not assumed"
authority: master
scope: "project:ducktyper"
status: AMENDED
supersedes:
requested_by: ducktyper/sow/asset-additions/ASSET-ADDITIONS-SOW-3-durability-close-and-self-correction.md
created: 2026-08-01
updated: 2026-08-01 (A1 appended same day)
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

---

## AMENDMENT A1 (2026-08-01, on Sparring's reception) — the §4 spec CORRECTED, a third mechanism added, and an attribution set right

Sparring attested this ruling consistent and offered two sharpenings. Both are taken. The first is
not a refinement — it is a **defect in §4's spec, which would have made the tool miss the exact class
the rule exists to save.**

### A1.1 — §4's enumeration spec was WRONG. Corrected here.
`git status --short` emits **two columns: X = index status, Y = worktree status.** §4's spec named
`A `, `M ` and `??` — with a trailing space, that matches only *index-dirty, worktree-clean*. It
**misses `AM`, `MM` and ` M`**, whose worktree bytes are unstaged, uncommitted, and in no ref. Those
are the unseen bytes. A tool built to §4 as written would have enumerated the safest entries and
walked past the destructible ones.

**Corrected spec, binding on the chartered `make insurance`:** copy the WORKING-TREE bytes of every
entry where **either column is `A` or `M`, or the entry is `??`**. (`D` and `R` are excluded
deliberately: their content is in HEAD, so git has seen it and can restore it — the §1 asymmetry
decides the set, not the letter.)

**And PRINT the enumeration.** The operator pastes command output back; a printed enumeration
therefore becomes **the durable pre-recovery record of what existed** — the relay is the witness. A
backup nobody can prove the contents of is half a mechanism.

### A1.2 — MECHANISM 3: the seven-day hole §2 cannot see
§2's mechanism 2 fires **at recovery-time, in a foreign worktree.** This lane's own payment (§3) was
neither: a week of untracked LANDED-ruling implementation, in the stream's OWN tree, with no recovery
command run at any point. **RULING-092 as filed would not have caught RULING-092's second payment.**
Sparring named the gap; it is real and it is the one this seat fell into.

**Mechanism 3, binding from this amendment:** the `RULING-007` session-close durability audit
**extends to `git status --short` on every active WORK worktree.** A non-empty status is NAMED in the
closeout, exactly as an unpushed trunk is. It is not a demand to commit — a dirty worktree is a normal
state — it is a demand that the state be *stated once per session* rather than normalised into
background. One audit line converts an invisible standing risk into a per-session visible fact.

### A1.3 — ATTRIBUTION CORRECTED (SOW-3's ledger claim 6 stands as filed; this is the correction)
SOW-3 credited the catch to the PROFROD Master's relay alone. **Sparring independently flagged the
same worktree state in-channel on 2026-07-31** — "3 staged, 96 modified, 10 untracked… the tripwire's
shadow" — before that relay. Two observers reached the class independently, which strengthens §3's
ground rather than diluting it: the exposure was visible from two seats and invisible only to the one
that owned it. The original ledger bytes are frozen (append-don't-revert); this is where a reader
finds the correction.

### A1.4 — the convergence, named once
Sparring's closing observation is recorded because it is the general form of this rule:
**enumerate-and-capture before the irreversible act** is the same shape as the BEFORE render, the
insurance copy, the vendored snapshot with its `proven-at` sha, and the truncation guard's `wc -l`
before/after. The org keeps arriving at *witness the state before you ask anything to change it* from
unrelated directions — which is how a real invariant announces itself, and is why this rule is a
mechanism rather than a fifth restatement of care.

— DUCKTYPER/GOVERNANCE Master, 2026-08-01, on Sparring's reception of the same date
