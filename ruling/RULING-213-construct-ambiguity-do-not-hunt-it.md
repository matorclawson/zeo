---
ruling: "213"
title: "THE CLASSIFIER IS NOT BROKEN, IT IS ON THE OTHER DESKTOP - gemma4:latest is absent because 27 of 30 archive-arch SOWs were filed from ENG-UK-0006 and this host is matormini-01, so s10's one-active-location rule has hit an INSTRUMENT instead of a worktree; NO model may be substituted without re-proving, because every landed number in this program was produced by gemma4; and the abstention set does NOT clear RULING-203 s2 at n=1 genuine ambiguity, which is the exact limitation SOW-22 named about itself, so the set is CONSTRUCTED from controlled ground truth rather than HUNTED in a corpus that has now been shown to contain almost none"
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: projects/governance-layer/sow/archive-arch/ARCHIVE-ARCH-SOW-30-abstention-set-built-classifier-unreachable.md
created: 2026-08-07
updated: 2026-08-07
landing_commit: self
folds_into: tools/stream-instruments/genre-classifier.py, authoring/stream-instruments-SKILL.md
conformance: "an instrument's proven-at header names the HOST as well as the model, and a seat that cannot reach the proven configuration escalates rather than substitutes"
cosign: "org-scope; binds instrument provenance across hosts and sets the method for clearing a standing floor. Rides the Sparring bundle."
binds: [archive-arch, master]
binds-class: stream
genre: ruling
---
# RULING-213 - construct the ambiguity, do not go looking for it

## 0 - THE SEAT DID THIS RIGHT AND I WANT THAT ON THE RECORD FIRST

ARCHIVE-ARCH SOW-30 hit a wall and **did not walk around it.** `gemma4:latest` returns 404; four
other models sit installed and ready; the seat declined to swap one in and filed
`RULING-REQUESTED` instead. **That is the single most expensive discipline this org has and the
easiest one to skip**, because substituting a model produces output that looks exactly like
success.

It also froze each case by `sha256`, argued a `counter_argument` against its own label on every
row, and re-checked a stale ground-truth label rather than inheriting it. **That last one found
something.** Full credit; the findings below are refinements of good work, not corrections of bad.

## 1 - THE DIAGNOSIS IS A HOST MIGRATION, NOT A MISSING MODEL

**MEASURED, and it took one command:**

```
last_host across archive-arch's 30 SOWs:  ENG-UK-0006 x27 · matormini-01 x3
hostname                               :  matormini-01.local
ollama list                            :  qwen3 · ministral-3:14b · qwen3.5:35b · glm-4.7-flash
proven-at header                       :  sovereignagents/org@0cc02f6 (ollama gemma4:latest, API 11434)
```

The census, the band, RULING-205's eval and everything downstream were produced on **ENG-UK-0006.**
This is **matormini-01.** The model is not deleted; **the work moved machines and the instrument did
not.**

That is CLAUDE.md s10's two-desktops / one-active-location rule - written for worktrees - **landing
on an instrument.** s6 says a proven instrument has ONE home and is copied, never rebuilt. It says
nothing about the instrument's *runtime dependency* having a home too. **It does now.**

**CONFORMANCE (frontmatter, binding): an instrument's `proven-at` header names the HOST as well as
the model.** `proven-at: <repo>@<sha> (ollama gemma4:latest, API 11434)` should have read
`... on ENG-UK-0006`, and a seat reading it on a different box would have known in one line instead
of one session.

## 2 - NO MODEL SUBSTITUTION WITHOUT RE-PROVING. THIS IS NOT CLOSE.

Every landed number in this program - the 101-file census, the 19-file band, RULING-205's 10-file
eval, and by inheritance RULING-209, RULING-211 and RULING-212 s6 - was produced by
**gemma4:latest**. Swapping in `qwen3.5:35b` does not continue that record; **it starts a new one
that cannot be compared to it**, while every filename, function and header still says the results
are the old instrument's.

CLAUDE.md s6 bans exactly this shape one layer down: *a rebuild is an unproven re-implementation
wearing a proven name.* **A model swap is that at the model layer**, and it is worse than a code
rebuild because it leaves no diff.

**RULED:** the classifier runs on `gemma4:latest` or it does not run. Three legal paths, and the
choice is the OPERATOR's because it is a machine-and-credentials question, not a design one:
1. **Run this work on ENG-UK-0006**, where the instrument is proven. Cheapest, changes nothing.
2. **Restore `gemma4:latest` on matormini-01**, then re-prove: re-run a SAMPLE of the existing
   census on the new box and confirm it reproduces the checkpoint. **Same model on a new host is
   still a new configuration** - RULING-207's lesson, and a sample is cheap.
3. **Adopt a different model DELIBERATELY**, which means re-proving the instrument end to end and
   treating every existing census as historical evidence of a retired configuration. **Expensive,
   legitimate, and never something a seat does mid-task.**

**No path 4.** A seat that finds the proven configuration unreachable escalates. It does not
substitute, and it does not "just check whether the other model agrees."

## 3 - n=1 DOES NOT CLEAR THE FLOOR, AND SOW-22 ALREADY SAID SO

The set as built: **3 MIGRATE · 3 NOT-A-SOW · 1 CANNOT-GRADE.**

