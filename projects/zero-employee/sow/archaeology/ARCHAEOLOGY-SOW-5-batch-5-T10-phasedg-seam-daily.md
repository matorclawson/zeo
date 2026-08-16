---
sow: archaeology
project: zero-employee
n: 5
rev: e
schema_rev: 17
predecessor: ARCHAEOLOGY-SOW-4-batch-4-four-pre-schema-streams.md
created: 2026-08-16
updated: 2026-08-16
supersedes: d
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: matormini-01
last_head_sow_repo: 0a398c36583b2314de8a6897fb4be9ba8fcf0fb8
last_head_work_repo: 0a398c36583b2314de8a6897fb4be9ba8fcf0fb8
ledger:
  - claim: T-10-archaeology
    state: FINDING
    commit: b283520
    check: "zeo --triage . | grep 'T-10' -> no longer DARK; RESTING (CLOSEOUT) with LATEST n:2"
    gate: "zeo self-lint plus manual re-grep of cited lines"
  - claim: phase-dg-archaeology
    state: FINDING
    commit: 617897f
    check: "zeo --triage . | grep phase-dg -> no longer DARK; RESTING (BLOCKED) with LATEST n:2"
    gate: "zeo self-lint plus manual re-grep of cited lines, DG-D9 clobber claim independently falsified against git show"
  - claim: seam-archaeology
    state: FINDING
    commit: a669333
    check: "zeo --triage . | grep -i seam -> no longer DARK; RESTING (CLOSEOUT) with LATEST n:2"
    gate: "zeo self-lint plus manual re-grep of cited lines against both illustrative CLAUDE.md examples"
  - claim: daily-archaeology
    state: FINDING
    commit: 0a398c3
    check: "zeo --triage . | grep daily -> no longer DARK; RESTING with LATEST n:12"
    gate: "zeo self-lint plus manual re-grep of cited lines"
---
# ARCHAEOLOGY SOW-5 — batch 5, T-10 / phase-dg / seam / daily (RULING-241)

## Batch 5 — worklist, method, result

The four remaining 9-10 file pre-schema chains, run concurrently per the standing "never stop"
directive: `T-10` (9, a named §14 schema-source stream), `phase-dg` (9), `seam` (9 — briefed as
the ORIGIN incident of CLAUDE.md's own SEAM-failure doctrine, not merely a reference to it), and
`openclawdaily/daily` (10, the second non-ducktyper/quackverse project this program has covered).

**seam is the highest-stakes verification this program has done.** Master read the full 195-line
recon (not sampled) and independently re-grepped every load-bearing citation against live bytes:
Rev9's title/body contradiction (`# ... (stream complete)` vs. "One chartered cut remains"), the
§R6 atom's designed-not-landed status, and Rev5's `series`-field ruling-request — all confirmed
byte-accurate. **Both of canonical CLAUDE.md's own illustrative doctrine examples (§3's
assumption-delta `series`-field case, §14's `the-seam-is-complete` empty-check example) now trace
to real, cited bytes in this chain**, not just to inherited institutional memory.

**One process bug repeated and was caught again:** `phase-dg`'s fact-finder wrote its diary to
`projects/ducktyper/learnings/phase-dg/` instead of the fleet-wide root — the same slip as batch
2's `render-quality`. Caught before commit, relocated. The remaining three streams' fact-finders
were explicitly briefed on the correct path in their spawn prompts (as `seam`'s and `daily`'s
were) and wrote correctly the first time — `T-10`, `seam`, and `daily` all landed clean.

**Master's independent verification (adversarial, FORCE stance), all four:** spot-checked the
sharpest 2-4 citations per recon directly against cited line numbers — T-10's `wordStart` drop and
its explicit replacement reasoning, phase-dg's DG-D9 clobber-attribution claim (independently
re-run against `git show 498e43e --stat`, confirmed the recon's finding that the cited commit never
touched the file it's blamed for), seam's Rev9 contradiction and the `series`-field ruling-request,
daily's true chronological reordering (`10, 7, 8, 9, 5, 6, 3, 4, 1, 2`, confirmed via the specific
cross-reference lines each later document cites in its earlier sibling). All confirmed true.

