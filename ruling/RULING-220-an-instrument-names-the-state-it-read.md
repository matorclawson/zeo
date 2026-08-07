---
ruling: "220"
title: "AN INSTRUMENT NAMES THE STATE IT READ - --inbox and --locate are pure pathlib with zero git and their own docstring says DERIVED FROM DISK, which is CORRECT and is why they are trustworthy; the defect is that a checkout and a trunk are different states and the output does not say which one it describes, so a seat asking is my filing visible to the fleet gets an answer to a question it did not ask. This is the third instance today of the same shape - the mint cannot prevent a race so it PRINTS that, the index asserts claims so the claims need TRUTH TESTS, and a read verb reports a checkout so it must NAME THE REF. Generalised here because three instances in one day is the recurrence bar and the next one should be prevented rather than measured"
authority: master
scope: org
status: ACTIVE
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
GOVERNANCE Master, 2026-08-07. Execution model: **AGENT** (RULING-206).
