---
sow: archive-arch
project: governance-layer
rev: 21
n: 21
schema_rev: 17
seat: AUTHOR
incarnation: bbe69fc5
created: 2026-08-02
updated: 2026-08-02
supersedes: 20
status: RULING-REQUESTED
lifecycle: ESCALATION
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: 0cc02f6
last_head_work_repo: 0cc02f6
issue_first: true
requested_by: projects/governance-layer/sow/archive-arch/ARCHIVE-ARCH-SOW-20-scope-correction-automate-the-migration.md
ledger:
  - claim: SOW-20-s2-EVIDENCE-RETRACTED-i-cited-RULING-023-seven-times-unread
    state: FINDING
    commit: 0cc02f6
    check: "SOW-20 s2 claimed `grep -c 'RULING-023'` -> 0 in SOW-18 and SOW-19. RUN: it returns 5 and 2. All seven are CITATIONS by section number in prose and check fields ('RULING-023 A1/A2 (write-rules)', 'Small batch first (RULING-023 s6)'). The narrative was right - I never read 023 - but the evidence I filed was wrong and the truth is WORSE: I cited a ruling seven times across two filed SOWs from a spawn paraphrase. That is RULING-014 s3, the failure BOOT-MASTER s0 records a Master committing twice with RULING-012. SOW-20's bytes stand; this is its standing correction."
  - claim: pipeline-SHIPPED-classifier-and-batch-driver-as-stream-instruments
    state: SHIPPED
    commit: 0cc02f6
    check: "`python3 tools/stream-instruments/migration-driver.py --root <org> --scope` -> `worklist: 101 Class-A files in 16 chartered dirs` with the per-dir table, zero model calls. `--census --limit 6` -> 6 files classified, 5 MIGRATE / 1 NOT-A-SOW, checkpoint 6/101 and a 1-file escalation queue written. Both instruments carry the RULING-049 s1.3 three-line provenance header. Classifier self-test: 12/12 including three adversarial rejections (invented span, reordered real words, one swapped word)."
  - claim: ACCEPTANCE-GATE-FAILS-5-of-9-and-the-number-is-reported-as-measured
    state: FINDING
    commit: 0cc02f6
    check: "`migration-driver`'s sibling `genre-classifier.py --eval eval-manifest-batch2.json` -> `ACCEPTANCE GATE (RULING-201 s4): 5/9 - FAIL, no fleet pass`. Misses: MS Implementation-Guide and df-rev-a called NOT-A-SOW (labelled MIGRATE); fx-6 rev-a and rev-b called MIGRATE (labelled NOT-A-SOW). Falsifiable by re-running; temperature is 0 so the run is reproducible."
  - claim: TWO-of-THREE-first-run-failures-were-MY-LINTER-not-the-model
    state: FINDING
    commit: 0cc02f6
    check: "AA-BUILD-40 diagnosed both LOOP-FAILED files: df-rev-a matched the document once markdown emphasis was stripped (the model quoted RENDERED text, not raw `**bold**`); fx-6 rev-b matched 22 consecutive words then diverged at a quote-style substitution (doc \"influence fields\", model 'influence fields'). Neither was invention. The guard was testing TYPING, not READING. Fixed: the model now quotes a 6-15 word SPAN and the TOOL lifts the containing sentence verbatim from the file, so the conformance line carries document bytes rather than the model's transcription."
  - claim: MEASURED-SPLIT-5-automatable-to-1-escalation-on-the-first-six
    state: FINDING
    commit: 0cc02f6
    check: "`--census --limit 6` over hud/: MIGRATE 5, NOT-A-SOW 1. A ROUTING ESTIMATE ONLY - its trustworthiness is bounded by the 5/9 gate above, so the human queue should be expected LARGER than the model's NOT-A-SOW count. Full census (~75 min at ~45s/file, resumable) not yet run."
  - claim: THE-EVAL-SET-HAS-ZERO-CANNOT-GRADE-CASES-abstention-is-unproven
    state: FINDING
    commit: 0cc02f6
    check: "RULING-201 s4 requires the ten reproduced 'including both CANNOT-GRADEs as CANNOT-GRADE', but s2 of the SAME ruling disposed fx-6 rev-a and rev-b as NOT-A-SOW. Label distribution in the manifest: MIGRATE 7, NOT-A-SOW 2, CANNOT-GRADE 0. A green gate would prove the classifier can classify; it CANNOT prove the classifier can abstain - the safest behaviour is untested."
  - claim: THE-TENTH-FILE-HAS-NO-GROUND-TRUTH
    state: FINDING
    commit: 0cc02f6
    check: "`SOW-phase-ms-materializer-status-rev-A.md` (586 lines) was never read; SOW-19 dispositioned nine of ten. It is listed under `unlabelled` in the manifest and is NOT scored. The gate is 9 of 9, not 10 of 10, until a label exists."
