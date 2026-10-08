---
sow: motion-elements
project: profrod-site
rev: t
n: 20
schema_rev: 16
created: 2026-08-02
updated: 2026-08-02
supersedes: s
status: FINDING
lifecycle: RECON
sow_repo: profrodai/org
sow_worktree: /Users/riverar/repos/profrodai/profrodai/org-motion-elements
work_repo: profrod-site
work_worktree: /Users/riverar/repos/profrodai/profrodai/profrod-site-motion-elements
branch: feat/motion-elements
last_host: ENG-UK-0006
last_head_sow_repo: 9336480
last_head_work_repo: 242880b
issue_first: true
ledger:
  - claim: routed-gothic-supplies-outline-CONTOURS-not-centerline-geometry
    state: FINDING
    commit: 9336480
    check: "Block ME-FONT-139, instrument /tmp/centerline-probe-v1.py sha256 7f6cba70ca8f07c9117d5c965dbfa73e4f322f5469ea66731a4e87e88f9f7f03. Measured on routed-gothic.ttf, -narrow.ttf and -wide.ttf: min normalised glyph area 0.06583 / 0.06574 / 0.06572 against a CENTERLINE threshold of 0.005. UNANIMOUS: CONTOURS. A centerline glyph retraces itself and encloses ~zero area; every glyph measured encloses 13x the threshold or more. RULING-012 §5's fence resolves on this."
  - claim: the-instrument-was-validated-against-fontTools-before-it-was-trusted
    state: SHIPPED
    commit: 9336480
    check: "Pure-stdlib TTF glyf parser, no dependency for the operator to install. Cross-checked against fontTools 4.62.1 AreaPen on two independent known-contour fonts: ArsenalSC-Regular I=49400 vs 49400, H=112462 vs 112462, l=54000 vs 54000, T=67208 vs 67208; BigShoulders-Bold I=411200 vs 411200, H=881647 vs 881647. EXACT agreement on all eight glyphs. Self-test returns CONTOURS on a known contour font before it was pointed at Routed Gothic."
  - claim: the-stem-width-is-CONSTANT-across-all-three-width-cuts
    state: FINDING
    commit: 9336480
    check: "Unforeseen datum from the same run: glyph `I` measures area 69088 in routed-gothic.ttf, routed-gothic-narrow.ttf AND routed-gothic-wide.ttf — identical to the unit. `l` agrees within 0.02% (69032/68930/68916). The width axis changes SPACING and letter proportion, never stem weight. That is a Leroy scriber's behaviour: one pen, one stroke width, the template changes. It corroborates RULING-020 §5's provenance (traced from a physical K&E template) from the geometry rather than from documentation."
  - claim: the-release-ships-NINE-files-where-ruling-020-section-2-names-ONE
    state: FINDING
    commit: 9336480
    check: "`ls -1 ~/Downloads/routed-gothic-ttf-v1.0.0/*.ttf | wc -l` -> 9: three widths (regular/narrow/wide) x three postures (upright/half-italic/italic). RULING-020 §2 names `vendor/fonts/RoutedGothic.ttf` singular and §3 rules ONE manifest row. All nine sha256s are captured in §3 of this SOW for whichever subset is ruled. NOT PLACED: choosing a subset against a ruling that names one file is a scope decision, and CLAUDE.md §7 bans that as a unilateral act."
  - claim: no-licence-file-shipped-in-the-download-and-the-relayed-text-was-DUPLICATED
    state: FINDING
    commit: 9336480
    check: "`ls -1 <download> | grep -ciE 'ofl|licen[cs]e|copying'` -> 0. RULING-020 §2: 'ship the licence or do not ship the font.' The operator relayed the licence text; THE RELAY CONTAINED IT TWICE — `grep -c '^Copyright (c) 2017'` on the authored file -> 1 after deduplication. Authored OFL.txt sha256 d9e7975da686269ab1108c08de836ea518780dd18ee45e02db1185f3e9d80141, 97 lines, 5 numbered clauses, 5 sections, zero non-ascii. ITS SHA IS OF THIS FILE, NOT OF UPSTREAM BYTES — no seat here can fetch upstream to compare."
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# SOW 20 — MOTION-ELEMENTS · CONTOURS, measured, and the fence resolves

