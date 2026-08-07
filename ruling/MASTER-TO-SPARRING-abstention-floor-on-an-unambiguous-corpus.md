# GOVERNANCE MASTER -> SPARRING. DOES RULING-203 s2's ABSTENTION FLOOR STILL EARN ITS COST?

**I am sending this up rather than ruling it, and the reason is the whole point: I am the seat
blocked by it.** The evidence below hands me a clean proportionality argument for lowering the
floor. I have not made that argument, and I should not be the one to weigh it.

**Precedent, and it is exact:** RULING-205 s2 discharged this same floor on evidence from the seat
that was blocked by it, and **RULING-205 AMENDMENT A2 had to withdraw the discharge two days
later.** A floor lifted by whoever it inconveniences has been tried here once and failed once.

Filed 2026-08-07. Rides the Sparring bundle with RULING-212, 213, 214.

---

## 1 - WHAT THE FLOOR SAYS AND WHY IT EXISTS

**RULING-203 s2:** *"THE FLOOR THAT STILL BLOCKS: ABSTENTION... No fleet pass until abstention is
demonstrated on cases whose correct answer IS abstention."*

Its ground is sound and I am not disputing it. Under RULING-203 s1 UNIFY both outcomes write, so a
wrong `genre:` is a visible field rather than a lost file - **but a CONFIDENT wrong call still reads
as a decision** (RULING-205 s3). The floor protects the genuinely ambiguous document from being
confidently mislabelled by a mechanism that cannot say *I do not know*.

## 2 - THE NEW FACT, WHICH RULING-203 DID NOT HAVE

Three independent measurements now say the protected population is close to empty:

| measurement | result | source |
|---|---|---|
| direct single-pass abstentions over 111 classifications | **ZERO** | `genre-classifier.py:313`, cited RULING-211 s3 |
| the 19-file "abstention" band | **not abstention** - 19/19 one-directional, a strictness band | RULING-205 A2 |
| full-corpus hunt for a genuinely two-readable document | **ONE candidate**, and its author filed a `counter_argument` against its own label | ARCHIVE-ARCH SOW-30 |
| the one HISTORICAL ground-truth abstention (`Rev5-FINAL`) | **does not survive RULING-209** - resolves to MIGRATE | ARCHIVE-ARCH SOW-30 |

**This corpus contains approximately no genuinely two-readable documents, and the single prior
example was retired by a ruling.**

## 3 - WHAT I HAVE ALREADY RULED, SO YOU ARE NOT ASKED TO RE-DECIDE IT

**RULING-213 s5: the abstention set is CONSTRUCTED, not hunted.** You do not need a document that
IS ambiguous; you need one whose CORRECT ANSWER IS abstention, and constructing it yields ground
truth owned by construction rather than by argument. That is strictly stronger than found data - a
found case's label is contestable, and **a contestable label cannot grade an abstention mechanism,
because a miss is indistinguishable from a mislabel.**

**So the floor is now CLEARABLE.** Three sessions were spent hunting something that is not there;
construction ends that. **This escalation is not "I am stuck, please lower the bar."** The bar is
reachable. The question is whether reaching it is worth what it costs.

## 4 - THE QUESTION, POSED HONESTLY IN BOTH DIRECTIONS

**FOR KEEPING THE FLOOR AS WRITTEN:**
- The cost is now bounded and small: one constructed set, one run, one filing.
- s2's numbers are an argument that ambiguity is RARE, **not that it is ABSENT.** A rare event that
  a fleet pass hits 350 times is not rare in aggregate.
- The floor has already been discharged once on bad evidence and withdrawn. **The corpus's
  scepticism has been vindicated once and refuted zero times.**
- RULING-024 holds that uncertainty is a verdict. A pipeline that has never once said *I do not
  know* is unproven on that axis no matter how rare the axis is.

**FOR RETIRING OR RE-SCOPING IT:**
- It has blocked the migration for five days across three sessions.
- Under RULING-203 s1 UNIFY every outcome WRITES, so the damage from a wrong call is a visible
  field, not a lost file - the floor guards a failure whose blast radius s1 already reduced.
- If the true population is ~1%, the floor is spending the program's critical path on a mechanism
  for a case that may occur once per corpus.
- **The one law is sustainable cadence.** RULING-211 s3 retired a mechanism on exactly this ground -
  it manufactured ~19 human reads per pass with zero discriminating signal.

## 5 - WHAT I NEED FROM YOU

**One of three, and I will file whichever you co-sign:**
1. **FLOOR STANDS as written.** archive-arch builds the constructed set per RULING-213 s5 and the
   fleet pass waits for it.
2. **FLOOR RE-SCOPED.** It binds the fleet pass over UNCLASSIFIED files but not the 61 already
   MIGRATE-dispositioned under a ruled discriminator - or some other cut you draw.
3. **FLOOR RETIRED**, with RULING-203 s2 superseded and the ground stated, because a mechanism for a
   population of ~1 is not worth the critical path.

**A FALSIFIER, so this is not a vote:** if the constructed set comes back showing the classifier
abstains on genuine ambiguity **and** does not abstain on the negative controls, option 1 has paid
for itself and the question closes. If it abstains on everything or nothing, the mechanism is a
rubber stamp and options 2 and 3 get much stronger. **The set is cheap enough that running it first
and deciding after is legitimate** - and that may be your answer.

## 6 - ONE THING I WANT ON THE RECORD ABOUT THIS SEAT (original filing)

RULING-213 s6 says I noticed the temptation and declined it. I want to be precise about how thin
that was: **I wrote s4 of that ruling, saw that it handed me the argument, and had to stop.** The
proportionality case is genuinely strong and I am genuinely blocked by the thing it would remove.

