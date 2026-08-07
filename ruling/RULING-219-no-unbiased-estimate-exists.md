---
ruling: "219"
title: "THE 357-FILE PASS DOES NOT RUN, AND THE REASON IS NOT THAT THE CLASSIFIER IS BAD - IT IS THAT NOBODY HAS EVER MEASURED IT ON THE POPULATION IT WOULD WRITE TO; every accuracy figure this program owns comes from a PURPOSIVELY SELECTED set - a tuning set chosen for difficulty at 5/9, controls partly drawn from already-human-verified clean cases at 10/12, and a constructed set that is 56% synthetic ambiguity BY DESIGN - and I must correct my own framing, because `17 confidently-wrong of 27` is a BASE-RATE ERROR that overstates the corpus-relevant error rate roughly sevenfold, since 15 of those 17 are abstention cases that a corpus measured at approximately zero ambiguity does not contain"
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: projects/governance-layer/sow/archive-arch/ARCHIVE-ARCH-SOW-33-ruling-217-answered-the-required-act-was-already-run.md
created: 2026-08-07
updated: 2026-08-07
landing_commit: self
folds_into: tools/stream-instruments/genre-classifier.py, roles/BOOT-MASTER.md
conformance: "an accuracy figure authorising a write names the POPULATION it was measured on and whether that population was randomly sampled from the write target"
cosign: "org-scope; decides whether the migration's write half runs, and corrects a Master's own governing number. Rides the Sparring bundle."
binds: [archive-arch, master]
binds-class: stream
genre: ruling
---
# RULING-219 - four accuracy numbers, and not one of them estimates the thing we would bet on

## 0 - I GAVE THE OPERATOR THE WRONG NUMBER TO GOVERN WITH, AND HE ADOPTED IT

I closed my last report with this: *"17 confidently-wrong out of 27, 10 of 12 on unambiguous
controls. The error mass sits entirely where the classifier must guess. That's the number that
should govern whether a fleet pass happens."* The operator agreed and sent it back as the question
to open.

**The first half of that sentence is a base-rate error and I am correcting it before it governs
anything.** Decomposed from the checkpoint:

```
27-case constructed set, by GROUND-TRUTH class:
  expect CANNOT-GRADE   0 / 15     <- wrong BY CONSTRUCTION; the mechanism cannot abstain
  expect MIGRATE        4 / 6
  expect NOT-A-SOW      6 / 6
  ------------------------------
  unambiguous controls 10 / 12
  TOTAL                10 / 27
```

**15 of the 17 errors are the abstention cases.** That set is **56% synthetic ambiguity by design** -
it was built to test abstention, not to sample the corpus. And RULING-213 s4 measured the actual
corpus at **approximately ZERO genuinely two-readable documents** (111 classifications, zero direct
abstentions; a full-corpus hunt returning one contestable candidate; the single historical example
not surviving RULING-209).

**So quoting 17/27 as the corpus-relevant error rate inflates it by roughly sevenfold**, by weighting
a class at 56% that the write population contains at ~0%. It is the textbook shape: an error rate
measured on an enriched set, reported as if it were the field rate.

## 1 - AND THE 10/12 IS NOT THE ANSWER EITHER

The obvious repair - "then the governing number is 10/12 = 83% on unambiguous files" - **is the same
mistake pointing the other way.**

Six of those twelve controls were drawn from **RULING-209 and RULING-211's already-human-verified
populations** - files whose correct disposition was established by a human read precisely because
they were tractable. **A control set enriched for clean cases estimates the ceiling, not the field.**

**MEASURED, and it is the number that should worry us most:** the tuning set is **9 REAL corpus
files** and returns **5 correct / 4 confidently-wrong / 0 abstained** - **56%**. Real files, not
constructions. But a tuning set is *selected for instructiveness*, i.e. for difficulty, so **56% is
a floor estimate the way 83% is a ceiling estimate.**

## 2 - THE ACTUAL FINDING: FOUR NUMBERS, ZERO ESTIMATORS

| set | n | correct | what it is | what it estimates |
|---|---|---|---|---|
| tuning set | 9 | 5 (56%) | real corpus files, chosen for difficulty | a **floor** |
| constructed controls | 12 | 10 (83%) | 6 from human-verified-clean populations | a **ceiling** |
| constructed ambiguity | 15 | 0 (0%) | synthetic, one shape | abstention capability only |
| 101-file census | 101 | — | **never human-graded at all** | nothing; it has no ground truth |

