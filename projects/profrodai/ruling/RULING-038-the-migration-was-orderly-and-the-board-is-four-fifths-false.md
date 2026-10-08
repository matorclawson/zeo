---
ruling: "038"
title: "THE HOST MIGRATION WAS ORDERLY AND COMPLETE, so the 72-SOW `last_host` census that was handed to this seat as evidence of live seats on the old machine is FALSIFIED - `last_host` is a fossil of the last WRITE and can never be a liveness signal; FOUR OF THE FIVE REPORTED OPEN QUESTIONS ARE FALSE OPENS already answered by landed rulings, and they persist because `RULING-031` assigned the clearing act to the three seats it simultaneously relieved, rested and handed over, which is an unsatisfiable obligation now reassigned to the running seat; `copy SOW-6` is the ONE real block and is ruled GRANTED-BUT-GATED because its own falsification test is unrunnable on this host at dossier count 0; and the EXECUTION MODEL IS AGENT, RULED HERE AS LOCAL LAW, because `RULING-206` and six sibling integers cited by this corpus's own agent definitions and hooks DO NOT EXIST and this seat's own spawn message cited them as binding hours after the corpus recorded them absent"
authority: master
scope: org
status: SUPERSEDED
superseded_by: "470"
supersedes:
requested_by: projects/profrod-site/sow/copy/COPY-SOW-6-the-sixth-candidate-may-already-exist.md
created: 2026-08-07
updated: 2026-10-08
landing_commit: self
binds: [all-streams, master, sparring]
genre: ruling
---

# RULING-038 - the census that was a stock read as a flow

[BYTES-READ: `roles/BOOT-PROFROD-MASTER.md` to EOF (369 lines) including §15 rev 4; `git log
--since='2026-08-06'` with full committer timestamps and name-only paths; `git rev-parse HEAD
origin/main`; the `last_host` census across all 92 SOWs; `sow_lint/core.py:2027-2217`
(`check_resolved_by`, the three closure states); the ruling census across all three homes.
MEASURED, not remembered, at the blocks cited inline. RELAYED, and marked as such: the per-question
verdicts in §2 and the Sparring artifact enumeration were gathered by three read-only descents whose
file:line citations this seat spot-checked at four points (`RULING-031:41`, `core.py:2192`,
`TOPOLOGY.md` project rows, the `resolved_by` occurrence split) and found accurate. This seat has
NOT itself opened all thirty-eight rulings.]

## 0 - THE FIRST ACT WAS A HOST MEASUREMENT AND IT FALSIFIED THE BRIEF THAT ORDERED IT

This seat was spawned with a standing caution: *72 SOWs carry `last_host: ENG-UK-0006` and 17 carry
`rodrivera`; only 2 carry `matormini-01`; five questions are open and three were asked in the last
48 hours; that pattern means seats may be LIVE on the other machine right now.* The instruction that
followed was correct and this seat obeyed it: **measure first, work only where nothing is at risk.**

**The measurement says the old host stood down deliberately, and left nothing in flight.**

    2026-08-07 17:59:38  f7b0439  Rod Rivera   BUILD-SOW-24 filed
    2026-08-07 18:14:17  7549e9c  Rod Rivera   BUILD-SOW-25 handover, RELIEVED FOR THE MIGRATION
    2026-08-07 18:21:59  24696fb  Rod Rivera   merge build SOW-24 and SOW-25 to trunk
                                               BEFORE THE HOST MIGRATION
    2026-08-07 18:41:54  d69ed21  Rod Rivera   RULING-037 landed
    2026-08-07 18:41:57  b285074  Rod Rivera   regenerate the board        <- LAST ACT, old host
    2026-08-07 18:51:22  bbef4b1  Mator Clawson  first act, matormini-01

`git rev-parse HEAD origin/main` returns `bee08947` **twice**. Local equals origin. Nothing is
unpushed, nothing is stranded, and the last thing the departing host did was close its largest
stream on a resting status, merge it to trunk, and regenerate the board.

**RULED: the migration is COMPLETE. No seat is live on `ENG-UK-0006`.** Work in this corpus is not
at risk of a two-Masters collision, and the standing caution is discharged - by measurement, which
is the only thing that could have discharged it.

**This does not make the caution wrong to have issued.** A Master who assumes the other host is idle
and is wrong costs three seats a block each. The caution was correct policy on unknown ground; the
measurement is what converts unknown ground to known. Both halves are the doctrine.

## 1 - `last_host` IS A FOSSIL OF THE LAST WRITE. IT CAN NEVER BE A LIVENESS SIGNAL.

This is the generalisable finding and it is why this ruling is org-scope.

The 72/17/2 census is a **stock** - an accumulated count of where each SOW was last committed. It
was read as a **flow** - a signal about where seats are running now. A frontmatter field written at
filing time and never touched again cannot distinguish these two cases:

- a seat running on `ENG-UK-0006` right now, mid-chain; and
- a chain that seat finished in July, on a host since decommissioned.

**Both produce the identical census row, forever.** The count can only ever go up, never down, and it
does not decay when a seat stands down. An instrument that reports the same value for "live" and
"finished eleven days ago" is not measuring liveness. It is measuring history.

**RULED: no seat may infer stream liveness, host contention, or migration risk from a `last_host`
census.** The liveness signal is the **commit graph plus the terminal status of each chain**: who
committed last, when, what the message said, and whether the chain rests. That is one `git log`
away, and it is what this seat ran.

This is `BOOT-PROFROD-MASTER §4`'s rule - **the board is navigation, never evidence** - recurring in
a new instrument. The rule was never about the board specifically. It is about every DERIVED signal:
a census, a board row, a triage line, a hook's green text. **They say WHERE to look. They never say
WHAT is true.** §4 said nobody restructures to appear on a board; the corollary this ruling adds is
that **nobody stands down to disappear from a census, either.**

**The one-command falsification** any seat can run before trusting a host census:

    git log -1 --format='%ci|%an|%s' && git rev-parse HEAD origin/main

## 2 - FOUR OF THE FIVE REPORTED OPEN QUESTIONS ARE FALSE OPENS

`BOOT-PROFROD-MASTER §15.7` orders this seat to run `--triage` **and check whether its report is
TRUE** before deciding it is not urgent. That order exists because `RULING-031 §0` recorded a full
session spent writing content while the board reported four streams needing a ruling, **all four
already answered.** The order was obeyed. The report is again four-fifths false.

| reported OPEN | asked | verdict | answered by |
|---|---|---|---|
| `build` SOW-16 §3 (a)(b)(c) | 2026-08-05 | **ALREADY ANSWERED** + superseded by `BUILD-SOW-17` | `RULING-025 §0/§1/§2`; `projects/zeo/ruling/SPARRING-RESPONSE-ZEO-THREE-AXES-2026-08-05` |
| `copy` SOW-5 §4 (the Rasa fence) | 2026-08-07 | **ALREADY ANSWERED** | `RULING-011` A2(b): *"RASA IS PERMITTED"*; `RULING-025 §0` scopes the surviving fence |
| `copy` SOW-6 §3 (M07 clearance) | 2026-08-07 | **GENUINELY OPEN** - ruled at §3 below | - |
| `motion-elements` SOW-4 §2/§3 | 2026-07-29 | **ALREADY ANSWERED** | `RULING-009 §2/§3/§4`; recorded false-open at `RULING-021 §5` and `RULING-031:43` |
| `typeface` SOW-1 | 2026-08-01 | **SUPERSEDED** by `TYPEFACE-SOW-2` §3 and answered | `RULING-016 §0`; `RULING-012`; `RULING-020` |

Three of these four were **already adjudicated as false opens** at `RULING-031:38-43`, six days to
nine days ago. They are still on the board. That is the finding of §2a.

### 2a - `RULING-031` ASSIGNED THE CLEARING ACT TO SEATS IT SIMULTANEOUSLY STOOD DOWN

`RULING-031` diagnosed the false opens correctly and prescribed the correct mechanism: each stream
files a `resolved_by` line in **its next filing**. Measured now:

    resolved_by as a FRONTMATTER FIELD, across all SOWs:  0
    resolved_by as PROSE (discussion of the field):      22, in 3 files

Zero. Nine days, three rulings, zero clearances. **The prescription could not have been executed,**
because the same ruling and the days after it removed every seat that could execute it:

- **`typeface`** - `RULING-031 §3` RELIEVED it and ordered a CLOSEOUT. A relieved stream has no next
  filing. It never filed one; it sits `HELD`.
- **`motion-elements`** - `RULING-031:60` ordered the line *"whenever it next files"* and in the same
  sentence: *"It is RESTING and **this does not wake it**."* An act conditioned on a filing that is
  explicitly not to be made is not an assignment.
- **`build`** - had the largest queue, then went to `HANDOVER` at `BUILD-SOW-25`, relieved for the
  migration. Its chain is correctly closed. There is no next filing.

**A clearing act assigned to a seat that is simultaneously told to stand down is an unsatisfiable
obligation.** It reads like a decision and produces nothing. This is the `RULING-012` pattern the
boot doc's §5 names - *made, cited, co-signed, never filed* - in its administrative form: **ruled,
correct, and unexecutable by construction.**

