---
sow: archaeology
project: zero-employee
n: 1
rev: a
schema_rev: 17
predecessor: none
created: 2026-08-16
updated: 2026-08-16
supersedes: none
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: matormini-01
last_head_sow_repo: bcb7e142bbe4b3d63b7fa288b3f8cd998bfc75ec
last_head_work_repo: bcb7e142bbe4b3d63b7fa288b3f8cd998bfc75ec
issue_first: true
ledger:
  - claim: cosmovitral-archaeology
    state: FINDING
    commit: 72d3ffb
    check: "zeo --triage . | grep cosmovitral -> no longer in the DARK section; RESTING with LATEST n:4"
    gate: "zeo (self-lint on the recon+stub) plus manual re-grep of cited lines — no code-landing gate applies to a RECON"
  - claim: fx-6-archaeology
    state: FINDING
    commit: 551e282
    check: "zeo --triage . | grep fx-6 -> no longer in the DARK section; RESTING with LATEST n:2"
    gate: "zeo (self-lint on the recon+stub) plus manual re-grep of cited lines — no code-landing gate applies to a RECON"
  - claim: directional-facing-archaeology
    state: FINDING
    commit: 7d46428
    check: "zeo --triage . | grep directional-facing -> no longer in the DARK section; RESTING with LATEST n:2"
    gate: "zeo (self-lint on the recon+stub) plus manual re-grep of cited lines — no code-landing gate applies to a RECON"
---
# ARCHAEOLOGY SOW-1 — batch 1, the proving run (RULING-241)

## What this is

The program SOW for the chain-archaeology program RULING-241 minted from Sparring's directive.
Master (this seat) ran the ARCHAEOLOGY Master role inline in the same session rather than
spawning a dedicated seat — the `zeo-archaeology-master` agent profile is registered at
`.claude/agents/zeo-archaeology-master.md` for a future session that wants to pick this program
up as a fresh seat; nothing about the method changes if it does.

## Batch 1 — worklist, method, result

**Worklist selection (RULING-241 s5(b)):** smallest DARK chains first, to prove the method
before the largest (`hud` at 16 files, `research` at 12, `platform`/`spokenform` at 11 each,
still ahead). Batch 1 = the three smallest: `cosmovitral/cosmovitral` (2 files),
`ducktyper/directional facing` (3 files, space-in-name), `ducktyper/fx-6` (3 files).

**Method:** one `zeo-fact-finder`-profiled agent spawned per stream (via the `general-purpose`
agent type with the profile file as its instructions — the harness does not hot-load newly
registered `.claude/agents/*.md` files mid-session, so `subagent_type: zeo-fact-finder` failed
on first attempt; recorded here as a real operational fact, not a design flaw — a fresh session
spawned after registration should be able to use the name directly). Each agent read its whole
chain in git birth order (`--follow --diff-filter=A` per file, not a bare multi-file `git log` —
the latter collapses everything to the most recent mass-import commit and lies about order, which
this seat independently re-derived and confirmed while verifying), wrote a RECON + stub, self-
linted, and returned without committing.

**Master's independent verification (adversarial, FORCE stance — not just reading the summary):**
for all three streams, re-ran `zeo` on both files myself; re-derived birth order independently for
directional-facing and fx-6 via `git log --follow --diff-filter=A` per file and got byte-identical
results to what the seat reported; spot-checked 2-3 of the sharper citations per stream by direct
`grep`/`sed -n` against the cited line numbers (all confirmed true — see commit bodies for the
specific checks run). No finding was taken on the seat's word alone.

**BEFORE (measured, `zeo --triage .` at session start):** 62 streams / 7 projects, DARK = 23
(8 UNKNOWN-rev + 15 pre-schema).
**AFTER (measured, `zeo --triage .` post-batch):** 65 streams / 7 projects, DARK = 20
(8 UNKNOWN-rev + 12 pre-schema). Coverage delta this batch: **3 dirs / 23 DARK-at-start = 13%**
of the measured DARK denominator; filesystem denominator (all stream dirs) not separately
recounted this batch — s1.0's `find` cross-check is owed next batch, not skipped, just not yet
re-run since RULING-241's own count.

## What each recon actually recovered (carry_forward highlights, full detail in each stub)

- **cosmovitral** — a 2-file, never-advanced-past-draft newspaper platform SOW. Sharpest finding:
  the chain's own last word claims to be blocked on "the complete v2 document" while that complete
  document sits in the same directory, added in the same commit — a falsified blocker, not a
  stale one. Two inline self-declared "**Ruling:**" statements with no `RULING-NNN` and no
  `RULING-REQUESTED` status ever filed. Two doctrine-candidate diary entries filed
  (`learnings/cosmovitral/2026-08-16-cosmovitral.md`): grep-before-declaring-a-blocker, and
  inline self-declared rulings as an unrouted-ruling antipattern.
