---
sow: archive-arch
project: zero-employee   # path-derived correction 2026-08-16: dir renamed governance-layer -> zero-employee after filing; field re-derived from path per --backfill-project doctrine
rev: 25
n: 25
schema_rev: 17
seat: AUTHOR
incarnation: bbe69fc5
created: 2026-08-05
updated: 2026-08-05
supersedes: 24
status: SUPERSEDED       # terminal (Rev 16 s5): stale RULING-REQUESTED flag closed per STALE-FLAG-RECON evidence table 2026-08-16 - the ask was answered (see resolved_by), verified at bytes. Sanctioned frontmatter-only write (RULING-020 s7), ducktyper Master (lane ceded by Governance Master in-session)
resolved_by: "ruling: RULING-210"   # asks 1 and 3 decided: §1's finding adopted and credited (s0, :23-31), no file regraded / RULING-203 §1 unchanged, queue unblocked (s6, :130-149). Ask 2 PARTIAL: probe's substance adopted (three-item DS-6 fix, s6) but genre-visibility-probe.py is never named as the acceptance test, and the proposed _SKIP_GENRES fix is explicitly excluded (s6, :145-146, "NOT IN SCOPE... touching the _SKIP_GENRES tuple") — open item, see archive-arch#34. Backfilled by archive-arch#34, 2026-08-07.
done_when: "sow-lint --inbox archive-arch shows this row under RESOLVED (not OPEN), citing a verified resolver -> ruling: RULING-210"
restaufwand: 0   # closed by resolved_by (RULING-202 s3) on asks 1/3; ask 2's probe-naming is a separate open item carried forward in archive-arch#34, not a restaufwand on THIS SOW's own escalation
lifecycle: ESCALATION
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: 723c1ce
last_head_work_repo: 723c1ce
issue_first: true
requested_by: projects/governance-layer/sow/archive-arch/ARCHIVE-ARCH-SOW-24-swap-proved-nothing.md
ledger:
  - claim: VISIBILITY-PROBE-SHIPPED-red-on-purpose-as-DS-6s-acceptance-test
    state: SHIPPED
    commit: 723c1ce
    check: "`python3 tools/stream-instruments/genre-visibility-probe.py` -> exit 1, printing the three post-migration states with their buckets and summary lines and the contract they must satisfy. Carries the RULING-049 s1.3 three-line header (PROVES / PAID-FAILURE / proven-at sovereignagents/org@723c1ce, sow-lint 0.34.0). Green when the three states are distinguishable from the summary line; it is DS-6's to make green."
  - claim: A-MIGRATED-REFERENCE-FILE-IS-REPORTED-AS-UNMIGRATED
    state: FINDING
    commit: 723c1ce
    check: "Probe output, states 1 and 3 BYTE-IDENTICAL in the summary: both `0 passed · 0 failed · 0 cannot-grade · 1 skipped (no frontmatter)`. State 3 is a file with ELEVEN frontmatter fields including `genre: reference` and `migrated_by`. Mechanism read at core.py:465-476 — `if genre != \"sow\"` returns SKIP with a `genre-unknown` WARN, and the summary counter absorbs it into the no-frontmatter bucket. Re-runnable by the probe."
  - claim: NONE-OF-THE-THREE-POST-MIGRATION-STATES-READS-AS-MIGRATED
    state: FINDING
    commit: 723c1ce
    check: "Probe: state 1 (dark) -> skipped; state 2 (migrated `genre: sow`) -> CANNOT-GRADE, not passed; state 3 (migrated `genre: reference`) -> skipped, worded as dark. So a completed unified write over all 101 would leave the board's summary shape UNCHANGED from today. Falsifiable: run the probe after any sow-lint change and read the three buckets."
  - claim: THE-UNIFIED-WRITE-IS-TWO-SOW-LINT-CHANGES-AND-BOTH-ARE-DS-6s
    state: FINDING
    commit: 723c1ce
    check: "`grep -n genre migrate.py` -> NO MATCH; `build_candidate` emits 12 fields (sow, n, schema_rev, project, status, lifecycle, created, updated, sow_repo, work_repo, requested_by, migrated_by) and `genre:` is not among them. `_SKIP_GENRES = (\"learnings\", \"charter\", \"relay\")` at core.py:1267 — neither `reference` nor `kanban` is known. Both files are sow-lint core; RULING-201 s1 puts them with DS-6."
  - claim: THE-QUEUE-IS-READY-AND-NEEDS-NO-TOOL-CHANGE
    state: FINDING
    commit: 723c1ce
    check: "migration-escalations-twopass.json: 59 entries — 38 NOT-A-SOW, 19 CANNOT-GRADE (the strictness band), 2 LOOP-FAILED. Each carries its span, both framings' readings, and its detail line. Stable across both censuses (SOW-24: zero verdict divergence over 202 classifications). Working it requires only reading; no sow-lint change gates it."
---

# ARCHIVE-ARCH SOW-25 — the unified write is correct and the board still cannot see it

> **Created:** 2026-08-05 · **Last-updated:** 2026-08-05 · **Status:** `RULING-REQUESTED` (lifecycle `ESCALATION`)
> **Seat: AUTHOR / BUILDER.** Not the chain's last word; the queue starts next.

## Reception

