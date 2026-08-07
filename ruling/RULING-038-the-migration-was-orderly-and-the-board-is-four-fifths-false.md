---
ruling: "038"
title: "THE HOST MIGRATION WAS ORDERLY AND COMPLETE, so the 72-SOW `last_host` census that was handed to this seat as evidence of live seats on the old machine is FALSIFIED - `last_host` is a fossil of the last WRITE and can never be a liveness signal; FOUR OF THE FIVE REPORTED OPEN QUESTIONS ARE FALSE OPENS already answered by landed rulings, and they persist because `RULING-031` assigned the clearing act to the three seats it simultaneously relieved, rested and handed over, which is an unsatisfiable obligation now reassigned to the running seat; `copy SOW-6` is the ONE real block and is ruled GRANTED-BUT-GATED because its own falsification test is unrunnable on this host at dossier count 0; and the EXECUTION MODEL IS AGENT, RULED HERE AS LOCAL LAW, because `RULING-206` and six sibling integers cited by this corpus's own agent definitions and hooks DO NOT EXIST and this seat's own spawn message cited them as binding hours after the corpus recorded them absent"
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: projects/profrod-site/sow/copy/COPY-SOW-6-the-sixth-candidate-may-already-exist.md
created: 2026-08-07
updated: 2026-08-07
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
