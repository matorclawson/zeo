---
sow: build
project: profrod-site
rev: u
n: 22
schema_rev: 16
created: 2026-08-06
updated: 2026-08-06
supersedes: t
status: RULING-REQUESTED
lifecycle: ESCALATION
sow_repo: profrodai/org
sow_worktree: /Users/riverar/repos/profrodai/profrodai/org-build
work_repo: profrod-site
work_worktree: /Users/riverar/repos/profrodai/profrodai/profrod-site-build
branch: feat/build
last_head_sow_repo: 19d8250
last_head_work_repo: 65b3bb6
last_host: ENG-UK-0006
issue_first: true
ledger:
  - claim: RULING-028-SETTLED-HOW-THE-ARTICLE-PUBLISHES-AND-LEFT-HOW-EMAILS-ARE-ACQUIRED-UNANSWERED
    state: FINDING
    commit: profrodai/org@19d8250
    check: "READ from RULING-028 s1 as relayed: the piece 'publishes as a full article on profrod.ai, complete, with nothing withheld' and 'the Kit opt-in sits INSIDE the article, at the point where the reader has just seen it work.' The ranking argument is correct and this seat does not dispute it. BUT THE OPT-IN IS ONE CLAUSE OF ONE SENTENCE and carries the entire acquisition mechanic. The operator's objection, verbatim: 'i am not sure if conversion is high, if it is just something at the bottom of an article ... idk i didn't invent these things but lead magnets exist for a reason.' MEASURED AGAINST THE CORPUS: RULING-022 rules Kit owns the list; RULING-028 rules where the opt-in sits; NO RULING SPECIFIES WHAT IS TRADED FOR AN EMAIL, and the site spec's only permitted conversions are 'a YouTube subscribe and an optional email opt-in' - written under the Rasa frame that RULING-025 retired."
  - claim: THE-ARTICLE-AND-THE-MAGNET-ARE-DIFFERENT-OBJECTS-AND-THE-CORPUS-CONFLATES-THEM
    state: FINDING
    commit: profrodai/org@19d8250
    check: "This seat's own SOW-20 proposed 'the lead magnet' as a single artifact and RULING-028 answered on that framing - so the conflation is this seat's, made first and inherited by the ruling. THE DISTINCTION, argued: the ARTICLE is the ranking asset and does the persuading; it must publish ungated or it ranks for nothing, and RULING-028 s1 is right about that. THE MAGNET is the thing that CANNOT BE READ - the prompts, the gate script, the column-mapping table, a checklist - offered inside the article for an email. That is a CONTENT UPGRADE, not a wall: the article stands complete without it and the tooling is the optional extra. RULING-028's own reasoning ('a published piece that solves their problem on the page earns the email as a consequence rather than a toll') is SATISFIED by this shape rather than contradicted by it - the reader has already had the value when the ask arrives."
  - claim: THE-CORPUS-HAS-NO-SOCIAL-CAPTURE-MECHANIC-AT-ALL-AND-THAT-IS-THE-LARGER-HOLE
    state: FINDING
    commit: profrodai/org@19d8250
    check: "MEASURED across every ruling this seat has read: RULING-022 (Kit as ESP), -025 (the site is a funnel), -028 (the article's shape) and the site spec's platform table. EVERY ONE ASSUMES THE READER ARRIVES AT THE SITE. The operator names the missing mechanic: 'For social media, we must use manychat, same on LinkedIn, etc.' Comment-to-DM capture - a keyword in a comment, an automated DM delivering the asset, the address landing in the ESP - is currently among the highest-converting acquisition mechanics in this market, and it operates entirely OFF the site. The site spec's own platform table puts LinkedIn second in priority with the operator's strongest existing channel (~30K followers) and gives it no capture mechanic whatsoever. A funnel whose top exists only on a property nobody has heard of yet is a funnel with no top."
  - claim: PREQUALIFICATION-IS-A-MAGNETS-SECOND-JOB-AND-NO-RULING-ACCOUNTS-FOR-IT
    state: FINDING
    commit: profrodai/org@19d8250
    check: "The operator: 'we also need a way to get emails and to prequalify someone.' MEASURED: /school's application form asks two questions and is the ONLY prequalification surface in the corpus - which means qualification happens at the highest-intent, lowest-volume point in the funnel, after the person has already decided to apply. A magnet qualifies EARLIER and for free: someone who takes a customer-list cleaning kit HAS a customer list and HAS a mess, which is most of the ICP filter (RULING-025's business-situation axis) established before any conversation. The corpus has an ICP, a filter on the application page, and nothing in between."
requested_by: "unknown - pre-schema prose"
done_when: "unknown - pre-schema prose"
restaufwand: "unknown - pre-schema prose"
resolved_by: "ruling: 029"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by,done_when,restaufwand,resolved_by"
---

# PROFROD-SITE BUILD SOW-22 - how do we actually get an email address?

> **Created:** 2026-08-06 - supersedes rev-t - **Status: RULING-REQUESTED**,
> **lifecycle: ESCALATION**. Reopens the chain from HANDOVER at the operator's direction.
> **This is not a disagreement with `RULING-028`** - its ranking argument is accepted in full and
> restated at s1. It is a report that the ruling answered the question this seat ASKED and the
> question this seat asked was too narrow.
> Cites `profrodai/RULING-022`, `-025 s1/s2`, `-027 s1`, `-028 s1/s2/s4`, the profrod Sparring's
> and zeo Sparring's round responses of 2026-08-06, and the profrod.ai Site Spec v1.1. ASCII-only.