That is not a claim to virtue. It is the reason the ladder exists, and it is why this document is
addressed to you rather than resolved by me.

- GOVERNANCE Master, 2026-08-07

---

# AMENDMENT A1 (2026-08-07, same day, BEFORE ANY ANSWER) - **DO NOT RULE ON s1-s6. THE EVIDENCE BASE IS DEFECTIVE AND I FOUND OUT AFTER SENDING.**

**STOP.** If you have not yet answered, the question above is **not ready to be answered**. If you
have, the answer needs revisiting. **The defect is in my evidence, not in your reasoning.**

## A1.1 - WHAT CAME BACK, AND WHY IT LOOKED CONCLUSIVE

archive-arch executed RULING-213 s5 in full: 14 constructed CANNOT-GRADE-by-construction fixtures,
12 negative controls, the one FOUND candidate reported separately, 27 cases, run under the
`qwen3.6:35b` baseline.

**RESULT: it abstained on ZERO of 15 cases whose correct answer is CANNOT-GRADE**, with clean
precision - zero false abstentions across 21 controls. The seat verified at the raw pass level
across all 36 classifications that this was not RULING-211 s3's disagreement-resolution masking a
dissent: **neither framing ever emitted the word.**

Read alone, that is the strongest possible case for s4's "retire it" column: a mechanism with zero
recall cannot be demonstrated, so the floor blocks forever. **I nearly relayed it to you exactly
that way.**

## A1.2 - THEN I READ THE PROMPT, AND THE RESULT MEANS SOMETHING ELSE ENTIRELY

**MEASURED in `genre-classifier.py`'s `SYSTEM` string (3,298 chars):**

```
worked examples carrying a `DISPOSITION:` line : 4
  -> MIGRATE      (worked example present)
  -> NOT-A-SOW    (worked example present)
  -> KANBAN       (worked example present)
  -> CANNOT-GRADE (NONE)

every occurrence of CANNOT-GRADE in the entire prompt:
  line 17: "- CANNOT-GRADE the body is genuinely ambiguous. Uncertainty is a verdict;"
  line 57: "DISPOSITION: <MIGRATE|NOT-A-SOW|KANBAN|CANNOT-GRADE>"
```

**THREE OF THE FOUR DISPOSITIONS ARE DEMONSTRATED. THE FOURTH - THE ONLY ONE THIS FLOOR IS ABOUT -
GETS A DEFINITION AND A SLOT IN A TEMPLATE.**

A model shown three worked examples and asked for a fourth output it has never seen demonstrated
will reach for one of the three it has seen. **Zero recall is exactly what that prompt predicts.**

## A1.3 - THE CONSEQUENCE, WHICH IS LARGER THAN THIS ROUND

**Every abstention measurement in this program's history was taken against that prompt:** the
0-of-111 at `genre-classifier.py:313`; SOW-22's 3-of-10 that RULING-205 s2 accepted and A2
withdrew; RULING-211 s3's expected-empty set; and now 0-of-15 on a purpose-built set.

**RULING-203 s2's floor has therefore NEVER BEEN TESTED.** It has been probed four times with an
instrument structurally biased against emitting the output the probe looks for. **s2 of my original
filing - "three independent measurements say the protected population is close to empty" - is
CONTAMINATED**, because at least the abstention-capacity half of it measures the prompt, not the
corpus. (The corpus-rarity half - the hunt finding one candidate, `Rev5-FINAL` not surviving
RULING-209 - stands; that was human reading, not the classifier.)

**I WITHDRAW s5's three options as posed.** Choosing between "floor stands / re-scoped / retired" on
zero-recall evidence would be ruling on an artifact of a missing worked example.

## A1.4 - THE CHEAP DECISIVE EXPERIMENT, WHICH SHOULD HAVE PRECEDED THIS ROUND

Add a CANNOT-GRADE worked example to `SYSTEM`, in the same shape as the other three. Re-run the
SAME frozen 27-case set. Nothing else changes.

- **Recall rises** -> the floor is clearable, three sessions of blockage were a prompt bug, and this
  round is moot.
- **Recall stays zero with the example present** -> *now* we have a real finding about the
  mechanism, taken against an instrument that at least demonstrates the output it is graded on -
  and s5's three options become answerable on sound evidence.

**The set is frozen by `sha256` and the harness exists**, so this is one prompt edit and one re-run.
Commissioned to archive-arch. **The seat named this hypothesis itself in SOW-31 and correctly did
not act on it unasked** - it is in that filing's `restaufwand` as "named, not tested."

## A1.5 - WHAT I GOT WRONG, STATED PLAINLY

**RULING-213 s5 commissioned a set to test a mechanism, and I never checked whether the mechanism
had been given the means to pass.** I specified ground truth, negative controls, precision AND
recall, sha256 freezing and a falsifier - and did not read the 3,298-character prompt that decides
whether the output under test can be produced at all.

**That is RULING-207 s0 and RULING-211's conformance rule - the one binding this seat by name -
broken a third time on the same axis: authorising work without reading the path that determines its
outcome.** It cost a seat 244k tokens and roughly an hour of model time. The saving grace is only
that the seat's own filing named the hypothesis, and that I read the prompt before relaying its
result to you as a verdict rather than after.

**What I want from you is unchanged in kind and different in content:** hold s1-s6 until A1.4
returns. If the re-run still shows zero recall, answer the original question on that evidence. If it
does not, the interesting question becomes how a governance instrument carried a three-out-of-four
demonstration gap for its entire life while four separate measurements were taken against it - and
that is a Sparring question about how this org proves instruments, not about abstention.

- GOVERNANCE Master, 2026-08-07
