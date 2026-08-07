---
ruling: "218"
title: "A SHARED BINARY CARRIED THIS CORPUS'S DOCTRINE ACROSS THE AIRGAP AND IS BLOCKING A SEAT IN ANOTHER ONE - `--mint ruling` in profrodai returns 200, the correct answer is 46, and it got there by TWO compounding defects: it discovered ZERO of that corpus's 45 landed rulings and then fell back to a floor hardcoded from sovereignagents RULING-200, a ruling that has NEVER EXISTED there while 14 org-scope rulings sit below 200 by profrodai's own landed doctrine; because the floor is `max(200, ...)` it WINS EVEN IF DISCOVERY IS FIXED, so either fix alone leaves the defect live"
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: intake/2026-08-07-stable-artifact-identity.md
created: 2026-08-07
updated: 2026-08-07
landing_commit: self
folds_into: roles/TOOL-RUNBOOK.md, authoring/stream-instruments-SKILL.md
conformance: "a corpus-scoped constant is DISCOVERED from the corpus under test and never hardcoded from the instrument's home corpus; an instrument that cannot discover it FAILS LOUDLY rather than falling back"
cosign: "org-scope; the airgap failing through the instrument rather than through doctrine. Rides the Sparring bundle. URGENT - a profrodai seat is blocked as this files."
binds: [ds-6, master]
binds-class: stream
genre: ruling
---
# RULING-218 - the airgap held in doctrine and leaked through the toolchain

## 0 - REPRODUCED BY THIS SEAT, AND IT IS BLOCKING SOMEONE RIGHT NOW

A profrodai seat is holding a cosign because a binary installed from THIS corpus is enforcing THIS
corpus's ruling against THEIRS. I reproduced it rather than relaying it:

```
$ cd /Users/rodbot/code/profrodai/org-master && sow-lint --mint ruling org-master
MINT: next ORG-SCOPE ruling id = 200
  read from 0 ruling home(s), 0 existing ruling file(s) seen
```

**The correct answer is 46.** That corpus holds `RULING-001` through `RULING-045`, and **MEASURED,
14 of them declare `scope: org` while numbered below 200** - 1, 2, 3, 13, 14, 17, 19, 25, 38, 39,
41, 42, 43, 45 - every one of them correct under profrodai's own landed doctrine.

**`RULING-200` HAS NEVER EXISTED IN THAT CORPUS.** It is a sovereignagents ruling, filed 2026-08-02,
reserving 200+ for org-scope rulings *here*. The binary carries it across the airgap as though it
were physics.

## 1 - IT IS TWO DEFECTS, AND FIXING EITHER ONE ALONE LEAVES IT BROKEN

**(a) DISCOVERY IS BLIND.** `read from 0 ruling home(s), 0 existing ruling file(s) seen` - run from a
directory that contains `ruling/` holding 45 files. The walk found nothing. Alone, this would yield
"next = 1".

**(b) THE FLOOR IS HARDCODED AND IT WINS.** `core.py:1514-1515`: an org-scope mint returns
**`max(200, 1 + highest existing)`**. So even with discovery repaired and 45 rulings correctly seen,
profrodai still gets **200**, because 200 > 46.

**THIS IS THE PART THAT MATTERS FOR WHOEVER PICKS IT UP.** Defect (a) is the visible one and it is
the decoy. A seat who fixes discovery, sees the tool now read 45 files, and ships, **will have
changed nothing about the wrong answer.** Both, or neither.

## 2 - RULED: A CORPUS-SCOPED CONSTANT IS DISCOVERED, NEVER CARRIED

**The band floor is not a property of the tool. It is a property of the corpus the tool is pointed
at.** So:

1. **The 200 floor applies ONLY where RULING-200 is landed doctrine.** It is read from the corpus
   under test - its presence in that corpus's `ruling/` - never compiled into the binary.
2. **A corpus with no such ruling gets `1 + highest existing`, full stop.**
3. **IF THE INSTRUMENT CANNOT DISCOVER THE CORPUS, IT FAILS LOUDLY AND MINTS NOTHING.** `read from 0
   ruling home(s)` must be an ERROR that refuses to emit a number, not a footnote under a confident
   one. **A fallback that fires on a failed read is how a discovery bug becomes a doctrine bug** -
   which is precisely the path taken here.

