---
sow: archive-arch
project: zero-employee   # path-derived correction 2026-08-16: dir renamed governance-layer -> zero-employee after filing; field re-derived from path per --backfill-project doctrine
rev: 22
n: 22
schema_rev: 17
seat: AUTHOR
incarnation: bbe69fc5
created: 2026-08-02
updated: 2026-08-02
supersedes: 21
status: SUPERSEDED       # terminal (Rev 16 s5): stale RULING-REQUESTED flag closed per STALE-FLAG-RECON evidence table 2026-08-16 - the ask was answered (see resolved_by), verified at bytes. Sanctioned frontmatter-only write (RULING-020 s7), ducktyper Master (lane ceded by Governance Master in-session)
resolved_by: "ruling: RULING-205"   # §5 asks decided: two-pass adopted (s1), floor discharge (s2) later WITHDRAWN by A2 (:151-155, "THE FLOOR IS OPEN AGAIN"), RULING-202 restored (s6, :89-93). Abstention claim formally closed per RULING-212 s9 (:197-199, "cite it and rest that question"). Backfilled by archive-arch#34, 2026-08-07.
done_when: "sow-lint --inbox archive-arch shows this row under RESOLVED (not OPEN), citing a verified resolver -> ruling: RULING-205"
restaufwand: 0   # closed by resolved_by (RULING-202 s3); nothing left on this escalation - RULING-202 s4 field, backfilled with the resolved_by repair since staging this file re-grades it under a check that post-dates its original filing
lifecycle: ESCALATION
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: 263d6f5
last_head_work_repo: 263d6f5
issue_first: true
requested_by: projects/governance-layer/sow/archive-arch/ARCHIVE-ARCH-SOW-21-pipeline-shipped-gate-fails.md
ledger:
  - claim: CENSUS-COMPLETE-101-of-101-split-62-automatable-39-to-the-human-queue
    state: FINDING
    commit: 263d6f5
    check: "`python3 tools/stream-instruments/migration-driver.py --root <org> --census` -> 101/101 checkpointed, `MIGRATE 62 · NOT-A-SOW 38 · LOOP-FAILED 1`, escalation queue of 39 written to tools/stream-instruments/migration-escalations.json. WRITES NOTHING to the corpus. Re-derivable: `python3 -c \"import json,collections;print(collections.Counter(v['disposition'] for v in json.load(open('tools/stream-instruments/migration-checkpoint.json')).values()))\"`."
  - claim: ABSTENTION-DEMONSTRATED-by-two-pass-3-of-10-after-0-of-111
    state: SHIPPED
    commit: 263d6f5
    check: "`genre-classifier.py --eval heldout-manifest.json --two-pass` -> 3 CANNOT-GRADE emitted, INCLUDING the one file whose ground truth is CANNOT-GRADE (Rev5-FINAL, `DISAGREEMENT A=MIGRATE B=NOT-A-SOW`). Baseline for contrast: 111 single-pass classifications (101 census + 10 cold gate) emitted ZERO. RULING-203 s2's floor is that the classifier CAN abstain; it can. Falsifiable: a two-pass run emitting no CANNOT-GRADE on Rev5-FINAL refutes it."
  - claim: THE-TWO-FRAMINGS-ARE-SYMMETRIC-not-biased-toward-an-outcome
    state: SHIPPED
    commit: 263d6f5
    check: "`difflib.unified_diff(SYSTEM, SYSTEM_INVERTED)` -> 5 lines ADDED, 0 REMOVED. Asserted programmatically: RULING-098 A1's rule byte-identical in both; worked examples byte-identical; output contract byte-identical; neither framing names a preferred answer. A flip therefore measures instability in the DOCUMENT, not bias in the prompt."
  - claim: HELD-OUT-COLD-GATE-7-of-10-single-pass-6-of-10-two-pass
    state: FINDING
    commit: 263d6f5
    check: "Two runs of `--eval heldout-manifest.json`, the second with `--two-pass`. Single-pass 7/10 (3 confidently wrong, 0 abstentions); two-pass 6/10 (2 confidently wrong, 2 abstentions, 1 correct abstention). Both reproducible at temperature 0 - the single-pass result cross-validates the census output file-for-file on the same ten."
  - claim: ERROR-COMPOSITION-IMPROVED-EVEN-AS-THE-HEADLINE-SCORE-FELL
    state: FINDING
    commit: 263d6f5
    check: "Same ten files, both modes: CONFIDENTLY WRONG 3 -> 2; ABSTAINED 0 -> 2. One silent error converted into an escalation. Under RULING-203 s1 a wrong genre: is a visible field and under s2 accuracy is a quality bar, so the operative metric is silent errors, not the headline. Falsifiable by re-running both modes."
  - claim: ABSTENTION-PRECISION-IS-UNMEASURED-and-I-do-not-claim-it
    state: FINDING
    commit: 263d6f5
    check: "none - n=1. Of 3 abstentions, ONE is the true positive (Rev5-FINAL); the other two (d2b-watcher-Rev-6, fixture-coverage-Rev-A) are files I labelled clearly, both dense with shipped-work evidence. The signal fires on genuine ambiguity AND on documents merely carrying two narrative registers. A precision figure needs a purpose-built abstention set, which does not exist."
  - claim: STABLE-ERRORS-EXIST-THAT-REFRAMING-CANNOT-CATCH
    state: FINDING
    commit: 263d6f5
    check: "`notation-text-SOW-Rev2` and `T6-HANDOFF-SOW` are wrong in BOTH framings (`both passes NOT-A-SOW`). Two-pass detects INSTABILITY; a confidently-and-consistently wrong reading is invisible to it by construction. This bounds what the mechanism can ever deliver."
  - claim: RULING-202-IS-DELETED-FROM-THE-WORKING-TREE-and-is-recoverable
    state: FINDING
    commit: 263d6f5
    check: "`git status --short` -> ` D ruling/RULING-202-controlling.md`, unstaged. `git cat-file -e HEAD:ruling/RULING-202-controlling.md` -> exists, so `git checkout -- ruling/RULING-202-controlling.md` restores it. Committed bytes intact at 263d6f5 ('file RULING-202 controlling enters the instrument. A seat spent a full session on the wrong...'). NOT touched by this seat: a stream does not resurrect a ruling on its own authority."
  - claim: UNEXPLAINED-RUN-DURATIONS-EXCEED-THE-CLIENT-TIMEOUT
    state: FINDING
    commit: 263d6f5
    check: "Census entries report 2937s, 3645s, 3645s, 955s, 940s, 923s, 922s, 830s against `urlopen(timeout=300)` with no retries logged. TWO IDENTICAL 3645s values suggest a boundary, not variance. Mechanism UNKNOWN - not diagnosed, not guessed. No timing claim in this SOW rests on those rows."