- **directional-facing** — a complete, CLOSEOUT-shaped 3-file DuckTyper fix (the "boЯ" mirrored-
  shirt-print defect). Recovered: an unconfirmed `RodRegistry.ts` presumption never resolved by a
  promised "DF-00b" that was never filed; a stale "E243 is the first free error code" fact
  (superseded in practice by activating dormant E208 instead, never updated at the source); one
  unconfirmed concurrent-edit flag on a foreign file. No doctrine-candidate — all housekeeping.
- **fx-6** — a complete, CLOSEOUT-shaped 3-file composition-engine design resolution, externally
  corroborated as built (RULING-084, a legacy README) but never recorded as shipped inside its own
  dir — a real gap the recon names rather than launders. Recovered: a dormant `weight` field
  removed with a stated reason and a named recovery point (`-7`); a bug (`§8` mirrored-shirt
  render defect) instructed to be filed as its own ticket with zero evidence anywhere in the
  corpus that it ever was; two full unchartered roadmap phases (`-7`, `-8`) named but never
  spawned as streams; a traceability gap where the amendments Rev C resolves live only in a
  sibling stream's file (`speechbubble/`), illegible from inside `fx-6/` alone.

## Discipline ledger (gaps a gate caught, honestly)

- My own RULING-241 filing failed `zeo`'s commit-check gate on first attempt (`binds-needs-class`,
  `binds-ambiguous` — `binds: [all-streams, master]` needed an explicit `binds-class: role`). Fixed
  before landing, not worked around.
- A live ruling-number collision was found and NOT touched: an uncommitted
  `projects/quackverse/ruling/RULING-241-...md` from what reads as a concurrent quackverse session
  exists on disk right now, colliding with this ruling's number in the flat namespace. Per
  RULING-216 (detect-and-survive), mine landed first; the other stream's own pre-mint check will
  catch it before it commits. Recorded, not fixed — not my file to edit (circle of control).
- `GOV-MASTER SOW-18` carries a real open question (can `resolved_by` name more than one ruling?)
  that the SOW itself routes to Sparring + the operator, not to a Master alone (a cosigned-
  mechanism schema change). Read to EOF this session; not ruled on here, and not this program's
  business — named so it isn't silently dropped from view.

## Carry-forward / next batch

**Remaining DARK, priority order per RULING-241 s1.0** (UNKNOWN-rev streams next — smaller,
single-chain reads — then the remaining pre-schema dirs, smallest-first): `ducktyper/LS-00`,
`ducktyper/T-5`, `ducktyper/guide-sweep`, `ducktyper/rebase-coord`, `ducktyper/render-quality`,
`ducktyper/worldprops`, `zeo/zeo-ledger`, `zero-employee/zeo-release` (8, file counts unmeasured
this batch), then pre-schema `ducktyper/materializer-split` (4), `ducktyper/T-6` (5),
`ducktyper/notation-text` (5), `quackverse/master` (5), `ducktyper/T-10` (9), `ducktyper/phase-dg`
(9), `ducktyper/seam` (9), `openclawdaily/daily` (10), `ducktyper/platform` (11),
`ducktyper/spokenform` (11), `quackresearch/research` (12), `ducktyper/hud` (16).
`worldprops`, `materializer-split`, `notation-text`, `spokenform` are named in CLAUDE.md §14 itself
as source streams the SOW schema was harvested from — high-value, not just DARK.

**Resume pointer:** next batch spawns fact-finders for the UNKNOWN-rev set (8 streams — these
carry SOME frontmatter, unlike pre-schema, so likely faster reads and a good second proving step
before the two largest pre-schema chains, `spokenform`/`platform`/`hud`). No blocker to starting
immediately; this SOW is `status: HELD` as a chosen pause to report the batch, not an external
block.

## Channel audit

All decisions/ruling-requests this session are filed in the SOW/ruling chain: yes. The one open
question read this session (GOV-MASTER SOW-18) was not answered here — correctly, per its own
routing to Sparring/operator — and is named above so it isn't lost to chat.

## Durability

Everything above is committed on `main` locally, NOT YET PUSHED to `origin/main` as of this
filing (`git status -sb` shows `main...origin/main` with local commits ahead). Master owes the
trunk push at session close (RULING-007) — outstanding as this SOW files, to be closed before
this session ends.