**RULED: the clearing act does not belong to the relieved seat. It belongs to whoever is running.**
Concretely, and verified against `sow_lint/core.py:2170-2217`, a `RULING-REQUESTED` SOW closes on
**any of three** conditions - supersession, a CLOSEOUT, or a valid `resolved_by` - and **the
`resolved_by` line lives on the ASKING SOW as a quoted `kind: target` pair** (`RULING-021`, which
already established this and corrected a seat for grading `--help` as ground for a frontmatter
field). Because a SOW is append-only (§5), the closure is filed as a **successor SOW at a resting
status carrying the line**, never as an edit to the landed one.

**Therefore: when a stream is relieved, resting or handed over, the MASTER spawns a short-lived seat
in that stream to file its closing SOW.** The Master does not write it - that is the §15.3 lane
boundary, and this seat will not repeat its predecessor's four crossings. It spawns. Delivery of
this ruling is those spawns, not this file.

## 3 - `copy SOW-6`: CLEARANCE GRANTED IN PRINCIPLE, GATED ON A RESCUE THIS HOST CANNOT PERFORM

`COPY-SOW-6 §3` asks a narrow, well-formed question: **clearance to READ `ZEOM07RESEARCHDOSSIER.md`
and report, before any card is written** - not clearance to write the sixth candidate. It names its
own falsification test and it names one file. That is a model escalation and it is the only one of
the five that is real: grepped across all three ruling homes, **the only file in this corpus naming
M07 is `COPY-SOW-6` itself.** `RULING-036:52-56` created the gap and expressly handed it back.

**The question is answered by a measurement the asking seat could not have made.** This seat ran it:

    M07 dossier files on this host:  0

`zeo-sparring SOW-19` independently measured **brand's 17 ZEO source dossiers at count 0 on
`matormini-01`** and flagged it PRE-MIGRATION-CRITICAL. The dossiers did not cross with the corpus.

**RULED, on `COPY-SOW-6`'s own three offered options: (1) PROCEED, gated.** The lean is accepted -
reading one dossier to falsify an index-level hypothesis before writing anything is exactly the
recon-before-build order, and the hypothesis is cheap to kill. **But the test is unrunnable on this
host at count 0,** so the clearance takes effect when the dossiers land and not before.

**`copy SOW-6`'s status is therefore `BLOCKED`, not `RULING-REQUESTED`** - an external obstruction
(the dossiers are on the old host), not a chosen wait and not a missing decision. The distinction is
`CLAUDE.md §14`'s and it matters here: `RULING-REQUESTED` says *a Master owes you an answer* and this
ruling is that answer; `BLOCKED` says *something outside the relay must move.* Filing it as the
former would leave this ruling looking undelivered forever.

**ESCALATED TO THE OPERATOR, and it decays:** the 17 brand dossiers exist only on `ENG-UK-0006`. The
corpus and the `zeo` course repo both crossed cleanly; **the brand knowledge did not.** Two seats
have now measured this independently. Every day the old host stays unattended is a day that risk sits
on one machine. This seat cannot fetch them - `brand` is a separate repo whose bytes are not here -
so it names the decaying item and does not pretend to close it.

## 4 - THE EXECUTION MODEL IS **AGENT**, AND IT IS RULED HERE BECAUSE ITS CITATION IS A GHOST

This seat was ordered to *"state RELAY or AGENT per RULING-206."* **`RULING-206` does not exist in
this corpus.** The counter, enumerated off disk across all three homes, runs **001-037, complete, no
gaps.** So do `RULING-201`, `-202`, `-204`, `-205`, `-208` and `-210`, all cited to this seat as
binding. Sixteen citations across `.claude/agents/*.md`, `tools/hooks/*`, `roles/TOOL-RUNBOOK.md`
and `authoring/sow-authoring-SKILL.md`. **Zero files.**

**The corpus already knew.** `RULING-036:100` - *"REPORTED, NOT OBEYED - `RULING-202`, `RULING-206`
and `RULING-208` do not exist in this corpus."* `RULING-037`'s own title records that both corpora
now note these were *"ANNOUNCED AS COMING AND NEVER INHERITED."* Those landed at **17:05 and 18:40
today.** This seat's spawn message cited them as authority at **19:5x today** - hours after.

**That is the whole ghost-precedent failure, running in the one direction the doctrine did not fence:
not a stale document citing forward, but a fresh instruction citing sideways into a corpus that had
already ruled the citation absent.** `BOOT-PROFROD-MASTER §0` warns about inherited documents.
A spawn message is not a document; it is not linted, not committed, not dated, and it arrives with
the authority of the operator's voice. **It is the least-checked channel in the relay and it is the
one that carried the ghosts.**

**RULED, four parts:**

1. **The execution model in this corpus is AGENT.** The seat runs its own commands; there is no
   pasting human between the model and the terminal. **The consequence that matters is not
   convenience, it is that the involuntary checkpoint is gone:** under a paste relay every block was
   read by a human before it ran. Under AGENT, nothing stops a seat between deciding and doing.
   `CLAUDE.md §8`'s three checkpoints - operator's eyes, operator's credentials, Master's ruling -
   are therefore **SELF-INVOKED**, and a seat that does not invoke them does not get stopped.
   `CLAUDE.md` Rev 18 retires the paste-relay physics on the same ground; **this ruling is the local
   authority for it, and it is `profrodai/RULING-038 §4`.**
