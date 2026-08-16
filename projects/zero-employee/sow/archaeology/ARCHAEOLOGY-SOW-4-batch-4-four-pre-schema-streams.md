---
sow: archaeology
project: zero-employee
n: 4
rev: d
schema_rev: 17
predecessor: ARCHAEOLOGY-SOW-3-batch-3-guide-sweep-worldprops.md
created: 2026-08-16
updated: 2026-08-16
supersedes: c
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: matormini-01
last_head_sow_repo: 3c185089bbf64fd3f1eddc2a3695df85664b0100
last_head_work_repo: 3c185089bbf64fd3f1eddc2a3695df85664b0100
ledger:
  - claim: notation-text-archaeology
    state: FINDING
    commit: 9df7fa8
    check: "zeo --triage . | grep notation-text -> no longer DARK; RESTING (CLOSEOUT) with LATEST n:2"
    gate: "zeo self-lint plus manual re-grep of cited lines"
  - claim: T-6-archaeology
    state: FINDING
    commit: 05dfb8f
    check: "zeo --triage . | grep 'T-6' -> no longer DARK; RESTING (HELD) with LATEST n:2"
    gate: "zeo self-lint plus manual re-grep of cited lines"
  - claim: quackverse-master-archaeology
    state: FINDING
    commit: 6b286e3
    check: "zeo --triage . | grep quackverse.*master -> no longer DARK; RESTING (CLOSEOUT) with LATEST n:7"
    gate: "zeo self-lint plus manual re-grep of cited lines"
  - claim: materializer-split-archaeology
    state: FINDING
    commit: 3c18508
    check: "zeo --triage . | grep materializer-split -> no longer DARK; RESTING (CLOSEOUT) with LATEST n:2"
    gate: "zeo self-lint plus manual re-grep of cited lines"
---
# ARCHAEOLOGY SOW-4 — batch 4, four pre-schema streams (RULING-241)

## Batch 4 — worklist, method, result

The four smallest remaining pre-schema DARK streams: `materializer-split` (4 files, a named §14
schema-source stream), `notation-text` (5, also named), `T-6` (5), `quackverse/master` (5, the
first non-ducktyper project covered by this program). Run concurrently per the operator's explicit
"never stop, always spawn new Claudes until finishing" directive — batches now proceed back-to-back
without a check-in gate, each still independently verified before its commit.

**Master's independent verification (adversarial, FORCE stance), all four:** re-grepped the
sharpest 2-4 citations per recon directly against cited line numbers before committing —
notation-text's SCHEMA_VERSION 7→8 drift and the missing Rev 3, T-6's T14-mention-then-silence and
the Episode-903-dud line, quackverse/master's Rev-2-supersedes-Rev-1 opening and the fs-brief
filename correction, materializer-split's MS-10/07-emit-actions-json drop pattern. All confirmed
true. No finding taken on a summary alone.

**Highlights:**
- **notation-text** — a chain that insists three times "additive fields don't bump SCHEMA_VERSION"
  and then closes with the version having moved from 7 to 8 anyway, with no rev naming what
  actually caused it or whether the chain's own G-IX escalation clause (STOP and coordinate with
  MS/RT/E6/T14) applied. Diary entry filed.
- **T-6** — shipped its original goal in full (an arXiv-screenshot overlay primitive, T6-1..T6-9,
  all green) and then the SAME closing document that reports it shipped disowns it as "an
  unreadable decorative prop," repointing the whole stream at an unshipped source-card redesign
  gated on recon that was never run inside the chain.
- **quackverse/master** — a governing architecture-doc-plus-kanban chain whose own execution plan
  DID launch (corroborated by five live downstream project dirs still running today), but whose own
  dir never records that; one open design question (`contracts/capabilities`) drops silently while
  six siblings in the same list get explicit resolutions. Also surfaced a real tool-scoping gap:
  `zeo --inbox master` collides quackverse's and ducktyper's identically-named `master` streams into
  one cross-project result — recorded, not fixed here.
- **materializer-split** — a closeout ("nothing is outstanding") filed one rev after two items were
  explicitly tabled as OPEN, neither ever mentioned again. The diary entry notes this exact shape —
  close a chain while quietly dropping its own immediately-prior open-items list — now recurs across
  **three** independently-read streams this program (`worldprops`, `fx-6`, `materializer-split`),
  which is the recurrence-door threshold the learnings-authoring-SKILL sets for distiller attention
  (not acted on here — filing the ground is this program's job, folding it is the distiller's).

**BEFORE (post-batch-3):** 66 streams / 7 projects, DARK = 12.
**AFTER (post-batch-4):** 69 streams / 7 projects, DARK = 8 (all pre-schema; no UNKNOWN-rev
remains at all). Combined across four batches: DARK 23 → 8, **15/23 = 65%** of the RULING-241
s1.0-measured denominator covered.

## Discipline ledger

No process errors this batch. All four fact-finders wrote to correct paths on the first pass
(diary entries at the fleet-wide `learnings/<stream>/` root, matching the correction made in
batch 2). One additional tool-scoping gap found (the `--inbox`-collides-same-named-streams issue
in quackverse/master's recon) — recorded, not this program's to fix.

## Carry-forward / next batch

**Remaining DARK, all pre-schema, priority by file count — 8 streams, all now spawned as batch 5
except for the final four:** `T-10` (9, also a named §14 schema-source stream), `phase-dg` (9),
`seam` (9 — the chain that is the ORIGIN of the SEAM failure CLAUDE.md repeatedly cites as
precedent, not merely a reference to it; briefed for extra care), `openclawdaily/daily` (10, first
non-ducktyper/quackverse project covered). Batch 5 spawned concurrently with this SOW being filed.
After batch 5: `platform` (11), `spokenform` (11, also named), `quackresearch/research` (12),
`hud` (16, the last and largest remaining chain) — batch 6, closing the program.

**Resume pointer:** batch 5 in flight as this files. Batch 6 (the final four) follows immediately
on batch 5's completion, per the standing "never stop" directive. Program closes with DARK = 0 and
a final CLOSEOUT-status program SOW once batch 6 lands.

## Channel audit

All decisions/ruling-requests this session are filed in the SOW/ruling chain: yes.

## Durability

Batch 4's commits (`9df7fa8`, `05dfb8f`, `6b286e3`, `3c18508`) remain to be pushed alongside this
SOW at the next checkpoint, immediately following this filing.
