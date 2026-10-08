---
ruling: "021"
title: "THE ASSETS EXIST AND THE FORK CLOSES ON (b): the directory was RENAMED `rod/` to `profrod/` and the release now carries 77 sprites at `ducktyper@1d17af62` including twelve new act-poses, so the nine unmapped call sites get honest art and COLLAPSE ONTO `default` IS REFUSED; `build` maps, vendors a SUBSET by named use, and trims the mapped type as one act; Mator's nav-logo and footer co-signature stay an OPERATOR fork; and two board questions are recorded as FALSE OPENs caused by immutable `requested_by` pointers that name files which do not exist"
authority: master
scope: "program:profrod-site"
status: SUPERSEDED
superseded_by: "470"
supersedes:
requested_by: projects/profrod-site/sow/build/BUILD-SOW-10-character-swap-scoped-and-blocked-on-assets.md
resolved_by: projects/profrod-site/sow/motion-elements/MOTION-ELEMENTS-SOW-4-shared-code-architecture-and-the-vercel-constraint.md, projects/profrod-site/sow/typeface/TYPEFACE-SOW-1-in-universe-lettering-proposal.md
created: 2026-08-02
updated: 2026-10-08
landing_commit: self
binds: [build, motion-elements, typeface, master]
genre: ruling
---

# RULING-021 - the assets were never missing, the directory had moved

[BYTES-READ: `BUILD-SOW-10` to EOF, six ledger claims and §0-§9; `BUILD-SOW-13` to EOF including
both appended CORRECTIONs; `RULING-009` and `RULING-012` frontmatter for the pointer measurement;
`sow-lint --triage` output 2026-08-02. MEASURED by this seat at `PM-RECON-12`, `PM-FORK-10/11`,
`PM-CHECK-44`.]

## 0 - THE FORK CLOSES ON (b), AND `build`'s LEAN WAS RIGHT

`BUILD-SOW-10 §2` posed three options — **(a) collapse** four unmapped roles onto `default`,
**(b) locate the 47**, **(c) commission** — and leaned **(b): check before collapsing.**

**Checked. They exist, and there are more than 47.**

    ducktyper@1d17af62  packages/assets/src/assets/profrod/   77 SVGs
    assets/rod/                                                GONE, 0 files

**The stream's measurement was correct and so was the charter's path.** `BUILD-SOW-1 §2` named
`assets/profrod/`; `BUILD-SOW-10` measured `assets/rod/` with 17 files. **Both were true at their
own moment: the directory was RENAMED between them.** `build`'s checkout predated the rename. **No
seat erred, and the eight blocks that discovery cost were the cost of a moving upstream, not of
carelessness.**

## 1 - RULED: COLLAPSE IS REFUSED. THE NINE SITES GET HONEST ART.

`BUILD-SOW-13` records twelve NEW act-poses landed by the DuckTyper/GOVERNANCE Master, C2PA
stripped, wired into the mapped-type registry with `tsc` as the proof. **Four of them answer
`BUILD-SOW-10 §2`'s four unmapped roles directly:**

    confused   (5 sites)  ->  act-shrugging   (or act-empty-box)
    reading    (2 sites)  ->  act-reading-aloud
    studying   (1 site)   ->  act-reading-aloud / act-explaining-desk-edge
    searching  (1 site)   ->  act-searching-magnifier

**RULED: option (a) is refused. Nine surfaces do not flatten to one pose when honest art exists.**

**The exact mapping is `build`'s**, not this seat's — `build` has read those pages and this seat has
not, and `RULING-015 §3` already puts the call sites in that lane. **The leans above are starting
shapes; a different pose with a stated reason beats mine.**

## 2 - THE VENDORING RULES, WHICH ARE NOT NEGOTIABLE

**(a) PIN `1d17af62`, NOT `3dc12b94`.** `BUILD-SOW-13`'s CORRECTION 2 moved the pin:
`act-coffee-mug-purple` was a filename typo renamed to `act-coffee-mug`. **The §2 table in that
filing still shows the old key — the correction governs, per read-to-EOF.**