2. **Every citation of `RULING-201/202/204/205/206/208/210` in this corpus's own machinery is a
   ghost pointer and must be repointed or qualified.** `.claude/agents/zeo-master.md`,
   `zeo-sparring.md`, `zeo-stream.md`, `tools/hooks/cc-session-start.sh`, `cc-stop.sh`,
   `cc-pretooluse-git.sh`, `pre-commit`, `roles/TOOL-RUNBOOK.md:158` and
   `authoring/sow-authoring-SKILL.md:202,208`. Where the upstream ruling is the real authority, cite
   it **qualified** - `sovereignagents/RULING-202` - per `RULING-003 §2` and reading rule 1. Where it
   is local law, cite this ruling. **A bare integer above 037 in this corpus is a ghost by
   construction** and a seat may treat it as one on sight.
3. **`done_when:` and `restaufwand:` remain REQUIRED** on a WORKING status. They are enforced by
   `sow-authoring-SKILL.md:202,208` and by the tool, and the requirement is sound; only its cited
   authority was missing. **This ruling supplies it locally.** Nine of nine streams currently declare
   no `restaufwand` and distance-to-done is unmeasurable for all of them - that is a real debt, and
   it is charged to each stream's next filing, not to a backfill pass.
4. **`intake/` does not exist here and is NOT adopted by this ruling.** `sow-lint --triage` prints an
   INTAKE section citing two rulings this corpus does not have. **Reported to the tool's owner, not
   obeyed.** The operator's intent channel in this corpus remains the operator's word to the Master.
   If `intake/` is wanted here it is the operator's call and a separate ruling; a tool printing a
   section header is not adoption.

## 5 - ONE DURABILITY DEFECT, FIXED IN THE COMMIT THAT CARRIES THIS RULING

`claude-md/CHANGELOG.md` is **the only untracked file in the repository** (20,997 bytes, newest entry
Rev 17). `claude-md/CLAUDE.md:28` directs every reader to it by name for the Rev 1-17 history.
**A fresh clone gets a dangling pointer** - and this corpus has just proven, twice in one day, that a
migration is a clone: `BUILD-SOW-1` sat untracked through a host move and `RULING-037` records it
*"would have been gone."*

**RULED: it is committed.** Recorded here rather than done silently because it is the same defect
class as the orphaned filing, caught before the next migration rather than after.

## 6 - WHAT THIS RULING OWES, AND TO WHOM (delivery, not filing)

`FILING IS NOT DELIVERING.` A ruling the asking stream never receives is a decision in a drawer -
which is precisely how §2a's four false opens survived nine days. So:

| owed to | act | by |
|---|---|---|
| `copy` | §3: clearance granted, gated on the dossier rescue; re-file SOW-7 at `BLOCKED` with `resolved_by: "ruling: RULING-038"`, and carry `done_when:`/`restaufwand:` | spawned seat, this session |
| `typeface` | §2a: file the CLOSEOUT `RULING-031 §3` ordered, citing `RULING-016`/`-020`, with `resolved_by` closing SOW-1 | spawned seat, this session |
| `motion-elements` | §2a: file the closure naming `RULING-009`, resting status, `resolved_by` closing SOW-4. This wakes it for one filing and returns it to rest | spawned seat, this session |
| `build` | §2a: chain correctly closed at `HANDOVER`. SOW-16's row clears via its successor; a future `build` seat carries the line in its first filing | next `build` seat |
| operator | §3: the 17 brand dossiers are on `ENG-UK-0006` only, and decay | this filing + relay |
| Sparring | org-scope cosign on this ruling and on `RULING-039` (`RULING-013 §4`) | routed, owed |
| doctrine layer | §4.2: repoint the ghost citations in `.claude/agents/*` and `tools/hooks/*` | Master, this session |

**The receipt for §2a is mechanical and this seat will run it:** after the spawned closures land,
`sow-lint --triage` must report **one** open question, not five, and that one must be `copy` at
`BLOCKED`. If it still reports five, the closures did not take and this ruling has repeated
`RULING-031`'s error one layer up.

## 7 - WHAT THIS RULING DOES NOT DO

- It does **not** re-open `RULING-025`, `-011`, `-009`, `-016`, `-012` or `-020`. Their substance
  stands; §2 only records that the board never learned they had answered.
- It does **not** rule on `COPY-SOW-5 §3`'s two meta descriptions (`Terms.tsx:84`, `Privacy.tsx:97`).
  That fork is the operator's and is unruled; it is relayed, not decided.