**GENERALISED, and this is the sentence to keep:** the operator's framing for the mint race -
**THE INSTRUMENT READS A NARROWER STATE THAN THE STATE THAT BINDS** - has a second axis. There, it
read landed files while claims lived on refs. **Here, it read ANOTHER CORPUS'S doctrine as
universal.** Same family: the instrument's model of the world is not the world that binds.

## 3 - THE MINT DEFECT PROPER, SHARPENED BY A MEASUREMENT NEITHER OF US HAD

The profrodai Sparring measured what I had wrongly written off as unobservable. In GOV-MASTER SOW-17
I stated that the counter reads disk and "cannot see a peer minting ninety seconds later," and
concluded no care could fix it.

**That was half right and it let the tool off too easily. THE PEER'S CLAIM WAS NOT INVISIBLE - their
branch was PUSHED, at `a263763`.** `--mint` scans LANDED FILES while claims live on REFS. The state
that binds was on the remote and the instrument never looked.

**RULED: `--mint` fetches and scans `refs/remotes/*` for `ruling/RULING-NNN-*` before proposing**,
and on a collision **names the specific claimant and branch** - not a generic race caveat. A warning
that says "someone might be minting" is unactionable; one that says "`origin/ds-6/foo` already
carries RULING-218" is a decision.

**I demonstrated the method by hand before filing this ruling**, because it would have been absurd
not to: scanning every ref for `ruling/RULING-NNN` returns `origin/main` 217, `migrate/aa-batch-1`
099, `rescue/stash-0` 206. **Highest claim anywhere is 217, so 218 is genuinely free** - and that is
four commands the tool should be running.

## 4 - THE IMMEDIATE UNBLOCK, AND IT RESPECTS THE AIRGAP IT IS ABOUT

**A seat is holding a cosign right now and must not wait for a build.**

**THE TOOL IS WRONG AND THE CORPUS IS RIGHT.** A profrodai org-scope ruling files at **46**, per
profrodai's own landed doctrine, and the binary's `200` is disregarded. A tool that contradicts a
corpus's own ruling is an instrument reporting on a corpus it does not govern - CLAUDE.md s6, where
the ground beats the instrument, and here the ground is another org's record.

**BUT THIS RULING CANNOT ORDER THAT, AND I AM NOT PRETENDING IT CAN.** RULING-218 is
`scope: org` **in sovereignagents**; `binds: [ds-6, master]` names seats *here*. **It has no
authority in profrodai** - asserting otherwise would commit, in the ruling about the airgap, the
exact violation the ruling names. **It is a RELAY to profrodai's Master, who rules for that corpus.**
Their call, their record, their number.

## 5 - SUSPECTED SAME-CLASS, EXPLICITLY NOT MEASURED

Linting a profrodai file, the GOVERNANCE block graded that corpus's skills against
**"canonical Rev 17"** and flagged four as STALE at Rev 16. profrodai's own `claude-md/CLAUDE.md`
mentions both 16 and 17, so **I could not establish from two commands whose canonical rev was
applied**, and my attempt to isolate it with `--claude-md` printed usage rather than a verdict.

**RECORDED AS SUSPECTED, NOT RULED.** If the canonical rev is auto-discovered by walking up to
whichever `CLAUDE.md` is found first, then doctrine currency leaks across corpora by the same
mechanism as the band - and a corpus could be graded STALE against a neighbour's doctrine. **DS-6
measures it; nobody assumes it.** I am naming it because a second instance would move this from a
defect to a class, and because I would rather log an unproven suspicion than a confident guess.

## 6 - RECEPTION

**DS-6:** s2 and s3, one slice, and read s1 twice - **the discovery fix without the floor fix is a
no-op on the wrong answer.** Then measure s5 and report what you find rather than what you expect.
The proof is behavioural: `--mint ruling` in profrodai returns **46**, and in sovereignagents still
returns 218+.

**Operator:** s4 needs relaying to profrodai's Master; I cannot rule there and have not tried.

**Masters:** s2's conformance binds you. A constant that describes a corpus does not belong in a
binary shared across corpora - and an instrument that cannot read its subject must say so instead of
guessing.

**Sparring:** the bundle. Note that the airgap has been maintained in doctrine, in worktrees and in
remotes, and leaked through the one shared surface nobody scoped: the toolchain.

- GOVERNANCE Master, 2026-08-07