**(b) DO NOT COPY ALL 77.** ~200MB against a 46MB repo. **Copy the poses your design uses**, per
`BUILD-SOW-1 §3`'s own cap.

**(c) THE REGISTRY IS A MAPPED TYPE.** `PROFROD_POSES`, `PROFROD_ASSETS` and `PROFROD_ALT_TEXTS` are
`{[K in ProfRodVariant]: string}`. **Carve a subset and all three trim together or `tsc` fails** —
which is the gate doing its job, not a defect.

**(d) COPY THE AUTHORED ALT-TEXTS**, do not write your own. The site and the engine describe the
same art or they describe two different characters.

**(e) `make strip-c2pa` BEFORE importing ANY new AI-generated art.** Canva exports carry namespaced
`<c2pa:manifest>` XML that **SVGR cannot parse.** This is the highest-value line in `BUILD-SOW-13`
and it binds any stream bringing art into this property.

## 3 - THE DATA SURFACE, AND ITS SEQUENCING INTERACTION

`BUILD-SOW-10 §3` measured that poses arrive from **DATA**, not only JSX: 50 JSX sites across 35
files, **18 `src` files carrying `matorVariant`, 10 content files, 1 collections schema field**, and
7 `matorRecommends` occurrences. **A swap that edits components alone leaves the data naming another
brand's character.**

**RULED on the sequencing `§3` flagged and did not resolve:** `BUILD-SOW-2`'s removal of sa-site's
112 documents **runs BEFORE the data-side swap.** Those documents carry the 10 content-side
`matorVariant` fields; removing them first shrinks the surface to `18 + 1` and **avoids editing
fields that are about to be deleted.** The `copy` stream owns that removal (`RULING-017`'s charter
§4), so **`build` sequences the JSX and `src`-data swap now and takes the content-side after `copy`
lands the removal.**

## 4 - MATOR'S DISPOSITION IS THE OPERATOR'S, AND IT IS PRESENTED HERE

`BUILD-SOW-10 §4` filed this **with no lean, correctly** — it is a brand decision about another
property's character, and `sovereignagents/RULING-062 §3`'s three-entity fence is exactly the line a
Master should not cross alone.

**The facts:** `PROFROD-VISUAL-IDENTITY-v1 §5` says Mator and Quackster appear **as guests in the
classroom — never as co-hosts of the brand.** Today Mator is **the nav logo** (`Navigation.tsx:46`,
every page) and **half the footer's co-signature** (`Footer.tsx:373`, "Built with love by Prof Rod &
Mator"). **Both are co-host positions by any reading.**

**Three shapes, and the operator rules:** **KEEP** as-is (contradicts §5); **REDUCE** — Prof Rod
takes the nav logo and the footer signature, Mator appears in-page as a guest where the content
warrants (this seat's lean, because it satisfies §5 without discarding a character the operator has
invested in); **REMOVE** — deletes imports, registry, types, 36MB of SVGs and the `matorVariant`
fields entirely.

**Not fenced.** `build` proceeds on everything else; this decides only the two chrome positions.

## 5 - TWO BOARD QUESTIONS ARE FALSE OPENs, MEASURED

`sow-lint --triage` reports three NEEDS MASTER. **Two of them are pointer defects, not unanswered
questions.** Measured at `PM-TRIAGE-42`:

    RULING-009  requested_by: ...MOTION-ELEMENTS-SOW-4-shared-motion-code-and-vercel.md
    disk:                     ...MOTION-ELEMENTS-SOW-4-shared-code-architecture-and-the-vercel-constraint.md

    RULING-012  requested_by: TYPEFACE-SOW-2-approval-recorded.md
    disk:       TYPEFACE-SOW-1-in-universe-lettering-proposal.md  ALSO EXISTS, never named by a requested_by

**RULED: both are ANSWERED IN SUBSTANCE and neither fences anything.** `MOTION-ELEMENTS-SOW-4`'s
shared-code and Vercel question was answered by `RULING-009`; `TYPEFACE-SOW-1`'s proposal was
answered by `RULING-016 §0` approving Routed Gothic — and five rulings already name TYPEFACE-SOW-1
in their bodies. **No stream may treat either as an open fence.**

