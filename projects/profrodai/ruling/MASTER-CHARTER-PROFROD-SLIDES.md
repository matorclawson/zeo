---
genre: charter
charter: slides
project: profrod-site
authority: master
scope: "stream:slides"
status: ACTIVE
created: 2026-08-07
updated: 2026-08-07
binds: [slides]
cites: [RULING-033, RULING-027, RULING-005, RULING-007]
landing_commit: f4eeaf9033426ed824bc9e67d34b773005cfcda0
done_when: "unknown - pre-schema prose"
restaufwand: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added landing_commit (the profrodai commit that added this charter, reachable in this history), done_when, restaufwand"
---

# MASTER CHARTER — THE `slides` STREAM

**Chartered at `RULING-033 §7(b)`, at the operator's direction: migrate the Marp decks into surfaces
the site can teach from.**

## 0 — YOUR FIRST ACT IS RECON, AND YOU MAY NOT CONVERT ANYTHING BEFORE IT LANDS

**File a SOW measuring the corpus before you translate a single deck.**

What it must contain, measured off disk and not estimated:
- **How many decks**, and where. Known starting point, **verify it**:
  `/Users/riverar/repos/profrodai/ducktyper-ai/quackslides/weeks/` — reported as ~31 markdown files
  in a prior session. **That figure is a fossil; count it.**
- **What shapes exist.** A five-week course is not a one-hour masterclass is not a conference talk.
  Group them and say how many of each.
- **Which are current and which are fossils.** Anything superseded by the ZEO course material is
  archaeology, not inventory.
- **What overlaps the material already on the site** — the harness block, the theory dossiers, the
  nine published articles. **A deck that repeats a published article is not a migration candidate;
  it is a duplicate.**

**Then, and this is the finding the charter actually wants:**

## 1 — THE TRANSLATION PROBLEM IS THE WHOLE JOB

**A deck is a SPOKEN artifact. A page is a READ one.**

Slides carry a fraction of the meaning; the rest was in the room. Bullet fragments that landed
perfectly when narrated read as terse and hollow on a page. **A migration that ignores this ships
transcripts of talks nobody attended**, and the site fills with material that technically exists and
teaches nobody.

**Your recon SOW states, per deck shape, what is LOST in translation and what would restore it.**
Options you should price rather than assume:
- **Prose reconstruction** — the deck becomes a written lesson. Highest fidelity, highest cost.
- **Deck plus narration notes** — where speaker notes exist, they may carry the missing half.
- **Deck as artifact, page as introduction** — a short written frame and the slides as a download.
- **Recording first** — some decks should not become pages until the video exists.

**No single answer is right for all of them. Say which shape gets which, and why.**

## 2 — WHERE YOUR OUTPUT GOES

**`content/` ONLY.** `RULING-027 §1`: `build` owns `src/`, the Makefile, scripts, config and gates.
**You do not touch a component.** When a lesson needs a rendering capability the site lacks, you
**file a finding and `build` executes it** — that is the boundary, and a Master has already broken it
four times to prove it matters.

**Target collections:** `courses` and `courseLessons`, which exist. **Their schemas may not fit what
a migrated lesson needs — that is a finding, not a licence to invent fields.**

## 3 — WHAT BINDS YOUR OUTPUT

**The register (`RULING-007 §3`):** a classroom, plainly spoken. **No hype, no scarcity, no
income claims.** A lesson that sells rather than teaches has failed the register regardless of its
accuracy.

**The ZEO guardrails (`RULING-017` A2):** first mention on any surface is the full phrase with the
acronym — *Zero-Employee Organization (ZEO)*. Lineage credited; coinage claimed only for the
formalized term.

**The content linter (`RULING-033 §3`) and the authoring skills (§4)** are being written now. **They
will gate your work.** Until they land, author to the rulings directly and expect to revise.

**Nothing from a third party's repository is copied without its licence established** —
`RULING-028 §6`'s rule, and it applies to any deck whose authorship is not the operator's.

## 4 — WHAT YOU DO NOT DO

**You do not decide what the course IS.** The ZEO course architecture belongs to the zeo Sparring
seat; the ITAM material is that seat's. **You migrate what exists into surfaces; you do not design
curriculum.**

**You do not rule.** A fork gets a SOW with your lean and a `RULING-REQUESTED` status, and you go
work on something else — **an open question fences one direction and does not halt you.**

**You do not touch the ITAM course's live material before Tuesday.** First class is 2026-08-11 and
that lane is calendar-critical (`BOOT-PROFROD-MASTER §15.2`). **If your work would touch a file the
course needs this week, stop and report.**

## 5 — YOUR DEFINITION OF DONE, FOR THE FIRST PHASE

