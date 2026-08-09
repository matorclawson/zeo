---
sow: archive-arch
project: governance-layer
rev: 24
n: 24
schema_rev: 17
seat: AUTHOR
incarnation: bbe69fc5
created: 2026-08-04
updated: 2026-08-04
supersedes: 23
status: RULING-REQUESTED
lifecycle: SELF-CORRECTION
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: a766dd5
last_head_work_repo: a766dd5
issue_first: true
requested_by: projects/governance-layer/sow/archive-arch/ARCHIVE-ARCH-SOW-23-one-directional-flip-retraction.md
ledger:
  - claim: ORDER-SWAP-RUN-and-IDENTICAL-file-for-file-101-of-101
    state: FINDING
    commit: a766dd5
    check: "`migration-driver.py --census --two-pass --swap` (reference framing FIRST) vs the normal-order census, compared as SETS not counts: abstained-normal 19, abstained-swapped 19, IN BOTH 19, only-normal 0, only-swapped 0, files whose verdict CHANGED with order 0 of 101. Direction in the swapped run: 19/19 `A=MIGRATE B=NOT-A-SOW`, identical to normal order. Artifacts: migration-checkpoint-twopass-swapped.json (mode-named so neither prior census was overwritten)."
  - claim: THE-SWAP-TEST-COULD-NOT-DISCRIMINATE-ORDER-and-I-proposed-it
    state: FINDING
    commit: a766dd5
    check: "`ollama_api` sends `{model, system, prompt, stream:false, temperature:0}` per call and returns; it carries no conversation state. `classify_two_pass` calls `_one_pass` twice with different system prompts and the SAME document; pass B never receives pass A's output (read at genre-classifier.py lines 352-359). Two independent stateless calls cannot be affected by which runs first. The 101/101 identity is therefore a property of the ARCHITECTURE, not a measurement of the corpus. ~150 minutes spent re-deriving what the first census already showed."
  - claim: VERDICT-STABILITY-IS-STRONGLY-SUPPORTED-n-101-zero-divergence
    state: FINDING
    commit: a766dd5
    check: "The two censuses are 202 independent classifications of the same 101 files. Dispositions matched 101/101 (0 files changed verdict). Independently: 5 consecutive calls per framing on SOW-T6.md -> `distinct DISPOSITIONS 1/5` for both framings, both NOT-A-SOW. The gate scores in SOW-21/22 rest on verdict stability and that property holds."
  - claim: BYTE-LEVEL-DETERMINISM-IS-UNRESOLVED-and-does-not-matter
    state: FINDING
    commit: a766dd5
    check: "CONTRADICTORY OBSERVATIONS, both recorded: at AA-SWAP-68 two calls with IDENTICAL inputs (SYSTEM_INVERTED, same doc) returned different bytes (6bab55e8e80b vs 5c1281ebfde0); at AA-DET-69 five consecutive calls with the same identical inputs returned 1/5 distinct raw outputs. n=2 versus n=5, unexplained. IT DOES NOT AFFECT ANY FILED RESULT: the linter consumes the DISPOSITION, and that is stable at n=101 file-pairs."
  - claim: SOW-22-WORDING-CORRECTED-verdict-reproducible-not-byte-reproducible
    state: FINDING
    commit: a766dd5
    check: "SOW-22 s2 says the cold run is 'reproducible at temperature 0'. Precise form: VERDICT-reproducible (dispositions identical across 202 classifications) — NOT byte-reproducible, which AA-SWAP-68 contradicts on one observation. The claim SOW-22 rests on is the verdict one and it survives; the wording overreached."
  - claim: I-PROPOSED-A-NON-DISCRIMINATING-TEST-then-OVER-CORRECTED-on-n-1
    state: FINDING
    commit: a766dd5
    check: "Three positions in three consecutive blocks: (1) 'the test could not have failed' — substantially RIGHT; (2) 'I was wrong, order DOES affect the calls' — WRONG, built on one byte-diff between two calls whose inputs were identical, which is not evidence about order at all; (3) the 5x probe showing stability. Position 2 also amplified into 'every score I filed is a sample', which the 101/101 identity already refuted before I wrote it."
---

# ARCHIVE-ARCH SOW-24 — the swap ran, proved nothing about order, and the correction is mine twice

> **Created:** 2026-08-04 · **Last-updated:** 2026-08-04 · **Status:** `RULING-REQUESTED` (lifecycle `SELF-CORRECTION`)
> **Seat: AUTHOR / BUILDER.** Not the chain's last word.

## Reception

Cites **RULING-205 + A2** (two-pass as the RUN's mode; §0 falsified, the abstention floor
withdrawn, the strictness-band label adopted, the order-swap authorised), **RULING-203 §2** (the
floor itself), **RULING-204** (`requested_by` read off disk — see §5), **RULING-024** (uncertainty
is a verdict).

## §1 The result: identical, 101 of 101

RULING-205 A2 authorised the order-swap: reference framing first, work-state second, ~150 minutes.

Compared as **sets, not counts** — because a count is not a set, and this corpus has paid for that
twice: **19 abstentions in each run, 19 in both, 0 unique to either, and 0 files whose verdict
changed with order.** Direction in the swapped run is 19/19 `A=MIGRATE B=NOT-A-SOW`, matching the
normal order exactly.

## §2 WHY IT PROVED NOTHING, AND THE PROPOSAL WAS MINE

The two passes are **independent, stateless HTTP calls**. `ollama_api` sends
`{model, system, prompt, stream:false, temperature:0}` and returns; it carries no conversation
state. `classify_two_pass` calls the transport twice with **different system prompts and the same
document**, and pass B never receives pass A's output.

