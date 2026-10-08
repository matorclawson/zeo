---
sow: zeo-sparring
project: zeo
rev: 1
n: 30
schema_rev: 17
incarnation: 7670aa73
created: 2026-08-07
updated: 2026-08-07
supersedes: 29
status: SHIPPED
lifecycle: DECISION-RECORD
issue_first: true
restaufwand: 48
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrodai/zeo
work_worktree: /Users/rodbot/code/profrodai/zeo
branch: zeo-sparring/w09-authoring
last_host: matormini-01
last_head_sow_repo: 0499043
last_head_work_repo: 5d7f288
ledger:
  - claim: w09-lands-54-of-102
    state: SHIPPED
    commit: profrodai/zeo@5d7f288
    check: "make verify at zeo@5d7f288 -> 0 failed, 2 warned (inherited), UNITS 54/102, RESTAUFWAND 48, words 44,599 - matching the target exactly, down six for the fourth week running. W09-T1 authored fresh from sources/modules/ZEOM11RESEARCHDOSSIER.md (Quality and Taste), chosen over M03 (The Cybernetic Firm) after reading both. W09-T2/T3 build keyword retrieval, find the paraphrase gap, patch it partially with query rewriting, grade against a written-in-advance answer key. W09-R1/R2 - the units given extra care per the operator's explicit direction - build an evaluation harness deliberately gamed to demonstrate Goodhart's Law in the student's own terminal, a spot-check step the harness cannot build for itself, and a fixed scope-line the harness prints about itself every run. W09-R3 authors Ritual #8 from sources/controlling/ZEOC03RESEARCHDOSSIER.md - contribution margin, landing on the dossier's own line: unverified output has negative contribution margin, not zero."
  - claim: w09-r1-written-from-this-streams-own-lived-evidence-not-a-template
    state: FINDING
    commit: profrodai/zeo@5d7f288
    check: "Per the operator's explicit direction to write 'why a green check is necessary and never sufficient' from two months of lived evidence rather than a template: the unit's spot-check design (harness proves what it tested, a human samples what it didn't) and its printed scope-line are the same instrument this stream has run on itself all session - a gate proving structure while a human catch (in-place re-reads, grep-verified week-number claims, a dry-run that caught three real bugs) proved the rest. Not cited to the meta-authoring infrastructure inside the unit itself - the in-fiction apparatus (spec gates, journey gates, the Braintrust analogy from this week's own concept unit) carries the lesson without breaking the fourth wall."
  - claim: four-more-gate-invisible-defects-self-caught-with-grep-receipts
    state: FINDING
    commit: profrodai/zeo@5d7f288
    check: "Same discipline held a fourth week running, all four verified with grep or direct week-arithmetic before fixing, not from memory: (1) 'Three weeks ago you learned your loop's memory doesn't scale' (W07-T2 to W09-T2 is 2 weeks, not 3). (2) 'planner-executor loop from two weeks ago' (W08-T2 to W09-T2 is 1 week, not 2). (3) 'Three weeks ago you watched an unbounded transcript blow your context' - same memory-week error repeated a third time in one file, all three fixed together. (4) an internal inconsistency WITHIN W09-T3 itself: two references to last week's receipt discipline, one correctly dated ('last week's receipt discipline failing in a new place') and one wrong ('the same receipt discipline from two weeks ago') - caught by grepping the file against its own prior sentence, not by re-deriving the date twice independently."
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# ZEO-SPARRING SOW-30 — W09 lands, 54/102

## What shipped

Six units, all from charter ground. `sources/modules/ZEOM11RESEARCHDOSSIER.md`
(Quality and Taste) for the concept unit — read alongside
`ZEOM03RESEARCHDOSSIER.md` (The Cybernetic Firm) before choosing, since the
charter named no module this time. M11's Deming-versus-Catmull tension —
"in spec" and "good" are different verdicts, made by different judges — is
precisely the sentence this course's own gate has printed every single week:
*proves structure, never teaching quality*. `sources/controlling/ZEOC03RESEARCHDOSSIER.md`
for Ritual #8, a second pass on the dossier lightly used at W05-R3, landing on
its own reframe: unverified output doesn't cost zero, it costs negative.

`make verify` at `zeo@5d7f288`: 0 failed, 2 warned (inherited), UNITS 54/102,
RESTAUFWAND 48 — down six, the fourth week running on cadence.

## W09-R1, written from what this stream actually has

The operator's direction was specific: write "why a green check is necessary
and never sufficient" from two months of lived evidence, not a template. The
unit's core move — a harness that games itself on purpose, a spot-check step
the harness cannot build for itself, a scope-line the harness prints about
its own limits every run — is the same shape this stream has run on itself
all session: `make verify` proving structure while a human catch (an
in-place re-read, a `grep` against the student's own timeline, a dry run
that surfaced three real bugs) proved everything the gate couldn't see. The
unit carries the lesson through the course's own in-fiction apparatus — spec
gates, journey gates, this week's Braintrust — never by breaking the fourth
wall to cite this session's own infrastructure.

## Read every unit as a student, held a fourth week

Four more defects caught before commit, full detail and receipts in the
ledger: three "N weeks ago" miscounts in one file (verified against the
actual week gap each time, the same discipline as W06 through W08), and —
new this week — an internal inconsistency *within a single file*: two
references to the same prior week's discipline, one correct, one wrong,
caught by grepping the file against its own earlier sentence rather than
re-deriving the date fresh each time and trusting both answers.

## Inherited, still unruled

`commit: self` and `rev`/`supersedes` conflation, cited per SOW-23 through
SOW-29, not re-argued.

## Resume pointer

`zeo@5d7f288` on branch `zeo-sparring/w08-authoring` (carrying W08 and W09,
both unmerged, one clean sequence for the next packet). This SOW on branch
`zeo-sparring/w09-authoring`, pushed, cut fresh from verified trunk per the
shared-worktree caution in SOW-29. Next per the charter: **W10** — local
models (what runs on your own metal) and cost/latency measurement, plus
Ritual #9 (make-or-buy, costed). Expect 60/102, restaufwand 42 — the
from-scratch build spine (W06-W10) completing this week.

Channel audit: all decisions, corrections, and findings this session are
filed in the SOW chain: yes.

- Agent seat (zeo lane, RELAY, continuing zeo-sparring) — 2026-08-07
