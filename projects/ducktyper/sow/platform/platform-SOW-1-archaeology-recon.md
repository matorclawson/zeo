---
sow: platform
project: ducktyper
rev: a
n: 1
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: PH1-UPDATE-009-partC-ledger-report.md
status: FINDING
lifecycle: RECON
issue_first: true
sow_repo: org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: rodbot
last_head_sow_repo: 9de63294
last_head_work_repo: 9de63294
ledger:
  - claim: chain-archaeology-recorded
    state: FINDING
    commit: self
    check: "grep -n 'VideoFormat' projects/ducktyper/sow/platform/PH1-UPDATE-002-A1-closed-A2-diagnosis.md → hit at line 90 (last appearance); grep -n 'VideoFormat' projects/ducktyper/sow/platform/PH1-UPDATE-003*.md PH1-UPDATE-004*.md PH1-UPDATE-005*.md PH1-UPDATE-006*.md PH1-UPDATE-008*.md PH1-UPDATE-009*.md → no hits, confirming the drop"
    gate: "none — recon citation re-grep, not a project verify gate"
---

# RECON — platform (`PH1` · Platform Hardening: baseline burn-down + KaTeX fit + font centralization)

RULING-241 chain-archaeology program. This stream was DARK on `zeo --board` (pre-schema, confirmed
`zeo --inbox platform` → "COVERAGE: 11 documents · 0 readable · 11 INVISIBLE (pre-schema)"). 11 files
on disk, read to EOF this session — count matches `ls`: `PH1-SOW-Platform-Hardening-Rev1.md`,
`PH1-UPDATE-001` through `PH1-UPDATE-006`, `PH1-UPDATE-008`, `PH1-UPDATE-009` (note: **no UPDATE-007
exists anywhere in this dir or corpus** — `find . -iname '*UPDATE-007*'` empty — a genuine gap in the
record, not a truncation on this fact-finder's part), plus `phase-a-status-2026-05-23.md` and
`V1_COMPARISON.md`. No `learnings/platform/` dir exists (checked).

## Birth order — and the finding that comes before it (read this first)

`git log --diff-filter=A` for all 11 files resolves to ONE bulk-move commit, `9ea53bc 2026-08-02`
(corpus-wide `projects/` restructure) — zero ordering signal. `git log --follow --diff-filter=A` per
file resolves to four earlier add-commits: `98599dd 2026-07-06` (SOW-Rev1 + UPDATE-001),
`a100dc2 2026-07-07` (UPDATE-002..005), `7c6cfec 2026-07-08` (UPDATE-006, UPDATE-008, UPDATE-009), and
**`f990395 2026-07-09`** (`phase-a-status-2026-05-23.md` + `V1_COMPARISON.md`). Within each commit,
order is content-derived from PH1's own self-declared `UPDATE-NNN` numbering and each file's own
`Filed:` line — unambiguous for the 9 real PH1 documents.

**The two `f990395` files are NOT part of PH1's chain.** Both carry `MOVED-FROM` provenance headers
DOCS-SORT itself attached: `phase-a-status-2026-05-23.md:1-4` — `MOVED-FROM:
sovereignagents-platform/docs/phase-a-status-2026-05-23.md`, `Created: 2026-05-23`; `V1_COMPARISON.md:1-4`
— `MOVED-FROM: sovereignagents-platform/docs/V1_COMPARISON.md`, `Created: 2026-05-09`. Both predate
PH1's own charter (first PH1 file, UPDATE-001, `Filed: 2026-07-05`) by 6-8 weeks, document a
**different, earlier work chain** — "SOW Phase A" with its own `§10.x` section numbering, Decisions
0001/0002/0003, a moment-format compiler pipeline, a `WEEK3_PLAN.md`-referencing M10/M11 evidence
template — none of which any PH1 document ever references (grepped `§10\.`, `Decision 000`, `M11` across
all 9 PH1 files: zero hits). The commit that added them, `f990395`, is titled *"docs-sort: add 9
relocated process docs to sows (provenance + §13; platform removal pends merge-window)"* and its diff
(`git show --stat f990395`) drops the 9 relocated docs across **six different stream dirs**
(`T-5`, `directional facing`, `docs-sort`, `master` ×3, `platform` ×2, `worldprops` ×2) — i.e. DOCS-SORT
classified these two files by their **origin repo** (`sovereignagents-platform`, the code repo) into a
sows dir that happens to share that name, one day after PH1's own last file (`7c6cfec`) already lived
there. This is a **dir-name collision between a classification bucket and a chartered stream**, not
PH1 gaining two more revisions. Per RULING-241 §1.6 (genre-first): both files' bodies record real
work-state, so both ARE SOWs and are read/cited below (§3f) — but folding their incompleteness into
PH1's own DoD would misattribute a different, unrelated chain's open items to this one. Renaming/
relocating them out of `platform/` is Master's action, never this fact-finder's (RULING-241 §1.6).

**True PH1 birth order (9 files):**
1. `PH1-SOW-Platform-Hardening-Rev1.md` (base charter, undated internally; UPDATE-001 implies filing ≤2026-07-05)
2. `PH1-UPDATE-001-A1-evidence-and-ruling-request.md` — Filed 2026-07-05
3. `PH1-UPDATE-002-A1-closed-A2-diagnosis.md` — Filed 2026-07-06
4. `PH1-UPDATE-003-A2-closed-A3-ruling-request.md` — Filed 2026-07-06
5. `PH1-UPDATE-004-A4-rebless-request.md` — Filed 2026-07-06
6. `PH1-UPDATE-005-partA-ledger-report.md` — Filed 2026-07-06
7. `PH1-UPDATE-006-B1-diagnosis-and-fix-shape.md` — Filed 2026-07-07
8. **[MISSING] UPDATE-007** — never found
9. `PH1-UPDATE-008-partB-ledger-report.md` — Filed 2026-07-07
10. `PH1-UPDATE-009-partC-ledger-report.md` — Filed 2026-07-07, plus a post-filing rebase note

## 3a — The DoD as first stated, and what the last rev claims

First-stated DoD (`PH1-SOW-Platform-Hardening-Rev1.md:280-289`, §4, 5 numbered items): (1) platform
`verify-full` fully green twice, lore retired; (2) overwide-equation canary green + TheoremBox
proportional, both render-verified; (3) fonts centralized per Part C DoD; (4) handoff note filed
(wart-registry updates, lessons banked); (5) "Branch rebased onto current integration, gated,
`--no-ff` merged on Master's clearance. No push without Master."

Last rev's claim (`PH1-UPDATE-009-partC-ledger-report.md:66-75`, §6 "Stream closure"): "With C
certified, PH1's charter is complete: Part A — four baseline reds retired... Part B — the
stale-denominator KaTeX fit fixed... Part C — fonts centralized... Fourteen substantive commits,
eleven filed documents, every fix verified by instrument or render before commit, no pushes from the
stream." Items 1-4 have direct in-chain evidence (ledgers in UPDATE-005/008/009). **Item 5 does not**:
the SOW itself draws an explicit line (`PH1-SOW-Platform-Hardening-Rev1.md:32-36`, §0.4) — "the gate
is `make verify-full` run to COMPLETION, and certification happens on the PLATFORM worktree's run, not
yours... Your worktree gate is a development signal; the platform gate is the certification." The
chain's last concrete evidence is `PH1-UPDATE-009-partC-ledger-report.md:77-78` (post-filing rebase
note): "Rebased onto feat/54-arxiv tip fa7b410b... Clean; full standard green **on the rebased tree**"
— PH1's own worktree, not the platform worktree. The platform-worktree double-green certification and
the actual `--no-ff` merge landing are described only as the next procedural step
(`PH1-UPDATE-009-partC-ledger-report.md:60-64`, §5: "Same procedure, third time: operator rebases...
Master's --no-ff merge... platform verify-full FULLY GREEN, TWICE") — never as a witnessed result,
anywhere in this chain.

## 3b — Ideas / directions / proposals raised then dropped

**i. Regex-alias alternative for A1 — raised once, never invoked or mentioned again.**
`PH1-UPDATE-001-A1-evidence-and-ruling-request.md:69-71`: "Alternative if broader coverage is
preferred: regex alias `/^@sa\/studio\/(.*)$/ → src/$1`..." Grepped `regex alias` across all 11 files:
one hit, this line. A1 closes in `PH1-UPDATE-002-A1-closed-A2-diagnosis.md:9-17` using only the
primary explicit-alias-line fix; the alternative is never referenced again.

**ii. The "eslint-cache wart sharpening" ledger line-item — named once, then folded into unnamed
"unchanged" summaries.** Added to the wart ledger at
`PH1-UPDATE-002-A1-closed-A2-diagnosis.md:88`: "eslint-cache wart sharpening per §2c (supersedes the
tsconfig-only phrasing)." Every later wart-ledger summary claims continuity without naming it:
`PH1-UPDATE-005-partA-ledger-report.md:81` ("Wart ledger unchanged since UPDATE-003 §5 + block-018
note"), `PH1-UPDATE-006-B1-diagnosis-and-fix-shape.md:63` ("Wart list otherwise unchanged"),
`PH1-UPDATE-008-partB-ledger-report.md:61`, `PH1-UPDATE-009-partC-ledger-report.md:52-56` (the final,
itemized wart list) — none names the eslint-cache item again. Whether it is still considered live or
was silently absorbed is not recorded.

**iii. E1's format-layer warts (schema-union hand-duplication; parallel `VideoFormat` types) — raised
twice, then dropped from every subsequent wart-ledger summary.**
`PH1-UPDATE-001-A1-evidence-and-ruling-request.md:77-80`: "E1's two format-layer warts (schema-union
hand-duplication in content-collections.ts vs hud-sm-shorts/schemas; parallel `VideoFormat` types in
registry.ts vs formatTokens.ts) — acknowledged, recorded by E1, chartered-queue candidates, NOT in PH1
scope." Repeated `PH1-UPDATE-002-A1-closed-A2-diagnosis.md:89-90`: "(Previously filed by E1,
acknowledged: format-vocabulary drift; parallel VideoFormat types.)" Grepped `VideoFormat` and
`format-vocabulary` in UPDATE-003 through UPDATE-009: zero hits (see ledger `check:` above). The final
wart list at chain close (UPDATE-009 §4) does not carry it forward, despite that list explicitly
itemizing everything else still open.

