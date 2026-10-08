---
sow: typeface
project: profrod-site
rev: a
n: 1
schema_rev: 16
created: 2026-08-01
updated: 2026-08-01
supersedes:
status: SUPERSEDED       # terminal: answered by RULING-016 (face: Routed Gothic) and RULING-020 (mechanism: vendor/fonts + make check-fonts), stream relieved at SOW-3/RULING-031 s3, receipt was never written because the answering ruling cited a different stream's escalation naming the same question
resolved_by: "ruling: RULING-016"   # sanctioned frontmatter-only write (RULING-014 s1 class): RULING-016:34 names TYPEFACE-SOW-1 directly even though its own requested_by points at motion-elements SOW-15, the sibling escalation that raised the same fork
lifecycle: ESCALATION
sow_repo: profrodai/org
sow_worktree: /Users/riverar/repos/profrodai/profrodai/org
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/profrodai/org
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: ffed939
last_head_work_repo: ffed939
issue_first: true
ledger:
  - claim: write-on-consumes-arbitrary-text-so-a-face-is-needed
    state: FINDING
    commit: e37aaec
    check: "MOTION-ELEMENTS-SOW-8 s7 (merged to main at e37aaec): the write-on reveal delivers text via a PROP - arbitrary at authoring time, not a fixed editorial set. And the flywheel directive s1 mandates one atom daily: in-universe labels carry episode-specific text, so a hand-authored SVG-path set grows per-issue - exactly the per-issue manual cost the one law bans. Fixed-set is falsified by architecture AND by cadence."
  - claim: routed-gothic-verified-ofl-leroy-template-provenance
    state: FINDING
    commit: ffed939
    check: "Primary sources read 2026-08-01: webonastick.com/fonts/routed-gothic and github.com/dse/routed-gothic README - SIL OFL 1.1, copyright 2017 Darren Embry with Reserved Font Name; created by purchasing a Leroy Lettering set and tracing a template in Inkscape; three widths x three postures (italic slanted 22.5 degrees as a drafter would); coverage every ASCII char, ISO Latin 1, much of General Punctuation. Provenance: a mass-produced K&E drafting template - no individual's hand. Commit anchors the corpus state at verification; the check's sources are the re-runnable ground."
  - claim: national-park-verified-ofl-router-provenance
    state: FINDING
    commit: ffed939
    check: "Primary sources read 2026-08-01: fontsquirrel.com/license/national-park (SIL OFL 1.1, copyright 2018 Jeremy Shellhorn / Design Outside Studio, RFN National Park Typeface) and nationalparktypeface.com (letterforms from a vector skeleton a router bit interprets); fontsinuse.com/typefaces/248113 records seven weights plus Outline; lowercase and numerals present. Provenance: CNC-routed institutional signage traced by field rubbings - machine lineage, no individual's hand."
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# TYPEFACE SOW-1 - in-universe lettering: the s2 answer and the proposal

**Created:** 2026-08-01 - **Last-updated:** 2026-08-01 - **Status:** RULING-REQUESTED

> Seated by the Master charter ruling/MASTER-CHARTER-PROFROD-TYPEFACE.md; this SOW cites that charter,
> RULING-010 and its Amendment A1 by name - the citation is the receipt for all
> three (charter s6). Authored by the profrodai Sparring seat, which the charter
> assigns the proposal duty; the operator approves; the Master rules the
> mechanism. ATTESTATION: RULING-010/A1 are engaged here through the charter's
> restatement of their criteria; the Master reads the ruling's own bytes to EOF
> at the mechanism ruling, per the read-to-EOF law.

## 0 - THE WITHDRAWN PROPOSAL, OWNED

The withdrawn face is this seat's: licence, axes and coverage were verified from
primary sources; provenance was never asked. A1(d) is right that a face drawn
from a named living artist's personal hand carries that person's contemporary
register regardless of appearance. This SOW applies the cheapest criterion
first, as the charter orders.

## 1 - THE s2 ANSWER: ARBITRARY, SO A FACE IS NEEDED (ledger claim 1)

The write-on consumes a text PROP (SOW-8 s7), and the daily-atom cadence makes
every fixed set a growing set: episode-specific chalk labels arrive with every
atom, and hand-authored paths per phrase is per-issue operator cost - the
sustainable-cadence law decides this, not taste. The stream therefore does NOT
end at s2. One mechanism note, offered to the Master and not decided here: the
DRAWN domain (A1's split) permits the face to be applied as build-time OUTLINES
for in-universe surfaces - no @font-face, no web-font contract - which keeps
the in-universe/web boundary clean. Mechanism is the Master's (charter seat
line); this SOW proposes only the face.

## 2 - THE PROPOSAL: ROUTED GOTHIC, with one criterion honestly missed

**Proposed: Routed Gothic** (ledger claim 2). It is the s3 search shape nearly
verbatim: OFL; single-stroke technical-lettering tradition (a literal Leroy
template digitization - the ANSI/Leroy lineage the charter names as the atomic
age's annotation voice); monoline with blunt terminals; full numerals and wide
punctuation; provenance a mass-produced template, no living individual's hand.
Native to graph paper and chalk diagrams - the classroom's diagram voice, not a
trail sign's and not a marker's.

**The honest miss: it is three WIDTHS at one weight, not multi-weight.** Two
things follow. First, the criterion's purpose (three uses at three sizes) is
partially served the way the tradition itself served it - by width and scale,
which is why drafting lettering never had weights. Second, if the operator's
eye finds one weight too thin for the board at distance, the verified fallback
is **National Park** (ledger claim 3): OFL, seven weights plus Outline, machine
provenance - at the cost of register, park signage rather than the draftsman's
hand. The fork is aesthetic and therefore the operator's, on the render: both
faces set as chalk labels, margin note and board write-on, in the room, under
the texture layer motion-elements already runs.

## 3 - THE SPEC AMENDMENT DIRECTION (charter s4, A1(e))

The visual identity spec s3 names the withdrawn face as its own example. Which
way it goes: on the operator's approval, this seat amends its OWN document by
dated APPEND - the example replaced by the tradition language (single-stroke
technical lettering / the two period hands), the in-universe vs web domain
split noted, and the approved face recorded. The amendment cites this SOW and
the approval; it does not silently rewrite the spec.

## 4 - FENCES AND NEXT

FENCED (unchanged, RULING-010 s9 per the charter): any src/index.css font
declaration, any binary, any change to the website's four settled faces.
NOT FENCED: motion-elements proceeds face-agnostic (charter s6). NEXT: the
operator's eye-verdict on the two-face render (motion-elements' preview is the
natural bench, at the Master's sequencing); then the Master's mechanism ruling
(outlines vs manifest artifact per the DuckTyper-endorsed shape), the spec
amendment (s3 above), and this stream's terminal-state rev citing the ruling.

**Channel audit:** the proposal, the s2 answer, the withdrawn-face ownership
and the amendment direction are all filed here, not in chat. **Resume pointer:**
this file, then the charter, then RULING-010+A1 to EOF, then SOW-8 s7 for the
prop ground.

- Sparring (profrodai), for the typeface stream, 2026-08-01
