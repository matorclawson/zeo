---
sow: d1
rev: a
n: 1
schema_rev: 17
created: 2026-08-07
updated: 2026-08-07
supersedes:
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
project: ducktyper
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/sovereignagents/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/sovereignagents/ducktyper
branch: main
last_host: matormini-01.local
last_head_sow_repo: 17f744b
last_head_work_repo: 5bab88c4
issue_first: true
ledger:
  - claim: d1-authoring-tooling-chain-D1-authoring-tooling-Rev1-through-Rev8-md-is-a-performed-work-record-per-RULING-098-A1-RULING-209
    state: FINDING
    commit: self
    check: "RULING-098 A1 sharpened test: a body RECORDS WORK-STATE if it asserts something that ALREADY HAPPENED and a check could verify NOW. RULING-209 s1: the body governs, not the document's purpose. D1-authoring-tooling-Rev5..Rev8.md assert named commits on a named branch with sha256-verified artifacts and a measured red-set delta - that is performed recon plus a landed change, not a plan. MIGRATE-class by the ruled test. Both org-band ruling files read to EOF before applying the test."
  - claim: cited-merge-commit-a7f1cb4d-resolves-in-work-repo-and-is-an-ancestor-of-origin-main
    state: SHIPPED
    commit: a7f1cb4d
    check: "cd /Users/rodbot/code/sovereignagents/ducktyper && git cat-file -e a7f1cb4d -> exit 0 (resolves to a7f1cb4d867057cd8efd24061d163c61f29270a0, 2026-07-09, 'merge(d1): authoring tooling - moments-markdown SKILL + lint-moments'); git merge-base --is-ancestor a7f1cb4d origin/main -> exit 0 (on trunk). D1 Rev7/Rev8's own record (F-b delta protocol: pre-merge 78 signatures/130 error lines, post-merge identical, zero net-new red citing a D1 file) is corroborated at the commit-object layer, not just re-read from prose."
    gate: "git cat-file -e; git merge-base --is-ancestor"
  - claim: no-open-work-remains-in-the-d1-chain-its-own-last-word-already-says-DONE
    state: FINDING
    commit: self
    check: "D1-authoring-tooling-Rev8.md line 3 declares Status DONE and s8.3 'D1 STATUS: DONE. Engineering complete, merge landed + honestly measured + record corrected to the bytes. No further D1 blocks.' This SOW adds no new engineering claim; it makes the chain schema-visible per RULING-098 s2's MIGRATE disposition without renaming or rewriting the eight pre-schema files (RULING-016 s5 / ducktyper RULING-016 s5, append-don't-revert; DS-6 measured eleven of nineteen ghost citations caused by name drift on landed files)."
---

# D1-SOW-1 - schema visibility closeout for the pre-schema D1 chain (D1-authoring-tooling Rev1-Rev8)

## A. Why this file exists and touches nothing else
Master's DARK-board finding: `projects/ducktyper/sow/d1/` holds eight files
(`D1-authoring-tooling-Rev1.md` through `Rev8.md`) with **no `sow:` frontmatter at all** -
authored 2026-07-09 under CLAUDE.md Rev 6, before the canonical schema (§14, landed Rev 7)
existed. `sow-lint --triage` lists them DARK: invisible to the board despite being real,
completed, merged engineering.

This file is **additive only.** The eight Rev1-Rev8 files are **not renamed, not edited, not
rewritten** - `ducktyper/RULING-016 s5` (docs-sort batch, "the seven non-rulings stay ...
append-don't-revert governs placement too") and its generalization (renaming a landed file
breaks every citation pointing at it; DS-6 measured eleven of nineteen ghost citations from
exactly this) both bind here, and RULING-212 forbids lifting an old file's `schema_rev:`
forward to the current Rev - that would falsify when the file was actually authored. This SOW
is a **new file** authored today (2026-08-07, Rev 17), so `schema_rev: 17` on THIS file is
honest; the eight originals stay undated-by-this-schema, exactly as they were written.

## B. What the D1 chain actually is, verified at bytes
D1 (Authoring Tooling: `docs/authoring/moments-markdown-SKILL.md` + `packages/lint-moments`)
is **complete, merged, and correctly self-reported as DONE** by its own Rev 8. I read all
eight revisions to EOF:
- Rev1-2: recon + Master's ruling (R3 export shape, `docs/authoring/` path, `packages/lint-moments`
  home) - cleared to build.