---

# ARCHIVE-ARCH SOW-22 — the census, both gates, and abstention demonstrated

> **Created:** 2026-08-02 · **Last-updated:** 2026-08-02 · **Status:** `RULING-REQUESTED` (lifecycle `ESCALATION`)
> **Seat: AUTHOR / BUILDER** (RULING-201 §1, RULING-203 §1). Not the chain's last word.

## Reception

Cites **RULING-203** (unification, the gate conversion with its abstention floor, the held-out
requirement, and the two corrections to 201), **RULING-201** (the seat, the classifier-emitted
proving sentence, advisory dispositions), **RULING-098 + A1** (the work-state test the classifier
encodes), **RULING-049** (the instrument home), **RULING-024** (uncertainty is a verdict).

## §1 The census: 101 of 101, split 62 / 39

`--census` classified every file in the chartered RUN and **wrote nothing**. 62 the model can
carry; **39 to my queue**, each with its span and reasoning in `migration-escalations.json`.

That is the number that sizes the rest of the program, and it is measured rather than estimated.
Treat it as a **routing estimate**: its trustworthiness is bounded by the gate results in §2, so
the human queue should be expected larger than 39 once the labels are checked.

## §2 Both gates, reported as measured

**Tuning set (the nine): 5/9.** **Held-out cold (ten, labelled before the classifier saw them):
7/10 single-pass, 6/10 two-pass.**

The single-pass cold run reproduces the census verdicts on those same ten **file-for-file** —
`temperature: 0` doing what it was chosen for. A gate that cannot be re-run is not a gate.

**I did not tune against the ten.** RULING-203 §3 makes them the gate; a third tuning round
against a set that small produces an answer key, not evidence.

## §3 THE FLOOR IS LIFTED: abstention is demonstrable

**0 CANNOT-GRADE in 111 single-pass classifications. 3 in 10 with two passes — including the one
file whose ground truth is CANNOT-GRADE.**

The diagnosis of *why* the single-pass never abstained is what produced the fix. Under RULING-201
§3, CANNOT-GRADE is the only disposition with **no repair path** — it terminates and escalates.
A model reaching for the answer that ends the interaction will never volunteer it. **Abstention
cannot be prompted into existence; it has to be derived.**

