---
sow: phase-dg
project: ducktyper
rev: a
n: 1
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: HANDOVER-phase-dg.md
status: FINDING
lifecycle: RECON
issue_first: true
sow_repo: org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: rodbot
last_head_sow_repo: 8bbebf5
last_head_work_repo: 8bbebf5
ledger:
  - claim: chain-archaeology-recorded
    state: FINDING
    commit: self
    check: "grep -n 'golden 8/8' projects/ducktyper/sow/phase-dg/SOW-phase-dg-diagram-primitives-rev-d.md → 1 hit (line 168), contradicting rev-c's '22/22' (rev-c:12) for the same pointCloudDiagramLayout.ts core, never reconciled by any later rev"
    gate: "none — recon citation re-grep, not a project verify gate"
---

# RECON — phase-dg (`phase-dg-*`, diagram-primitives rev-a..g → attention-figure rev-a → HANDOVER)

RULING-241 chain-archaeology program. This stream is DARK on the board (`zeo --inbox phase-dg`
confirms `COVERAGE: 9 documents · 0 readable · 9 INVISIBLE (pre-schema)`; 0 open · 0
answered-by-ruling · 0 resolved · 0 by-supersession — the ruling-tracking machinery never
engaged with this chain). **9 files, ALL 9 read to EOF this session.** `find` confirms the count
from disk; no truncation. No `learnings/phase-dg/` directory exists.

## Birth order (git birth-commit LIES on this chain — confirmed, not merely expected)