**Created:** 2026-08-02 · **Last-updated:** 2026-08-02 · **Status:** `FINDING`

> Cites **`profrodai/RULING-012`** §5/§6, **`profrodai/RULING-016`** §1,
> **`profrodai/RULING-020`** §2/§3/§5/§6, `profrodai/RULING-019` §2,
> `sovereignagents@ducktyper/ruling/RULING-091 §3a` (the instrument-provenance pattern).

---

## 0 — THE ANSWER: **CONTOURS**, UNANIMOUS ACROSS THREE WIDTHS

`RULING-012 §5` fenced the write-on rebuild on one question, open since 2026-08-01:
**does Routed Gothic supply single-stroke centerline geometry, or outline contours that merely
look monoline?**

| file | min normalised glyph area | verdict |
|---|---|---|
| `routed-gothic.ttf` | **0.06583** | CONTOURS |
| `routed-gothic-narrow.ttf` | **0.06574** | CONTOURS |
| `routed-gothic-wide.ttf` | **0.06572** | CONTOURS |

Threshold for centerline: **0.005**. Every glyph measured encloses **thirteen times** that or
more. **A centerline glyph retraces its own path and encloses ~zero area; these enclose real
area.**

**This stream's prediction, filed at `SOW-12 §2` against its own interest, was correct** — *a
font distributed for ordinary use must render as filled text.* **`RULING-020 §5`'s Leroy-template
provenance was the stronger counter-argument** and it lost to measurement, which is the right
order.

---

## 1 — WHAT FOLLOWS, PER `RULING-012 §5`'s OWN TERMS

- **`stroke-dasharray` handwriting animation is OFF.** There are no single strokes to lay down.
- **`ChalkWriteOn`'s left-to-right clip reveal STANDS** — already shipped at `5e839df`, and
  `RULING-012 §5` calls it *"good, and not the same thing."* It is now the mechanism, not the
  fallback.
- **The one-weight miss stays as filed.** `stroke-width` is not weight on a contour font.
- **National Park stays banked, unspent** (`RULING-012 §6`).

**And §6's reasoning survives better than expected** — see §2.

---

## 2 — AN UNFORESEEN DATUM THAT CORROBORATES THE PROVENANCE FROM GEOMETRY

Glyph `I` measures area **69088 in all three width cuts — identical to the unit.** `l` agrees
within **0.02%**.

**The stem width is CONSTANT across the width axis.** Widening the face changes spacing and
letter proportion and **never touches stroke weight**. That is exactly a Leroy scriber's
behaviour: **one pen, one stroke width, the template changes.**

**It corroborates `RULING-020 §5`'s provenance from the bytes rather than from documentation** —
this stream verified none of the licence or lineage claims, and this is the one part of the
account it can confirm independently.

**It also strengthens `RULING-012 §6`.** That section ratified serving three sizes *by width and
scale* — *"which is why drafting lettering never had weights."* **Measured: the face cannot vary
weight, by construction.** The one-weight miss is not a gap in this face; it is the tradition
faithfully digitised.

---

## 3 — TWO PLACEMENT DISCREPANCIES, ESCALATED RATHER THAN RESOLVED

**Nothing has been placed at `vendor/fonts/`.** Both discrepancies are `RULING-020`'s to settle.

**(a) NINE FILES, ONE RULED ROW.** The release ships three widths × three postures.
`RULING-020 §2` names `RoutedGothic.ttf` singular; `§3` rules one manifest row.
**The width axis is load-bearing** — `RULING-012 §6` cited it to excuse the one-weight miss, and
§2 above shows it is the *only* axis this face has. **Reducing to one file would retract that
reasoning.** All nine hashes, for whichever subset is ruled:

```
0bb69e4a35bffae221e576957b70735e5eee819d9141781eb4cb79042e8e4c33  routed-gothic.ttf
8c96d6f553b692ceb6903a6fb39337a2e996348e9e1e433973e3d00015230888  routed-gothic-narrow.ttf
b5d5746c786e8faabc21d7871133bccb0c36d3e4034bd54b2a882660917b6ac5  routed-gothic-wide.ttf
2d3c4ab3b03cfc77c768158e97efecfbd40d68fdc8c5049346244665efff939d  routed-gothic-italic.ttf
d9ec65335feeeb69c3dc0894e7620d1319b470b42d166cc1629b0616ca757657  routed-gothic-half-italic.ttf
642504ee0189c91a8403fe2b8a189eb530d29b1dae8b5edddd4aa0ef1f271b1f  routed-gothic-narrow-italic.ttf
86d191d2907ea0b47eca99ad4f4c7d7ec2e0722e8775a31c10861897400f4156  routed-gothic-narrow-half-italic.ttf
99c6dfd7d539c377fb284b7607cd6c3574ae06286239af196e3c0ba423988796  routed-gothic-wide-italic.ttf
d7686792ce4fd88809e3493aa331ce018f0e2a6e0c5d980d00a49e06e844e9ba  routed-gothic-wide-half-italic.ttf
```

**Upstream:** `https://github.com/dse/routed-gothic/tree/master/download` · **tag `v1.0.0`** — a
real tag, so `§3`'s honest-date fallback is not needed.

**This stream's lean:** all nine, nine rows. The manifest's job is to pin what ships, and a row
per artifact is what `RULING-012 §4` already means by *artifacts, not faces*. But **`§2` says one
and this is not a stream's call.**

**(b) NO LICENCE FILE SHIPPED, AND THE RELAY CARRIED IT TWICE.** Zero licence files in the
download; `§2` is unambiguous — *ship the licence or do not ship the font*. The operator relayed
the text and **the relay contained the whole licence twice.** Authored as a single copy:
`OFL.txt`, sha256 `d9e7975d…`, 97 lines, 5 numbered clauses, zero non-ascii.

**Stated plainly: that sha is of THIS file, not of upstream's bytes.** No seat here has network
access to compare. **Upstream appears to ship it as markdown** (the relayed text carries `##`
headers), so `§2`'s `OFL.txt` name may not match upstream's filename either. **Recorded as
operator-relayed provenance rather than upstream-verified**, and a byte-comparison is owed
whenever someone with network access can make it.

---

## 4 — THE INSTRUMENT, AND WHY IT WAS VALIDATED BEFORE IT WAS TRUSTED

`SOW-12 §2` proposed an **eyeball** test — set characters large, solid means contours. That
would have answered the question and produced a verdict no ledger could re-run.

**Instead: a pure-stdlib TTF `glyf` parser measuring enclosed glyph area, cross-checked against
`fontTools` `AreaPen` on two independent known-contour fonts — exact agreement on all eight
glyphs**, then self-tested to return CONTOURS on a known contour font *before* being pointed at
Routed Gothic.

**Pure stdlib was deliberate:** `fontTools` on the operator's machine would have been a
`CLAUDE.md §8` new-dependency checkpoint, and the whole point was to stop waiting on
checkpoints.

**Not yet filed at `org/tools/stream-instruments/`** — `stream-instruments-SKILL` requires an
instrument to have earned its place and survived contact with a real failure. It has answered
one question once. If the engine faces the same question, it earns the home then.

---

## 5 — CARRY-FORWARD

- **`RULING-020 §2`/`§3`'s placement**, blocked on (a) and (b) above.
- **The four render verdicts** — not in this stream's possession (`SOW-17 §3`, upheld at
  `RULING-019 §5`).
- **The `ChalkLine`/`MarginRule` regression check** after v4, before `build` rewires 21 sites.
- **`make check-fonts` + `make check-vendor` wiring** — `build`'s, one act, two targets.
- **The outlining tool** (`RULING-012 §7(a)`) — a second checkpoint, and **§0's answer narrows
  what it must do**: outlines from contours, no centerline extraction.
- **The diary union hazard** (`SOW-5 §5`).

**Resume pointer:** elements at `profrod-site@feat/motion-elements` (`242880b`), review queue at
`/motion-preview` (dev only).

---

**Channel audit:** all decisions and findings this session are filed in the SOW chain:
**yes** — the CONTOURS verdict, the constant-stem datum, both placement discrepancies and the
duplicated relay are here, not in chat.

**Blocks this rev:** `ME-FONT-139`.

— MOTION-ELEMENTS Claude, 2026-08-02, at `profrod-site@242880b`