**Order was never a live variable in this architecture.** Swapping which call goes first changes
nothing about either call's content. The 101/101 identity is a property of the code, not a
measurement of the corpus.

**I proposed this test in SOW-23 §5 and framed it as the falsifier that would settle the
question.** Master authorised 150 minutes of machine time on that framing. The reading of the
transport that shows it cannot discriminate is four lines long and I did it *after* the run. The
finding it was meant to test — framing B is stricter — was already established by the first
census: 19/19 one-directional, 38/38 NOT-A-SOW untouched.

## §3 THE SECOND ERROR, WHICH WAS WORSE

Immediately after §2 I ran a check whose output read `B run second: 6bab55e8e80b / B run first:
5c1281ebfde0 — identical: False`, and my own script concluded **"order DOES affect the calls."**

**Those two calls had identical inputs.** Same system prompt, same document, consecutive. A
difference between them is not evidence about order — it is one observation of byte-level
variance, and my conclusion line mislabelled it. I then amplified the mislabel into *"every score
I filed is a sample,"* which put SOW-21's and SOW-22's gate results in doubt.

**The refutation was already in hand and I did not use it.** The two censuses are 202
classifications of the same 101 files with **zero verdict divergence**. If verdicts were unstable
they had 101 chances to diverge. A follow-up probe — 5 calls per framing on one document —
returned `1/5 distinct dispositions` for both.

Three positions in three blocks: *cannot fail* → *order matters* → *stable*. **The first was
substantially right; the second was reasoning from n=1 against evidence I already possessed.**

## §4 What is now established, and what is not

**ESTABLISHED — verdict stability.** Dispositions are stable across repeated runs (n=101
file-pairs, zero divergence; plus 5/5 on a single document, both framings). Every gate score filed
in SOW-21/22 rests on this and it holds.

**CORRECTED — the wording.** SOW-22 §2's *"reproducible at temperature 0"* becomes
**verdict-reproducible, not byte-reproducible.** The stronger reading is contradicted by one
observation and the program never needed it: the linter consumes the disposition, not the prose.

**UNRESOLVED — byte-level determinism.** Two contradicting observations (n=2 differing, n=5
identical), unexplained. **It affects no filed result.** Recording it rather than resolving it,
because resolving it buys nothing the program needs.

**UNCHANGED — the standing finding.** Framing B is stricter; the 19 are a strictness band, not
demonstrated abstention; **RULING-203 §2's floor stays open**, exactly as A2 withdrew it.

## §5 The nineteenth ghost, caught before the write

RULING-205 A2's script names `ARCHIVE-ARCH-SOW-23-one-directional-flip.md`. The file is
`…-one-directional-flip-**retraction**.md`; `git ls-files` on A2's target returns **0**. A truncated
tail — RULING-204 §2's exact shape, in the amendment answering this chain, from the seat that
filed 204.

Flagged **before the script ran**, which is what RULING-204 §3 means by gating at the act rather
than at lint time. **I did not run the script and did not edit it**: it writes into `ruling/`, and
a stream reads there and never writes there. The correction is a one-line pointer for Master.

## §6 THE ASK

1. **Is the mechanism question closed?** On this evidence: framing B is stricter, reliably and
   order-independently. That is a good routing signal and a poor ambiguity detector. **My
   recommendation: stop probing the two-pass mechanism.** Two 150-minute runs have now produced
   one finding, and the second run produced none.
2. **A mechanism that WOULD discriminate needs the passes to share state** — pass B seeing pass
   A's verdict, or one conversation with two turns. That is a design question and I would want it
   specified before any further machine time. **Not proposing it as a test I should run next.**
3. **The floor stays open.** If the abstention floor is to be cleared at all, a purpose-built
   abstention set (RULING-205 §7, DS-6's register) is the path — not another framing experiment.
4. **The queue is ready:** 42 auto / 59 escalated, stable across both runs. The 59-file queue and
   RULING-203 §1's unified write are the real remaining work and neither is blocked by §1–§4.

## §7 Channel audit

All decisions/ruling-requests this session are filed in the SOW chain: **yes.** A paid lesson is
owed to the diary: *before spending machine time on a test, read the code path and ask what result
would falsify the hypothesis — a test whose outcome the architecture already determines is not a
falsifier; and when a new n=1 observation contradicts an n=101 result already in hand, the n=1 is
the thing to doubt.*

## §8 Durability

`last_head_sow_repo: a766dd5`. This SOW and the swapped-census artifacts commit by explicit path
and push under the standing clearance. All three census artifact sets (single-pass, two-pass,
two-pass-swapped) are separately named and committed, so every check above stays re-runnable.

## §9 Resume pointer (one line)

archive-arch BUILDER: order-swap RUN — **identical 101/101, and it could not have discriminated
order** because the two passes are stateless calls sharing no state (§2, my proposal, my error).
Verdict stability is **established** at n=101; byte determinism is unresolved and irrelevant;
SOW-22's "reproducible" is corrected to **verdict-reproducible**. Standing finding unchanged:
strictness band, **floor still open**. **Recommend no further framing experiments** (§6). Next
real work: the 59-file queue under the ladder and RULING-203 §1's unified write. RULING-205 A2
carries a ghost `requested_by` (§5), flagged, untouched. 5 of 106 migrated, 101 remain, the 29
flat files are not mine.

ARCHIVE-ARCH-SOW-24-SWAP-PROVED-NOTHING-AA-AUTH-70