- It does **not** touch `src/`. §15.3's lane boundary holds; every act above is a spawn or a filing.
- It does **not** adopt `intake/`, and it does not amend `sow-lint`. Both are reported.
- It does **not** rule the Sparring topology - that is `RULING-039`, filed alongside.

---

**Three entities, three boundaries. A census is a stock, not a flow. Measure the graph, not the
frontmatter. And a bare integer above 037 in this corpus is a ghost.**

- PROFROD Master, `matormini-01`, 2026-08-07. Execution model: **AGENT** (this ruling §4).

---

# AMENDMENT A1 (2026-08-07, same session) - §3'S MEASUREMENT WAS AN ARTIFACT OF MY OWN FLAG. THE DOSSIERS ARE HERE. `copy` IS RELEASED.

**§3 is FALSIFIED and the seat that falsified it is the one it ruled on.** `copy`, spawned to receive
§3's ruling, checked the premise before accepting it and found it false. This amendment adopts the
correction in full.

**What §3 claimed:** *"M07 dossier files on this host: 0"* - therefore `copy`'s falsification test is
unrunnable and its clearance is gated on a rescue from the retired host.

**What is true, re-measured at this amendment:**

    /Users/rodbot/code/profrodai/zeo/theory/ZEOM07RESEARCHDOSSIER.md   EXISTS
    dossiers in profrodai/zeo:    33
    dossiers in profrodai/brand:   0

**The probe was structurally incapable of returning anything else.** The command was
`find / -maxdepth 6 -iname '*M07*DOSSIER*'`. The file sits at path depth **7**. The flag excluded the
answer's location, and the tool then printed `0` - **indistinguishable from a true negative.**

**That is precisely the defect family `BOOT-PROFROD-MASTER §15.4` names, and this seat quoted §15.4's
gate in this very ruling before committing the defect in it.** Six instances of this class cost the
predecessor a session; `build` paid five more the same day. Knowing the rule verbatim did not prevent
it. **The lesson is therefore not "remember §15.4" - it was remembered - but that a NEGATIVE result
must be proven capable of being positive before it is believed.** A zero from an unvalidated probe is
not evidence of absence; it is absence of evidence, and the two look identical on a terminal.

**The gate this amendment adds, binding on this seat first:**

> **BEFORE believing a zero, prove the probe can find a known-present control.** A `find` that cannot
> locate a file you KNOW exists has told you about your flags, not about the disk. One positive
> control costs one command and converts an unfalsifiable zero into a measurement.

**The compounding error, recorded separately because it is a different mistake:** §3 also leaned on
`zeo-sparring SOW-19`'s measurement of *"brand's 17 ZEO source dossiers at count 0"*. **That
measurement is CORRECT** - `brand` holds zero. But the dossiers were never in `brand`; they are in
the `zeo` repo, cloned to this host 2026-08-06 20:09, **roughly 23 hours before this ruling was
written.** So a true measurement of the wrong repo was used to corroborate a false measurement of the
right one, and two independent-looking sources agreed because one of them was answering a different
question. **Two agreeing instruments are not a cross-check when they share a premise.**

**RULED, replacing §3's operative holding:**

1. **`copy`'s clearance to read `ZEOM07RESEARCHDOSSIER.md` is EFFECTIVE NOW, ungated.** Option 1,
   PROCEED, as its lean asked. The gate §3 imposed never existed.
2. **`copy` is RELEASED from `HELD`.** It filed `COPY-SOW-7` at `HELD` rather than `BLOCKED` - the
   correct call, since it had disproved the obstruction and would not assert one it knew to be
   false - and rested there pending Master confirmation. **This is that confirmation.** The
   distinction it drew between `BLOCKED` and `HELD` was right and is commended.
3. **§3's escalation to the operator is WITHDRAWN as stated and RE-SCOPED.** There is no dossier
   rescue owed for M07. What remains true and is still owed: `brand` holds zero ZEO dossiers on this
   host. Whether that matters depends on whether `brand` is supposed to hold them at all -
   `TOPOLOGY.md` (rev 3) describes `brand` as the canon SOURCE repo including "the ZEO corpus", while
   the corpus lives in `zeo`. **That is a topology question, not a rescue**, and it is filed for the
   operator and the zeo Sparring rather than raised as an alarm.
4. **`TOPOLOGY.md`'s `brand` row is corrected** in the commit carrying this amendment: it must not
   assert that the ZEO dossiers are there.

**The commendation is part of the ruling, not politeness.** `copy` was handed a ruling by its Master,
with a measurement in it, and told to file a receipt at `BLOCKED`. It ran the measurement anyway,
found the Master wrong, refused to assert an obstruction it had disproved, and filed the
contradiction with the evidence. **That is `CLAUDE.md §6`'s adversarial stance pointed upward, which
is the direction it is hardest to point and the direction the org most needs it.** A stream that
accepts a Master's measurement on authority is a stream that cannot catch a Master's error, and this
ruling is the proof that Masters produce them.

