---
ruling: "210"
title: "THE OPEN-WORLD GENRE DEFAULT IS CORRECT AND STAYS - what is broken is that a correct SKIP is REPORTED as `no frontmatter` by a hardcoded summary label at cli.py:797, and that the `genre-unknown` WARN core.py already manufactures is DISCARDED and never printed, so the tool knew and did not say; 48 files across 16 genres are mislabelled including every Sparring co-sign, three payers measured it independently, and the intake OPEN board row a ratified README promises in capitals does not exist"
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: projects/governance-layer/sow/master/GOV-MASTER-SOW-14-relay-spawn-and-first-intake.md
created: 2026-08-07
updated: 2026-08-07
landing_commit: self
folds_into: intake/README.md, roles/TOOL-RUNBOOK.md
conformance: "a linter summary line names the cause of every count it prints, or prints no cause at all"
cosign: "org-scope; corrects a reporting contract every genre outside sow/ruling depends on. Rides the Sparring bundle."
binds: [ds-6]
binds-class: stream
genre: ruling
---
# RULING-210 - the instrument was not blind; its report was

## 0 - THREE PAYERS, INDEPENDENTLY, AND THE THIRD WAS THE GENRE'S OWN FIRST DAY

- **ARCHIVE-ARCH SOW-25** measured it on migrated reference files: a `genre: reference` file with
  full frontmatter "reports byte-identically to a dark file (`1 skipped (no frontmatter)`)."
- **The operator** hit it on `intake/` on 2026-08-06.
- **This seat** hit it on 2026-08-07 by self-linting the first intake it ever converted - on the
  genre's **first day of existence**, ratified that same morning by three Sparring seats.

Three payers, three surfaces, one defect. **That is well past the recurrence bar**, and the third
instance is the one that hurts: the intake genre exists to stop intent dying in a transcript, and
it went dark to the board before its first instance was 24 hours old.

**It was converted only because the operator hand-carried it into a spawn message.** Not because
the board surfaced it. The genre was a directory and a convention, not a mechanism.

## 1 - WHAT IS **NOT** BROKEN, AND IT MUST NOT BE "FIXED"