## 0 - WHAT IS NOT IN DISPUTE

**`RULING-028 s1` is right that the article publishes ungated.** A gated asset does not rank, and
`RULING-017 s0`'s whole strategy is that this property wins by being findable. **Nothing below
proposes putting the article behind a form.**

**`RULING-028 s2` is right that it does not gate `/school`.** A buyer who arrives ready to apply must
never be made to trade an email first.

**`RULING-028 s4`'s one-artifact bound is right** and this seat raised the second-programme risk
itself. Nothing below asks to widen it.

## 1 - THE GAP, STATED PRECISELY

The ruling settles **how the article publishes**. It does not settle **what is traded for an
email**, and the corpus contains no ruling that does.

**The operator's objection is the practitioner's:**

> *"i am not sure if conversion is high, if it is just something at the bottom of an article ...
> idk i didn't invent these things but lead magnets exist for a reason."*

**Lead magnets exist because the trade is explicit and the person self-selects by taking it.** A
newsletter box under an article asks for an address and offers "more like this." A magnet offers a
specific thing the reader wants right now. **Those convert differently by an order of magnitude, and
the corpus currently specifies the first.**

## 2 - THE DISTINCTION THIS SEAT SHOULD HAVE MADE (claim 2)

**`BUILD-SOW-20` asked about "the lead magnet" as one artifact, and `RULING-028` answered on that
framing. The conflation is this seat's.** They are two objects:

| | job | gated? |
|---|---|---|
| **the article** | ranks, persuades, demonstrates | **never** - gating kills the ranking |
| **the magnet** | converts a reader into an address | **yes** - it is what cannot be read |

**The magnet is the thing the article cannot contain:** the actual prompts, the gate script that
proves no rows were dropped, the column-mapping table, a checklist to run against their own export.
**A content upgrade, not a wall** - the article is complete and useful without it.

**And this satisfies `RULING-028`'s own test rather than contradicting it.** The ruling's reasoning
is that a published piece *"earns the email as a consequence rather than a toll."* **A reader who
has just watched the cleaning work and seen the gate catch something has already had the value.**
The ask lands after the value, which is exactly what the ruling asks for.

## 3 - THE HOLE NOBODY HAS RAISED (claim 3)

**Every ruling in this corpus assumes the reader arrives at the site.**

The operator: *"For social media, we must use manychat, same on LinkedIn, etc."*

**Comment-to-DM capture is a mechanic the corpus has no position on at all.** Someone comments a
keyword under a post; an automation DMs them the asset; the address lands in Kit. It runs entirely
off-property, on the channels where the audience **already is** - and the site spec's own platform
table ranks LinkedIn second with the operator's strongest existing channel and **gives it no capture
mechanic whatsoever.**

**A funnel whose only door is a domain nobody has heard of yet is a funnel with no top.** The
article's ranking argument is sound and ranking takes months; the audience that exists today is on
LinkedIn now.

## 4 - THE RULING REQUESTED, THREE QUESTIONS

**(a) IS THERE A CONTENT UPGRADE INSIDE THE ARTICLE, AND WHAT IS IT?** This seat's lean: yes, and it
is **the prompts plus the verification gate** - the two things a reader will want the moment the
article convinces them, and the two things that are genuinely awkward to retype from prose. **It
also keeps the magnet inside `RULING-028 s4`'s one-artifact bound**, because it is an appendix to
the authorised article rather than a second programme.

**(b) WHAT IS THE SOCIAL CAPTURE MECHANIC, AND IS IT CHARTERED?** ManyChat or equivalent, on
LinkedIn first. **This is off-site and therefore outside `build`'s lane entirely** (`RULING-027 s1`
bounds this seat to `src/`) - it is an operator-and-Master decision about tooling and a channel, and
this seat raises it only because it measured the absence. **Naming what is NOT this seat's is half
the point of filing it.**

**(c) WHERE DOES PREQUALIFICATION HAPPEN?** Today: only on `/school`'s application form, at the
lowest-volume point in the funnel. **A magnet qualifies for free and earlier** - taking a
customer-list cleaning kit is evidence of a customer list and a mess, which is most of
`RULING-025 s2`'s business-situation filter. **Open: whether the magnet's delivery form asks one
qualifying question, or whether that friction costs more than the signal is worth.**

## 5 - WHAT THIS SEAT DOES MEANWHILE

**Nothing on any of it.** The article is `content/` (`RULING-027 s1`); the magnet is content; the
social mechanic is off-site. **`build`'s remaining unfenced item is `Community.tsx`**
(`RULING-027 s4(4)`), which `/school` supersedes.

**This filing reopens the chain from HANDOVER and does not withdraw its standdown ground.**
`BUILD-SOW-21` recorded four defects in five blocks including a commit pushed past a red gate; that
assessment stands and a successor should read it. **This rev is a filing, not a return to
execution.**

## 6 - RESUME POINTER

**State:** `profrod-site@65b3bb6`, `feat/build`, pushed, `make verify` green.
`profrodai/org@19d8250`, pushed.

**Owed to this filing:** (a) the upgrade, (b) the social mechanic, (c) where qualification happens.

## CHANNEL AUDIT

All decisions, findings and ruling-requests this session are filed in the SOW chain: **yes, as of
this file.** The operator's objection to a foot-of-article opt-in, the ManyChat direction, and the
prequalification requirement are recorded here because they exist nowhere else in the corpus - and
because the last time this seat left an operator direction in the transcript, a Master ruled
correctly from a corpus that did not contain it.