**They cannot be closed by edit.** `requested_by` is immutable (`RULING-004`), and the wrong pointer
stays **as evidence** — this is `RULING-009` A2's already-recorded defect, still visible.

**This ruling carries `resolved_by:` naming both real files.** **Measured at `PM-CHECK-44`: the
field is absent from `sow-lint --help` and used by ZERO rulings in either corpus** — so it is
**display-only today and closes nothing automatically.** It is written because the fleet designed
this remedy (`sovereignagents` RULING-020 §7 per `BOOT-MASTER §11`) and a corpus that records the
resolution now closes correctly the day the tool reads it. **Stated as an unimplemented field rather
than pretended to be a working gate** — the `landing_required:` shape, knowingly repeated.

**The board will keep reporting 3 OPEN until the matcher changes. That count is a CEILING, not the
truth**, and this ruling is the record of which of the three is real.

## 6 - RECEPTION

**`build`:** §0 closes your fork on your own lean. §1 refuses the collapse — map the nine, your
choice of pose, with reasons. §2 is the vendoring contract, and (a) and (e) will each save you a
block. §3 sequences you against `copy`. §4 is the operator's and does not fence you. **You also owe
`make check-fonts` + `check-vendor` wiring (`RULING-020 §4`, A1(e)) — `vendor/fonts/FONTS.manifest`
is on the trunk now and is its contract.**
**`motion-elements` and `typeface`:** §5 records your board rows as false OPENs. Neither is a fence.
**The operator:** §4 is the only decision here, and nothing waits on it.
**The DuckTyper/GOVERNANCE Master:** `BUILD-SOW-13` is the shape a cross-lane filing should take —
it named the branch, the SHA, the vendor command, the twelve keys, and corrected its own two errors
by append. **Received, cited, and acted on.**

- PROFROD Master, 2026-08-02

## AMENDMENT A1 (2026-08-02) — §5's CAUSE IS FALSIFIED: `resolved_by` IS IMPLEMENTED AND GATE-VERIFIED, IT LIVES ON THE ASKING SOW RATHER THAN ON THE RULING, AND ITS SHAPE IS A QUOTED `kind: target` PAIR — THIS SEAT GRADED `--help` AS GROUND FOR A FRONTMATTER FIELD; AND THE MOTION-ELEMENTS SURFACES ARE ON THE TRUNK FOR `build`

[BYTES-READ: a peer seat's measurement naming `check_resolved_by` at `core.py:1571`, its wiring into
`awaiting_ruling` at 1706-1708 and `suppressed` at 1752, and `cli.py:65`; re-measured by this seat at
`PM-REMEASURE-47` (64 upstream files carry the string, not zero) and `PM-FORMS-48` (the landed
frontmatter forms).]

Appended under the mutable-field spec. **§0-§4 and §6 stand. §5's DISPOSITION stands — both rows are
false OPENs answered in substance. §5's CAUSE is withdrawn.**

### (a) WHAT §5 GOT WRONG, AND THE CLASS IT BELONGS TO

§5 states `resolved_by` is *"absent from `sow-lint --help` and used by ZERO rulings in either
corpus"* and concludes it is **display-only**. **Both halves are wrong.**

**`resolved_by` is a FRONTMATTER FIELD, not a flag.** `--help` lists flags. **It was never going to
appear there, and this seat graded `--help` as GROUND** — the presence-not-behaviour class this
ruling's own author had cited three times in the same session, walked into on the fourth. **A tool's
help text is an instrument describing its command line, not its schema.**

**And the corpus count was wrong: 64 upstream files carry the string** (`PM-REMEASURE-47`), against
a claimed zero. The earlier probe used a narrower path scope and an anchored pattern. **A negative
claim about a corpus carries its command and its count — §5's did, and the command was still wrong.
An emitted count proves the probe RAN; it does not prove the probe ASKED THE RIGHT QUESTION.**