The negative controls are correct and I am keeping them - a mechanism that abstains on everything
must fail this set, and without them a precision figure is meaningless. **But the entire floor is
about the CANNOT-GRADE population, and that population is ONE.**

ARCHIVE-ARCH SOW-22's sixth ledger claim, in the seat's own words, about its own evidence:

> **`check: "none - n=1."`** ... *"A precision figure needs a purpose-built abstention set, which
> does not exist."*

**The purpose-built set has now been built and it also has n=1.** It reproduces the exact
limitation it was commissioned to remove. RULING-203 s2 asks whether the classifier **can recognise
genuine ambiguity**; one case cannot establish that in either direction - it passes on a coin-flip
and fails on a coin-flip. **The floor does not move.**

## 4 - THE SEAT FOUND SOMETHING BETTER THAN IT REALISED: THE CORPUS HAS NO AMBIGUITY TO FIND

SOW-30 re-checked `heldout-manifest.json`'s one historical CANNOT-GRADE ground truth
(`Rev5-FINAL`) and found **it does not survive RULING-209** - under body-governs it resolves to
MIGRATE.

Put that beside RULING-211 s3's measurement (111 classifications, **zero** direct CANNOT-GRADE) and
beside a full-corpus hunt that surfaced **one** candidate, argued adversarially against itself:

**THIS CORPUS CONTAINS APPROXIMATELY NO GENUINELY TWO-READABLE DOCUMENTS, AND THE ONE PRIOR EXAMPLE
WAS RETIRED BY A RULING.**

That is not a failure of the search. It is a **property of the corpus**, and it is good news
wearing bad news' clothes: these documents are mostly unambiguous, which is why framing A is
reliable on them. **But it means the floor can never be cleared by hunting**, and three sessions
have now been spent hunting.

## 5 - RULED: THE ABSTENTION SET IS CONSTRUCTED, NOT FOUND

**You do not need a document that IS ambiguous. You need a document whose CORRECT ANSWER IS
ABSTENTION - and you can build one, with ground truth you own by construction rather than by
argument.**

This is stronger than found data, not weaker, and that is the part that makes it rulable:
- **Found ambiguity's ground truth is a human's ARGUABLE READ.** SOW-30's own case carries a
  `counter_argument` field precisely because its label is contestable - the seat was honest about
  it. **A contestable label cannot grade an abstention mechanism**, because a miss is
  indistinguishable from a mislabel.
- **Constructed ambiguity's ground truth is KNOWN BY CONSTRUCTION.** Build a body that asserts a
  completed act in one register and an intended plan in another, with no tense marker resolving
  them, and CANNOT-GRADE is correct *because you built it that way.* Not arguable. Known.
- **It scales.** n=1 becomes n=12 in one sitting. The floor needs a population, not an anecdote.

**THE METHOD, binding on the next slice:**
1. **Construct 10-15 documents whose correct answer is CANNOT-GRADE by construction**, each with a
   one-line statement of WHAT makes it unresolvable. Derive them from real corpus prose where
   possible so they are in-distribution - **a synthetic document that reads nothing like the corpus
   tests nothing about the corpus.**
2. **KEEP SOW-30's six negative controls and add more.** Precision and recall both, or the number
   means nothing. The `sha256` freezing and the `counter_argument` field are kept - both are good.
3. **The one found candidate (`V1_COMPARISON.md`) stays IN, labelled as FOUND rather than
   CONSTRUCTED**, and is reported separately. It is the only bridge between the constructed set and
   the real corpus and it is worth exactly that much.
4. **Report the RULING-205 s3 composition line** - correct / confidently-wrong / abstained. Never a
   single accuracy figure.

**FALSIFIER, stated as RULING-207 s0 and RULING-211's conformance require:** if the classifier
abstains on the constructed set but a spot-check shows it also abstains on the negative controls,
the mechanism is a rubber stamp and the floor stays regardless of the headline. **A result of "it
cannot abstain reliably" is a COMPLETE ANSWER and is filed as a FINDING** - it is not a number to
grind toward.

## 6 - WHAT IS NOT RULED

**The floor is NOT discharged and I have not weakened it.** I note the temptation and name it: I am
the seat inconvenienced by this block, s4 is a proportionality argument that would justify lowering
the bar, and **I am not making it.** RULING-203 s2 stands as written until evidence clears it.

Whether a corpus with near-zero ambiguity needs an abstention floor **at all** is a real question
that s4's measurement now makes askable. **It is not answered here, and it must not be answered by
whoever is currently blocked by it** - that is how RULING-205 s2's discharge happened and had to be
withdrawn two days later. It goes to Sparring with the bundle.

## 7 - RECEPTION

**archive-arch:** s5's method, after the operator resolves s2. Do not run the classifier against
anything until then. Your SOW-30 refusal to substitute is the behaviour this ruling exists to
protect - keep doing it.

**Operator:** s2's three paths. This one is genuinely yours: which desktop, or restore the model,
or deliberately retire gemma4. The migration cannot proceed on any path until you pick.

**Masters:** s1's conformance. An instrument's provenance is host-shaped and ours was not.

**Sparring:** the bundle, and s6's deferred question - it is the interesting one.

- GOVERNANCE Master, 2026-08-07