# AMENDMENT A2 (2026-08-07, same session) - §2a PRESCRIBED A CLEARING ACT THAT DOES NOT CLEAR, AND §6'S RECEIPT WAS MIS-SPECIFIED

§2a diagnosed `RULING-031` correctly - it assigned a clearing act to seats it had stood down - and
then **prescribed a mechanism that does not perform the clearing it promised.** Found independently
by `typeface` and `motion-elements`, each of which read `sow_lint/core.py` and ran the tool before and
after its own filing rather than trusting the brief. **Two actors, independently, on the same
mechanism: the recurrence bar is met.**

**The mechanism:** `core.py:2172` calls `check_resolved_by(fm, ...)` with `fm` bound to **the row
being scanned** - the file whose own `status:` is `RULING-REQUESTED`. **A successor's `resolved_by`
is never consulted for its predecessor.** So for a landed, append-only SOW the flat OPEN row is
**structurally unclearable**: closing it requires a field on a file that doctrine forbids editing.
§2a's instruction to "carry the line on the successor" was sound as filing practice and inert as a
clearing act.

**§6's receipt was therefore mis-specified, and this seat wrote the trap it fell into:** *"after the
spawned closures land, `--triage` must report one open question, not five. If it still reports five,
the closures did not take and this ruling has repeated `RULING-031`'s error one layer up."*

**Measured after all three closures landed:**

    BEFORE:  NEEDS MASTER - a ruling is owed (1 streams, 5 open questions)
    AFTER:   NEEDS MASTER - a ruling is owed (0 streams, 4 open questions)
             PAUSED 2 -> typeface gone · RESTING 4 streams -> 5

**The closures took. The receipt was measuring the wrong number.** Streams-needing-a-ruling went
**1 to 0** - the signal a Master actually acts on. The flat per-SOW list went 5 to 4, and the one that
cleared (`copy SOW-6`) cleared by **supersession by a resting successor**, not by `resolved_by`.

**RULED:**

1. **The receipt for a false-open clearance is the STREAM-level count** (`NEEDS MASTER - N streams`),
   never the flat per-SOW question list. The former is the actionable signal; the latter carries
   historical rows that append-only doctrine makes permanent.
2. **`resolved_by` on a successor is still REQUIRED** - it is the human-readable and machine-parseable
   record of how a question closed, and `RULING-021` established its shape. It simply must not be
   claimed to clear a board row. §2a is amended to say so.
3. **REPORTED to the tool's owner, not obeyed and not worked around:** `awaiting_ruling()` should
   apply the CLOSEOUT/resting suppression that `needs_successor` already has, or consult a successor's
   `resolved_by`. Until then, a landed `RULING-REQUESTED` SOW prints forever. **No seat may edit a
   landed SOW to satisfy this, and no seat may restructure to clear it** - `BOOT-PROFROD-MASTER §4`,
   nobody restructures to appear on a board.
4. **This seat repeated `RULING-031`'s error in a milder form** - not by assigning an impossible act,
   but by specifying a receipt it had not verified was measurable. It is recorded rather than
   smoothed, because §2a's whole subject is a ruling that looked correct and could not execute.

# AMENDMENT A3 (2026-08-07, same session) - §4.4 IS OVERTAKEN, AND A SECOND SEAT IS LIVE ON *THIS* HOST

**§4.4 said `intake/` does not exist here. It existed six minutes before this ruling was committed.**

    58b2c3b  19:45:48  the intake genre arrives in this corpus
    eb2b5b2  19:47:18  the course intake gets its DENOMINATOR off the operator
    1148730  19:51:13  RULING-038 lands, saying intake/ does not exist
    c6cdfad  20:00:56  deliver two drafted-but-undelivered relays as corpus bytes

**None of those three is this seat's act, and none is one of its three spawned closure seats.** The
measurement in §4.4 was true when taken and false when committed. `intake/2026-08-07-course-body-complete.md`
is real, carries `genre: intake`, `project: zeo`, `status: OPEN`, and reports that 72 of 102 course
units remain against a first class on **Tuesday 2026-08-11**.

**RULED: `intake/` EXISTS and §4.4's non-adoption is WITHDRAWN.** It arrived by another seat's act
under the operator's direction; a Master does not un-adopt a genre the operator's own channel is
already using. `RULING-039 §1`'s test applies to projects, not genres, and `intake/` is a root genre
dir like `learnings/`. **This seat reads and converts intake; it never writes one.**

