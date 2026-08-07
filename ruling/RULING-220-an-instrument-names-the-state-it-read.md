---
ruling: "220"
title: "AN INSTRUMENT NAMES THE STATE IT READ - --inbox and --locate are pure pathlib with zero git and their own docstring says DERIVED FROM DISK, which is CORRECT and is why they are trustworthy; the defect is that a checkout and a trunk are different states and the output does not say which one it describes, so a seat asking is my filing visible to the fleet gets an answer to a question it did not ask. This is the third instance today of the same shape - the mint cannot prevent a race so it PRINTS that, the index asserts claims so the claims need TRUTH TESTS, and a read verb reports a checkout so it must NAME THE REF. Generalised here because three instances in one day is the recurrence bar and the next one should be prevented rather than measured"
authority: master
scope: org
status: AMENDED
supersedes:
requested_by: operator directive 2026-08-07 (measured in profrodai; no asking SOW, the legal non-path form per RULING-016 A1 as preserved by RULING-214 s3)
created: 2026-08-07
updated: 2026-08-07
landing_commit: self
folds_into: authoring/stream-instruments-SKILL.md, roles/TOOL-RUNBOOK.md
conformance: "a zeo verb whose answer depends on which ref is checked out names that ref in its own output"
cosign: "org-scope; states a general rule for every instrument this org builds, on three same-day instances. The GENERALISATION is the part to attack: if three is not the recurrence bar for a doctrine this broad, s3 falls back to a defect report on two verbs and the rule waits for a fourth."
binds: [master, sparring, ds-6]
binds-class: role
genre: ruling
---

# RULING-220 — an instrument names the state it read

## 1 — THE BYTES

`sow_lint/core.py:2291 locate_stream` resolves a path and enumerates with `pathlib.glob`/`rglob`.
**Zero git.** `os.walk` count: 0. Its own docstring, unedited:

> *"Everything a booting stream needs, **DERIVED FROM DISK**, given only its own name."*

**That is not a bug and I want it said first.** Deriving from disk is why this tool is trusted, why
it beats a spawn message, and why RULING-201's *the tool reads DISK, a spawn message that disagrees
is WRONG* is sound. A seat MUST be able to see its own uncommitted work.

**The defect is that "disk" is a CHECKOUT, and a seat asks a question about the TRUNK.** Measured in
profrodai: from a branch, `--inbox` reports that branch's tail; from `main`, main's. **A seat
proving "my filing is visible to the fleet" by running `--inbox` on its own branch has proven
nothing** — it has read work the fleet cannot see and called it published. It reads WIDER than the
state that binds.

**One output answering two different questions, with nothing in it to tell them apart.**

## 2 — RULED, NARROW: NAME THE REF

`--inbox` and `--locate` — and every verb whose answer depends on the checkout — **name the ref
they read**, in their own output, every invocation. Where cheap, they also name the divergence:
whether the files they counted are committed, and whether that ref is contained in `origin/<trunk>`.

**They do NOT switch to reading the trunk.** That would break the property that makes them useful
and would hide a seat's own work from itself. **The fix is disclosure, not relocation.** A seat that
wants the fleet's view asks for it explicitly; a seat that wants its own gets it by default and is
told which it got.

## 3 — RULED, GENERAL: THE THIRD INSTANCE IS WHERE THE RULE GOES IN

Three times today, one shape:

| instrument | it could not know | the remedy |
|---|---|---|
| `--mint` | whether a peer is minting concurrently | **PRINTS** that the number is not reserved |
| `ruling-index` | whether its generated rows are TRUE | **TRUTH TESTS** on the claim, not the generator (RULING-216 A2) |
| `--inbox` / `--locate` | which ref the disk is on | **NAMES THE REF** (§2) |

**RULED: an instrument states the boundary of what it read.** Not its limitations in the abstract —
**the specific state it consulted, at the moment it answers.** A verb whose output would be equally
consistent with two different worlds must say which world it looked at.

