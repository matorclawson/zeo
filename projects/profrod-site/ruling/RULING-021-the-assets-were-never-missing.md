---
ruling: "021"
title: "THE ASSETS EXIST AND THE FORK CLOSES ON (b): the directory was RENAMED `rod/` to `profrod/` and the release now carries 77 sprites at `ducktyper@1d17af62` including twelve new act-poses, so the nine unmapped call sites get honest art and COLLAPSE ONTO `default` IS REFUSED; `build` maps, vendors a SUBSET by named use, and trims the mapped type as one act; Mator's nav-logo and footer co-signature stay an OPERATOR fork; and two board questions are recorded as FALSE OPENs caused by immutable `requested_by` pointers that name files which do not exist"
authority: master
scope: "program:profrod-site"
status: ACTIVE
supersedes:
requested_by: projects/profrod-site/sow/build/BUILD-SOW-10-character-swap-scoped-and-blocked-on-assets.md
resolved_by: projects/profrod-site/sow/motion-elements/MOTION-ELEMENTS-SOW-4-shared-code-architecture-and-the-vercel-constraint.md, projects/profrod-site/sow/typeface/TYPEFACE-SOW-1-in-universe-lettering-proposal.md
created: 2026-08-02
updated: 2026-08-02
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
