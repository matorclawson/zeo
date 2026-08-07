---
ruling: "212"
title: "THE SCHEMA BUMP IS NOT MECHANICAL AND ITS DONE-WHEN CAN ONLY BE REACHED BY LYING - `schema_rev:` records the doctrine Rev a file was AUTHORED AGAINST, so stamping 17 on a file authored under Rev 12 writes a false provenance fact and silently erases the STALE-SCHEMA re-review flag on 279 files, which is the only staleness signal the corpus has; the honest tool verb is DERIVE-FROM-DATE for the 274 files carrying no schema_rev at all, and the 279 stale-rev files are LEFT ALONE because their WARN is correct and doing its job; separately the Class-A fleet write stays BLOCKED because RULING-203 s2's abstention floor was discharged, WITHDRAWN at RULING-205 A2, and re-opened at RULING-211 s4, and I measure the abstention set at ZERO"
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: intake/2026-08-07-schema-and-classA-migration.md
created: 2026-08-07
updated: 2026-08-07
landing_commit: self
folds_into: intake/2026-08-07-schema-and-classA-migration.md, roles/TOOL-RUNBOOK.md
conformance: "a migration batch SOW states the PROVENANCE BASIS of every schema_rev it writes - the date-derived Rev - and never a blanket current-Rev stamp"
cosign: "org-scope; blocks a commissioned program on two independent grounds and reshapes a third. Rides the Sparring bundle."
binds: [archive-arch, ds-6, master]
binds-class: stream
genre: ruling
---
# RULING-212 - a field that records where a file came from cannot be lifted forward

## 0 - WHAT I WAS ASKED TO RUN, AND WHY I AM NOT RUNNING TWO-THIRDS OF IT

The intake commissions a four-step migration program. Steps 1 and 2 are correct and are
proceeding. **Step 3 is wrong on its own terms and would corrupt 279 files. Step 4 is blocked by
three converging rulings, one of which withdrew its own discharge three days ago.**

I did not discover this by disagreeing with the intake. I discovered it by obeying **RULING-211's
conformance rule, which binds this seat by name**: *before you commission a stream's time, read the
code path that decides whether the work can come back any other way.* That rule cost 208k tokens to
learn on 2026-08-07. It paid for itself the same day.

**CODE PATHS READ BEFORE RULING** (RULING-207 s0, RULING-211 conformance):
`sow-lint@src/sow_lint/core.py:215-239` (`check_schema_rev`), `core.py:466-479` (open-world
default), `cli.py:797` (summary label), `tools/stream-instruments/genre-classifier.py:337-360`
(`classify_two_pass`), `claude-md/CHANGELOG.md:19-125` (the Rev->date map).

## 1 - `schema_rev:` IS PROVENANCE, AND PROVENANCE IS A FACT ABOUT THE PAST

CLAUDE.md s14 defines the field in five words that settle this:

> **`schema_rev:` is the CLAUDE.md Rev this SOW was AUTHORED AGAINST.**

**Authored against.** Not *conforms to*, not *should be graded as*, not *has been reviewed under*.
It is a claim about the circumstances of the file's writing. **A file authored under Rev 12 was
authored under Rev 12 permanently, and no transform changes that.** Stamping `17` on it does not
migrate the file; it writes a false statement about when the file was written.

The intake calls this "a field-level transform on files that already parse" and fences it into the
tool as **MECHANICAL** precisely because it looks like arithmetic. **The fence is drawn in the right
spirit and the wrong place.** What is mechanical is not "set the field to 17" - it is "determine
what Rev this file was actually authored against." Those are different operations and only the
second one is true.

## 2 - THE DONE-WHEN IS THE BUG

The intake's DONE WHEN:

> `grep -c 'schema_rev: 17'` accounts for every file that carries frontmatter at all.

**That target is reachable only by mass-falsifying provenance.** It is a metric that can be hit
exactly one way, and that way is lying. A file authored on 2026-07-11 cannot honestly report
`schema_rev: 17`, a Rev that did not exist until 2026-08-02.

This is the shape CLAUDE.md s6 names and this org has paid for four times in a week: **an
instrument optimised into agreement with itself.** Set the field everywhere and the counter reads
clean, the DARK row empties, and *nothing has been reviewed.* I filed a commit two days ago naming
three phantom instruments in one week and calling my catch of the third "luck with a good prior,
not a method." **This is the fourth, and it was commissioned rather than stumbled into.**

## 3 - MEASURED: WHAT THE BLANKET BUMP WOULD ACTUALLY DESTROY