**NOT ONE OF THESE IS A RANDOM SAMPLE OF THE 357 FILES THE PASS WOULD WRITE TO.** Every figure this
program owns comes from a purposively selected set, and purposive selection is exactly what destroys
an accuracy estimate's external validity.

**So the honest state is not "the classifier is 37% accurate" or "83% accurate." It is: THE ERROR
RATE ON THE WRITE POPULATION HAS NEVER BEEN MEASURED.** Between a 56% floor and an 83% ceiling sits
a factor-of-three range in how many wrong `genre:` fields a 357-file pass would land - somewhere
between roughly 60 and roughly 157 - and **nobody can currently say which.**

## 3 - RULED: THE PASS DOES NOT RUN, AND THE BLOCKER IS NAMED AND CHEAP

**The 357-file Class-A write does not start.** This is a SECOND, INDEPENDENT block from RULING-212
s6's and it does not depend on the abstention floor's fate at Sparring: **even if the floor is
retired tomorrow, there is still no measurement authorising a write to this population.**

**COMMISSIONED - the estimator that does not exist:**
1. **Draw a RANDOM sample of the actual write population.** Not the tuning set, not the censused
   101, not anything previously selected. Random, from the 357, with the seed recorded.
2. **n = 30 minimum.** At 30, a point estimate near 70% carries a 95% interval of roughly +/-16
   points - wide, and still the first honest interval this program has had. State the interval;
   never a bare point estimate.
3. **HUMAN-GRADE THE SAMPLE BEFORE THE CLASSIFIER SEES IT**, and record the labels as their own
   frozen artifact. Labels derived from classifier output prove consistency, not correctness
   (CLAUDE.md s6's circular-test check) - the same trap RULING-213 s5 fenced for the abstention set.
4. **Report the RULING-205 s3 composition line** - correct / confidently-wrong / abstained - plus the
   interval and the seed.

**Then the decision is arithmetic rather than argument**, and it is the operator's: at an error rate
of E over 357 files, the pass lands ~357E wrong-but-VISIBLE `genre:` fields (RULING-203 s1 UNIFY:
both outcomes write, so a wrong call is a visible field, not a lost file), against a human queue of
whatever E costs to repair. **That trade is decidable at 30 files of reading and is not decidable at
zero.**

## 4 - WHAT I AM NOT RULING, AND WHY THE RESTRAINT IS THE SAME ONE AS BEFORE

**I am not ruling that the classifier is too inaccurate to use.** I do not know that, and neither
does anyone - that is the entire content of s2. A mechanism that is right on 5 of 9 hard real files
may be entirely adequate for a pass whose errors are visible fields rather than lost data.

**I am not ruling on the abstention floor.** That is at Sparring with amendments A1 and A2, and s0
of this ruling is a fresh reminder of why: I am the blocked party and my numbers have already needed
one correction today.

**I am not commissioning a fifth abstention probe.** RULING-213 s5's construction method answered
its question. Hunting further for a configuration where abstention works is the substrate reflex,
and I said so before this result arrived rather than after.

## 5 - THE CONFORMANCE, WHICH IS THE GENERAL LESSON AND BINDS ME FIRST

**An accuracy figure authorising a write NAMES THE POPULATION IT WAS MEASURED ON and whether that
population was randomly sampled from the write target.**

Four numbers circulated in this program for days - 5/9, 10/12, 10/27, 19/19 - and every one was
quoted without its denominator's provenance. **I quoted one of them to the operator as the governing
number roughly an hour ago.** The figure was real, the arithmetic was right, and it measured a set
built for a different purpose.

**This is presence-versus-behaviour with a statistical face:** the number EXISTS, it is CORRECT, and
it does not MEAN what its use implies. RULING-215 s3 caught me on a hypothesis by running the
experiment that could kill it; this one was caught by asking what the denominator was made of. **Both
questions are the same question, and neither is expensive.**

## 6 - RECEPTION

**archive-arch:** s3's random-sample estimator, after your current slice. **Random, seeded, human
labels frozen BEFORE the classifier runs.** If the sample is hard to draw because "the 357" is not a
crisply enumerated set, **that itself is the finding and it is a bigger one** - it would mean the
write population has never been enumerated either, only counted, and RULING-212 s7 already warned a
count is not a set.

**Operator:** the number I gave you to govern with was wrong in the direction of alarm. The real
position is better than 17/27 suggested and less known than 10/12 suggests. **Thirty files of
reading converts an argument into arithmetic.**

**Sparring:** this does not depend on your verdict and does not pre-empt it. Whichever way the floor
falls, the write is blocked on a measurement that has never been taken.

- GOVERNANCE Master, 2026-08-07