- Rev3-4: a real gate-red escalation (298 `no-unsafe-*` eslint errors on a fresh worktree),
  correctly diagnosed across two revisions as a repo-wide `typescript-eslint` projectService
  bulk-lint condition, **foreign to D1**, not fixed by D1, escalated rather than worked around.
- Rev5: both charters (D1-A skill, D1-B linter) engineering-complete, three commits
  (`ebd32c12`, `b9944666`, `901a78f8`), DoD proven with real fixtures.
- Rev6: requests the merge + proposes the "measure the delta, not pass/fail" (F-b) protocol
  for a merge onto a base with a known-foreign red.
- Rev7: **F-b probe executed** - pre/post red-set diff is byte-identical (78 signatures/130
  error lines both sides), zero net-new red citing a D1 file. Merge `a7f1cb4d` landed.
- Rev8: a correction-pointer only - fixes Rev 7's file-attribution of the foreign red (it is
  `packages/hud-sm-shorts/src/brand/*`, not `db`/`episode-visuals` as Rev4 first recorded) and
  corrects a filter bug in Rev 7's own diff tooling (a false 0-vs-0 green that the 66-signature
  histogram beside it contradicted - caught by cross-checking two instruments against each
  other, per CLAUDE.md §6). Status: **DONE.**

## C. Independent verification performed this session (not taken from the prose)
`cd /Users/rodbot/code/sovereignagents/ducktyper` (work repo, tree clean, untouched by this
session): `git cat-file -e a7f1cb4d` resolves; `git merge-base --is-ancestor a7f1cb4d
origin/main` confirms it is on trunk. D1's own claim is corroborated at the commit-object
layer. No further engineering claim is made or needed.

## D. RULING-098/RULING-209 genre disposition, applied and recorded
**Collision recorded per instruction:** there are TWO files named `RULING-098` on disk with
unrelated content - `ruling/RULING-098-genre-then-scope.md` (org band, genre/scope test for
the archive migration - the one this disposition applies) and
`projects/ducktyper/ruling/RULING-098-a-bubble-may-move-but-never-detaches.md` (ducktyper
band, an operator-ruled speech-bubble rendering defect, `scope: "project:ducktyper"`, chartered
to `spoken-bubble`, wholly unrelated). Both read to EOF this session. **This is live evidence
for RULING-216** (numbering collision across bands) and is named here as instructed, not
resolved - resolution is Master's / DS-6's.

Applying the org-band RULING-098 s2 test (sharpened by A1, corrected by RULING-209 s1 - the
body governs, not the document's purpose): D1's Rev5-Rev8 bodies assert commits landed, hashes
resolvable, red-sets diffed, and a merge confirmed - **something that already happened, which
a check could verify now** (and did, §C). **MIGRATE-class.** This SOW is that migration's
additive record, per the ADDITIVE-terminal-SOW shape Master's charter proposed as the likely
disposition.

## E. Status and what remains
`status: CLOSEOUT` - a RESTING status per §5's terminal-state rule; D1 is relieved by its own
completion (merge accepted, per its Rev7/Rev8 own record of Master's chat-recorded acceptance
of the P-b delta) and nothing is in flight. No `done_when:`/`restaufwand:` is carried - this is
not a WORKING status and no further D1 engineering is owed. Outstanding items are NOT D1's:
the operator's two DoD renders (D1-A cold-authoring, D1-B loop-use - perceptual, §8 checkpoint
1, never self-graded), the F-a lint-infra charter (the foreign projectService condition,
independently reproduced by D2's own later merge - see D1-SOW's sibling filing on d2), the
queued R1 seam-cleanup (format-vocabulary triplication), and the §13 retro-fit header on
Rev1-4 (recorded, not performed here - a backfill header edit on landed pre-schema files is a
content edit this SOW does not make unilaterally).

## F. Places I had to guess (named, not hidden)
None on D1's disposition itself - the chain's own terminal state (DONE) matched the bytes I
independently verified. The one soft spot: Rev7/Rev8's "Master accepted the merge on P-b" is
recorded as a chat-ruling folded into the SOW body (pre-dating the §CHANNEL-DISCIPLINE rule
in its current form) rather than a numbered `ruling/RULING-NNN` artifact - I did not invent or
search for a matching numbered ruling to attach, since none is cited by the chain itself and
inventing one would be worse than leaving the citation as the chain wrote it.