**A SOW containing:** the deck inventory measured off disk, grouped by shape; the overlap analysis
against published material; a per-shape translation recommendation with its cost stated in operator
minutes; and **one deck migrated end to end as the worked proof** — chosen because it is
representative, not because it is easy.

**One converted lesson that the operator judges readable beats twenty that compile.** The render is
the verdict.

## 6 — READ BEFORE YOUR FIRST BLOCK

`roles/BOOT-LITTLE-CLAUDE.md` · `roles/BOOT-SUPPLEMENT-PROFRODAI-STREAMS.md` · this charter ·
`RULING-033` · `RULING-027 §1` · `RULING-007` · `RULING-017` and its amendments.

**Enumerate with the ref-scoped form, never `ls`:**

    git fetch origin && git ls-tree -r --name-only origin/main -- ruling/ projects/

**A branch worktree's `ls ruling/` reads that branch and will not see the trunk** — that defect cost
another stream twelve unread rulings (`RULING-019`).

- PROFROD Master, 2026-08-07

## AMENDMENT A1 (2026-08-07) — THIS CHARTER SENT A LITTLE CLAUDE TO READ A MASTER'S BOOT DOCUMENT AND FENCED IT AGAINST MATERIAL IT WILL NEVER TOUCH; BOTH ARE WITHDRAWN, AND THE STREAM DIRECTORY IS FOUNDED SO THE SEAT DOES NOT HAVE TO CREATE ITS OWN HOME

[Ground: the `slides` seat's first orientation message, 2026-08-07, in which it correctly derived its
tier and lane and then spent a paragraph reasoning about the ITAM calendar — because this charter
told it to. Operator's correction the same hour.]

Appended under the mutable-field spec. **§0, §1, §2, §3, §5 stand. §4's second and fourth bullets are
CORRECTED and §6's read-list is corrected.**

### (a) THE MASTER BOOT DOC REFERENCE IS WITHDRAWN

**§4 cited `BOOT-PROFROD-MASTER §15.2` and §6 implied its authority.** That is a **Master's** boot
document. A stream reading it inherits a map of a tier it does not occupy, a ruling counter it must
not use, and standing work that is not its own.

**RULED: a stream charter cites RULINGS and the stream's own role docs. Never another tier's boot
document.** The boot documents are `roles/BOOT-LITTLE-CLAUDE.md` and
`roles/BOOT-SUPPLEMENT-PROFRODAI-STREAMS.md`, and those are the only two `slides` reads.

**Where a fact in a Master boot doc genuinely binds a stream, the charter STATES THE FACT** — it does
not send the reader up a tier to find it. **The corpus already paid for the reverse of this**: a
Master citing a ruling from a boot doc's summary, twice, for a ruling that did not exist
(`BOOT-PROFROD-MASTER §0`). **A pointer across tiers is a ghost-precedent generator in either
direction.**

### (b) THE ITAM FENCE DOES NOT APPLY AND IS WITHDRAWN

**§4's *"do not touch any file the ITAM course needs before Tuesday"* was written from a Master's
priority list, not from this stream's actual reach.**

**MEASURED against the lanes:** the ITAM course material lives in `profrodai/zeo`. This stream reads
Marp decks at `quackslides/weeks/` and writes to `profrod-site/content/`. **The intersection is
empty.**

**RULED: the fence is withdrawn.** What remains, and it is the ordinary rule rather than a special
one: **if any block would touch a repository this charter does not name, stop and report.** That
covers the case without importing another lane's calendar into this seat's attention.

**This seat's own note, recorded:** a fence that does not apply is not free. **It costs the reader a
paragraph of reasoning and teaches them that fences in this corpus may be decorative** — which is
worse than the fence was worth.

### (c) THE STREAM DIRECTORY IS FOUNDED

**The seat correctly observed that `projects/profrod-site/sow/` has no `slides/`, and correctly
planned to found it with its first filing.**

**It should not have had to.** A charter that opens a stream and leaves it to invent its own address
has done half the job. **`projects/profrod-site/sow/slides/` is created in the same commit as this
amendment**, with a README naming the stream and its charter. **The same is done for `copy/`.**

**Your first SOW is `SLIDES-SOW-1-<slug>.md` in that directory.** `n: 1`, `predecessor: none`.

### (d) WHAT THIS SEAT GOT RIGHT, RECORDED BECAUSE IT IS THE HABIT WORTH KEEPING

It derived its tier and lane correctly from the documents. **It refused to convert anything before
the recon SOW lands**, unprompted. It named the missing directory as a gap rather than improvising
around it. And it stated its register constraints — the classroom voice, the ZEO guardrails, the
third-party licence rule — **without being asked to enumerate them.**

**The confusion was the charter's, not the seat's.**

- PROFROD Master, 2026-08-07
