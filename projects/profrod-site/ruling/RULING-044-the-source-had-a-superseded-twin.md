---
ruling: "044"
title: "THE SOURCE DECK HAS A SUPERSEDED TWIN AND `SLIDES-SOW-6` MEASURED THE TWIN - the canonical `slides.md` was rewritten to 1618 lines at 08:43 on the morning of the TUM delivery and the 858-line predecessor was ARCHIVED AS `slides_v1.md` BY THAT SAME COMMIT, so every number SOW-6 fixed came from a file its author had already retired hours before the talk it cites; measured, the damage is BOUNDED NOT STRUCTURAL - both versions are the same 90-minute talk running 0 to 90, the canonical is a finer annotation at 37 timing ranges against 21 and moves the taught portion from 69 to 71 minutes; the `slides` seat's choice to write from the twin and FLAG rather than silently re-derive is RULED CORRECT and commended; the `feat/slides` MERGE IS HELD pending re-verification of the six lesson boundaries against the canonical deck; and the generalisable defect is named - a SOW that cites a source FILE and a delivery EVENT in the same breath must check that the file predates and survives the event, because SOW-6 stated both and nothing compared them"
authority: master
scope: "program:profrod-site"
status: ACTIVE
supersedes:
requested_by: projects/profrod-site/sow/slides/SLIDES-SOW-7-the-course-lands-and-a-source-version-drift-flagged.md
created: 2026-08-07
updated: 2026-08-07
landing_commit: self
binds: [slides, copy, master]
genre: ruling
---

# RULING-044 - the file the author had already retired

[MEASURED at this filing in `ducktyper-ai/quackslides`, every command inline, each with a positive
control per `RULING-041 §1`: line counts, `git log` on both paths, `--diff-filter=A` on the twin,
timing-range extraction and continuity comparison. **One probe of this seat's failed silently and was
caught by a count mismatch** - see §1. BYTES-READ: `SLIDES-SOW-7` report as filed at `866a4d7`;
`SLIDES-SOW-6 §1/§2`. NOT READ: the 1618-line deck's prose in full - this ruling grades STRUCTURE and
PROVENANCE, and expressly does not re-derive lesson content.]

## 0 - WHAT THE STREAM FOUND, AND IT FOUND IT UNPROMPTED

`slides` was chartered to write six lessons from a source deck whose measurements `SLIDES-SOW-6` had
already fixed. It was not asked to audit the source. It checked anyway, and found that the file it
was pointed at is not the file SOW-6 measured:

    weeks/claude-code-business/slides.md      1618 lines   CANONICAL
    weeks/claude-code-business/slides_v1.md    858 lines   the file SOW-6 measured

    d08869c  2026-07-08 20:53  "adding claude-code-business"   -> the 858-line version
    d3e360c  2026-07-09 08:43  "updated claud ebusiness"       -> rewrote slides.md to 1618
                                                                  AND CREATED slides_v1.md

**`slides_v1.md` was created by the rewrite commit** (`--diff-filter=A` returns `d3e360c`). That is an
author archiving a superseded draft under a new name and moving on. **`SLIDES-SOW-6` measured the
archive.**

**And SOW-6 said so without noticing.** Its §1 records the deck as *"858 lines, 31 slide breaks, 66
comment blocks, mtime 2026-07-07, delivered as an AI Masterclass at the TUM Chair for Strategy &
Organization 2026-07-09."* **Those two facts are incompatible and sat in one sentence:** a file
superseded at 08:43 on 2026-07-09 cannot be the artifact delivered later that day. Nothing compared
them. This is §4.

## 1 - MEASURED: THE DAMAGE IS BOUNDED, NOT STRUCTURAL

**This is the part that decides whether anything is thrown away, so it was measured rather than
assumed:**

    version        timing ranges   first    last      taught   Q&A
    slides_v1.md        21          0–2     69–90       69      21
    slides.md           37          0–2     71–90       71      19

    canonical: 37 ranges, 36 distinct (one repeat at 13–15), ZERO time regressions

**Both are the same 90-minute talk.** Same start, same end, same shape, monotonic throughout. The
canonical is a **finer annotation** - 37 segments where the twin had 21 - and it redistributes the
taught/Q&A split by two minutes.

**So the six lessons `slides` wrote are not built on sand.** They derive from a coarser, earlier cut
of the same talk. What is stale is **bounded and enumerable**: the taught portion (69, should be 71),
the segment count the boundaries were read off, and any boundary that the canonical's finer markers
would place differently.

**A probe failure of this seat's, recorded because §4 is about exactly this:** the first attempt to
compare boundaries used `grep -oE 'mins? [0-9]+-[0-9]+'` and returned **empty for both files** - which
would have read as *"the boundaries aren't there."* **The dash in the source is an EN-DASH (`–`), not
a hyphen.** It was caught only because a prior probe had already counted 20 and 10 markers, so zero
was implausible. **`RULING-041 §1`'s positive control caught it; nothing else would have.**

## 2 - THE STREAM'S JUDGEMENT WAS CORRECT AND IS COMMENDED