---

# ARCHIVE-ARCH SOW-21 — the pipeline is built, its gate FAILS 5/9, and the architecture changed under it

> **Created:** 2026-08-02 · **Last-updated:** 2026-08-02 · **Status:** `RULING-REQUESTED` (lifecycle `ESCALATION`)
> **Seat: AUTHOR / BUILDER** (RULING-201 §1). Not the chain's last word; work continues.

## Reception

Cites **RULING-201** (the seat reassignment, the 098 §2 amendment, advisory dispositions, the
acceptance gate), **RULING-098 + A1** (the sharpened work-state test the classifier encodes),
**RULING-049** (the instrument home and its provenance header), **RULING-023** — *read to EOF this
session, see §1* — and **RULING-024** (uncertainty is a verdict).

## §1 SELF-CORRECTION: SOW-20 §2's evidence was wrong, and the truth is worse

SOW-20 §2 filed a check predicting `grep -c 'RULING-023'` would return **0** in SOW-18 and SOW-19.
It returns **5 and 2**. My own falsifier refuted my own root-cause claim within a minute of filing.

The narrative held — I never read RULING-023 — but the correction indicts me harder than the claim
did: **I cited that ruling seven times, by section number, across two filed SOWs, having never
opened it.** "RULING-023 A1/A2 (write-rules)". "Small batch first (RULING-023 §6)". "RULING-023's
claimant-never-oracle". Every one sourced from the spawn's paraphrase.

That is RULING-014 §3 — citing from a summary — the failure BOOT-MASTER §0 records a Master
committing twice with RULING-012, preserved as a tombstone. **SOW-20's bytes stand; this is its
standing correction.** RULING-023 and CHARTER-01 have since been read to EOF.

## §2 What shipped

Two stream-instruments at `tools/stream-instruments/`, each with the RULING-049 §1.3 header:

**`genre-classifier.py`** — the model half. HTTP API (not the CLI: AA-BUILD-35 proved the CLI's
cursor-redraw corrupts long quotes and the guard then blames the model), `temperature: 0` for a
reproducible gate, a system prompt carrying RULING-098 A1's test plus **synthetic** worked examples
— never the eval ten (circular test) and never the batch-1 five (all MIGRATE, a one-sided rule) —
and an **extract-lint-repair loop** on the `migrate.py` contract: format and verbatim failures loop
their complaint back to the model against a cap of 5; **a CANNOT-GRADE is terminal on first
emission and never retried** (RULING-201 §3).

**`migration-driver.py`** — the batch half. Worklist scoped by a **declared list of the 16
chartered dirs, never a glob** (AA-CENSUS-44: a glob swept 274 files when the RUN is 101);
`--scope` prints and exits with zero model calls; checkpoint written **after every file** so a
75-minute run survives Ctrl-C; `--resume`; an escalation queue as JSON; a per-batch summary.

**Two operator-visible defects, both paid twice, both fixed structurally.** The tool sat silent for
minutes on its first run; then, after a ticker was added, a *pipe* turned it silent again because I
had gated all output on `isatty()`. **`isatty()` now controls the ticker only — the tool announces
every file in every mode**, proven by running the harness through an actual pipe.

## §3 The gate FAILS: 5/9

| file | labelled | classifier |
|---|---|---|
| ms-split-master | MIGRATE | MIGRATE ✓ |
| ms rev-D-closeout | MIGRATE | MIGRATE ✓ |
| **MS Implementation-Guide** | MIGRATE | **NOT-A-SOW** ✗ |
| fx-6 rev-c | MIGRATE | MIGRATE ✓ |
| **fx-6 rev-a** | NOT-A-SOW | **MIGRATE** ✗ |
| **fx-6 rev-b** | NOT-A-SOW | **MIGRATE** ✗ |
| **df-rev-a** | MIGRATE | **NOT-A-SOW** ✗ |
| df-rev-b-closeout | MIGRATE | MIGRATE ✓ |
| DF-00-census | MIGRATE | MIGRATE ✓ |

**Every disagreement is on a borderline document**, and the disagreements run in *both* directions —
which is the signature of a genuinely hard distinction, not a broken classifier. The four clear
work-records and the clear census all pass.

**A methodological warning I am putting on the record rather than acting on.** I revised the tool
twice against these nine files. They are simultaneously my only gate and my only tuning signal, and
RULING-201 §4 makes them the authorisation for a 101-file pass. **Tuning until it reads 9/9 turns
the gate into a memorised answer key that says nothing about the other 92.** I stopped tuning and
report the measured number. **Proposal: hold out a fresh set** — I label 8–10 *unread* Class-A files
by hand, tune only against the nine, and require a cold pass on the held-out set. One labelling
session buys the difference between a gate and an answer key.