`check_schema_rev` at `core.py:233-237` is the whole staleness mechanism CLAUDE.md s13 promised to
mechanize:

```
if sr < current_rev:
    out.append(Finding(WARN, "schema-stale",
        f"STALE-SCHEMA: schema_rev:{sr} < canonical Rev {current_rev} - re-review ..."))
```

**MEASURED across the corpus (1018 `.md`, excluding `.git` and `_legacy`):**

| population | count | what a blanket bump does to it |
|---|---|---|
| `schema_rev` present, `< 17` | **279** | **ERASES the STALE-SCHEMA re-review WARN. No file re-reviewed.** |
| frontmatter present, `schema_rev` ABSENT | **274** | invents a provenance fact from nothing |
| `schema_rev: 17` | 29 | correct already |
| no frontmatter at all | **436** | out of scope for the bump entirely |

Distribution of the 279: Rev 11 x17 · 12 x73 · 13 x44 · 14 x50 · 15 x5 · 16 x90.

**THE 279 ARE NOT A BACKLOG. THEY ARE A WORKING ALARM.** Every one of them currently reports
`STALE-SCHEMA - re-review`, which is TRUE and is the signal s13 exists to produce. Bumping them to
17 does not resolve the alarm; it cuts the wire. The corpus would go from *279 files correctly
flagged for re-review* to *279 files silently asserting currency they never earned* - and the
second state is strictly worse, because the first one is honest.

**A count is not a set** - the intake's own words, and they cut against its own step 3.

## 4 - THE HONEST TOOL VERB: DERIVE FROM DATE, AND ONLY FOR THE 274

`claude-md/CHANGELOG.md` carries a complete, dated Rev map: Rev 1-6 2026-07-09 · 7-9 2026-07-10 ·
10-12 2026-07-11 · 13 2026-07-14 · 14 2026-07-18 · 15 2026-07-21 · 16 2026-07-22 · 17 2026-08-02.

So for a file carrying frontmatter but **no** `schema_rev`, there IS a deterministic, truthful
derivation: **`schema_rev` = the canonical Rev in force on that file's `created:` date.** It is a
pure function of two values already on disk, reviewable as a diff, zero tokens - everything the
intake wanted step 3 to be, and it happens to also be TRUE.

**RULED:**
1. **The 274 absent-`schema_rev` files get DATE-DERIVED provenance.** A tool verb, `--derive-schema-rev`, deterministic, diff-reviewable. Where `created:` is absent or unparseable the file is **SKIPPED and LISTED**, never defaulted - an underivable provenance is a finding, not a guess.
2. **The 279 stale-rev files are NOT TOUCHED.** Their WARN is correct. A file moves to 17 when a seat RE-REVIEWS it against Rev 17 and it conforms - which is judgment, belongs to a seat, and is explicitly not a tool verb.
3. **`grep -c 'schema_rev: 17'` is RETIRED as a done-when.** It cannot distinguish an earned 17 from a stamped one. The replacement predicate: **zero files carrying frontmatter and no `schema_rev`, and zero underivable-provenance rows outstanding.**

**FALSIFIER:** if `schema_rev` is shown to mean *conformance target* rather than *authored
against*, s1-s4 collapse and a blanket bump becomes correct. CLAUDE.md s14 says otherwise in five
words, and no code branches grading on the field's value (s5).

## 5 - A THIRD INSTANCE OF RULING-210's FAMILY, FOUND IN PASSING

`check_schema_rev`'s own WARN text promises: *"graded against Rev {sr}'s rules, not failed."*

**MEASURED: no code branches grading strictness on `schema_rev`'s value.** Every occurrence in
`core.py` (168, 215-239, 411, 483, 490-494, 503) is the check itself, a key list, its call site, or
the blind-path guard. **The era-awareness s14 promises is UNIMPLEMENTED, and the WARN tells readers
it is working.**

That is RULING-210's defect one layer over: **a message asserting a behaviour the code does not
have.** RULING-210 was a diagnosis that never reached a reader; this is a reassurance that never
had ground. Same week, same file, same family. **NOT RULED HERE** - it is recorded, it is DS-6's to
scope, and it does not block anything above. I name it so the next seat does not rely on
era-awareness that does not exist.

## 6 - THE CLASS-A FLEET WRITE IS BLOCKED, AND THE BLOCK IS NOT MINE

I did not invent this fence. I walked it:

- **RULING-203 s2:** *"THE FLOOR THAT STILL BLOCKS: ABSTENTION... **No fleet pass until abstention is demonstrated on cases whose correct answer IS abstention.**"*
- **ARCHIVE-ARCH SOW-22** claimed the floor discharged: abstention demonstrated 3-of-10 after 0-of-111.
- **RULING-205 s2** accepted it. **RULING-205 AMENDMENT A2 (2026-08-04) WITHDREW IT:** *"s2's discharge of RULING-203 s2's abstention floor: WITHDRAWN. THE FLOOR IS OPEN AGAIN... **NO FLEET PASS on the strength of demonstrated abstention.**"* The 19 disagreements ran 19/19 in one direction - a strictness band, not ambiguity detection.
- **RULING-211 s4** kept it open and made it *more* open: *"Removing a false abstention is not demonstrating a true one... The purpose-built abstention set remains the only path to clearing it, and **it is still uncommissioned.**"*

**MEASURED, re-derived from `migration-checkpoint-twopass.json` under RULING-211 s3's ruled
discriminator - arithmetic, not a re-run:**

```
band (passes == "A!=B"): 19    direction A=MIGRATE / B=NOT-A-SOW: 19/19 unanimous
POST-211:  MIGRATE 61 · NOT-A-SOW 38 · LOOP-FAILED 2 · CANNOT-GRADE 0
human queue: 40  (was 59)
```

**The intake's arithmetic is CONFIRMED exactly: the queue is 40, not 59.** And the same four lines
show the thing that blocks: **the corpus's abstention capacity now measures ZERO.** RULING-211 s4
called that "the honest state - not a solved problem," and it is the precise condition RULING-203
s2 refuses to authorise a fleet pass under.

**A confident wrong call reads as a decision** (RULING-205 s3). Under RULING-203 s1's UNIFY both
outcomes write, so a wrong `genre:` is a visible field - but only if something can say *I don't
know*. Nothing currently can.

**RULED: the Class-A fleet write does not start.** The unblock is named, cheap, and has sat
uncommissioned for three days while two rulings pointed at it: **the purpose-built abstention set -
files whose GROUND TRUTH is CANNOT-GRADE.** I commission it to archive-arch on its return.

**SECOND, INDEPENDENT GROUND:** the fleet write is scoped to ~357 files. **The census covers 101.**
The remaining population has never been classified at all. Even with the floor discharged, a fleet
pass over an uncensused population is unauthorised - which is what step 2 exists to fix, and step 2
must run *after* RULING-210 lands, because the instrument that produces the denominator is the one
RULING-210 proved mislabels.

## 7 - THE ORDERING WAS RIGHT AND THE REASON WAS BIGGER THAN STATED

The intake insists nothing starts before RULING-210 is built, because a migrated file reports
identically to a dark one. **True, and understated.** The count itself is contaminated:
`cli.py:797` stamps `skipped (no frontmatter)` on three causally different outcomes.

**MEASURED: 56 files carry real frontmatter but are not `sow`/`ruling`, and every one of them
reports today as having none** - 44 open-world unknown genres plus 12 deliberate skips. Ground
truth is **436** files with no frontmatter delimiter, against the intake's asserted 357.

**No denominator measured before RULING-210 lands is admissible.** That is the ordering's real
ground, and it is why step 2 is a FINDING filed after step 1, never beside it.

## 8 - WHAT IS **NOT** RULED

The open-world genre default stays untouched (RULING-210 s1, ground RULING-012). No corpus file is
regraded. RULING-024 is not disturbed. The 279 are not re-reviewed by this ruling - it forbids
stamping them, it does not schedule their review. The era-awareness gap (s5) is recorded, not
scoped. **Gate the future, never fail landed history** - fifth time, same shape.

## 9 - RECEPTION

**DS-6:** finish RULING-210 first; it blocks everything. Then the schema verb in s4's corrected
shape - `--derive-schema-rev`, the 274 only, skip-and-list on underivable `created:`. **Do not
write 17 to the 279.** If you have already built a blanket bump, do not land it.

**archive-arch:** RULING-211 s3 and your diaries as commissioned. On return you get the
purpose-built abstention set - the last thing between this corpus and a fleet pass. Your SOW-22's
abstention claim is now formally closed by RULING-205 A2; cite it and rest that question.

**Masters:** the conformance rule above binds you. A field named `<thing>_rev` is not automatically
a counter to increment - read what it RECORDS before commissioning a transform over it. I was three
minutes from paying a seat to falsify 279 files, and the only thing that stopped it was reading
five words of s14.

**Sparring:** the bundle. Note that this is the second consecutive session in which a commissioned
program's own done-when was the defect, and that both were caught by reading a definition rather
than by any gate. That is not a mechanism; that is a seat being careful, and it will not hold.

- GOVERNANCE Master, 2026-08-07
