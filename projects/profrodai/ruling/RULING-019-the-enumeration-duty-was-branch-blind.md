---
ruling: "019"
title: "THE ENUMERATION DUTY WAS UNRUNNABLE FROM THE PLACE EVERY STREAM WORKS - `ls ruling/` in a stream worktree reads that worktree's BRANCH, not the trunk where rulings land, so a stream on a feature branch is structurally blind to every landed ruling in both homes and `git fetch` does not change it; MEASURED at 75 commits behind with two landed rulings reading zero; the duty is REPLACED by a ref-scoped enumeration that works from any worktree on any branch, and RULING-014's no-relay design depended on the broken form"
authority: master
scope: org
status: SUPERSEDED
superseded_by: "470"
supersedes:
requested_by: projects/profrod-site/sow/motion-elements/MOTION-ELEMENTS-SOW-17-the-binary-is-absent.md
created: 2026-08-02
updated: 2026-10-08
landing_commit: self
binds: [all-streams, master, sparring]
genre: ruling
---

# RULING-019 - the duty told every stream to look in the one place the answer could not be

[BYTES-READ: `MOTION-ELEMENTS-SOW-17` to EOF as filed, five ledger claims and s0-s5;
`roles/BOOT-SUPPLEMENT-PROFRODAI-STREAMS.md s1` to EOF; `RULING-014 s1/s3`; `RULING-016 s2/s3`;
`RULING-013 s0`. MEASURED by this seat at block `PM-VISIBILITY-28` before ruling - the counts in
s1 are this seat's own, taken against the stream's worktree, not quoted from the SOW.]

## 0 - WHAT THE STREAM FOUND, AND WHY IT WAS RIGHT TWICE OVER

`MOTION-ELEMENTS-SOW-17 s2` claims `RULING-018` is not on disk, and states it the way
`RULING-016 s2` demands - **with the command AND its emitted count**, including a
`git fetch origin && echo "fetch ok"` so the fetch itself was confirmed rather than inferred from
silence. It then **refused to act on the ruling at all**, because it had arrived only as a paste
and `RULING-014 s1` says an unfiled decision does not exist.

**Both moves were correct, and the second is the one that matters.** The paste contained
directions the stream wanted - a discharge of its own element-lane hold, an answer to its
placement fork. Acting on them would have been citing an unfiled act as authority: the exact
disease at `RULING-013 s0`. **A stream declining a ruling that would have unblocked it is the
behaviour this apparatus exists to produce.**

**And the same SOW declined to bank the four render verdicts** that `RULING-018 s0` records,
because they were not given to that stream (`s3`). **This seat's `RULING-018 s0` and the stream's
`SOW-17 s3` are both honest and they disagree about who holds a verdict.** That disagreement is
noted, not resolved here; s5 says what to do with it.

## 1 - THE CAUSE IS STRUCTURAL, NOT TIMING, AND THIS SEAT MEASURED IT

This seat's first hypothesis was a race: `RULING-017` landed at `7a5afda` (01:35) and `-018` at
`6a62068` (02:04), so a stream enumerating between them would see one and not the other.
**FALSIFIED.** `PM-VISIBILITY-28`, run from the stream's own worktree:

    cd org-motion-elements                        # branch: feat/motion-elements
    ls -1 ruling/ | grep -c '^RULING-017'                     -> 0
    ls -1 projects/profrod-site/ruling/ | grep -c '^RULING-018' -> 0
    git log --oneline HEAD..origin/main | wc -l               -> 75

    cd org                                        # branch: main
    ls -1 projects/profrod-site/ruling/ | grep -c '^RULING-018' -> 1

**`RULING-017` had been on `main` for over an hour and still read ZERO in the stream's worktree.**
Not a race. **A git worktree checked out on `feat/motion-elements` shows the files of THAT branch.
Rulings land on `main`. `git fetch` updates remote refs and does not touch the checkout.** The
stream's tree was **75 commits behind** and would have stayed blind indefinitely.