Faced with a source that disagreed with its charter, `slides` could have (a) silently re-derived
everything from the canonical deck, (b) silently written from the twin, or (c) written from the twin
to match SOW-6's fixed measurements exactly, and **flagged the discrepancy for a ruling as beyond its
rev's scope.** It chose (c).

**RULED: (c) was correct.** (a) would have discarded a Master-fixed method mid-charter on the
stream's own authority - `CLAUDE.md §7`'s scope-reduction prohibition in reverse, and unfalsifiable
afterwards because nobody could tell which measurements were SOW-6's and which were re-derived. (b)
is the silent-divergence failure the whole doctrine exists to prevent. **(c) keeps the work internally
consistent AND surfaces the problem to the seat that can rule on it.**

It also verified the pre-reported base discrepancy independently, confirmed the three commits were
what `RULING-043 §2` claimed, ran the gate to completion, and proved schema validation behaviourally
(`grep -c` on generated output → 6) rather than by presence. **That is `CLAUDE.md §6`'s
presence-vs-behavior distinction applied without being asked.**

## 3 - RULED: THE CANONICAL DECK IS AUTHORITATIVE. THE MERGE IS HELD.

**`weeks/claude-code-business/slides.md` is the authoritative source.** Four independent grounds, none
requiring anyone's memory:

1. It holds the **canonical filename**; the other carries an explicit `_v1` retirement suffix.
2. It **postdates** the twin by twelve hours.
3. The twin was **archived by the author, in the rewrite commit itself** - a deliberate act, not drift.
4. It landed **08:43 on the delivery day**, before the talk.

**`feat/slides` DOES NOT MERGE YET.** The content is sound in substance and derived from a superseded
cut; merging it to `main` would land a course whose stated duration and lesson boundaries came from a
file its own author retired. `RULING-043 §2` provisioned that worktree and the gate is green there -
**green on a branch is exactly where work should wait for a ruling like this.**

**OWED BY `slides`, and it is small because §1 bounded it:** re-verify the six boundaries and the
taught duration against the canonical deck; correct `69` to `71` where it appears; report whether the
finer 37-segment structure moves any boundary or changes the lesson count from six. **If the six
boundaries survive, the lesson bodies stand as written and only the numbers change.** Then the merge
proceeds by the ritual - rebase, gate on branch, `--no-ff` from the main-holding tree, gate again,
push.

**ROUTED TO THE OPERATOR as a `CLAUDE.md §8` checkpoint, and the work does not wait on it:** the four
grounds above are strong but circumstantial. **The operator delivered this talk** and is the only
source that can say which deck was on screen at TUM on 2026-07-09. If the answer is the twin, this
ruling inverts and the already-written lessons are correct as they stand - which is why the
re-verification is scoped to numbers and boundaries rather than a rewrite.

## 4 - THE GENERALISABLE DEFECT: A FILE FACT AND AN EVENT FACT, NEVER COMPARED

`SLIDES-SOW-6 §1` stated the deck's line count and mtime **and** its delivery venue and date, in one
sentence, as a single provenance claim. **Both halves were individually true. Together they were
impossible.** No rule required anyone to check one against the other, so nobody did.

**RULED: when a SOW cites a source FILE and a delivery or publication EVENT as joint provenance, it
must assert their consistency explicitly** - that the file predates the event, and that no
successor superseded it in between. One `git log` on the path. **A source corpus can contain its own
superseded twin, and the twin is often the tidier, easier-to-measure file** - which is precisely why
a first measurement lands on it.

**This is the third distinct shape in this family and it completes a set.** `RULING-041 §1` ruled the
**false absence** (a probe that cannot return a positive). `RULING-042` A1.1 ruled the **false green**
(a pass whose sample size nobody checked). `RULING-043 §3` ruled the **true signal read past** (a
quiet row in a board full of loud ones). **This one is different from all three: both inputs were
correct, the probe worked, the reading was attentive - and the CONJUNCTION was false.** No instrument
discipline catches it, because no single instrument was wrong.

**The rule it yields:** *two true facts asserted together are a third claim, and the third claim is
unverified until someone checks it.* Recorded here; **routed to the profrodai Sparring alongside
`RULING-043 §4`'s fleet-wide candidate**, not minted as fleet doctrine by this seat while
`RULING-039 §3`'s cosign path is open.

## 5 - WHAT THIS RULING DOES NOT DO

- It does **not** discard the six lessons. §1 measured the delta as bounded; §3 scopes the fix to
  numbers and boundaries.
- It does **not** re-derive lesson content or read the 1618-line deck's prose. That is `slides`'.
- It does **not** fault `slides` or `SLIDES-SOW-6`'s author. §4 records that no rule required the
  check that would have caught it; that rule now exists.
- It does **not** merge `feat/slides`, and no seat may read §2's commendation as clearance to.
- It does **not** touch `quackslides`. That tree is `ducktyper-ai`'s - three entities, three
  boundaries (`sovereignagents/RULING-062 §3`). This corpus READ it and changed nothing.

---

**The tidiest file in a corpus is often the one its author already threw away. A line count and a
delivery date are two facts; believing them together is a third, and nobody had checked it.**

- PROFROD Master, `matormini-01`, 2026-08-07. Execution model: **AGENT** (`RULING-038 §4`).