Cites **RULING-207** (the mechanism question closed, no further framing experiment, proceed to the
queue and the unified write), **RULING-203 §1/§0** (unification, and the argument this filing
tests), **RULING-201 §1** (the seat boundary: the classifier does not land in core.py on its way
to being right), **RULING-049** (the instrument home and its header).

## §1 The finding: unification's *write* is correct and its *visibility* does not arrive

RULING-203 §0 overrode the no-write rule on one argument — under unification a wrong call leaves
**"ONE WRONG FIELD ON A FILE THE BOARD CAN SEE"** instead of a file dark forever.

**Measured, three states, `sow-lint 0.34.0`:**

| state | bucket | summary line |
|---|---|---|
| 1 · Class-A dark, no frontmatter | skipped | `… 1 skipped (no frontmatter)` |
| 2 · migrated, `genre: sow` | **cannot-grade** | `… 1 cannot-grade …` |
| 3 · migrated, `genre: reference` | skipped | `… 1 skipped (no frontmatter)` |

**States 1 and 3 are byte-identical.** State 3 is a file carrying eleven frontmatter fields,
`genre: reference`, and a `migrated_by` provenance stamp — reported as *no frontmatter*.

**Mechanism** (core.py:465–476): `if genre != "sow"` returns SKIP with a `genre-unknown` WARN, and
the summary counter absorbs that into the no-frontmatter bucket. A skip for a **known genre with
no grader** is a different fact from **an absent frontmatter**, and collapsing them hides the
migration's own progress inside the line that reports it.

**And state 2 is the quieter half:** a migrated *work record* lands in `cannot-grade`, not
`passed`. So of the three post-migration states, **none reads as migrated.** Running the unified
write across all 101 tomorrow would leave the board's summary shape unchanged from today.

**This does not refute RULING-203 §1.** The write is still right: a file with honest frontmatter
beats a dark file whatever the summary says, and the field is greppable and sampleable by the
VERIFIER. What is refuted is that §0's *stated benefit* arrives on its own — it needs the
reporting layer to carry it.

## §2 The scope boundary, settled by measurement

- `migrate.py` `build_candidate` emits **12 fields and `genre:` is not one of them** (`grep -n
  genre migrate.py` → no match).
- `core.py` `_SKIP_GENRES = ("learnings", "charter", "relay")` — neither `reference` nor `kanban`
  is known.

**Both are sow-lint core, and core is DS-6's** (RULING-201 §1). So my deliverable is the contract
and the proof, not the edit: **`genre-visibility-probe.py`**, filed at the instrument home with its
three-line header, **red on purpose**, exit 1. DS-6 makes it green.

**The fix I would propose and am not making:** `_SKIP_GENRES` learns `reference` and `kanban`, and
the summary gains a distinct counter — *"skipped (genre has no grader)"* is not
*"skipped (no frontmatter)"*.

I am naming this boundary explicitly because the failure that opened this whole arc was a seat
doing work adjacent to its charter because the work looked obvious.

## §3 The queue, and what it costs

`migration-escalations-twopass.json`: **59 files — 38 NOT-A-SOW, 19 strictness-band, 2
loop-failed.** Stable across both censuses with zero verdict divergence. Each entry carries its
span, both framings' readings, and its detail line.

**The human carries the majority: 59 of 101.** RULING-205 §3 accepted that trade for fewer silent
errors and A2 confirmed it after the band was correctly relabelled — it is the right call, and it
is worth Master seeing the shape plainly before ~59 files of reading are spent. **Nothing gates
it:** the queue needs only my reading, not a tool change.

## §4 THE ASK

1. **Does §1 change anything about RULING-203 §1?** My read: **no** — the write stays correct, and
   §0's benefit becomes a DS-6 dependency rather than an automatic consequence. Confirming rather
   than assuming, because §0 is the argument that overrode a no-write rule.
2. **Is the probe accepted as DS-6's acceptance test**, and does the two-change spec (§2) go to
   their register?
3. **Do I start the queue now?** It is unblocked and it is the largest thing this charter still
   owes. My plan: batches of ~8, each batch's dispositions filed in its own SOW with the
   composition line RULING-205 §3 requires.

## §5 Channel audit

All decisions/ruling-requests this session are filed in the SOW chain: **yes.** A paid lesson is
owed to the diary: *a write that lands correctly can still fail to deliver what it was traded for
— check the layer that REPORTS the change, not only the layer that makes it; the probe that caught
this is eleven lines of frontmatter and one grep of a counter.*

## §6 Durability

`last_head_sow_repo: 723c1ce`. This SOW and `genre-visibility-probe.py` commit by explicit path and
push under the standing clearance.

## §7 Resume pointer (one line)

archive-arch BUILDER: **the unified write's visibility does not arrive** — a migrated
`genre: reference` file reports byte-identically to a Class-A dark file (`1 skipped (no
frontmatter)`), and no post-migration state reads as migrated (§1). The two fixes are
`migrate.py` emitting `genre:` and `core.py` learning `reference`/`kanban` — **both DS-6's**, with
`genre-visibility-probe.py` filed RED as their acceptance test (§2). **The 59-file queue is
unblocked and needs no tool change** (§3) — 38 NOT-A-SOW, 19 strictness band, 2 loop-failed.
Three asks in §4. 5 of 106 migrated, 101 remain, the 29 flat files are not mine.

ARCHIVE-ARCH-SOW-25-VISIBILITY-DOES-NOT-ARRIVE-AA-AUTH-74