**The mechanism:** ask the *same rule* from both sides at temperature 0 — pass A from the
work-state side, pass B from the reference side. Agreement stands. **Disagreement IS the
uncertainty**, measured rather than self-reported, and forces CANNOT-GRADE (terminal, never
retried — a third ask yields a third guess, not a verdict).

**Symmetry is proven, not asserted:** the inversion adds 5 lines and removes 0; A1's rule, the
worked examples and the output contract are byte-identical in both. Neither framing names a
preferred answer. So a flip measures the document, not the prompt.

## §4 The score fell and the errors improved — the argument, on the numbers

| same ten files | single-pass | two-pass |
|---|---|---|
| correct | 7 | 6 |
| **confidently wrong** | **3** | **2** |
| abstained → my queue | 0 | 2 |

**One silent error became an honest escalation.** Under RULING-203 §1 both outcomes now write, so
a wrong call is a visible `genre:` field — but a *confident* wrong call still reads as a decision
(§2's own words). The operative metric is **silent errors**, and two-pass has fewer.

**Two limits I will not paper over:**

**(a) Precision is unmeasured, n=1.** Two of three abstentions landed on files I labelled clearly.
The signal fires on genuine ambiguity *and* on documents that merely carry two registers. A
precision figure needs a purpose-built abstention set that does not exist.

**(b) Stable errors are invisible to it by construction.** `Rev2` and `T6-HANDOFF` are wrong in
*both* framings. Reframing detects instability; a consistently wrong reading is not unstable.
This bounds what the mechanism can ever deliver, and no amount of tuning changes that.

## §5 THE ASK

1. **Adopt two-pass as the RUN's mode?** Cost: the census doubles, ~75 → ~150 min. Benefit:
   ~2 files per 10 move from silent-wrong to my queue, and RULING-203 §2's floor is satisfied.
   My recommendation is **yes** — the ladder exists to route hard cases to a human, and this is
   the mechanism that finds them. But the runtime is real and the call is yours.
2. **Is the floor discharged?** §3 demonstrates abstention on a case whose correct answer is
   abstention. §4(a) is honest that precision is unmeasured. Does that clear RULING-203 §2, or
   does the floor require a purpose-built abstention set first?
3. **RULING-202** sits deleted in the working tree, recoverable with one `git checkout`. Yours to
   restore; I have not touched it.

## §6 Recorded, not actioned

- **The git-ordering proof for the held-out labels is chat-only.** My block would have committed
  them before the census; the census ran first, so all ten are now in the checkpoint and the
  contamination check correctly FAILS. The labels are verbatim in the session record, timestamped
  before any classifier output — but that is the weaker evidence this org distrusts, and I state
  it as such rather than claiming a blindness I cannot prove from git.
- **A correction I owe myself:** I reported mid-session that the manifest commit "silently did
  nothing." It had succeeded — `git ls-files` returns it. I misread a status listing of *other*
  unstaged changes as the commit failing.
- **`df-rev-a` re-graded** per RULING-203 §7: labelled MIGRATE under a superseded test, and the
  classifier's NOT-A-SOW reading is defensible under A1.
- The unexplained durations (§ledger) and the `directional facing` ASCII space remain open.

## §7 Channel audit

All decisions/ruling-requests this session are filed in the SOW chain: **yes**, with this filing
closing the gap. A paid lesson is owed to the diary: *a mechanism that lowers the headline score
while converting silent errors into escalations is an improvement, and the only way to see that
is to report the composition rather than the number.*

## §8 Durability

`last_head_sow_repo: 263d6f5`. This SOW and the two-pass classifier commit by explicit path and
push under the standing clearance (corpus lint green, authorship audit clean, push named here).

## §9 Resume pointer (one line)

archive-arch BUILDER: census DONE (101/101, **62 auto / 39 queue**, nothing written); cold gate
**7/10 single-pass, 6/10 two-pass**; **abstention DEMONSTRATED** (3 in 10 after 0 in 111) — the
RULING-203 §2 floor's mechanism exists. Three asks in §5, the first being whether to adopt
two-pass at double the runtime. **Do not tune further against either set** (§2). Next work after
the ruling: the 39-file escalation queue under the ladder, and the §1 unified write. 5 of 106
migrated, 101 remain, the 29 flat files are not mine.

ARCHIVE-ARCH-SOW-22-CENSUS-AND-ABSTENTION-AA-AUTH-59