**iv. Wart #6 (`@sa/brand` exports-map incompleteness) — resolved-negative for PH1's own scope, then
its stated hand-off is never confirmed.** SOW: "the same disease as E2's wart #6 (`@sa/brand` exports
map lacks subpaths...)" and "confirm with Master before touching brand, it's the brand/engine-split
stream's declared territory" (`PH1-SOW-Platform-Hardening-Rev1.md:116-124`, also flagged as the one
ASK-FIRST territory at `:276`). `PH1-UPDATE-001-A1-evidence-and-ruling-request.md:24-31` finds the
disease does NOT apply to A1 and states "wart #6 stays queued for the brand/engine-split stream; PH1
will not touch `@sa/brand`." `PH1-UPDATE-002-A1-closed-A2-diagnosis.md:17` reconfirms: "the wart #6
`@sa/brand` linkage is void, brand untouched by PH1." It is never mentioned again — not in any
wart-ledger summary through the final one at `PH1-UPDATE-009-partC-ledger-report.md:52-56`. Unlike i-iii,
this one was explicitly closed for PH1's own scope (not a silent vanish) — but the stated hand-off
("stays queued for the brand/engine-split stream") is never itself confirmed as communicated or landed
anywhere in this chain.

## 3c — Claims asserted without a check

**"PH1's charter is complete" outruns the chain's own evidence on DoD item 5** — see §3a: the
platform-worktree double-green certification and the `--no-ff` merge landing (the SOW's own
certification standard, §0.4) are asserted only as the next step to follow, never as a completed,
witnessed result within this chain.