Every one of the 9 files shows the identical single `--diff-filter=A` commit, `9ea53bc
2026-08-02` ("restructure sovereignagents org under projects/"), which is a bulk mechanical
move — zero ordering information. `git log --follow` on each file traces through one more
shared move commit (`a0ed539 2026-07-16`, "moved the sows of ducktyper to its dedicated
ducktyper directory") back to 9 **distinct** true-origin commits, which DO order correctly and
which the internal content (self-declared "Rev B"/"Rev C" collisions, "supersedes" lines,
in-body cross-references like "950" vs "918") independently corroborates:

1. `SOW-phase-dg-diagram-primitives-rev-a.md` — `498e43e 2026-06-21 21:22:17 +0100`
2. `SOW-phase-dg-diagram-primitives-rev-b.md` — `4cae369 2026-06-22 01:41:04 +0100`
3. `SOW-phase-dg-diagram-primitives-rev-c.md` — `294426f 2026-06-22 02:28:12 +0100`
4. `SOW-phase-dg-diagram-primitives-rev-d.md` — `2d4687b 2026-06-22 17:11:14 +0100`
5. `SOW-phase-dg-diagram-primitives-rev-e.md` — `cf38b57 2026-06-22 17:17:09 +0100`
6. `SOW-phase-dg-diagram-primitives-rev-f.md` — `5f8c07a 2026-06-23 01:14:06 +0100`
7. `SOW-phase-dg-diagram-primitives-rev-g.md` — `6df14b3 2026-06-24 02:42:00 +0100`
8. `SOW-phase-dg-attention-figure-rev-a.md` — `efb2c1f 2026-06-25 04:00:14 +0100`
9. `HANDOVER-phase-dg.md` — `10b3292 2026-07-02 00:12:31 -0700`

Filenames happen to be honest here (rev-a..g order matches birth), which is itself notable
against the sibling chains this program has already found lying — but the commit *messages*
still mislead: file 9's true-origin commit message is `"adding sows for the quackverse"`
(`git show 10b3292 --stat` shows it touches only `HANDOVER-phase-dg.md`, 123 insertions,
nothing quackverse-related) — a mislabeled commit, not a mislabeled file. `git log
--diff-filter=D --all -- '*phase-dg*'` returns **zero** rows — no file in this chain was ever
deleted and re-added; every file's content in git matches its own single true-origin commit
(load-bearing for the DG-D9 finding below, 3c).

## 3a — The DoD as first stated, and what the last rev claims

**First stated**, rev-a:3: "This kicks off the **diagram-primitive track** — four missing
primitives (T9 point-cloud, T11 sequence, T12 graph, T13 probability-distribution) on the
*already-shipped* T7 framework... **You build T9 first, then T11/T12/T13 reuse this same
pattern.**" Acceptance criteria stated rev-a §7 (lines 128-134): `PointCloudDiagram` +
`embeddings()` render with named clusters + overlay; zero-remotion golden-tested pure core;
named/addressable elements; `staticHold` harness case + `viz-discovery --audit`; coverage
fixture renders with a baseline; `make verify-full` full gate plus an actual render, one
tarball, APPLY≠COMMIT.

**What the last rev (HANDOVER) claims:** T9 point-cloud is **shipped as two commits** on
`feat/dg-diagrams` — `132d91f1` (font/render-infra) and `61033db3` (T9 seam + brand re-skin, 20
files/1912 insertions, "Closed SOW rev-g", HANDOVER:56) — but explicitly **not yet merged**:
HANDOVER:58 calls them "READY to merge" and HANDOVER:119 instructs the next Claude "**Wait for
the merge.** ...Don't touch git until Master sequences the merge." T11/T12/T13 are **not
started** — HANDOVER:121 lists them as the third of three "first moves for you," after the
merge and after resuming the attention-figure thread. A **new, adjacent** concern (NeurIPS
paper-figure infographics, `attention-figure-rev-a`) was opened mid-chain and is the chain's
one open thread at the tail: HANDOVER:71 states its SOW is "status **PROPOSED** in the file but
**RULED by Master in conversation**" and names as the "first close-out task" folding that oral
ruling into the SOW — a task never performed (`SOW-phase-dg-attention-figure-rev-a.md`'s own
frontmatter/status line, line 3, still reads "PROPOSED — surfaced for Master's ruling," and no
rev-b of that sub-chain exists on disk). The chain's very last recorded item (HANDOVER §3,
lines 81-86) is an **unresolved design question** — whether the shared `DiagramScreen`/grammar
module needs a "saturating intensity ramp" — explicitly handed to Master ("Bring it to Master
as the next design decision") with no successor file recording an answer.

## 3b — Ideas raised and dropped (cited, with the grep proving absence from every later rev)

**B-1. Fixture id `918` (DG-D7) — ruled, used through two revs, then silently replaced by `950`
with no renumbering ruling anywhere in the chain.** Ruled rev-b:159 ("**DG-D7** — Fixture id
`918`; `audio.kind: hold`. *Settled (next free id).*"), restated identically rev-c:166, and
built out in detail at rev-c §5 ("Fixture 918 spec", lines 120-124: file name
`918-fixture-diagram-point-cloud-coverage.md`, `make fixture-capture episode=918-...`).
**Absent from rev-d onward:**
`grep -n "918" SOW-phase-dg-diagram-primitives-rev-d.md SOW-phase-dg-diagram-primitives-rev-e.md
SOW-phase-dg-diagram-primitives-rev-f.md SOW-phase-dg-diagram-primitives-rev-g.md
SOW-phase-dg-attention-figure-rev-a.md HANDOVER-phase-dg.md` → zero hits in all six files. In
its place, rev-d:16 opens by referring to "fixture 950" as an already-established fact ("all
four beats of fixture 950 render"), with no sentence anywhere in rev-d, e, f, or g stating that
918 was renamed, superseded, or found to collide with something else. `950` is used
continuously from rev-d through the attention-figure sub-chain (`951-figure-attention-head.md`,
HANDOVER:63, is the *next* free id after 950 — consistent with 950 actually existing on disk by
that point) — but no rev ever states *why* 918 became 950, or whether the DG-D7 ruling was
formally revised. The renumbering happened; the record of *why* did not survive into any
committed file.

**B-2. `Q-AF1`/`Q-AF2`/`Q-AF3` (attention-figure-rev-a §7) — raised as open questions for
Master, never answered in any SOW.** Raised attention-figure-rev-a:148-160: Q-AF1 (is the
attention-heatmap the right first NeurIPS figure), Q-AF2 (confirm this starts a new SOW chain
rather than continuing `diagram-primitives`), Q-AF3 (how far the "caption seed" composition
goes this slice). **Absent from the only later file, HANDOVER:** `grep -n "Q-AF1\|Q-AF2"
HANDOVER-phase-dg.md` → zero hits for Q-AF1/Q-AF2 in either file that follows (there is no
`attention-figure-rev-b`). Q-AF3 alone gets a terse resolution note, HANDOVER:79 ("**Q-AF3 was
ruled:** caption-line-only now; a composition primitive earns abstraction from **two** figures,
not one.") — but this is prose in a handover document, not a SOW rev of the
`attention-figure` chain, and Q-AF1/Q-AF2 are never mentioned again by name in any file (see
3d/3e — the pattern is "ruled in conversation," recorded nowhere the chain's own record can
verify).

**B-3. The DG-D9 "clobbered rev-b" incident — recorded as a correction, but the git record it
cites does not exist.** rev-c:168 (DG-D9) states this SOW rev "was first delivered as
`...-rev-b.md`, which **collided with an existing rev-b** (created by `498e43e`)... The
clobbered rev-b is to be restored to its `498e43e` content as part of the corrective commit."
**Checked against git and found unsupported:** `git show 498e43e --stat` touches only
`SOW-phase-dg-diagram-primitives-rev-a.md` (151 insertions) — it never touches a `rev-b.md` at
all. `git log --diff-filter=A --follow` on the file that IS `rev-b.md` on disk today shows a
single, clean birth at `4cae369` ("phase-dg Rev B: recon complete, design ratified, T9 pure
core green"), and `git log --diff-filter=D --all -- '*phase-dg*'` returns zero rows — no
`rev-b.md` was ever deleted or re-added at any point in this repo's history. Either the
clobber/restore happened entirely outside git (a paste-relay mishap caught and fixed before any
commit, leaving no trace) or the DG-D9 entry attributes the wrong commit — either way, the
specific claim "created by `498e43e`" does not resolve against the actual git record, and no
later file revisits or corrects it (see 3c).

## 3c — Claims asserted without a check

- **Golden-test count contradicts itself across revs, unreconciled.** rev-b:12/28 and rev-c:12/28
  both state the `pointCloudDiagramLayout.ts` pure core "passes **22/22** golden assertions in
  the sandbox." rev-d:168, describing the same core with the same file name three lines after
  reasserting the mechanism is "unchanged from rev-c," instead says "golden **8/8**." No file
  states a test was removed, split, or that the two numbers describe different suites; nothing
  in rev-e/f/g mentions a count at all. `grep -n "22/22\|8/8" SOW-phase-dg-diagram-primitives-rev-*.md`
  shows the two figures never co-occur in one file and are never bridged.
- **Two shipped commit hashes (`132d91f1`, `61033db3`) are asserted as fact but are unverifiable
  from this repo.** HANDOVER:55-56 and attention-figure-rev-a:5-6 both cite these SHAs as landed,
  gated, ready-to-merge work on `feat/dg-diagrams` — but that branch and those commits live in
  the **platform repo** (`sovereignagents-platform`), a different repository from this
  `sow_repo`. This recon's `work_repo: same-as-sow_repo` scope cannot run `git show` against
  them; the claim is filed with a specific check the chain's own doctrine calls for (§0.5 of
  rev-a: "APPLY ≠ COMMIT... sandbox-proven before delivery") but that check is not runnable from
  the artifact set this seat can read.
- **DG-D9's "created by `498e43e`" attribution** (3b, B-3) is a claim asserted and acted on (a
  "corrective commit" is described as needed) with no git evidence supporting the specific
  commit named, and no later file re-verifies or corrects it.

## 3d — Open questions answered in prose

- **"Is the attention-figure SOW ruled?" — answered by asserting an unrecorded conversation, not
  a citable SOW rev.** attention-figure-rev-a's own status line (line 3) states "PROPOSED —
  surfaced for Master's ruling" and it is the only file in its sub-chain. HANDOVER:71 answers
  the question in prose instead of a rev: "status **PROPOSED in the file** but **RULED by
  Master in conversation**" — and then names, as the very first item of unfinished business,
  folding that oral ruling into a committed SOW rev (never done — see B-2/3e). The question "was
  this ruled?" is answered "yes, but not where the record can see it."
- **"Does the shared DiagramScreen base need a saturating ramp?" — raised and left open at the
  chain's tail, framed as the very next thing to ask Master, never asked in any file this chain
  contains.** HANDOVER:82-86 lays out the byte evidence (`cellStyle`, `MatrixDiagram.tsx` lines
  ~208-242) and the honest diagnosis (opacity-over-cream crushes the low/mid band) in full, then
  explicitly defers the decision: "That decision... is the **next design decision**." No file
  answers it — this is not a dropped idea (3b) so much as the chain's terminal open item, stated
  as open by the chain's own last word.

## 3e — Blocked / held / deferred to a ruling, and whether a ruling landed

**No ruling was ever filed for this stream.** `zeo --inbox phase-dg` reports the stream as
pre-schema/INVISIBLE to the ruling-tracking machinery entirely — 0 open, 0 answered-by-ruling, 0
resolved, 0 by-supersession. Two explicit, named blockers sit at the chain's tail with no
filed-ruling resolution:

- **The merge of `132d91f1`/`61033db3` into integration, deferred to "Master sequences it."**
  HANDOVER:58/119: the two commits are "READY" but the next Claude is told "Don't touch git
  until Master sequences the merge." No later file in this dir (there is none — HANDOVER is the
  tail) records that sequencing happening.
- **The saturating-intensity-ramp finding (3d), deferred to Master by name, with the exact
  byte evidence pre-packaged for the ask** (HANDOVER §3, "Bring it to Master... Get it ruled.").
  No ruling is recorded anywhere this chain's own files, `zeo --inbox phase-dg`, or the org
  `ruling/` corpus can be checked against from this seat.
- **The oral "RULED by Master in conversation" disposition of `attention-figure-rev-a`** (3d) is,
  by the chain's own account, a ruling that landed **outside** the SOW/ruling record — HANDOVER
  names writing it up as the first outstanding task, and that write-up never happened in any
  file this dir contains.

Separately from rulings: DG-D19 (rev-e, the circle-sticker point-shape ruling) is the one
design decision in this chain that WAS formally reversed on-record — rev-f proposes the reversal
with receipts (rev-f §1, DG-D22) and rev-g ratifies it explicitly ("RULED — reverse DG-D19...
The circle comes up," rev-g:78-82). That reversal is tracked correctly end-to-end and is not
part of the drop pattern above; it is the chain's example of doing this right, cited here as the
contrast case to B-1/B-2/B-3 and 3d's two live-open items.
