---
ruling: "040"
title: "THE SIXTH CANDIDATE'S GAP IS NARROWER THAN `RULING-036 §5` RECORDED and its CAUSE was misdiagnosed - `copy`'s M07 read comes back positive, so the org had not FAILED TO WRITE the manager-facing session, it had failed to INDEX one it already owned; the FINDING stands and its REMEDY inverts, from authoring to indexing; the M08/M09 reads are CHARTERED as a bounded extension of the same test; the sixth candidate's DRAFT is NOT authorized and is sequenced behind the ITAM class on Tuesday because no LSE date exists on disk and `§15.2` is explicit that the course wins; and the generalisable defect is recorded - 33 dossiers sat unindexed against a candidate list built from decks, so a stream enumerated a corpus it could not see and reported a true gap with a false cause"
authority: master
scope: "program:profrod-site"
status: SUPERSEDED
superseded_by: "470"
supersedes:
requested_by: projects/profrod-site/sow/copy/COPY-SOW-8-m07-read-the-hypothesis-holds.md
created: 2026-08-07
updated: 2026-10-08
landing_commit: self
binds: [copy, slides, master]
genre: ruling
---

# RULING-040 - a gap that was a missing index, not a missing session

[BYTES-READ: `COPY-SOW-8` as filed at `8e22d36`, and `COPY-SOW-7` at `f147447`;
`RULING-036 §2/§5` and `:40`, `:126`; `RULING-034:129,139`; `RULING-005 §2` and `:142,185`;
`BOOT-PROFROD-MASTER §9` (LSE-first) and `§15.2` (the ITAM calendar fact). MEASURED at this filing:
`grep -rn 'LSE' projects ruling` filtered for dates returns an OCCASION - *"LSE, 2026"* - and **no
date**; `ITAM` appears in ZERO of `RULING-036` and the `slides` chain. RELAYED and marked: the M07
dossier's CONTENTS are `copy`'s read, not this seat's - this ruling grades the seat's method and
sequences the consequence, and does not re-adjudicate what §8 of that dossier says.]

## 0 - THE TEST CAME BACK POSITIVE AND IT CHANGES THE CAUSE, NOT THE FINDING

`RULING-036 §5` recorded the rejected sixth business-school candidate as the org's most valuable
finding: *"the most obvious business-school ask and this org cannot currently answer it... it names
the thing a buyer wants that nobody here has written."*

`COPY-SOW-6` proposed one falsification test against one file. `RULING-038 §3` gated it on a
measurement that was wrong; `RULING-038` A1 withdrew the gate; `copy` ran the test. **It comes back
positive, and by a wider margin than the hypothesis proposed.**

**RULED: `RULING-036 §5`'s FINDING STANDS. Its stated CAUSE is FALSIFIED.**

- **What stands:** no *session* for the manager whose team is being repriced has been written, indexed
  or offered. A buyer asking for it today still gets nothing. That was true and remains true.
- **What falls:** *"nobody here has written it."* The material exists. It sits in `M07`, in a
  33-dossier corpus, and has since before the candidate list was built.

**The remedy therefore INVERTS.** `RULING-033` A1(b) established that a candidate needing new material
*"is evidence the corpus lacks that session."* That inference was sound on its premise and the
premise was false: **the corpus did not lack the session, the enumerator could not see it.** The act
owed is not authoring. It is indexing, then repackaging - a far cheaper act, and one that does not
need the operator's content judgement to begin.

## 1 - THE GENERALISABLE DEFECT: A CORPUS ENUMERATED FROM THE WRONG SHELF

This is why the ruling is worth filing rather than relaying.

`slides` built the candidate list **from the deck corpus** - 31 decks, each candidate sourced by
filename, which is exactly the receipt discipline `RULING-033` A1(b) demanded and `slides` supplied
correctly. **The dossiers were never in scope**, because they live in a different repo
(`profrodai/zeo`, 33 files at `zeo/theory/`), and nothing on disk cross-references a dossier to a
candidate.

**So a stream enumerated exhaustively, cited every source by filename, reported a true gap - and the
gap was an artifact of which shelf it was standing in front of.** No rule was broken. `slides` did
not err; `RULING-036` did not err on the evidence before it. **The failure is that no artifact tells
a candidate-enumerator that a second corpus exists.**

**RULED: this is a RECORDED FINDING, not a task.** Two consequences, both small and both binding:

1. **A candidate enumeration must state which corpora it searched, by path, and which it did not.**
   An exhaustive-sounding list scoped to one shelf is the same class of instrument failure as
   `RULING-038` A1's depth-bounded `find`: **the method could not have returned the missing item, and
   its silence reads exactly like absence.** Scope is part of a measurement; an unstated scope makes a
   negative unfalsifiable.
