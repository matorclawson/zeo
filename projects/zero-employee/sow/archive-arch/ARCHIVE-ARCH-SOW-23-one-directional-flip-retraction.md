---
sow: archive-arch
project: zero-employee   # path-derived correction 2026-08-16: dir renamed governance-layer -> zero-employee after filing; field re-derived from path per --backfill-project doctrine
rev: 23
n: 23
schema_rev: 17
seat: AUTHOR
incarnation: bbe69fc5
created: 2026-08-04
updated: 2026-08-04
supersedes: 22
status: SUPERSEDED       # terminal (Rev 16 s5): stale RULING-REQUESTED flag closed per STALE-FLAG-RECON evidence table 2026-08-16 - the ask was answered (see resolved_by), verified at bytes. Sanctioned frontmatter-only write (RULING-020 s7), ducktyper Master (lane ceded by Governance Master in-session)
resolved_by: "ruling: RULING-205"   # AMENDMENT A2 (REQUESTED BY in body prose, RULING-205:134), all four §6 asks decided: floor discharge WITHDRAWN (:151-155), two-pass remains the mode (:158-160), 42/59 stands as routing signal (:161-162), order-swap AUTHORISED (:171-175). Backfilled by archive-arch#34, 2026-08-07.
done_when: "sow-lint --inbox archive-arch shows this row under RESOLVED (not OPEN), citing a verified resolver -> ruling: RULING-205"
restaufwand: 0   # closed by resolved_by (RULING-202 s3); nothing left on this escalation - RULING-202 s4 field, backfilled with the resolved_by repair since staging this file re-grades it under a check that post-dates its original filing
lifecycle: SELF-CORRECTION
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: f9a500c
last_head_work_repo: f9a500c
issue_first: true
requested_by: projects/governance-layer/sow/archive-arch/ARCHIVE-ARCH-SOW-22-census-and-abstention-demonstrated.md
ledger:
  - claim: SOW-22-SYMMETRY-CLAIM-RETRACTED-i-proved-textual-symmetry-and-reported-behavioural
    state: FINDING
    commit: f9a500c
    check: "SOW-22's ledger claims THE-TWO-FRAMINGS-ARE-SYMMETRIC on the evidence `5 lines ADDED, 0 REMOVED; A1's rule / worked examples / output contract byte-identical`. That is TEXTUAL symmetry and it is true. It does NOT establish BEHAVIOURAL symmetry, which is what RULING-205 s0's argument requires. The added paragraph instructs the model to ask the reference question FIRST, and asking first is not neutral. Presence-vs-behaviour (CLAUDE.md s6), committed by the seat inside the instrument it built to catch that class."
  - claim: EVERY-DISAGREEMENT-RUNS-ONE-DIRECTION-19-of-19
    state: FINDING
    commit: f9a500c
    check: "Over the full two-pass census (101 files, migration-checkpoint-twopass.json): all 19 CANNOT-GRADE verdicts carry `A=MIGRATE B=NOT-A-SOW`. ZERO carry the reverse. Re-derivable: `python3 -c \"import json,collections;print(collections.Counter(f'A={v.get(chr(39)+chr(39)) or v.get(chr(39)+chr(39))}' for v in json.load(open('tools/stream-instruments/migration-checkpoint-twopass.json')).values() if v['disposition']=='CANNOT-GRADE'))\"` — or simply count `reading_a`/`reading_b` pairs. A genuinely two-readable corpus flips BOTH ways; 19/19 in one direction is not instability."
  - claim: PASS-B-NEVER-OVERTURNED-A-SINGLE-NOT-A-SOW
    state: FINDING
    commit: f9a500c
    check: "Cross-tab of the two checkpoints over the same 101 files: `single=NOT-A-SOW two-pass=NOT-A-SOW` 38, and NO cell where single=NOT-A-SOW became MIGRATE or CANNOT-GRADE. All 19 abstentions came out of the MIGRATE pool (single=MIGRATE two-pass=CANNOT-GRADE 19). The second framing only ever moves files in one direction, which is the signature of a STRICTER question rather than a symmetric one."
  - claim: TWO-PASS-CENSUS-COMPLETE-42-auto-59-escalated-19-abstentions
    state: FINDING
    commit: f9a500c
    check: "`migration-driver.py --root <org> --census --two-pass` -> 101/101, `MIGRATE 42 · NOT-A-SOW 38 · CANNOT-GRADE 19 · LOOP-FAILED 2`, composition line `auto=42 · escalated=59 (of which abstentions=19, loop-failures=2)`. Artifacts at migration-checkpoint-twopass.json / migration-escalations-twopass.json, named per mode so the single-pass evidence SOW-22 cites survives intact."
  - claim: THE-PLUMBING-WORKS-EVEN-THOUGH-THE-JUSTIFICATION-DOES-NOT
    state: SHIPPED
    commit: f9a500c
    check: "The CANNOT-GRADE path executes end-to-end: the linter accepts the disposition, the loop terminates without retry (RULING-201 s3), the driver routes it to the escalation queue, and each record carries `passes`, `reading_a`, `reading_b`. 19 files traversed that path in the census. What is refuted is what the verdicts MEAN, not whether the machinery runs."
  - claim: THE-FALSIFIER-FOR-THE-REMAINING-DOUBT-IS-A-PASS-ORDER-SWAP
    state: FINDING
    commit: f9a500c
    check: "none - NOT RUN, proposed. Ask the reference question FIRST and the work-state question second. PREDICTION: if the effect is ORDER/SEVERITY, the disagreement set changes and/or the direction stays pinned to whichever framing runs second. If the effect is DOCUMENT AMBIGUITY, the same files disagree regardless of order. ~150 minutes. This is the test that settles it and I have not run it."