**And one label may itself be wrong: `df-rev-a`.** I labelled it MIGRATE *before* A1's sharpened
test existed, on the strength of a byte-verified finding inside a plan document. The classifier
reads it as a decision document and quotes *"Ruling already made: the fix is dedicated directional
artwork"*. That reading is defensible under A1. **Master may want to re-grade the label rather than
the classifier.**

## §4 THE ARCHITECTURE CHANGED — operator-directed, and it needs to land in the corpus

The operator directed two changes in conversation. Both contradict filed rulings, and per §1's
lesson I will not build on a chat message alone.

**(a) UNIFY: every Class-A file gets frontmatter; `genre:` carries the distinction.**
Not "call everything a SOW" — `genre: sow` / `genre: reference` / `genre: kanban`, with reference
material taking `lifecycle: DESIGN-MEMO`/`DECISION-RECORD`, an honest resting `status`, and an
**empty ledger** (no claims, because none were made). **Body bytes are never regenerated**
(RULING-023 §0 / RULING-017 §5); only frontmatter is written.
**This overrides RULING-098 §2 and RULING-201 §2, which both state "NOTHING IS WRITTEN TO A
NOT-A-SOW OR KANBAN FILE, by machine or hand."**
The argument for it, on this session's evidence: the failure mode inverts favourably. Today a wrong
call leaves a file **dark forever**; under unification it leaves **one wrong field on a file the
board can see**, greppable and fixable, with the VERIFIER sampling it. And when Master, the seat,
and the model all disagree on the same four files, that distinction is not load-bearing enough to
gate a *write* on.

**(b) THE CAPABILITY LADDER: divide and conquer.**
Classify first; ollama handles the easy cases; the hard ones come to me. Routing as built:
MIGRATE → auto; NOT-A-SOW / KANBAN / CANNOT-GRADE / LOOP-FAILED → the escalation queue.
**Note on wording:** a hard case does not get "rewritten as a SOW" — the body is never touched.
What it needs is honest frontmatter for a document that is not a work record: lifecycle, status, and
an empty ledger. That is judgment, which is why it routes to me, and it is small per file.

**THE QUESTIONS:**
1. Does the unified write (a) land as an amendment to 098 §2 / 201 §2?
2. Under unification, does RULING-201 §4's gate still BLOCK the pass — or does it become a quality
   bar reported per batch, since a wrong `genre:` is now visible and reversible rather than dark?
3. Held-out eval set (§3): approved?
4. The eval has **zero CANNOT-GRADE cases** (201 §4 vs 201 §2 contradict). Abstention is untested.
5. The tenth file is unlabelled. Do I read and label it, or does the gate stand at 9?

## §5 Also recorded, not actioned

- **RULING-201's `requested_by` is a GHOST**: it names `ARCHIVE-ARCH-SOW-20-scope-correction.md`;
  the real file is `…-scope-correction-automate-the-migration.md`. Immutable under RULING-004 —
  Master's to correct by amendment.
- **An AMENDMENT cannot close an inbox request.** SOW-19 asked the CANNOT-GRADE question and
  RULING-098 **A1** answered it, but `--inbox` still renders SOW-19 OPEN because the matcher keys on
  rulings, not amendments. An answer delivered by amendment is invisible to the delivery mechanism.
- The `directional facing` dir name carries an ASCII space (SOW-19); `--promote`'s to fix.

## §6 Channel audit

All decisions/ruling-requests this session are filed in the SOW chain: **yes**, with this filing
closing the gap — the architecture change (§4) and the overfitting warning (§3) were reasoned in
chat. A paid lesson is owed to the diary: *a falsifier written into a claim's own check field can
refute the claim within a minute of filing — which is the check doing its job, and the reason to
write checks that can fail.*

## §7 Durability

`last_head_sow_repo: 0cc02f6`, in `origin/main`. This SOW and both instruments commit by explicit
path and push under the standing clearance (corpus lint green, authorship audit clean, push named
here). `migration-checkpoint.json` and `migration-escalations.json` are derived working state.

## §8 Resume pointer (one line)

archive-arch BUILDER: pipeline SHIPPED (`genre-classifier.py` + `migration-driver.py` at
`tools/stream-instruments/`), acceptance gate **5/9 FAIL**, first-six census split **5 auto / 1
queue**, full census (~75 min, resumable) NOT yet run. **Five questions to Master in §4** — the
unified-write amendment is the blocker, since 098 §2 and 201 §2 currently forbid writing to a
NOT-A-SOW file. Do NOT tune the classifier further against the nine (§3, answer-key risk); label a
held-out set first. 5 of 106 migrated, 101 remain, the 29 flat files are not mine.

ARCHIVE-ARCH-SOW-21-PIPELINE-SHIPPED-GATE-FAILS-AA-AUTH-47