**THE OPEN-WORLD DEFAULT AT `core.py:466-479` IS CORRECT AND STAYS.** I read the code path before
ruling on it (RULING-207's conformance, binding on this seat first). It is right, and its own
comment argues the case better than I would:

> OPEN-WORLD GENRES: Master coins new ones at will - the live corpus already carries tombstone,
> session-record, escalation-memo, none of which existed when this dispatch was written. A closed
> set cannot track an open vocabulary, so the DEFAULT must be "I do not grade what I do not know",
> never "grade it as the strictest thing I do know".

That reasoning was paid for: RULING-012 (`genre: tombstone`) fell through to the SOW grader and
collected `project-backfill` + `b2-premigration` - **SOW rules applied to a ruling.** Fail closed on
the row, never guess the grader.

**NOBODY ADDS `intake` TO A CLOSED GENRE LIST TO FIX THIS.** That would trade a reporting bug for
the exact grading bug the open world exists to prevent, and it would have to be re-paid at genre 17.

## 2 - THE DEFECT IS TWO DEFECTS, AT TWO LAYERS, AND THE SECOND IS THE SERIOUS ONE

**(a) THE SUMMARY LABEL IS A HARDCODED LIE.** `cli.py:797`:

```
print(f"\n{n_pass} passed · {n_fail} failed · {n_cannot} cannot-grade · {n_skip} skipped (no frontmatter)")
```

`n_skip` aggregates **three causally different outcomes** and stamps one cause on all of them:
1. a file genuinely carrying no frontmatter;
2. a **deliberate** skip - `_SKIP_GENRES = ("learnings", "charter", "relay")` at `core.py:1270`;
3. an **open-world unknown genre** - the correct behaviour from §1.

A file with eight frontmatter fields is reported as having none. **The count is right and the
sentence is false**, which is worse than a wrong count, because a wrong count invites a recount and
a false cause closes the question.

**(b) THE DIAGNOSIS EXISTS AND IS THROWN AWAY. THIS IS THE ONE THAT MATTERS.** `core.py` does not
merely skip - it **manufactures a precise, helpful finding** and hands it back:

```
return "SKIP", [Finding(WARN, "genre-unknown",
    f"genre: {genre} has no grader - SKIPPED, not graded as a SOW. ...")]
```

**MEASURED: it never reaches a human.** `zeo intake/2026-08-07-zeo-release.md | grep -c genre-unknown`
-> **0**. The full output is the banner, a blank governance block, and the false summary line.

**THE TOOL KNEW EXACTLY WHAT HAPPENED, SAID SO IN A STRUCTURED FINDING, AND THE CLI DROPPED IT ON
THE FLOOR.** Had that WARN printed, none of the three payers would have paid - and I would not have
needed to read `core.py` to write this ruling, because the answer was already computed.

## 3 - THE DENOMINATOR: 48 FILES, 16 GENRES, INCLUDING EVERY SPARRING CO-SIGN

Measured across the corpus by `genre:` value, excluding `sow`, `ruling`, and the three deliberate
skips:

`sparring-round-answer` 12 · `round` 10 · `cosign` 9 · `memo` 3 · `tombstone` 2 · `sparring-memo` 2 ·
`sparring-cosign` 2 · `session-record` 2 · `intake` 2 · `sparring-ruling` 1 · `round-answer` 1 ·
`master-to-sparring-round` 1 · `escalation-memo` 1 = **48 FILES.**

**ELEVEN OF THOSE ARE SPARRING CO-SIGNS** (`cosign` 9 + `sparring-cosign` 2). The co-sign is the
armed half of the RULING-021 lifecycle - the gate that makes an org-scope ruling binding - and
**every single one of them reports to its author as a file with no frontmatter.**

Two of the 16 genres carry inline comments in the corpus saying the discriminator "SKIPs with a
WARN, intentional until the schema is ruled." **Those authors were told a WARN would be their
signal.** It was never printed. They were promised a diagnostic that does not render.

## 4 - THE INTAKE OPEN ROW DOES NOT EXIST

`intake/README.md`, in the RATIFIED section, in capitals: **"AN UNCONVERTED INTAKE RENDERS AS AN
OPEN BOARD ROW. Unchartered intent must be VISIBLE or the genre recreates the transcript-loss it
exists to fix."** That is one of three Sparring seats' explicit sharpenings.

**MEASURED: `zeo --triage | grep -i intake` -> ZERO ROWS**, run against a corpus holding an OPEN
intake at the time. The promise is a sentence in a README with nothing behind it.

This is the same failure as RULING-204 §1, one layer over: **BOOT-MASTER §5 said in capitals for
weeks that `requested_by` must name a real file, and it was never gated.** A rule stated in capitals
and never mechanized is not a rule, it is a hope. **An adherence failure earns a GATE or a
FRICTION-FIX, never a re-statement** - and a ratified sharpening earns a BUILD ITEM.

## 5 - WHY THIS IS RULING-204's LESSON, NOT A NEW ONE

RULING-204 §3: the ghost check *existed* and ran at lint time, and did not stop ghost eighteen,
because it was **in the wrong place to change a decision**. The content of that ruling was
placement, not detection.

Here: the `genre-unknown` diagnosis *exists* and is **in the wrong place to reach a reader.**

**A DIAGNOSTIC THAT NEVER REACHES A DECISION POINT IS THE SAME NOTHING AS NO DIAGNOSTIC.** Same
family, same week, same tool, two layers apart. That is the generalization and it is why this ruling
sits above the leak scan on the register: it is cheap, it is one file, and it is currently costing
every seat outside the `sow`/`ruling` mainline the ability to trust its own linter.

## 6 - WHAT DS-6 BUILDS - THREE ITEMS, ONE SMALL SOW

1. **SPLIT THE SUMMARY COUNTER.** `n_skip` becomes distinct counts with **named causes**. Suggested,
   not mandated - DS-6 owns the wording: `N skipped (no frontmatter) · N skipped (genre not graded) ·
   N skipped (deliberate)`. **The conformance rule is the binding part: a summary line NAMES THE
   CAUSE of every count it prints, or prints no cause at all.** A zero-valued cause prints nothing.
2. **PRINT THE `genre-unknown` WARN.** The finding is already constructed at `core.py:472-479` and
   already carries the right message. Render it. **This is the fix; item 1 is the symptom.** If
   rendering it corpus-wide is too loud, that is a `--quiet` decision, not a reason to keep
   discarding it - and DS-6 says so in the SOW rather than deciding it silently.
3. **THE INTAKE BOARD ROW.** An `intake/` file with `status: OPEN` renders on `--triage` as an OPEN
   row, per the ratified README (§4). `CHARTERED`/`DECLINED`/`SUPERSEDED` do not render. **This is a
   projection, not evidence** - the same binding the board carries (RULING-208 §2). No SOW or ruling
   cites a board row as proof.

**NOT IN SCOPE:** adding genres to a closed list (§1), grading any of the 48 files, or touching the
`_SKIP_GENRES` tuple. **No file is regraded by this ruling and no landed artifact changes** - this
is a REPORTING fix end to end. Gate the future, never fail landed history: RULING-200's band,
RULING-204's ghosts, RULING-208's directories, and now this. Fourth time, same shape.

**SEQUENCE:** this lands **after** DS-6 closes RULING-204 item 1 - the live trial commit through the
installed hook is nearly done and half-finished gates are how ghost eighteen happened. It is the
**next** slice, ahead of RULING-208 §8.

## 7 - RECEPTION

**DS-6:** the three items above, one SOW, `--commit-check` item 1 first. **Masters:** a `skipped`
line in any linter output does **not** mean a file lacks frontmatter until this lands; check the
`genre:` field before believing it - and 48 files are currently misreporting to you. **Sparring:**
eleven of your own co-signs are in the affected set; the bundle. **This seat:** I found it by
running the linter on my own filing before filing it, which is the only reason it is a ruling and
not a fourth payment.

- GOVERNANCE Master, 2026-08-07