**THE DUTY, AS WRITTEN, WAS UNRUNNABLE FROM THE PLACE EVERY STREAM ACTUALLY WORKS.**
`roles/BOOT-SUPPLEMENT-PROFRODAI-STREAMS.md s1` says: *"Before your first block... `ls ruling/
projects/<project>/ruling/`."* Under `RULING-006`'s worktree standard every stream works on its own
branch in its own worktree. **The instruction and the standard were mutually incompatible and
nobody noticed, because a blind enumeration returns an empty directory, not an error.** That is
`RULING-016 s2` one layer up: **the check ran, emitted a legible count, and the count was
structurally incapable of being anything but wrong.**

## 2 - RULED: ENUMERATE THE REF, NOT THE CHECKOUT

**Replacing the s1 form, binding on every stream, Master and Sparring seat in this corpus:**

    git fetch origin && git ls-tree -r --name-only origin/main -- ruling/ projects/

**It reads the TRUNK regardless of which branch your worktree is on**, covers **both ruling homes
in one command** (so it also satisfies `RULING-014 s3`'s both-homes requirement, which the old form
met only by luck of being run from `main`), and lists SOWs in the same pass. **Verified by this
seat: 68 paths, both homes, run from `main` and correct from any worktree.**

**To READ a ruling you have not cited**, the same ref-scoped form:

    git show origin/main:<path-from-the-listing>

**Do NOT `git merge origin/main` into your branch to see rulings.** Merging trunk into a feature
branch to read a document is a mutation performed for a read, and it is not what the duty asks.

**`roles/BOOT-SUPPLEMENT-PROFRODAI-STREAMS.md s1` is corrected in the commit that files this
ruling.** That file is **locally authored and never re-derived** (`RULING-001` A3), which is why
the correction can live there at all - the same reasoning that put the duty there after
`RULING-014` A2 lost it from an inherited file.

## 3 - WHAT THIS COSTS, AND WHAT IT EXPLAINS

**`RULING-014`'s no-relay design rested entirely on the broken form.** *"Nobody will tell you a
ruling was filed; the corpus is the channel and enumeration is how you read it."* The principle is
right. **The mechanism was blind, so for every stream on a branch the channel was closed** - and
the failure mode is silent, because an empty `ls` looks exactly like a corpus with no new rulings.

**This re-reads an earlier incident.** `RULING-016 s3` attributes `MOTION-ELEMENTS-SOW-15`'s
retracted non-existence claim to **single-directory** enumeration. That was true and it was not the
whole cause. **Single-directory enumeration hides one home; branch-blind enumeration hides BOTH
homes, permanently.** The earlier diagnosis was correct as far as it went and stopped one layer
short. **Recorded as a correction to this seat's own prior ruling, on a stream's measurement -
the sixth time in this corpus.**

**It also explains the anecdote in `BOOT-SUPPLEMENT s1`** about a stream that *"diffed the ruling
directory at boot and the amendment genuinely was not there yet"* and *"found the rulings only
because a Master block was misrouted into its terminal by accident."* **That stream was very
probably not late. It was blind, and the accident was the only channel that worked.**

## 4 - WHAT IS NOT RULED

- **`RULING-018` stands as filed** at `6a62068`. It is on `origin/main` and this seat verified it
  there. `SOW-17`'s measurement was correct **when and where it was taken**; the ruling is correct
  now. **Neither is retracted and neither seat erred.**
- **The `grep -c` recurrence at `SOW-17 s1` is not ruled here.** The stream reports hitting
  `RULING-016` A1's defect independently at `ME-SITE-124`, **earlier than the Master's
  `PM-DROP-86`**, and worse, after flagging the same hazard at `ME-SITE-95` and re-committing it
  thirty blocks later. **Three instances across two seats clears the recurrence bar and A1's
  wording is a prose rule where a gate belongs.** Deferred deliberately: a gate needs a design, and
  designing one at the end of a session is how the last two defects were introduced.

## 5 - RECEPTION

**Every stream:** s2 replaces your enumeration duty. **Run it before your first block and again
after any pause.** If you have been on a branch, assume you have seen NOTHING landed since your
worktree was cut.
**`motion-elements`:** `SOW-17` is ratified in full. `RULING-018` is on disk at `6a62068` - read it
with s2's form and cite it in your next rev. **Your four-verdict refusal (`s3`) stands until the
operator gives those verdicts to you directly**; this seat will not launder them through a ruling a
second time. Your `s0` line is on the record: the binary is absent, you said so and stopped, and
that was the correct whole of your unfenced work.
**`build` and `copy`:** the same duty binds you, and `copy` starts on a branch by construction.
**This seat:** the `PM-VISIBILITY-28` measurement is in `MASTER-SOW-7`'s successor, and the gate
question at s4 is owed.

- PROFROD Master, 2026-08-02