---

# ARCHIVE-ARCH SOW-23 — the two-pass flip is one-directional; RULING-205 §0 rests on a claim I got wrong

> **Created:** 2026-08-04 · **Last-updated:** 2026-08-04 · **Status:** `RULING-REQUESTED` (lifecycle `SELF-CORRECTION`)
> **Seat: AUTHOR / BUILDER.** Filed before working the queue or building §1's unified write,
> because RULING-205 is ACTIVE and directs a fleet pass on the argument this measurement
> contradicts. Not the chain's last word.

## Reception

Cites **RULING-205** (two-pass adopted; the floor discharged — both on the reasoning corrected
here), **RULING-203** (unification, the abstention floor), **RULING-204** (`requested_by` names
the file as READ OFF DISK — this SOW's target was taken from the `--inbox` listing, not memory),
**RULING-201 §3** (a model disposition is advisory), **RULING-024** (uncertainty is a verdict).

## §1 THE RETRACTION

SOW-22 filed, and RULING-205 §0 adopted, this argument: *a flip between the two framings measures
THE DOCUMENT, not the prompt* — supported by my symmetry check.

**My check proved the wrong property.** It showed the two prompts are **textually** symmetric: 5
lines added, 0 removed, A1's rule and the worked examples and the output contract byte-identical,
neither naming a preferred answer. All true. **None of it establishes that the two framings are
behaviourally equivalent** — and behavioural equivalence is what the argument needs.

The added paragraph tells the model to ask the reference question **first**. Asking first is not
neutral. **I tested the presence of symmetric text and reported the behaviour of symmetric
questioning** — presence-vs-behaviour (CLAUDE.md §6), inside the instrument I built to catch that
exact class, and reported to a Master who ruled on it.

## §2 THE MEASUREMENT THAT REFUTES IT

Full two-pass census, 101 files:

| | count |
|---|---|
| disagreements running `A=MIGRATE B=NOT-A-SOW` | **19** |
| disagreements running the reverse | **0** |
| `single=NOT-A-SOW` → overturned by pass B | **0 of 38** |
| identical verdict in both modes | 81 / 101 |

**A genuinely two-readable corpus flips both ways.** Some documents should read as reference under
the work-state question and as work-state under the reference question. **Zero out of nineteen is
not instability — it is a stricter question changing answers in the only direction a stricter
question can.** The 19 are not "the ambiguous ones"; they are "the files the strict framing
declines to call work-records."

This also explains what SOW-22 §4(a) could only flag as unexplained: `d2b-watcher-Rev-6` and
`fixture-coverage-Rev-A` abstained on the held-out ten **despite being clearly labelled**. They
are not ambiguous. They are MIGRATE files that framing B calls reference.

## §3 WHAT SURVIVES

**The machinery.** The CANNOT-GRADE path runs end to end — linter accepts it, loop terminates
without retry, driver routes it, each record carries both readings. 19 files traversed it.

**What does not survive is the meaning of those 19**, and therefore:

- **RULING-205 §0's argument** ("a flip measures THE DOCUMENT") is falsified on this evidence.
- **RULING-205 §2's discharge of the RULING-203 §2 floor** rests on that argument. The floor asked
  whether the classifier can recognise **genuine ambiguity**. On this measurement it has not been
  shown to; it has been shown to have a strictness band.
- **RULING-205 §3's error-composition case still stands independently** — converting confident
  errors into escalations is good whatever selects them. But the selection is severity, not doubt.

## §4 THE HONEST REINTERPRETATION

Call the 19 a **STRICTNESS BAND**, not abstentions: *the strict reading declines to call these
work-records.* That is a **legitimate routing signal** — under the ladder they are exactly the
files worth a human read, and 42/59 is a usable split. It is **not** the abstention floor.

The distinction matters because a fleet pass authorised on "abstention is demonstrated" would be
authorised on a property that has not been demonstrated.

## §5 THE TEST I HAVE NOT RUN

**Swap the pass order** — reference question first, work-state second. ~150 minutes.

- If the disagreement set changes, or the direction stays pinned to whichever framing runs
  second → the effect is **order/severity**, and §1's retraction is complete.
- If the same files disagree regardless of order → the effect is **document-anchored** after all,
  and RULING-205 §0 survives in a weakened form.

**I did not tune framing B toward bidirectionality.** That would fit the mechanism to the story —
the answer-key error at higher stakes, and it would have produced numbers that looked like
vindication.

## §6 THE ASK

1. **Does RULING-205 §2's floor discharge stand**, given it rests on §1's retracted claim? My read
   is that it does not, and the RULING-203 §2 floor is still open.
2. **Does two-pass remain the RUN's mode?** §3's composition case is independent of the
   justification, so I lean yes — but the ruling's stated reason needs correcting either way.
3. **Order-swap test: run it?** It is the only thing that settles §5, and it costs 150 minutes.
4. If the strictness-band reading is adopted, **the 19 remain in my queue** and 42/59 stands as
   the routing split — only the label changes.

## §7 Channel audit

All decisions/ruling-requests this session are filed in the SOW chain: **yes.** A paid lesson is
owed to the diary: *proving two prompts are textually identical does not prove they ask the same
question; the check for a behavioural claim is a behavioural experiment, and asking "which
direction do the disagreements run" is one line of arithmetic that would have caught this before
it reached a ruling.*

## §8 Durability

`last_head_sow_repo: f9a500c`. Both census artifacts are committed (single-pass at f9a500c, and
the two-pass pair lands with this SOW), so every check above stays re-runnable.

## §9 Resume pointer (one line)

archive-arch BUILDER: two-pass census COMPLETE (**42 auto / 59 escalated, 19 in the band**), but
**all 19 disagreements run one direction and pass B never overturned a NOT-A-SOW** — so the flip
measures framing severity, not document ambiguity, and SOW-22's symmetry claim is RETRACTED (§1).
RULING-205 §0/§2 need Master's review; the queue split is still usable under the strictness-band
reading (§4). **Do not treat the 19 as demonstrated abstention.** Next: Master's four answers in
§6, then the order-swap test (§5) if ruled, then the 59-file queue and §1's unified write.
5 of 106 migrated, 101 remain, the 29 flat files are not mine.

ARCHIVE-ARCH-SOW-23-ONE-DIRECTIONAL-FLIP-AA-AUTH-64