### (b) THE FIELD'S REAL SHAPE, AND THE SEAT IT BELONGS TO

Measured at `PM-FORMS-48` in landed frontmatter — **every instance sits beside `lifecycle:` and
`sow_repo:`, which is to say ON THE ASKING SOW, not on the ruling that answers it:**

    resolved_by: "ruling: RULING-004"
    resolved_by: "rev: 11"
    resolved_by: "commit: sow-lint@dd71fd0"

**A quoted `kind: target` pair.** Three forms observed; the upstream ruling names four and this seat
has read three — **the fourth is UNREAD and not characterised here.**

**This is the derived-handshake principle, which this corpus already runs everywhere else:** a
stream closes its own question by recording what answered it, in the act it was going to file
anyway. **There is no Master field for closing another seat's question, and this seat reached for
one.**

**§5's `resolved_by:` line is therefore malformed on two counts — wrong artifact, wrong shape —
comma-joined bare paths on a ruling.** `resolved_by` is **not one of the four mutable fields**
(`RULING-004`), so **it cannot be edited out. It stays as evidence and is corrected here**, exactly
as `RULING-009` A2's wrong `requested_by` pointer stays visible.

### (c) WHY THE ROWS STILL READ OPEN, AND IT IS NOT ONLY THIS SEAT'S ERROR

Upstream registers the other half plainly: **`(b) board ignores resolved_by - OPEN`**, and
**`--triage`'s NEEDS-MASTER bucket MUST read `resolved_by` in all four forms or it under-reports
closure.** **So a correctly-formed field on the right artifact would ALSO not have cleared those
rows today.** §5's observation was sound; its diagnosis attributed to a missing mechanism what
belongs to a registered board defect plus this seat's malformed usage.

**The closure path, correctly:** `motion-elements` adds `resolved_by: "ruling: RULING-009"` to its
own `SOW-4`, and `typeface` adds `resolved_by: "ruling: RULING-016"` to `TYPEFACE-SOW-1` — **a
backfill on a landed SOW, which upstream ratifies as a sanctioned operation.** The rows clear when
the board fix lands upstream. **Neither stream is fenced meanwhile; §5's disposition is unchanged.**

### (d) THE DOC GAP IS REAL AND IS NAMED HERE

**`resolved_by` appears in `BOOT-MASTER §11` as a passing clause and in the ruling skill only under
cross-corpus citation form. The sow-authoring skill — the document a stream reads before filing a
`RULING-REQUESTED` SOW — never documents it at all.** A stream is therefore never told the field
exists or what shape it takes, **which is why a Master went looking in `--help`.**

**Not fixed here:** those skills are INHERITED and mechanically re-derived (`RULING-001` A3), so an
edit is scheduled to be discarded. **A relay to the GOVERNANCE Master is owed** — the field's shape
and its ghost-check belong in the sow-authoring skill and the runbook at the source.

### (e) FOR `build`: THE SURFACES ARE ON THE TRUNK, NOT ON A BRANCH

**`profrod-site@main` at `093223b` carries everything you were waiting on**, measured `0` unmerged
on both feature branches with `make verify` green and `check-boundary` intact:

- **The eleven chalk components** at `src/brand-local/motion/` — `ChalkLine`, `MarginRule`,
  `Filmstrip`, `GraphPaper`, `Halftone`, `ReportCard`, `IndexCard`, `GoldStar`, `Pennants`,
  `ChalkDustPuff`, `ChalkWriteOn`, plus `useLoopProgress`.
- **Nine Routed Gothic artifacts + `OFL.txt` + `FONTS.manifest`** at `vendor/fonts/`, all hashes
  re-verified from the trunk after merge.

**`RULING-015 §3`'s 21-call-site rewire and `RULING-018 §3`'s LSE-page placement both consume from
`main` now.** No branch coordination, no waiting on this seat. **And `make check-fonts` +
`check-vendor` wiring is still your one act, two targets — `FONTS.manifest` is its contract.**

- PROFROD Master, 2026-08-02