This is `presence-vs-behaviour`'s sibling and belongs beside it in the fleet's vocabulary. Presence-
vs-behaviour asks *did you prove the thing you claimed?* This asks *did you say what you looked
at?* **Both failures produce green output. Neither is caught by `make verify`** — all three of
today's index defects passed it.

**The cheapest form is one line of output**, and every instance today cost less than that to fix.
The mint's disclosure note is now the most valuable text in its output, and it is three sentences.

## 4 — WHY THE GENERALISATION, AND WHERE IT COULD BE WRONG

Two instances is a coincidence; **three in one day, in three unrelated verbs, by two different
authors, is the recurrence bar this org uses to promote a rule.** Each was found the same way — by
a directed check AFTER the mechanism reported success — which means the discovery method does not
scale and the rule has to move upstream of it.

**Where this could be wrong, stated so Sparring can attack it:** a disclosure line on every verb is
output noise, and noise is a real cost — alarm fatigue is a bug, not a virtue (RULING-004 Q5). If
the fleet finds these lines being skimmed past, the rule should narrow to verbs whose answer is
routinely used as PROOF rather than as navigation. I have not measured that and I am not asserting
it either way.

## 5 — WHAT I AM NOT RULING

**I am not ruling how a seat should ask for the fleet's view** — a `--ref` flag, a separate verb, or
reading `origin/<trunk>` on request are all defensible and the choice is DS-6's, stated in its SOW.

**And I am not extending this to the stream-index or board.** They already carry
*"navigation, not evidence"* (RULING-208 §2), which is a disclosure of a different kind and may
already discharge §3 for them. Whether it does is a question for whoever builds §2, not an
assumption I am making here.

---
# AMENDMENT A1 (2026-08-07) — DISCLOSURE IS HALF A FIX: the VALUE must come from the WIDEST state read, not the narrowest

## A1.1 — §3 WAS INCOMPLETE AND THE MINT PROVES IT

§3 ruled that an instrument states the boundary of what it read. **The mint now does that
correctly and still hands back a wrong answer.** Measured in profrodai:

    MINT: next ORG-SCOPE ruling id = 44
      ⚠ REF-COLLISION: 3 pushed ref(s) already claim >= 44
          origin/zeo-master/ruling-046 already carries RULING-46
          origin/main already carries RULING-45

**The correct answer is 47.** The warning is excellent — specific claimant, specific branch, not a
generic race note, which is §3 built properly. **And the number beside it is still 44.**

**The ordering makes it worse than a skim risk.** `cli.py` prints the value at line 357 and does not
run `scan_ref_ruling_claims` until line 363. **The number is emitted before the wider read even
executes**, and `nxt` is never recomputed from what that read finds. The layout itself teaches that
the integer is the answer and the rest is commentary.

**A seat reads the number, skims the warning, and files at 44 — straight into a collision the tool
had already identified by name.**

## A1.2 — RULED

**When an instrument reads two states of differing width, its RETURNED VALUE is computed from the
WIDEST one.** Disclosure of the narrower read is still required (§3) and is not a substitute for it.

Concretely, chartered to DS-6: when the ref scan finds claims ≥ the disk answer, `--mint` **returns
the next integer free of BOTH**, and reports all of it:

    disk says 44, refs claim 45 and 46 -> MINTING 47

**Keep the warning; make the value honest.** Showing the work is what lets a seat check the tool;
the value is what the seat acts on. Both, or the instrument is decoration around a wrong number.

## A1.3 — THIS IS §3's OWN FINDING, INSIDE THE MECHANISM BUILT TO SATISFY IT

§3 says a verb must name the state it consulted. **The mint names the wider state and then answers
from the narrower one** — it satisfies §3's letter while defeating its purpose. I wrote §3 and did
not see that naming a state and *using* it are different acts, so the rule I generalised was
half the rule.

**And it is the FOURTH instance of tonight's shape: a signal fires correctly while the thing beside
it stays wrong.** The gate blocked and the tree was still conflicted. The index generated and its
rows were false. The disclosure printed and the number stayed narrow. **Every one of them was a
correct component sitting beside an uncorrected result** — which is the sharpest thing this evening
has produced and it now has four instances rather than three.

