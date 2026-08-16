---
sow: font-infra
project: ducktyper
rev: g
n: 7
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: FONT-INFRA-SOW-06-main-font-verified-stream-closed.md
status: FINDING
lifecycle: RECON
issue_first: true
sow_repo: org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: rodbot
last_head_sow_repo: cb910fb
last_head_work_repo: cb910fb
ledger:
  - claim: chain-archaeology-recorded
    state: FINDING
    commit: self
    check: "grep -n 'Gate is a RENDER past frame 585' projects/ducktyper/sow/font-infra/FONT-INFRA-SOW-01-tweetspotlight-inter-resolution.md → hit at line 23; grep -n 'FontRegistry' projects/ducktyper/sow/font-infra/FONT-INFRA-SOW-1-charter-registration-coverage-and-two-display-faces.md → hits at lines 68 and 90 — claims independently reproduce"
    gate: "none — recon citation re-grep, not a project verify gate"
---

# RECON — font-infra (archaeology, RULING-241)

RULING-241 chain-archaeology program, read-only variant. **This stream is already board-visible
(RESTING, CLOSEOUT)** — `zeo --board | grep font-infra` reports `ducktyper font-infra 6 CLOSEOUT
2026-07-13`. This RECON changes nothing, files no stub, and does not touch that status. It exists
because `zeo --board`'s CLOSEOUT verdict is read off `n:6` (`FONT-INFRA-SOW-06`, the highest
numbered rev) and the directory holds an 8th file, born chronologically LAST (2026-07-31, 18 days
after SOW-06's closeout), that the board's `n`-ordering cannot see — the exact "filenames and rev
letters LIE about order; birth does not" trap this program's method names. That file is the
headline finding below (§0).

## Birth order — 8 files, all read to EOF this session; count matches disk

`ls projects/ducktyper/sow/font-infra/` returns 8 files. `git log --follow --diff-filter=A
--format='%h %ad %s' --date=short` per file (the plain `--diff-filter=A` without `--follow` is a
trap here — all 8 files show one identical add commit, `9ea53bc 2026-08-02`, the mass
`projects/`-restructure move; `--follow` recovers the true pre-move birth commit for each):

1. `FONT-INFRA-SOW-01-tweetspotlight-inter-resolution.md` — `b933c12` 2026-07-12
2. `FONT-INFRA-SOW-02-inter-load-hang-finding.md` — `2d49d86` 2026-07-13
3. `FONT-INFRA-SOW-03-inter-load-component-fix-design.md` — `bda5d34` 2026-07-13
4. `FONT-INFRA-SOW-04-fix-shipped-hud-regression-exposed.md` — `12a41f0` 2026-07-13
5. `FONT-INFRA-SOW-05-fix-committed-regression-diagnosis-sharpened.md` — `7c00cf8` 2026-07-13
6. `FONT-INFRA-SOW-06-main-font-verified-stream-closed.md` — `a5b01bf` 2026-07-13
7. `FONT-INFRA-POSTMORTEM-learnings.md` — `c4645ee` 2026-07-13 (own commit message: "harvested from
   SOW-01 through 06 the hang is dead" — confirms it is born after SOW-06)
8. `FONT-INFRA-SOW-1-charter-registration-coverage-and-two-display-faces.md` — `8512d4f`
   **2026-08-01** — born 18 days after SOW-06's closeout and after `FONT-INFRA-POSTMORTEM`.

N=8, all read in full. `zeo --inbox font-infra` this session: 8 documents, 7 readable, 1
INVISIBLE (`FONT-INFRA-POSTMORTEM-learnings.md` — no YAML frontmatter, pre-schema genre, correctly
not counted as a SOW). `learnings/font-infra/` — checked, absent (`ls` errors `No such file or
directory`).

## §0 — THE HEADLINE FINDING: a second, unresolved charter reusing the closed stream's id

`FONT-INFRA-SOW-1-charter-registration-coverage-and-two-display-faces.md` (:1-118) is a **second
charter**, self-titled at :44 `# FONT-INFRA SOW-1 — registration coverage, the two-display-face
slot, and seed normalisation (CHARTER)`, filed under `n: 1` / `schema_rev: 16` / `created:
2026-07-31` / `status: DESIGN` (:5-10) — a **WORKING status**, forbidden at a chain's resting point
by CLAUDE.md §5's terminal-state rule. Its identity block is entirely different from SOW-01..06's:
`sow_repo: sovereignagents/org` (:12), `work_repo: ducktyper` (:14), `branch:
feat/asset-additions` (:16), `last_host: ENG-UK-0006` (:17) — none of these match SOW-01..06's
`sow_repo: sovereignagents-sows` / `work_repo: sovereignagents-platform` / `last_host: riverar`.
It carries `supersedes:` **empty** (:9) — it does not claim to extend SOW-06's chain at all; it
was filed as if font-infra had never been touched.

Three tasks are chartered (§1, :64-95): **A** registration coverage (`BrandFont`/`MonoFont` mount
only at `EpisodeComposition.tsx:103-105`; HUD compositions render with unregistered faces; add
`Source Serif 4`, preferred 13× and registered nowhere, :30-33); **B** a two-display-face slot
proposal for `packages/brand/src/fonts.ts` (Space Grotesk for show, Fraunces for teaching, :73-79);
**C** explicit `seed=` normalisation on two `feTurbulence` call sites (:81-83, :38-41). None of the
three has ANY successor file anywhere in this corpus:

```
grep -rln "two-display-face|Source Serif 4.*registered nowhere|FontRegistry" \
  /Users/rodbot/code/zeroemployeeorg/org --include='*.md'
→ only FONT-INFRA-SOW-1-charter-registration-coverage-and-two-display-faces.md itself
```

It is invisible on THREE independent axes at once: `zeo --board` reads the highest `n` (SOW-06,
`n:6`) as latest and reports CLOSEOUT; `zeo --inbox font-infra` tracks ruling-requested rows, and
SOW-1 is `lifecycle: DESIGN-MEMO` not `ESCALATION`, so it registers as "0 truly open" (confirmed
this session — SOW-1 appears in neither the OPEN nor ANSWERED-BY-RULING lists); and no ruling
(`grep -n "RULING-[0-9]" *.md` across the directory returns exactly one hit, SOW-1:77 citing
`RULING-090` for an *unrelated* prior scoping of the descriptor, not this charter) ever addressed
or superseded it. It is a live, working-status charter with zero traction, sitting in a directory
the board calls RESTING.

## 3a — The DoD as first stated, and what the last-born rev claims

**SOW-01..06 chain (the numbered arc the board sees):** first stated at SOW-01:23 — *"Gate is a
RENDER past frame 585, not file-presence."* Last claim in that arc, SOW-06:21 — *"CLOSEOUT
(final). MAIN_FONT is defined and VERIFIED on origin... Font-infra closes here — chartered work
complete."* That arc is genuinely closed: SOW-06's ledger claim binds to
`sovereignagents-platform@0ea08294` with an ancestor-check (`rc=0`) plus a byte-grep of the merged
file (`grep -c InterCardFont` → `2`), not an assertion (SOW-06:34).

**But the chain's true last-born file (§0) restates a wholly different DoD** never resolved: SOW-1
does not claim frame-585 render success — it claims (ledger, :22-41) that a registration barrier
exists but has coverage gaps, that `Source Serif 4` silently resolves to a system-serif fallback
13 times, and that the brand `fonts` schema cannot express two display faces. None of SOW-1's four
FINDING-state ledger claims has a later rev to check them against; they are exactly as filed on
2026-07-31, unactioned, un-superseded, un-ruled.

## 3b — Ideas raised and dropped

**Item 1 — `@remotion/google-fonts` as the fix mechanism.** Raised SOW-02:121, `@remotion/fonts`/
`@remotion/google-fonts` load named). Formally **REJECTED** SOW-03:102-106 (CDN Inter ≠ pinned
local TTF Resvg feeds the static renderer → breaks byte-identity). Grep for absence in every later
rev:
```
grep -n "google-fonts" FONT-INFRA-SOW-04*.md FONT-INFRA-SOW-05*.md FONT-INFRA-SOW-06*.md
→ (no matches, rc=1)
```
Only the POSTMORTEM (:50, a retrospective "here's why we rejected it" lesson) mentions it again —
not as a live proposal, confirming the drop held.

**Item 2 — "a shared font-registry resolution" (SOW-01's charter candidate fix 3).** Last appears
SOW-01:78, formally REJECTED SOW-03:111 ("all target the falsified missing-file cause"). Grep for
absence:
```
grep -n "font-registry|registry resolution" FONT-INFRA-SOW-04*.md FONT-INFRA-SOW-05*.md \
  FONT-INFRA-SOW-06*.md FONT-INFRA-POSTMORTEM*.md
→ (no matches, rc=1)
```
**This idea resurfaces independently 18 days later, unaware of its own rejection.** SOW-1:68
proposes "(a) a shared `<FontRegistry />` mounted by every composition root" as the fix for the
registration-coverage gap it found — structurally the same concept SOW-03 rejected for the narrow
frame-530 bug (rejected there only because that bug didn't need it, not because the concept was
wrong). SOW-1 itself is the §0 orphan: the idea was dropped once with a reason, revived once
without anyone connecting the two, and then dropped a second time by simple neglect (no successor
file, no ruling, no citation of SOW-01/03's prior rejection or rationale).

**Item 3 — `@remotion/fonts` local `loadFont()`.** Raised and rejected in the same SOW-03:107-109
pass as Item 1 (not installed; unnecessary since BrandFont already proves plain FontFace-in-component
works). Absent from every later rev by the same grep as Item 1. No resurrection found.

## 3c — Claims asserted without a check

SOW-04's ledger (:32-42) states two `state: SHIPPED` / `state: FINDING` claims with
`commit: PENDING-COMMIT` (:35, :40) — a SHIPPED claim with no real commit is structurally
non-conformant to CLAUDE.md §14's "a completion claim binds to a commit" rule at the moment SOW-04
was filed. The document self-flags this at :138-140 ("The ledger `commit:` fields read
`PENDING-COMMIT` and MUST be filled with the real SHA before this SOW is a valid SHIPPED record —
I will not write a fake SHA"). It is resolved one rev later: SOW-05:34 replaces the placeholder
with `sovereignagents-platform@865bfea6539e3d3d3e7c17fcec1b351c0b53add0` and a re-run check. Net:
an asserted-unverified claim, correctly labeled as such rather than faked, closed within one rev —
recorded here per the method (3c catches it), not as a defect that stands today.

## 3d — Open questions answered in prose

SOW-04 §D (:104-132) poses a two-part fork to Master with named options: **Q1** — where does the
HUD-modernization work (the layout the font-fix render exposed as regressed) live: unmerged
branch, merged-then-reverted, or in-flight stream? **Q2** — who recovers it: (a) font-infra
re-scoped, (b) hand to the owning stream, (c) land the font fix now, track the regression
separately. SOW-04 states "My lean: (c)... but the sequencing call is yours" (:127-132).

**Q2 is answered entirely in prose, with no ruling document cited at the time.** SOW-05:46 opens
"Master ruled (c)"; SOW-05:54 repeats "Master's ruling (c) cleared the fix to land independently";
SOW-05:70, :76 same. `grep -n "RULING-[0-9]" FONT-INFRA-SOW-05*.md FONT-INFRA-SOW-06*.md` →
zero hits in either file — no ruling artifact is named anywhere in the chain for this decision at
the time it was acted on. The only ruling that later touches it, RULING-065 (2026-07-23, ten days
after SOW-05/06), treats the (c) decision as pre-existing fact rather than ruling on it fresh:
"Its Q2 fork was answered **at the time** with option (c)" (RULING-065:45-47) — confirming, from
the ruling side, that the original disposal genuinely happened out-of-band (chat/session) and was
never filed. This is the exact failure the chain's own POSTMORTEM #10 (:113-119) names in a
different instance ("a finding, decision, or ruling-request belongs in the durable SOW chain... my
sharpest self-inflicted miss") — the postmortem catches the diagnosis-and-handoff slip but not
this earlier prose-only ruling-citation gap in the same SOW.

**Q1 was never answered in prose or otherwise — it is a genuine 3e item, not 3d** (see below).

## 3e — Blocked, held, or deferred to a ruling

SOW-04 §D Q1 ("where does the HUD-modernization work live") is stated as blocked at the point of
escalation: "This stream **cannot recover the HUD modernization on its own**... Master holds the
context" (SOW-04:105-111). SOW-05 §D carries it forward unresolved: "Q1... still pending operator
memory + Master's git-archaeology" (SOW-05:30, :104-106). SOW-06 §C repeats the same unresolved
state at final closeout: "Q1... pending the operator's memory... Master's routing" (SOW-06:85-86).

**A ruling did land:** RULING-065 (2026-07-23, `projects/ducktyper/ruling/RULING-065-open-question-disposal.md`)
names font-infra SOW-04 directly in `requested_by` (RULING-065:8) and rules, at §3: the regression
is "REAL, UNRECOVERED" (RULING-065:52-59); "Q1... is MASTER'S OWED ACT, not the recovering
stream's" (RULING-065:60-63) — i.e., Q1 remains open today, reassigned to Master rather than
closed, with one archaeology block named as the precondition before any recovery charter is
written; and the recovery stream `hud-recovery` "stays DRAFT until (ii) lands... not chartered by
this ruling" (RULING-065:73, :86). `zeo --inbox font-infra` confirms this row is disposed
correctly on the font-infra side ("ANSWERED-BY-RULING: SOW-4 <- RULING-065"), but the underlying
Q1 archaeology itself is, per the ruling's own text, still owed and unperformed as of this session.

## Summary for the reader who wasn't there

The numbered SOW-01→06 arc is a clean, correctly closed stream: charter → falsified cause →
design-against-precedent → build+gate → commit → merge-verify. Its one loose end (the HUD
scene-layout regression it surfaced, not caused) is properly routed and tracked outside this
stream, in `hud-recovery` + RULING-065, with the precondition archaeology named as Master's owed
act. **Separately, and invisibly to `zeo --board`, a second, unrelated charter (`FONT-INFRA
SOW-1`, born 2026-08-01, `status: DESIGN`) sits in the same directory, reusing the stream's id,
proposing three concrete fixes (shared font registry, two-display-face schema slot, explicit
noise seeds) — none of which has been picked up, superseded, or ruled on.** Anyone reading only
the board's CLOSEOUT verdict will never find it.

FONT-INFRA-SOW-07 (RECON)