**Highlights:**
- **T-10** — three doctrine-candidate diary entries: never trust a generation-time index a
  downstream process will independently re-tokenize; a sandboxed typecheck can stay green while a
  live cross-package gate reds; spatial/geometric bugs need a purpose-built check, not
  typecheck/lint/goldens.
- **phase-dg** — a fixture id silently renumbered (918→950) with the renumbering ruling never
  recorded; a golden-test count that flatly contradicts itself across revs (22/22 vs 8/8) for the
  same file, unreconciled; and a specific factual claim (a "clobbered rev-b… created by `498e43e`")
  that this program's own adversarial re-check found does not match the git record at all.
- **seam** — confirmed as the literal origin chain for two of CLAUDE.md's own worked examples.
  Beyond that: an unretired scope item (F-3-remainder) and a chartered-but-untriggered unification
  (FORK-COLORS) both silently outlive the chain, and several in-chain "rulings" (R5, D1-D6) are
  acted on with no ruling text ever transcribed — contrasted explicitly against R1-R4, which the
  chain itself deliberately DID transcribe, showing the discipline was known and selectively
  applied.
- **daily** — the sharpest structural finding of the batch: true chronological order is
  `10, 7, 8, 9, 5, 6, 3, 4, 1, 2` — the file numbered `SOW-1` is actually the 9th of 10 documents
  written. The chain's own DoD (ship OpenCLAW Daily issue #1) is never mentioned again once
  engineering work starts, and the chain terminates on an unanswered three-item approval request
  ("E1 executes nothing until ruled") that was never routed through the formal ruling system — the
  same "informal Master ruling, no `RULING-NNN`, no receipt" pattern this program has now found
  repeatedly (seam's R5/D1-D6, phase-dg's oral rulings, quackverse/master's Chad-consensus
  brackets).

**BEFORE (post-batch-4):** 69 streams / 7 projects, DARK = 8.
**AFTER (post-batch-5):** 73 streams / 7 projects, DARK = 4 (all pre-schema, all in the final
batch, already spawned as this SOW files). Combined across five batches: DARK 23 → 4, **19/23 =
83%** of the RULING-241 s1.0-measured denominator covered.

## Discipline ledger

- One diary-placement slip (phase-dg), caught and fixed before commit — second occurrence of this
  exact mistake in the program (first: batch 2's render-quality). Given the recurrence-door logic
  this program itself applies to chain findings, two independent instances of the SAME fact-finder
  profile making the same filing mistake is worth naming to whoever next revises
  `.claude/agents/zeo-fact-finder.md`: the instruction to use the fleet-wide `learnings/` root is
  present in the profile already (via CLAUDE.md §5, which it `@`-imports) but is evidently not
  salient enough on a first read under load. Recorded as an observation, not acted on — amending
  the profile itself is a judgment call outside a recon-writing seat's lane, and the fix each time
  (Master catching it before commit) has held.
- phase-dg's fact-finder performed a genuine git-forensics correction of a chain's own internal
  claim (the DG-D9 attribution) rather than taking it at face value — independently re-verified by
  Master and confirmed correct. This is the adversarial standard working as designed, twice over
  (once in the sub-agent, once in Master's review).

## Carry-forward / next batch

**Remaining DARK — the final four, already spawned as this SOW files:** `platform` (11),
`spokenform` (11, a named §14 schema-source stream), `quackresearch/research` (12, the third
project outside ducktyper/quackverse this program has touched), `hud` (16, the largest and last
remaining chain — briefed with the same extra-care instruction given to `worldprops`).

**Resume pointer:** batch 6 in flight. This is the program's closing batch — DARK reaches 0 on its
landing. A final CLOSEOUT-status program SOW follows immediately after, with the full before/after
measurement across all six batches and the cross-batch pattern findings (the recurring
closeout-vs-open-decisions gap now seen in 3+ streams; the recurring informal/oral-ruling gap now
seen in 4+ streams) named explicitly for the distiller.

## Channel audit

All decisions/ruling-requests this session are filed in the SOW/ruling chain: yes.

## Durability

Batch 5's commits (`b283520`, `617897f`, `a669333`, `0a398c3`) are pushed to `origin/main`
(`a4e76fa..0a398c3`). This SOW and batch 6's output remain to be pushed at the closing checkpoint.