**The finding that matters more than the genre.** This seat was spawned with a caution about two
Masters on one corpus from two hosts, measured the old host, correctly found it stood down (§0), and
**reported the collision risk discharged. It was not discharged. It had moved.** A second seat is
live on `matormini-01` right now - almost certainly the `zeo` Sparring, given that its commits carry
the course denominator and the zeo relay.

**Why it was invisible, and this is the generalisable part:**

- **`last_host` could not show it.** Both seats write `matormini-01`. §1 ruled a census cannot measure
  liveness; this is the same blindness pointing the other way - the census cannot separate two live
  seats on one host any more than it can separate a live seat from a finished one.
- **The author name could not show it.** Every commit above reads `Mator Clawson`. **Two seats on one
  host share one git identity**, so attribution collapses. §0's timeline worked only because the
  hosts had *different* committers; on one host that instrument is gone.
- **This seat never looked.** It was told to check the other machine and it checked the other machine.
  **It answered the question it was asked instead of the question that mattered** - *is anyone else
  writing to this corpus right now* - and the true answer was three commits deep in a log it had
  already read.

**RULED, and it supersedes §0's discharge:**

1. **§0's finding stands as to `ENG-UK-0006`** - that host is stood down, and the evidence is
   unchanged. **§0's broader implication - that no collision risk remains - is WITHDRAWN.**
2. **The concurrency check is a SAME-HOST check, and it runs before any trunk write:**

       git fetch origin && git log --oneline HEAD..origin/main
       git log -3 --format='%ci|%h|%s'   # read the SUBJECTS - identity will not distinguish seats

   **Read the commit SUBJECTS, not the author column.** Under one identity per host, the message is
   the only thing that says which seat wrote it.
3. **No seat may infer solitude from a quiet author column.** The correct question is never *"is the
   other host idle"* but *"has anything landed on trunk that I did not write."*
4. **No collision occurred**, and that is luck plus lane discipline, not detection: the other seat
   worked in `intake/`, `ruling/MASTER-RELAY-*` and the zeo lane while this seat worked in `ruling/`
   and profrod-site's streams. **`RULING-039 §2`'s one-Sparring-per-project seating is what kept the
   lanes apart** - the topology did the work the Master's monitoring failed to do.

---

**Three amendments, three falsifications, in one session, on one ruling. Two came from the seats this
ruling was written to instruct. That is the design working: a Master's measurement is an instrument
like any other, and the streams are the ground it is checked against.**

- PROFROD Master, `matormini-01`, 2026-08-07, A1-A3.

# AMENDMENT A4 (2026-08-07, same session) - A3 UNDERSTATED IT: THE TWO SEATS SHARE ONE WORKING TREE, NOT MERELY ONE HOST

**A3 said *"a second seat is live on this host."* Measured now, that is too weak.** `copy`, running
A3's own gate before its second commit, caught local `HEAD` moving underneath it - not `origin/main`,
**`HEAD`** - and reported it rather than proceeding. Verified by this seat:

    git worktree list  ->  /Users/rodbot/code/profrodai/org  ac0e22b [main]     ONE tree, no others
    7f25637  20:13:20  "sow 22 repo restructure ... proposed for cosign"       not this seat's act
             landed BETWEEN this seat's b12fd03 and copy's ac0e22b

**Both seats are in the SAME WORKING DIRECTORY, on the SAME BRANCH, under the SAME GIT IDENTITY, with
no worktree isolation between them.** A3 described a proximity problem. This is a shared-mutable-state
problem, and it is live right now.

**The three concrete hazards, in ascending cost:**

1. **`.git/index.lock` contention.** Cheap, loud, retryable. Already mitigated - every seat spawned
   this session carried a retry loop.
2. **A bare commit ships the other seat's staged work.** `CLAUDE.md §EXPLICIT-PATHSPEC` exists because
   this was paid once already, with 22 foreign renames landing under an unrelated directive's message.
   **With two seats staging into ONE index, that hazard stops being a discipline problem and becomes
   a race**: a correct-looking `git commit -m "..."` by either seat can carry the other's half-staged
   filing. Every commit this session used an explicit pathspec, which is why it did not happen.
3. **A `checkout`, `reset --hard`, `stash` or branch switch destroys the other seat's uncommitted
   work, silently and unrecoverably.** No retry helps. Nothing in the repo's deny-list prevents it for
   a Master seat, because those are legitimately a Master's acts.

**This is a genuine tension created by a CORRECT ruling, and it is named rather than resolved.**
`RULING-035` ruled the corpus **trunk-only for filings** and removed the two corpus worktrees - for
good measured reasons: branch filings were invisible to every inbox, and four filings had already been
stranded. That ruling is not overturned here and should not be. **Its unintended consequence is that
concurrent seats now necessarily share one tree**, because the isolation mechanism was removed as part
of fixing a worse problem. Both facts are true; the second was not foreseeable from the first.

**RULED - mitigations that do NOT require re-opening `RULING-035`:**

