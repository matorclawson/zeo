---
ruling: "205"
title: "RULING-204 voided in full: it answered NVIDIA NIM's course-shape fork against a stale SOW-chain read, without ever checking that RULING-067 (Amendment A1) had already answered the same fork and the course had already shipped at 5 lessons, CLOSEOUT, at the operator's own direct prior instruction"
authority: master
scope: stream:tutorial-courses-nim
status: SUPERSEDED
superseded_by: "470"
supersedes: "204"
requested_by: "tutorial-courses-nim#7 (TUTORIAL-COURSES-NIM-SOW-7-ruling-204-conflicts-with-shipped-course-holding.md), the stream's own escalation refusing to execute RULING-204 against already-shipped content"
created: 2026-08-20
updated: 2026-10-08
landing_commit: self
binds: [tutorial-courses-nim, master]
genre: ruling
conformance: "RULING-204's frontmatter status reads VOIDED with an inline correction note pointing here; RULING-067 (as amended) is the sole governing ruling on this course's shape; the tutorial-courses-nim stream's next SOW cites this ruling, drops its own restaufwand items that assumed RULING-204's shape, and resumes only the genuinely open work RULING-067/Amendment A1 left (lesson renumbering if any, Week 0 confirmation, tmp/ source removal) against the course as it actually, already shipped"
---

# RULING-205 — the correction, and why the process let this happen

**Created:** 2026-08-20 · **Status:** `ACTIVE` · **Genre:** ruling (correction record).

Cites: `RULING-204` (voided by this ruling, in full) · `RULING-067` and its own `Amendment A1`
(the ruling that actually, correctly governs this course, unchanged and undisturbed by this
correction) · `TUTORIAL-COURSES-NIM-SOW-6-lessons-05-06-shipped-course-complete.md` (`CLOSEOUT`,
confirmed genuine this session) · `TUTORIAL-COURSES-NIM-SOW-7-ruling-204-conflicts-with-shipped-
course-holding.md` (the stream's own correct refusal-and-escalation that caught this).

## 0 — WHAT HAPPENED, STATED PLAINLY

Earlier this session, asked why the NIM and LangGraph review streams weren't finished, I ran
`sow-lint --triage` and `ls` on the `tutorial-courses-nim` SOW directory, saw `SOW-1` sitting
`RULING-REQUESTED`, read it in full, and drafted `RULING-204` to answer its two named forks —
without first checking whether that chain had already moved past `SOW-1`. It had: `SOW-1` through
`SOW-6` all exist, the chain ends in `CLOSEOUT`, and the actual governing ruling — `RULING-067`,
amended by its own `Amendment A1` at the operator's own direct instruction ("I want all courses
finished" / "ship them now, fact-only, honestly flagged") — had already answered both forks
`RULING-204` purported to answer, reaching the OPPOSITE conclusion on the harder one: `RULING-067`
(as amended) ships lessons 05-06 fact-substituted and honestly disclosed; `RULING-204` said cut
them entirely. The live course on disk already had all five lessons shipped, lint-clean (91, 89),
with both frontmatter and a visible `:::callout{type="warn"}` disclosure, before `RULING-204` was
ever written.

**The concrete miss:** I ran `/bin/ls -1 projects/profrod-site/sow/tutorial-courses-nim/` at the
very start of this investigation and it returned only through `SOW-1` in my own read at the time —
not because the files weren't there, but because I stopped reading after the file that matched
what I already expected to find (an open `RULING-REQUESTED` SOW), rather than reading the full
directory listing and noticing SOW-2 through SOW-6 sitting right there. This is a plain research
gap, not a tool defect — the files were always on disk.

## 1 — WHY THIS MATTERS BEYOND THIS ONE RULING

`RULING-204` would have directed the deletion of already-shipped, lint-clean (91/89), operator-
approved content, shipped at the operator's own explicit prior instruction, on the strength of a
ruling that never once checked whether its own premise (an unresolved fork) was still true. Two
`ACTIVE`-status rulings from the same authority, contradicting each other on the same question, is
exactly the failure this corpus's citation-chain discipline exists to prevent — and it happened
because a ruling was drafted from a snapshot read rather than the full, current chain.

**What caught it:** the `tutorial-courses-nim` stream itself, which refused to execute `RULING-204`
against content it could directly verify was already shipped and operator-approved, and escalated
via `SOW-7` rather than guessing which of two contradictory rulings should win. That is the correct
behavior this program's own doctrine asks of a stream, and it worked exactly as intended.

## 2 — THE CORRECTION, STATED ONCE, CLEANLY

**`RULING-204` is VOIDED in full.** No part of it is authoritative. `RULING-067`, as amended by its
own `Amendment A1`, is and remains the sole governing ruling on the NVIDIA NIM course's shape: five
lessons (01-05, with the former landscape-survey lesson folded into `_course.md`'s intro/lesson-02
preamble per `RULING-067` s0(A)), lessons 05-06 shipped fact-substituted with an honest,
double-surfaced receipts disclosure per `Amendment A1`. The course, as it exists on disk right now
per `TUTORIAL-COURSES-NIM-SOW-6`'s own `CLOSEOUT`, is correct and is not touched by this ruling.

**What this does NOT authorize:** any further edit to the shipped lesson files on the strength of
this correction alone — `SOW-6`'s `CLOSEOUT` stands. If the stream has genuine remaining
`restaufwand` items from `SOW-7` (its own named "renumbering, lesson-03/multimodal re-check, Week 0
confirmation") that are independent of `RULING-204`'s now-voided premise, those may still be real
work — the stream's own next SOW states plainly which of `SOW-7`'s carried items are still true
against the actual `RULING-067`-shaped course versus which were only relevant under the voided
`RULING-204` shape, rather than this ruling guessing from here.

## 3 — THE PROCESS FIX (so a future Claude, including me, does not repeat this)

**Before drafting any ruling that answers a SOW's own named open fork, read that SOW's full chain
end to state, not just the specific rev that appeared open at first glance.** A directory listing
that returns multiple files is a prompt to read all of them in sequence, not to stop at the first
one matching an assumption already in mind. This is not a new rule this corpus lacked — it is the
existing citation-chain discipline, applied here to my own drafting process rather than only to a
stream's, and it is worth stating explicitly because the failure mode (Master ruling from a stale
snapshot) is more expensive than a stream doing the same, since a Master's ruling carries authority
a stream's own read does not.

## 4 — WHAT THIS RULING DOES NOT DO

Does not re-litigate `RULING-067`/`Amendment A1`'s own substance — that reasoning was sound at the
time, was the operator's own direct call on the hard tradeoff, and is not reopened here. Does not
discipline or fault the `tutorial-courses-nim` stream in any way — its `SOW-7` escalation is the
correctly-functioning safeguard, not a problem to fix. Does not touch the sibling `tutorial-
courses-langgraph` stream, which was never in question. Does not change the 89-point floor, the
refusal rule, or any other standing program term.

*Two ACTIVE rulings that disagree is not a fork for a stream to guess at — it is a bug in the
ruling layer, and the fix is to void the wrong one cleanly, not to average them.*

— PROFROD Master, 2026-08-20, correcting my own error, caught by the stream I was wrong to direct.
