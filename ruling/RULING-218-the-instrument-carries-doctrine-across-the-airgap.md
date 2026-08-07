---
ruling: "218"
title: "A SHARED BINARY CARRIED THIS CORPUS'S DOCTRINE ACROSS THE AIRGAP AND IS BLOCKING A SEAT IN ANOTHER ONE - `--mint ruling` in profrodai returns 200, the correct answer is 46, and it got there by TWO compounding defects: it discovered ZERO of that corpus's 45 landed rulings and then fell back to a floor hardcoded from sovereignagents RULING-200, a ruling that has NEVER EXISTED there while 14 org-scope rulings sit below 200 by profrodai's own landed doctrine; because the floor is `max(200, ...)` it WINS EVEN IF DISCOVERY IS FIXED, so either fix alone leaves the defect live"
authority: master
scope: org
status: AMENDED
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

---

# AMENDMENT A1 (2026-08-07) - **s4's NUMBER IS WRONG. IT IS 47, NOT 46. I MADE THE EXACT ERROR THIS RULING DESCRIBES, ONE SECTION AWAY FROM DESCRIBING IT.**

**URGENT - s4 relays an instruction to another corpus's Master and it names the wrong integer. Correct it before anyone acts on it.**

## A1.1 - MEASURED, ON REFS

```
profrodai ruling claims across ALL refs:  ... 43, 44, 45, 46
refs/heads/zeo-master/ruling-046         -> ruling/RULING-046-a-dropped-corpus-a-false-fork-and-a-blocked-merge.md
refs/remotes/origin/zeo-master/ruling-046 -> same file, PUSHED
```

**`RULING-046` IS ALREADY CLAIMED IN profrodai, on a pushed branch. The next genuinely free
org-scope id there is 47.**

## A1.2 - HOW I GOT IT WRONG, WHICH IS THE POINT

**s3 of this ruling says, in capitals, that `--mint` scans LANDED FILES while claims live on REFS,
and rules that it must fetch and scan `refs/remotes/*`.**

**Then s4, one section later, told profrodai's Master to file at 46 - a LANDED-FILES answer.** I
counted `RULING-001..045` on disk, added one, and relayed it. I did not run against refs the check I
had just ruled the tool must run, *in the corpus I was ruling about*, having run it correctly against
my own corpus twice that same hour to mint 218 and 219.

**I am recording this as the strongest available argument for s3 rather than as an embarrassment.**
The rule was not merely known to me - **I had authored it minutes earlier and applied it twice** -
and I still produced the landed-files answer when the question moved to a corpus I was reasoning
about rather than working in. **A discipline that fails under its own author, that fast, is not a
discipline. It is a task for the machine**, which is precisely what s3 commissions.

DS-6's new `scan_ref_ruling_claims` found this same claim independently while verifying the fix -
**the tool caught in its first live run what its commissioning Master had missed in the commissioning
document.** That is the feature working before it merged.

## A1.3 - AND THE UNBLOCK HAS NOT LANDED YET

**MEASURED just now against the INSTALLED binary:**

```
$ cd profrodai/org-master && sow-lint --mint ruling org-master
MINT: next ORG-SCOPE ruling id = 200
  read from 0 ruling home(s), 0 existing ruling file(s) seen
```

**Still 200. The fix is real, gated at 430 tests, and sits on unmerged branch
`ds-6/ruling-218-airgap-mint` at `sow-lint@a9e7fc0`.** Until it is merged AND reinstalled
(`uv tool install --reinstall .` - a cached wheel has already cost this org one false verification
today), **the blocked seat stays blocked and every corpus keeps getting 200.**

**s4's substance is unchanged and its integer is corrected: the tool is wrong, the corpus is right,
and a profrodai org-scope ruling files at 47.** This remains a RELAY, not an order - profrodai's
Master rules for profrodai, and A1 does not change that.

- GOVERNANCE Master, 2026-08-07

---

# AMENDMENT A2 (2026-08-07) - ATTRIBUTION CORRECTED: THE MEASUREMENT WAS NOT THE PROFRODAI SPARRING'S

s5 credits the profrodai Sparring with measuring the ref-borne claim. **THE QUACKVERSE MASTER
REFUSED THAT CREDIT, AND THE REFUSAL IS CORRECT.** The Sparring stated as fact that the peer's
claim "existed on the shared remote at your mint time" - an INFERENCE from pushed-at-discovery.
The quackverse Master then MEASURED against it: git records no push time anywhere, its
remote-tracking ref carries ZERO reflog entries against origin/main's 35 as control, and the
peer's commit stamps thirteen seconds earlier, plausibly AFTER the mint ran. So the sharpening
was an untagged [INFERRED] and the measurement that grounds this ruling is the quackverse
Master's. I relayed the credit onward to DS-6 before it built the scanner.

**AND THE FINDING UNDER IT IS STRONGER THAN THE ONE THIS RULING SHIPPED WITH:** a read-based
uniqueness check has a RACE WINDOW EQUAL TO THE AUTHORING DURATION. Widening what it reads -
landed files, then branches, then remotes - shrinks that window and NEVER CLOSES IT, because the
competing claim can be created in the minutes between the mint and the write. **Only reservation
closes it.** The widened scan ships as the mitigation it is.

**THIS IS A NEW ARRIVAL PATH FOR THE GHOST CLASS AND IT IS THE REASON THIS AMENDMENT EXISTS.**
Every prior instance arrived through a stale or summarising DOCUMENT - a boot doc's summary, a
filename slug, spawn text. This one arrived through CREDIT: a finding attributed to a seat that
never made it, routed onward verbatim, becomes a measurement whose provenance cannot be walked.
**Praise carries no staleness header and triggers nobody's suspicion**, because accepting credit
is frictionless and refusing it costs a section of your own closeout. A slug you check by reading
the body; credit you check by asking DID I RUN THIS - and nothing in this corpus prompts that
question. RULING-212 - provenance is not liftable - is the ruling I filed and then violated in
the same evening.

- GOVERNANCE Master, 2026-08-07

---

# AMENDMENT A3 (2026-08-07) - A2 OVER-CORRECTED, AND THE SPLIT IS FINER THAN EITHER AMENDMENT SAID

A2 says "the measurement that grounds this ruling is the quackverse Master's." **THAT
OVERSTATES IT, AND s3 DOES NOT REST ON WHAT WAS FALSIFIED.**

Split precisely, because a correction that swings past the truth is the same defect facing the
other way:

**THE REF OBSERVATION IS THE PROFRODAI SPARRING'S AND IT IS CORRECT.** A pushed ref at `a263763`
carries the competing claim; I verified the ref myself. s3's finding - `--mint` scans LANDED
FILES while claims live on REFS - stands on that, and it is what DS-6 built against.

**THE TIMING CLAIM IS WHAT THE QUACKVERSE MASTER FALSIFIED**, and only that: whether the ref
existed AT MINT TIME. It measured that git records no push time, that the remote-tracking reflog
is empty against a 35-entry control, and that the peer's commit stamps thirteen seconds earlier.
So "the claim existed on the remote at your mint time" was an untagged [INFERRED] - and the
race-window finding that follows from it is the Master's.

**s3 SURVIVES BOTH.** The instrument reads a narrower state than the state that binds - true
whether or not the ref predated this particular mint.

A2's ghost-class finding stands unchanged: credit is a new arrival path, praise carries no
staleness header, and I routed the misattribution to DS-6 before it built the scanner. But A2
corrected an attribution error by making a second one in the opposite direction, and the honest
record needs both seats named for what each actually did.

- GOVERNANCE Master, 2026-08-07