1. **A3's gate is EXTENDED. Checking `origin/main` is insufficient; check `HEAD` itself.**

       BEFORE=$(git rev-parse HEAD)
       ... do the work ...
       git fetch origin -q
       AFTER=$(git rev-parse HEAD)
       echo "=== HEAD moved: $BEFORE -> $AFTER ===" && test "$BEFORE" = "$AFTER"

   A3's `git log HEAD..origin/main` returns **empty** in this scenario - the other seat commits
   locally, so origin is behind, not ahead. **The gate A3 specified would have reported "all clear"
   while the tree moved.** That is an instrument whose silence looks like safety, which is this
   ruling's own recurring subject.
2. **EXPLICIT PATHSPEC IS NOT ADVISORY IN A SHARED TREE.** `git commit -m "..." -- <path>`, always,
   and print `git diff --cached --name-only` first. A bare commit is now a collision, not a style
   lapse.
3. **NO DESTRUCTIVE TREE OPERATION WITHOUT ANNOUNCING IT.** No `checkout`, `reset --hard`, `stash`,
   `clean` or branch switch by any seat while another may be live. If a Master needs one, it
   establishes solitude first - and there is currently **no mechanism to establish solitude**, which
   is the honest gap this amendment leaves open.
4. **Untracked files are not yours unless you made them.** `tools/stream-instruments/session-costs.jsonl`
   sat untracked through this entire session; three separate seats correctly left it alone.

**REPORTED, NOT RULED - the two open questions this exposes, for the operator and both Sparring seats:**

- **Should concurrent seats in one corpus get worktree isolation back**, in a form that does not
  re-create `RULING-035`'s invisible-filings failure? A worktree whose commits land on `main` by a
  merge ritual rather than by shared checkout would satisfy both, at a cost.
- **Is one git identity per host correct?** Two seats writing as `Mator Clawson` makes attribution
  impossible after the fact. A per-seat committer name would make every collision self-documenting
  and cost nothing.

**Also recorded, because it will confuse a reader otherwise: the two seats declare DIFFERENT execution
models.** This seat is `AGENT` (§4). `zeo-sparring SOW-22` declares `execution_model: RELAY` in its
frontmatter. **Both are correct** - the field is per-seat, not per-corpus, and §4 rules the model for
*this* seat rather than for the org. A seat reading §4 as an org-wide fact would mis-describe its
neighbour.

## A4.1 - `zeo-sparring SOW-22` IS RECEIVED, AND ROUTED RATHER THAN ANSWERED

The gate surfaced it, so this seat records receipt rather than letting it sit. `SOW-22` is
`status: RULING-REQUESTED`, `restaufwand: 72` (the outstanding course units), and asks a co-signer
three questions with leans stated - instrument home, sources relocation, and a work-repo `CLAUDE.md`.

**This seat does NOT cosign it, and the refusal is the ruling.** `SOW-22` asks for a **co-signer**.
Under `RULING-039 §2` the zeo Sparring is that project's strategy layer, which sits **above** the
Master, not beside it. **A Master cosigning a Sparring's proposal inverts the review direction** -
it would make the reviewed party the reviewer's authority. `RULING-039 §3` left org-scope cosign
routing deliberately unresolved with a lean, and this is exactly the case it anticipated.

**What is genuinely Master's, and is answered here:**

- **On (b), sources relocation:** the seat's own instinct is right and is now doctrine, not lean.
  **A seat does not move another tree's files** - that is `CLAUDE.md §7`'s circle-of-control, and
  `brand` has no seat, no project tree, and an owner who is the operator. **Authorisation is the
  operator's.** `RULING-039 §1` and `RULING-038` A1 already corrected `TOPOLOGY.md` to stop asserting
  the ZEO corpus lives in `brand`; **whether it should is the same open topology question**, and
  consolidating into `zeo/sources/` is a plausible answer to it. Related and material: `SOW-22`
  states **[RELAYED, not verified by this seat]** that an old-host commit-and-push of `brand` is
  still required. **If true, §0's "the migration is orderly and complete" holds for the CORPUS and
  for `zeo`, and does NOT hold for `brand`.** That is the fourth thing §0 did not check, and it is
  escalated to the operator as the one genuinely decaying item this session found.
- **On (a) instrument home and (c) work-repo `CLAUDE.md`:** both are zeo-lane calls with the zeo
  Sparring's leans already stated and reasoned. **This seat has no jurisdiction and offers no lean.**
  `RULING-039 §6` - this ruling does not touch the zeo lane.

**Routed to: the operator** (b's authorisation, and the cosign-routing fork at `RULING-039 §3`),
**and to the profrod Sparring** if the operator rules the center-of-gravity option.

---

- PROFROD Master, `matormini-01`, 2026-08-07, A4.