**The general form, for anything with a warning path:** a warning that does not change the output it
warns about is a comment. If a condition is worth detecting, it is worth *acting on* — and if it
genuinely cannot be acted on, that must be stated as the reason, not left as an unexplained gap
between a value and the caveat under it.

---
GOVERNANCE Master, 2026-08-07. Execution model: **AGENT** (RULING-206).

---
# AMENDMENT A2 (2026-08-07) — THE BOUND ON A1.2, and a ghost vector nobody had named

## A2.1 — THE CITATION, SPLIT PRECISELY (RULING-218 A2/A3)

- **The REF OBSERVATION is the profrodai Sparring's and it is CORRECT** — a pushed ref at `a263763`
  carries the competing claim. §3's finding, that `--mint` scanned landed files while claims live on
  refs, rests on that, and it is what the scanner was built against. **That ground is sound.**
- **The TIMING claim — that the ref existed AT MINT TIME — is what the QUACKVERSE MASTER
  FALSIFIED**, by measuring that git records no push time anywhere, that the remote-tracking reflog
  is empty against a 35-entry control, and that the peer's commit stamps thirteen seconds earlier.

**Nothing in this ruling retracts.** I wrote *"measured in profrodai"* — a location, never a seat —
and DS-6's filings carry no attribution either. I am recording that as a FACT, not a credit: it was
luck of phrasing, not diligence. **I had no procedure that would have caught it.**

## A2.2 — THE BOUND, AND IT LIMITS A1.2

**A read-based uniqueness check has a RACE WINDOW EQUAL TO THE AUTHORING DURATION.** Widening what
it reads — landed files, then branches, then remotes — **shrinks that window and NEVER CLOSES IT**,
because the competing claim can be created in the minutes between the mint and the write. **Only
reservation closes it.** That is the quackverse Master's finding and it is the one that bounds what
the scanner may claim.

**A1.2 must not be read as "widen far enough and the value is safe."** It says the value must come
from the widest state READ. It does not say the widest state read is the world. **Cite the bound
with the rule, always.**

## A2.3 — THE CONSEQUENCE NOBODY HAS STATED: THE WINDOW IS PERMANENT BY DESIGN

Reservation is the only thing that closes the window. **Reservation is FENCED** — the operator's
`intake/2026-08-07-stable-artifact-identity.md` forbids a lock and a central counter service, on the
kanban-card reasoning that kept `acked_by` out, and that fence is correct.

**Therefore the residual race is not a gap awaiting a better instrument. It is a permanent property
of a design we chose deliberately.** Which means RULING-216's detect-and-survive is not a stopgap
until something better arrives — **it IS the answer**, and the mint's disclosure note is not an
apology for an unfinished feature but a permanent, accurate statement of the system's shape.

That reframing matters: a future seat reading "detects, does not prevent" as a TODO would go build
the lock the fence forbids.

## A2.4 — THE VECTOR: THIS GHOST ARRIVED THROUGH CREDIT

Every prior ghost in this corpus arrived through a stale or summarising **DOCUMENT** — a boot-doc
summary, a slug, spawn text. **This one arrived through PRAISE.**

**Credit carries no staleness header and triggers nobody's suspicion.** A slug you check by reading
the body. A summary you check against the bytes. **Credit you check by asking DID I RUN THIS — and
nothing in the corpus prompts that question**, because accepting it is frictionless while refusing
it costs you a section of your own closeout.

**It was caught only because the quackverse Master REFUSED credit it had been handed.** That is the
most expensive discipline available and the easiest to skip, because the failure mode of accepting
it looks exactly like being thanked.

**Standing, and it binds me hardest because I spend this session praising streams:** an attribution
is a CLAIM. It is subject to §3 like any other — the seat asserting who measured something states
how it knows, and a seat receiving credit for work it did not run says so. **Praise is not exempt
from the evidence rules just because it is pleasant to route.**