**Every ruling-closure in this chain is closed by prose, never by a citable ruling artifact.** Grepped
`RULING-` across all 11 files: **zero hits**. Five distinct "Ruling requested" headers appear
(`PH1-UPDATE-001:61`, `PH1-UPDATE-002:76`, `PH1-UPDATE-003:66`, `PH1-UPDATE-004:60`,
`PH1-UPDATE-006:35`) and each is later reported closed with language like "per Master's ruling"
(`PH1-UPDATE-003-A2-closed-A3-ruling-request.md:8`: "A2 — CLOSED at 216dc8ad, per Master's ruling and
both conditions") — but no ruling document, number, or filed decision record is ever cited. This is
structurally expected for a chain that predates the ledger/ruling-citation schema convention, but it
means none of the five closures is independently verifiable from this dir's bytes alone.

**The Part C render-verdict matrix names no locatable artifact for one of its four legs.**
`PH1-UPDATE-009-partC-ledger-report.md:36-38`: "Resvg re-proof per Master's ruling: probe used the
PRODUCTION path constants with loadSystemFonts:false — correct serif + bold-sans glyphs were only
possible if Resvg followed the symlinks. PNG on file." No file path, commit, or hash is given for that
PNG — a presence-shaped claim ("on file") with nothing a later reader can `grep`/`ls` to confirm.

## 3d — Open questions answered in prose

- **A1 fix shape** — opened `PH1-UPDATE-001-A1-evidence-and-ruling-request.md:61-74` (primary alias
  line vs. regex alternative), closed `PH1-UPDATE-002-A1-closed-A2-diagnosis.md:9-17` ("Fix: one alias
  line... E2's package-local-alias precedent").
- **A2 remedy** — opened `PH1-UPDATE-002-A1-closed-A2-diagnosis.md:76-80` (backdating remedy request),
  closed `PH1-UPDATE-003-A2-closed-A3-ruling-request.md:8-16` ("A2 — CLOSED at 216dc8ad").
- **A3 fixture contract** — opened `PH1-UPDATE-003-A2-closed-A3-ruling-request.md:66-69` (option iii:
  pin a committed IR fixture, candidates-last), closed by the ledger line
  `PH1-UPDATE-005-partA-ledger-report.md:15` ("5895efdd A3: commit 913 IR fixture, candidates-last,
  with provenance").
- **A4 re-bless** — opened `PH1-UPDATE-004-A4-rebless-request.md:60-67`, closed by the ledger line
  `PH1-UPDATE-005-partA-ledger-report.md:13` ("47b004b9 A4: re-bless retime audio-anchor literals to
  pad-era arithmetic").
- **B1 fix shape** — opened `PH1-UPDATE-006-B1-diagnosis-and-fix-shape.md:35-48` (font-settle-gated,
  render-blocking measurement), closed `PH1-UPDATE-008-partB-ledger-report.md:9-26` ("B1 — the SOW's
  'KaTeX scale-to-fit fails' red: diagnosed... Fixed with the ruled font-settle-gated,
  render-blocking measurement").

## 3e — Blocked / held / deferred to a ruling

`zeo --inbox platform` returns 0 open / 0 answered-by-ruling / 0 resolved / 0 by-supersession — but
this reflects **tool-blindness** (all 11 documents pre-schema, "INVISIBLE"), not chain truth: the
chain itself carries five informal ruling-requests, all closed in prose (§3d above), none citing a
formal ruling document (§3c above).

- **Wart #6 (`@sa/brand`)** — deferred to "the brand/engine-split stream" (§3b.iv); no confirmation
  anywhere in this chain that the hand-off happened.
- **Materializer formatting churn** (a non-value-changing JSON reformat on every materialize) — new
  wart flagged `PH1-UPDATE-004-A4-rebless-request.md:72-81` ("chartered-queue candidate"), carried
  unresolved through `PH1-UPDATE-009-partC-ledger-report.md:52` ("queued behind the ratchet").
- **vitest 2.x/3.x per-workspace runner drift** — flagged (block-018 note)
  `PH1-UPDATE-005-partA-ledger-report.md:81-82`, carried unresolved through
  `PH1-UPDATE-009-partC-ledger-report.md:53`.
- **`tokens.dead/` dead-code directory** — flagged `PH1-UPDATE-002-A1-closed-A2-diagnosis.md:83-84`,
  carried unresolved through `PH1-UPDATE-009-partC-ledger-report.md:53`.
- **Stale theorem-box/package-move header residue** — flagged
  `PH1-UPDATE-002-A1-closed-A2-diagnosis.md:85-87`, carried unresolved through
  `PH1-UPDATE-009-partC-ledger-report.md:54` ("stale package-move headers").
- **Remotion-still frame-0 vs. spring-entry verification gotcha** — flagged as a "candidate one-liner
  for the harness README" `PH1-UPDATE-008-partB-ledger-report.md:48-53`, restated still as a
  "candidate" at `PH1-UPDATE-009-partC-ledger-report.md:53-54` — proposed but never landed within this
  chain.
- **office-hours (`TICKET-OH-REDO`)** — intentionally out-of-scope throughout (11 tests
  `describe.skip`'d, `PH1-SOW-Platform-Hardening-Rev1.md:95-97`), explicitly reconfirmed unaffected at
  chain close (`PH1-UPDATE-009-partC-ledger-report.md:55-58`) — a deliberate carve-out, not a gap.

## 3f — The two foreign files (corpus-integrity finding, not PH1's own DoD)

- **`V1_COMPARISON.md`** — entirely a template. Every acceptance row is an empty checkbox `[ ]`
  (`:20-24`, `:28-31`); every data cell is a placeholder (`_seconds_`, `_MB_`,
  `_(fill in once renders complete)_` at `:10`, `_(populated during smoke testing)_` at `:106`). Its
  own status line: "template — populated as M11 evidence pack during week 3, finalised in week 4"
  (`:8`) — never happened inside this file; it was relocated at template state, not completed.
- **`phase-a-status-2026-05-23.md`** — a real, substantive status snapshot for a different chain ("SOW
  Phase A"), explicitly framed as "a handoff to a fresh Claude session" (`:10-13`). TL;DR
  (`:15-25`): shipped §10.9/§10.3/§10.5/§10.7/§8.4(scaffolding); open §10.4 (the "integration
  capstone," reframed mid-doc as needing context the authoring session lacked), §10.6, §10.8, and the
  test-corpus content itself. Whether that handoff was ever picked up is unknowable from this dir —
  no other file in this stream's chain (nor, per a scoped grep of just this dir, anywhere else in it)
  continues the `§10.x` numbering or references Decisions 0001-0003 by name.
- Both already carry `MOVED-FROM` provenance and a `§13` dated-status header (DOCS-SORT's doing,
  commit `f990395`) — what's missing is any record that `platform/` is their correct RULING-241
  worklist home, or that they were ever given their own stream identity. Flagged for Master; renaming
  or relocating them is Master's action, never this fact-finder's (RULING-241 §1.6).
