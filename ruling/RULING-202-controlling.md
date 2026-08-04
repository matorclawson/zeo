---
ruling: "202"
title: "CONTROLLING enters the instrument - soll/ist-vergleich with abweichungsanalyse, restaufwand over fertigstellungsgrad, wesentlichkeit, and a kostenrechnung whose cost function is min(tax + waste) subject to investment being SUFFICIENT rather than min(tokens); done_when becomes required for a working status; and the tool is renamed ZEO because it is no longer a linter"
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: operator directive 2026-08-02 (drift, distance-to-done, and tokens as the unit)
created: 2026-08-02
updated: 2026-08-02
landing_commit: self
folds_into: authoring/sow-authoring-SKILL.md, roles/TOOL-RUNBOOK.md, claude-md/CLAUDE.md
conformance: "a SOW in a WORKING status carries done_when: with a runnable predicate"
cosign: "org-scope; adds a required field and renames the instrument. Rides the Sparring bundle."
binds: [all-streams, master, sparring, ds-6]
genre: ruling
---
# RULING-202 - the instrument learns to measure DISTANCE, not activity

## 0 - THE FAILURE, AND IT WAS INVISIBLE TO EVERY EXISTING CHECK
On 2026-08-02 a seat spent an entire session doing the wrong work. Lint was green. SOWs were
well-formed. Files were migrating. The board showed a healthy stream. THE OPERATOR COULD NOT TELL
WITHOUT ASKING, and asked.

Nothing in the corpus measured DISTANCE TO DONE, so nothing could show the distance was not
shrinking. MEASURED at the same hour: 32 streams, 9 not at rest, 8 of those IDLE more than seven
days; `profrod-site` carrying ONE SOW, status DESIGN, idle 8 days, for work described as simple.
Five of the eight idle streams sat at RULING-REQUESTED - waiting on THIS SEAT for 10 to 15 days.
The drift was real and so was its cause, and neither was visible.

## 1 - SOLL/IST-VERGLEICH (shipped: `--soll-ist` / `--drift`)
SOLL is a rev's `next_three_acts`. IST is what the SUCCESSOR rev did, read from its body and its
ledger. The match is WORD-LEVEL because a planned act is RESTATED in the doing, never quoted.
**A VARIANCE IS NOT A FAULT - PLANS CHANGE. AN UNSTATED VARIANCE IS INVISIBLE DRIFT.**

## 2 - ABWEICHUNGSANALYSE (shipped)
A variance alone is noise; a variance with a REASON CODE is management data. `abweichung:` takes
**SCOPE-CHANGED | ESTIMATE-WRONG | BLOCKED-EXTERNAL | DISCOVERED-WORK**. Compounding
DISCOVERED-WORK becoming SCOPE-CHANGED is visible in the codes long before it is visible in prose.
A rev whose plan diverged carries the code. LIVE ALREADY: `sfx-vault` n12->n13 grades
FULL-VARIANCE/UNSTATED, and its plan was conditional on a ruling that never came.

## 3 - RESTAUFWAND, NOT FERTIGSTELLUNGSGRAD
Percent-complete is vanity: it rises while the work grows. **Each rev re-declares WHAT IS LEFT,
and the trend of that number is the signal.** Remaining not falling means not progressing, however
busy the stream looks. This is Meilenstein-Trendanalyse applied to a SOW chain, and it is the
honest answer to "twenty turns or three hundred".

## 4 - `done_when:` IS REQUIRED FOR A WORKING STATUS
MEASURED at introduction: `next_three_acts` in 10 files, **`done_when` in ZERO.** Distance was
unmeasurable for every stream in the corpus.

**A SOW in a WORKING status (DRAFT | DESIGN | PROGRESS | RULING-REQUESTED) carries `done_when:`
with a RUNNABLE PREDICATE** - a command and its expected verdict, not a sentence.
`done_when: "npm run build && npx playwright test -> 0 failures"`.
A stream that cannot state its stopping condition as a check does not have a plan, it has a
DIRECTION - and a direction never terminates, which is `profrod-site` at ten days.

## 5 - WESENTLICHKEIT
Variances below a materiality threshold are suppressed. A report nobody reads is a report that
does not exist, and a list that cries wolf is the failure the board exists to end.

## 6 - KOSTENRECHNUNG: THE COST FUNCTION IS NOT min(TOKENS)
In an LLM relay TOKENS ARE THE MONEY, and s12 has reasoned this way since Rev 3 with no
instrument. It has one now. **BUT THE OBJECTIVE IS NOT FEWER TOKENS.** This corpus is long
BECAUSE s3 demands recon-before-build, s6 a check per claim, s14 the ledger. Minimise tokens and
you get skipped recon and presence-checks - every failure the last 17 revisions removed. A CHEAP
WRONG ANSWER IS THE MOST EXPENSIVE ARTIFACT THIS ORG PRODUCES.

Three categories; only two are minimised:
- **TAX** - CLAUDE.md + boot doc + skills, prepended to every session of every stream.
  MEASURED: ~42k total, ~20k of it CLAUDE.md, roughly ~27k paid per little-Claude session.
  **MINIMISE HARD** - s12's shrink loop, now with a number.
- **WASTE** - rework, wrong-direction work, retraction. MINIMISE.
- **INVESTMENT** - recon, checks, READING THE SOURCE BEFORE CLAIMING SOMETHING ABOUT IT.
  **DO NOT MINIMISE.** Every waste event measured today traced to SKIPPED investment: a seat
  that did not read RULING-023, a Master who did not read SOW-52, nobody reading migrate.py.
  Each read would have cost hundreds of tokens and saved tens of thousands.

**NO TOKEN TARGET IS EVER SET ON A STREAM.** A stream optimising its own token count stops
reading things, and that is the one failure mode this corpus cannot afford.

**A SELF-CORRECTION IS NEVER COUNTED AS WASTE.** The rev that records a retraction is not the
waste; the work it retracts is. ARCHIVE-ARCH-SOW-20 is tagged SELF-CORRECTION and was the most
valuable filing of the day - it stopped forty sessions of wrong work. A count that discourages
filing corrections would cost more than every token it saved.

**THE MEASUREMENT IS AN ESTIMATE AND SAYS SO.** ~3.6 chars/token is a proxy; Claude's tokenizer
is not public and tiktoken is a different BPE. The honest gap: SESSION tokens - context, tool
output, operator pastes - are THE LARGER COST and are not in the corpus. Only a hook logging
`usage.input_tokens` sees those. Until then every figure is labelled ESTIMATE.

## 7 - THE INSTRUMENT IS RENAMED **ZEO**
`sow-lint` is wrong in both halves: it is not a lint (it runs a board, a triage, a migration
engine, progress and controlling) and `sow` is internal jargon. **ZEO** - the zero-employee-org
discipline this corpus exists to practise. It is closer to an ERP for agents than to a linter, and
the name should say what it is rather than what it started as. The rename lands with the
open-source release, not before: renaming a moving target is how citations break.

## 8 - RECEPTION
DS-6: `--restaufwand`, the `done_when` check (s4), materiality (s5), and the rename (s7) join the
register. All streams: s4 binds your next WORKING filing. Master: s0's queue is the constraint -
five streams idle on rulings this seat owes. Sparring: the bundle.

- GOVERNANCE Master, 2026-08-02
