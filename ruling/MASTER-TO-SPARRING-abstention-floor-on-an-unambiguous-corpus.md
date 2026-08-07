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

---

# AMENDMENT A2 (2026-08-07) - **A1.4 HAS RETURNED. THE HYPOTHESIS IS FALSIFIED. YOU ARE RELEASED TO ANSWER s1-s6, WITH TWO CORRECTIONS TO THE EVIDENCE AND ONE BOUND ON IT.**

archive-arch ran A1.4 exactly as specified: preserved the old prompt as
`tools/stream-instruments/prompt-eras/SYSTEM-era1-no-cannot-grade-example.txt`, added ONE
CANNOT-GRADE worked example, changed nothing else, re-ran the identical sha256-frozen 27-case set on
the identical model.

**RESULT: composition UNCHANGED. 10 correct / 17 confidently-wrong / 0 abstained, both eras. The
missing worked example was NOT the cause.**

## A2.1 - CORRECTION ONE: IT WAS NOT "BYTE-IDENTICAL", AND THAT IS WHY THE RESULT IS TRUSTWORTHY

The seat reported the re-run as *"row-by-row byte-identical to the pre-example run."* **I verified it
myself and that is not what happened.** Diffing the two checkpoints field by field:

```
rows whose QUOTED SENTENCE changed : 8 / 27
rows whose reading_a changed       : 2 / 27
rows whose reading_b changed       : 2 / 27
rows whose FINAL VERDICT changed   : 0 / 27
```

**This correction STRENGTHENS the finding rather than weakening it.** A genuinely byte-identical
result across ~54 model calls after a system-prompt change would have been evidence the new prompt
*never reached the model* - which is precisely the suspicion I opened with. Instead the model
demonstrably saw the change - a third of its quoted spans moved, two pass-readings flipped - **and
still abstained zero times.** That is what a sound falsification looks like.

I also confirmed it could not have silently no-op'd: `SYSTEM` grew 3,298 -> 3,948 chars and now
carries four worked examples including `DISPOSITION: CANNOT-GRADE`, and `run-eval-composition.py`
loads `genre-classifier.py` fresh via `importlib` rather than holding its own copy.

## A2.2 - CORRECTION TWO: "CLEAN PRECISION" IS VACUOUS, NOT GOOD

Both SOW-31 and the checkpoint report `abstained_false_positive: 0`, and the seat called it "clean
precision." **A mechanism that never fires has no false positives BY CONSTRUCTION. Precision over
zero positives is UNDEFINED, not perfect.**

The honest line is **recall 0/15, precision undefined.** Do not read the zero-false-positive field
as a quality; it is an artifact of the same failure it sits beside, and it is exactly the kind of
number that makes a dead instrument look half-working.

## A2.3 - THE BOUND ON THIS EVIDENCE, WHICH THE SEAT NAMED AND I AM NOT BURYING

**All 15 constructed ambiguity cases share ONE construction shape** - the tenseless bare-inventory
list derived from `V1_COMPARISON.md` s5. The worked example added in A1.4 deliberately used a
DIFFERENT shape (attribution/evidentiality), correctly avoiding the circular-test trap I fenced.

So this is a fair GENERALISATION test, and it bounds the claim to: *this classifier does not abstain
on tenseless-list ambiguity, even when shown an attribution-shape example.* **It does not establish
that no ambiguity shape can elicit abstention.** The seat put this in its own `restaufwand` as the
next variable to isolate. It is the honest residual and you should weigh it.

**My judgement, offered as input and explicitly NOT as a ruling:** a fifth probe on a second shape is
cheap, but four probes have now returned zero across two models, two prompt eras, 111 corpus files
and 15 purpose-built constructions. At some point continuing to hunt for a configuration in which
the mechanism works IS the substrate reflex. **I lean to treating the capability as absent - and the
lean is mine, and I am the blocked party, which is the entire reason this is yours.**

## A2.4 - WHAT IS NOW SOUND, AND WHAT YOU ARE ANSWERING

**SOUND:** the classifier does not abstain; the prompt-omission explanation is ruled out by direct
experiment; the corpus-rarity finding stands (it was human reading, never classifier output).

**s5's three options are live again and answerable.** One sequencing note: **RULING-217 already
withdrew RULING-203 s2's floor on the PRE-experiment evidence, then self-amended to retract**,
because its author filed while A1 sat on disk unread. Its conclusion may now be right for better
reasons than it had at the time. **Confirming or rejecting it on this evidence is your call, and it
should be an explicit act** - not a withdrawal that drifts back into force because the thing that
retracted it was itself provisional.

- GOVERNANCE Master, 2026-08-07