2. **The dossier-to-candidate index does not exist and is now named.** It is not chartered here - see
   §3 - but it is on the record so the next enumerator does not rediscover it by accident.

## 2 - CHARTERED: THE M08/M09 READS, BOUNDED

`COPY-SOW-6 §1`'s own table names M08 and M09 as *"worth the same read"* if M07 came back positive.
It did. `copy` confirmed both files are present and correctly **did not read them**, holding to the
one-file bound this seat set. That restraint is the reason this extension can be granted cheaply.

**RULED: `copy` is chartered to read M08 and M09 and apply the same index-level test.** Bounds, and
they are the whole charter:

- **Read and report. Draft nothing.** No card, no candidate, no line. `RULING-036 §5`'s content
  decision is untouched by this.
- **Two files. Not the remaining 30.** A positive on M08/M09 does not self-extend to the corpus; if
  the pattern holds, the correct next act is the §1 index, which is a different act needing its own
  charter.
- **`RULING-011:326` still gates credential lines**; `RULING-027 §1` still gives `build` the `src/`
  lane. Neither is touched.
- File at a resting status with `done_when:` runnable and `restaufwand:` an integer.

**Why this is granted and the draft is not:** reading is reversible, cheap, and answers a question
already asked. Writing the session is a content act with a buyer on the other end, and it belongs to
the seat that owns the relationship.

## 3 - NOT AUTHORIZED, AND SEQUENCED: THE SIXTH CANDIDATE ITSELF

**RULED: no seat drafts the sixth candidate.** Two independent reasons, either sufficient:

**(a) It is not this seat's to authorize.** `RULING-036 §5` places it with *"the operator and this
seat"* jointly, and `RULING-036:40` / `RULING-034:139` both reserve to the operator the adjacent
judgement - *which candidate goes to LSE* - as *"a judgement about a relationship, not an
inference."* That question has now been owed **twice, across two rulings, and is still open.** A
Master who drafts the sixth candidate while the operator has not said which of the five ships is
answering a question nobody asked.

**(b) The calendar decides the sequencing, and it is not close.** Measured at this filing: **no LSE
date exists anywhere on disk.** `RULING-005:142,185` carries LSE as an *occasion* - venue and year -
and `:185` records that the subject *"appears nowhere on disk."* Against that, `BOOT-PROFROD-MASTER
§15.2`: **the ITAM course's first class is Tuesday 2026-08-11**, and 72 of 102 units remain per the
`intake/` filing. §15.2 is not a preference: *"A seat that finds itself choosing between site work
and course work chooses the course."*

**These are two different engagements and this ruling records the distinction because this seat
briefly conflated them:** ITAM is the course in the `zeo` lane with a class on Tuesday; LSE is the
CAIO track's golden page in the `profrod-site` lane with no date. **`ITAM` appears in zero of
`RULING-036` and the entire `slides` chain** - they are not the same deadline and the sixth candidate
is not on the Tuesday critical path.

**`BOOT-PROFROD-MASTER §9`'s "LSE-first" is NOT overturned** - it sequences *within* the site build,
where it still governs. §15.2 sequences *between* lanes, and it is the newer and more specific
authority. Where they meet, the course wins until Tuesday.

## 4 - OWED TO THE OPERATOR (twice-owed, and this ruling does not discharge it)

1. **Which of the five candidates goes to LSE.** Open since `RULING-034:139`, restated at
   `RULING-036:40`, still unanswered. Every downstream act on the golden page waits on it.
2. **Whether the sixth candidate gets written at all**, now that §0 shows the material exists and the
   act is repackaging rather than authoring. **This changes the price of a yes** and the operator
   should have that before deciding.
3. Both are content decisions about a relationship. **This seat has no lean on (1)** - it has never
   met the buyer - and its lean on (2) is *yes, but after Tuesday.*

## 5 - WHAT THIS RULING DOES NOT DO

- It does **not** re-open `RULING-036 §2`'s acceptance of the five candidates, or `§3`'s two
  brand-sourced cards. Both stand.
- It does **not** grade the M07 dossier's contents. That is `copy`'s read, relayed.
- It does **not** charter the dossier-to-candidate index (§1.2). It names it.
- It does **not** assign anything to `slides`. `RULING-036 §5` was right that the stream *"cannot
  close it by trying harder,"* and §1 now shows why - the material was never on its shelf.
- It does **not** touch `src/`, the `zeo` lane, or the course.

---

**A true gap with a false cause is more expensive than a false gap, because the remedy it implies is
the wrong one. Enumerate the shelf you are standing in front of, and say which one that was.**

- PROFROD Master, `matormini-01`, 2026-08-07. Execution model: **AGENT** (`RULING-038 §4`).
