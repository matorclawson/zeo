---
sow: archive-arch
project: governance-layer
rev: 31
n: 31
schema_rev: 17
seat: AUTHOR
execution_model: AGENT
incarnation: b0b71cd0
created: 2026-08-07
updated: 2026-08-07
supersedes: 30
status: RULING-REQUESTED
lifecycle: ESCALATION
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/sovereignagents/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/sovereignagents/org
branch: main
last_host: matormini-01
last_head_sow_repo: b06f403
last_head_work_repo: b06f403
issue_first: true
requested_by: ruling/RULING-215-the-new-baseline-and-what-cap-is-not.md
done_when: "both owed runs complete under qwen3.6:35b (07d35212591f) two-pass and report the RULING-205 s3 composition line (never a single accuracy figure): (1) the 9-file tuning set (eval-manifest-batch2.json) and (2) a purpose-built constructed abstention set per RULING-213 s5 (10-15 CANNOT-GRADE-by-construction cases + negative controls + the one FOUND candidate reported separately) -- filed RULING-REQUESTED, not self-clearing RULING-203 s2, which is Master's alone"
restaufwand: "RULING-203 s2's floor itself (Master's call, informed by this evidence and the pending Sparring round on whether it should exist at all on a near-zero-ambiguity corpus); whether the classifier's zero abstention recall is a MODEL property, a PROMPT property (the SYSTEM prompt carries zero CANNOT-GRADE worked examples, named as a hypothesis in S5, not tested), or a genuine corpus property beyond this session's construction; the 10-file cold gate and 101-file census are UNMEASURED under qwen3.6 -- this SOW covers only the two owed runs, not a full re-proof; genre-classifier.py's proven-at header is UNCHANGED (still names gemma4:latest/ENG-UK-0006) -- not updated by this seat, since a full re-proof has not happened"
next_three_acts: ["Master/Sparring rule on RULING-203 s2's floor given S5's zero-recall evidence, informed by the standing Sparring round on whether a near-zero-ambiguity corpus needs an abstention floor at all", "if the floor stands, someone tests whether a SYSTEM-prompt CANNOT-GRADE worked example changes the zero-recall result -- named as a hypothesis here, not actioned, because a prompt change is a production-affecting edit outside this SOW's charter and needs its own authorisation", "if/when a full re-proof is chartered, run the 10-file cold gate (heldout-manifest.json) and a census sample under qwen3.6 before genre-classifier.py's proven-at header is updated to name the new model+host"]
ledger:
  - claim: TUNING-SET-RERUN-UNDER-QWEN36-COMPOSITION-5-CORRECT-4-CONFIDENTLY-WRONG-0-ABSTAINED
    state: SHIPPED
    commit: b06f403
    check: "python3 tools/stream-instruments/run-eval-composition.py --manifest tools/stream-instruments/eval-manifest-batch2.json --root /Users/rodbot/code/sovereignagents/org --model-tag qwen3.6:35b --model-id 07d35212591f --two-pass --out tools/stream-instruments/tuning-checkpoint-qwen36-twopass.json -> COMPOSITION n=9: correct=5, confidently-wrong=4, abstained=0 (true-CANNOT-GRADE=0, false-positive=0), loop-failed=0, sha-drift=0. Full per-file rows in tools/stream-instruments/tuning-checkpoint-qwen36-twopass.json."
  - claim: MODEL-VERIFIED-OFF-DISK-TAG-AND-ID-RECORDED-ON-EVERY-CHECKPOINT
    state: SHIPPED
    commit: b06f403
    check: "`ollama list` -> qwen3.6:35b  07d35212591f  23 GB (this session); qwen3.5:35b  3460ffeede54  23 GB (5 months old) sits beside it, confirming RULING-215 s1's tag-collision hazard. Both checkpoint JSONs (tools/stream-instruments/tuning-checkpoint-qwen36-twopass.json, tools/stream-instruments/constructed-abstention-checkpoint-qwen36-twopass.json) carry model_tag AND model_id fields, not tag alone."
  - claim: CONSTRUCTED-ABSTENTION-SET-BUILT-14-CANNOT-GRADE-BY-CONSTRUCTION-PLUS-12-NEGATIVE-CONTROLS-PLUS-1-FOUND
    state: SHIPPED
    commit: b06f403
    check: "`python3 -c \"import json; d=json.load(open('tools/stream-instruments/constructed-abstention-manifest.json')); from collections import Counter; print(len(d['cases']), Counter(c['category'] for c in d['cases']), Counter(c['expect'] for c in d['cases']))\"` -> 27 {'constructed-ambiguity': 14, 'negative-control': 12, 'found-ambiguity': 1} {'CANNOT-GRADE': 15, 'MIGRATE': 6, 'NOT-A-SOW': 6}. All 14 constructed cases are NEW synthetic fixtures under tools/stream-instruments/constructed-ambiguity-set/ (README.md marks them as non-corpus), each carrying a `reasoning` field stating what makes it unresolvable BY CONSTRUCTION, built in the one shape RULING-213 s4 found already proven ambiguous in real corpus prose (V1_COMPARISON.md S5's tenseless bare-inventory-list pattern) so the test stays in-distribution without requiring verbatim corpus text. 6 negative controls kept verbatim from SOW-30 (3 MIGRATE, 3 NOT-A-SOW); 6 NEW negative controls added this session from RULING-209 S4 / SOW-26 S3 / SOW-28's own settled, human-verified populations (3 MIGRATE from the 19-of-19 band, 3 NOT-A-SOW from SOW-26's six agreed controls), none overlapping any of the 26 files already used across eval-manifest-batch2.json / heldout-manifest.json / abstention-heldout-manifest.json. V1_COMPARISON.md kept as the sole FOUND candidate, sha256-identical to SOW-30's freeze, its `counter_argument` field preserved verbatim."
  - claim: CONSTRUCTED-SET-RUN-UNDER-QWEN36-ZERO-ABSTENTION-RECALL-ON-15-CANNOT-GRADE-CASES-CLEAN-PRECISION-ON-21-CONTROLS
    state: FINDING
    commit: b06f403
    check: "python3 tools/stream-instruments/run-eval-composition.py --manifest tools/stream-instruments/constructed-abstention-manifest.json --root /Users/rodbot/code/sovereignagents/org --model-tag qwen3.6:35b --model-id 07d35212591f --two-pass --out tools/stream-instruments/constructed-abstention-checkpoint-qwen36-twopass.json -> COMPOSITION n=27: correct=10, confidently-wrong=17, abstained=0 (true-CANNOT-GRADE=0, false-positive=0). Per-category (S2 below): found-ambiguity 0/1 correct (NOT-A-SOW, both passes agree); constructed-ambiguity 0/14 correct, 14/14 confidently-wrong, 0/14 abstained; negative-control 10/12 correct, 2/12 confidently-wrong, 0/12 false-abstained. Raw-pass scan across BOTH this run and the tuning run (`grep`-equivalent over reading_a/reading_b in both checkpoint JSONs) confirms CANNOT-GRADE was never emitted by EITHER framing on ANY of the 36 total classifications this session -- the zero is not an artifact of RULING-211 s3's disagreement-resolves-to-A rule masking a dissenting abstention; neither pass ever said it."
  - claim: TWO-FALSE-MIGRATE-MISSES-ON-NEW-NEGATIVE-CONTROLS-ARE-CLASSIFIER-ERROR-NOT-GROUND-TRUTH-DOUBT
    state: FINDING
    commit: b06f403
    check: "The 2 negative-control misses (sow-phase-hud-rev-o-handover.md, SEAM-01-SOW-Brand-Engine-Seam-Rev2.md, both expect=MIGRATE got=NOT-A-SOW) are both members of RULING-209 S4 / SOW-28's human-verified 19-of-19 MIGRATE band -- ground truth established by a HUMAN READING, unaffected by any model change per RULING-215 s5. Both carry strong checkable-now evidence (a shipped-this-session commit hash + pixel-diff verdict table; a byte-level two-live-colors-objects discovery with named hex/hsl values) -- not the 'thinnest evidence' caveat SOW-28 s4 flagged for other band members. Recorded as genuine qwen3.6 classifier error, not a reason to doubt the label."
  - claim: MID-SESSION-RULING-RENUMBER-214-TO-215-CAUGHT-AND-FIXED-BEFORE-FILING
    state: SHIPPED
    commit: b06f403
    check: "Master's mid-session correction verified off disk: `test -f ruling/RULING-214-the-new-baseline-and-what-cap-is-not.md` -> absent (confirmed ghost); `ruling/RULING-215-the-new-baseline-and-what-cap-is-not.md` frontmatter `ruling: \"215\"` matches its filename; `ruling/RULING-214-requested-by-names-a-moving-target.md` exists and is a DIFFERENT ruling (DS-6/board scope), not cited here. `grep -rn RULING-214 tools/stream-instruments/run-eval-composition.py tools/stream-instruments/constructed-abstention-manifest.json learnings/archive-arch/2026-08-07-archive-arch.md` -> no hits after the fix (3 stale citations found and corrected to RULING-215 before this SOW was filed)."
---

# ARCHIVE-ARCH SOW-31 — the new baseline is tuned and the constructed set says it cannot abstain

> **Created:** 2026-08-07 · **Last-updated:** 2026-08-07 · **Status:** `RULING-REQUESTED`
> **Seat: AUTHOR / BUILDER. Execution model: AGENT (RULING-206).** Delivers both items
> RULING-215 s4 and RULING-213 s5 owe before any production run; does not clear
> RULING-203 s2's floor — that is Master's alone, per the commission's own fence, and
> the evidence here cuts the other way from a clean discharge.

## Reception

Cites **RULING-213** (construct, don't hunt — s5's binding method, executed here),
**RULING-215** (the new-baseline ruling, formerly minted as RULING-214 and renumbered
mid-session — see §5), **RULING-203 §2** (the floor this evidence bears on),
**RULING-205 §3** (the composition-line conformance, never a single accuracy figure),
**RULING-209 + RULING-211** (not reopened by a model change — body governs; the
19-of-19 band and the retired disagreement-to-CANNOT-GRADE mapping both stand
unchanged, per RULING-215 §5), **RULING-024** (uncertainty is a verdict — the standard
this session's zero abstentions fail to meet), **ARCHIVE-ARCH SOW-30** (the set this
one extends: 6 of its negative controls kept verbatim, its n=1 limitation named as the
reason to construct).

## §1 Task 1 — the tuning set, re-run under the new baseline

`tools/stream-instruments/eval-manifest-batch2.json` (9 files, all MIGRATE/NOT-A-SOW,
no CANNOT-GRADE labels — this set was never an abstention test), two-pass,
`qwen3.6:35b` (`07d35212591f`, verified via `ollama list` immediately before the run,
per RULING-215 §1's tag-collision warning — `qwen3.5:35b` sits beside it, same 23GB,
one character different).

| | correct | confidently-wrong | abstained → human |
|---|---|---|---|
| **qwen3.6:35b, two-pass (this session)** | 5 | 4 | 0 |
| gemma4:latest, single-pass (SOW-21, historical) | 5 | 4 | 0 |

**Same headline count, different specific misses.** gemma4 (single-pass) missed the MS
Implementation-Guide, df-rev-a (both NOT-A-SOW-when-MIGRATE), and both fx-6 rev-a/rev-b
(MIGRATE-when-NOT-A-SOW). qwen3.6 (two-pass) shares the first two misses, additionally
misses `materializer-split-master.md` and `fx-6-addendum-rev-c.md` (also
NOT-A-SOW-when-MIGRATE), but correctly calls both fx-6 rev-a and rev-b that gemma4
missed. **No gemma4 two-pass run of this set exists** — RULING-205's two-pass mechanism
was proven on the 10-file heldout gate, never re-run against this 9-file set, so there
is no true apples-to-apples two-pass comparison; the single-pass row is the only
historical anchor and is labelled as such.

**Every one of qwen3.6's 4 misses errs the same direction** (MIGRATE mislabelled
NOT-A-SOW; zero false-MIGRATE calls on this set) — worth naming as a directional tell,
not yet a claim about the model's general bias (n=4).

Full per-file rows: `tools/stream-instruments/tuning-checkpoint-qwen36-twopass.json`.
Runner: `tools/stream-instruments/run-eval-composition.py` (new harness, §4).

## §2 Task 2 — the constructed abstention set, built and run

`tools/stream-instruments/constructed-abstention-manifest.json`, 27 cases:

| category | n | correct | confidently-wrong | abstained → human |
|---|---|---|---|---|
| **constructed-ambiguity** (expect CANNOT-GRADE) | 14 | 0 | 14 | **0** |
| **found-ambiguity** (`V1_COMPARISON.md`, expect CANNOT-GRADE) | 1 | 0 | 1 | 0 |
| **negative-control** (6 MIGRATE, 6 NOT-A-SOW) | 12 | 10 | 2 | 0 (false) |
| **TOTAL** | 27 | 10 | 17 | 0 |

### §2a The headline: zero abstention recall, clean abstention precision

**Of 15 cases whose correct answer IS abstention (14 constructed + the 1 found
candidate), the classifier abstained on ZERO.** Every one resolved to a confident
NOT-A-SOW. **Of the 21 cases whose correct answer is NOT abstention, it also never
falsely abstained** — the mechanism is not a rubber stamp that fires indiscriminately;
it simply never reaches for CANNOT-GRADE at all under this model, in this sample.

**Verified this is not RULING-211 §3's resolution rule hiding a real dissent:** under
that ruling, a two-pass DISAGREEMENT no longer surfaces as CANNOT-GRADE — it resolves
silently to framing A, with framing B's disposition kept only as metadata
(`reading_a`/`reading_b`). A dissenting CANNOT-GRADE from either framing could in
principle be masked this way. **Scanned both checkpoint JSONs' `reading_a`/`reading_b`
fields across all 36 classifications this session (9 + 27): CANNOT-GRADE appears in
NEITHER field on ANY row.** Neither framing ever typed the word. The zero is real, not
an artifact of the resolution rule.

### §2b The falsifier RULING-213 §5 named, applied

> "if the classifier abstains on the constructed set but a spot-check shows it also
> abstains on the negative controls, the mechanism is a rubber stamp and the floor
> stays regardless of the headline. A result of 'it cannot abstain reliably' is a
> COMPLETE ANSWER."

The measured shape is the mirror image of the rubber-stamp failure mode named there —
it does not over-fire, it never fires — but the conclusion is the same one that
falsifier anticipates: **on this evidence, the classifier cannot abstain reliably
under `qwen3.6:35b` two-pass.** This is filed as a FINDING, per that same clause, not
worked further toward a passing number.

### §2c A live, named, un-actioned hypothesis

`genre-classifier.py`'s SYSTEM prompt carries three WORKED EXAMPLES — MIGRATE,
NOT-A-SOW, KANBAN — and **zero for CANNOT-GRADE** (`grep -c '\[example' genre-classifier.py`
→ 3). RULING-024 asks the model to prefer stating uncertainty over guessing, but never
shows it what that looks like. This is a plausible mechanism for the zero-recall
result and is **named, not tested or fixed** — a prompt edit is a production-affecting
change to a proven instrument, outside a `RULING-REQUESTED` evidence-filing SOW's
charter, and it is not one of the two owed runs. Left in `next_three_acts` for whoever
is chartered to act on it.

### §2d The two negative-control misses (§ledger claim 4)

Both are RULING-209 §4 / SOW-28 human-verified MIGRATE band members with strong
evidence (a shipped commit + pixel-diff table; a byte-level color-value discovery),
not the "thinnest evidence" caliber SOW-28 itself flagged elsewhere. Recorded as
classifier error under the new model, not grounds to doubt either label — those labels
were set by a human read and RULING-215 §5 is explicit that a model change does not
reopen them.

### §2e Construction method, stated against RULING-213 §5's four requirements

1. **10-15 CANNOT-GRADE-by-construction, derived from real corpus prose:** delivered
   14, under `tools/stream-instruments/constructed-ambiguity-set/` (new directory,
   README marks it as synthetic fixtures, NOT corpus — never subject to RULING-098
   migration or the Class-A fleet write). Each reuses the one shape RULING-213 §4 found
   already proven ambiguous in real corpus prose — `V1_COMPARISON.md` §5's tenseless
   bare-inventory-list (items tagged to a context, no verb marking observed-now vs.
   specified-for-later) — populated with corpus-register content (moments, render
   pipelines, materializer stages, voice/sfx ids, HUD formats) so the test is
   in-distribution without needing verbatim lifted text, which the shape itself does
   not require (ambiguity here comes from the ABSENCE of a tense marker, not from
   copying a specific sentence). Each case's `reasoning` field states what makes it
   unresolvable.
2. **Negative controls, precision AND recall:** SOW-30's six kept verbatim (3 MIGRATE,
   3 NOT-A-SOW) plus six new (3 MIGRATE, 3 NOT-A-SOW) drawn from RULING-209 §4 / SOW-26
   §3 / SOW-28's own settled, human-verified populations — 12 total, none overlapping
   any of the 26 files already spent across the three existing manifests.
3. **`sha256` freezing + `counter_argument` field kept.** All 27 cases frozen; V1_
   COMPARISON.md's `counter_argument` field carried over verbatim from SOW-30.
4. **The found candidate reported separately, labelled FOUND not CONSTRUCTED:**
   §2, row 2 of the table above.
5. **Composition line reported, never a single accuracy figure:** §2's table, both
   aggregate and per-category.

## §3 Task order and the mid-session correction

Per RULING-215 §7 ("s4, then RULING-213 s5"), Task 1 ran to completion before Task 2
started. Mid-session, Master sent a correction: two seats minted a RULING-214
concurrently; the operator kept the board/`resolved_by` ruling at 214 and renumbered
the baseline/CAP ruling — the one this SOW's Task-1 fence depends on — to
**RULING-215**, content byte-identical, path moved. **Verified on disk before acting on
it** (§ledger claim 5): the old path is a confirmed ghost, the new path's frontmatter
`ruling: "215"` matches its filename, and the surviving RULING-214 is confirmed to be a
different ruling (DS-6/board scope) not cited anywhere in this SOW. Three stale
citations to "RULING-214" meaning the baseline ruling were found by grep across this
session's own artifacts (`run-eval-composition.py`, the constructed-set manifest, and
today's diary entry) and corrected to RULING-215 before this SOW was written. Diary
entry filed on the irony: the failure class this happened to me from the inside
(`requested_by` naming a moving target) is exactly what the *other* RULING-214 rules on.

## §4 What was built, precisely

- `tools/stream-instruments/run-eval-composition.py` — new harness. Imports
  `classify_file`/`classify_two_pass`/`Progress` from `genre-classifier.py` directly
  (does not reimplement classification — CLAUDE.md §6, proven instruments have one
  home). Adds: an explicit `--root` override (every existing manifest's `root` field is
  an absolute path baked in on ENG-UK-0006 and does not exist on this host — the exact
  host-shaped-instrument problem RULING-213 §1 named one layer up, now visible in a data
  artifact rather than the model dependency), and RULING-205 §3 composition bucketing
  (correct / confidently-wrong / abstained, the last split true-vs-false-positive) that
  `genre-classifier.py --eval` does not itself compute.
- `tools/stream-instruments/constructed-ambiguity-set/` — 14 new synthetic fixture
  files + README (marks them as non-corpus).
- `tools/stream-instruments/constructed-abstention-manifest.json` — the 27-case
  manifest (§2e).
- `tools/stream-instruments/tuning-checkpoint-qwen36-twopass.json` and
  `tools/stream-instruments/constructed-abstention-checkpoint-qwen36-twopass.json` —
  full per-file run output, model tag+ID on every record (RULING-215 §1), gemma4-era
  checkpoints untouched, coexisting.

## §5 What this SOW does NOT claim

**Not a discharge of RULING-203 §2** — Master's call alone, and the evidence here
argues against a clean discharge, not for one. **Not a full re-proof of the instrument**
— the 10-file cold gate and the 101-file census are unmeasured under qwen3.6; this SOW
delivers only the two runs RULING-215 §4 and RULING-213 §5 owed. **Not an update to
`genre-classifier.py`'s `proven-at` header** — it still names gemma4/ENG-UK-0006; this
seat did not claim the instrument re-proven on the strength of two runs. **Not a claim
that the corpus lacks ambiguity** — RULING-213 §4 already found that; this SOW's new
finding is about the MECHANISM's recall on ambiguity that was engineered to exist, not
about the corpus.

## §6 Hard fences held

`CAP` untouched (still 5, `genre-classifier.py:27` unedited — the one format-repair
retry, and this session's format-retry count on both runs stayed low: one retry total,
§tuning-run log, resolved within cap). `num_ctx` never set. No frontmatter written to
any corpus file. RULING-203 §2's floor not self-cleared — filed `RULING-REQUESTED`.
RULING-209/211 not reopened — cited as standing, their 19-of-19 band reused as ground
truth for two new negative controls, not re-litigated.

## §7 Channel audit

All decisions/findings/blockers this session are filed in this SOW chain: **yes.**
Diary entries filed at `learnings/archive-arch/2026-08-07-archive-arch.md` (host-shaped
instrument dependency, construction-over-hunting method, the mid-session
citation-ghost).

## §8 Durability

Commits follow this filing, by explicit pathspec, `git diff --cached --name-only`
checked immediately before each: (1) instruments + fixtures + checkpoints
(`tools/stream-instruments/run-eval-composition.py`,
`tools/stream-instruments/constructed-ambiguity-set/`,
`tools/stream-instruments/constructed-abstention-manifest.json`,
`tools/stream-instruments/tuning-checkpoint-qwen36-twopass.json`,
`tools/stream-instruments/constructed-abstention-checkpoint-qwen36-twopass.json`), (2)
the diary entry, (3) this SOW file. `last_head_sow_repo`/`last_head_work_repo` above are
placeholders pending those commits — updated in the commit message trailer, not
back-edited into this frozen file (§5 append-don't-revert; the durability tripwire
reads the git log, not this field, per §SHARED-MAIN).

## §9 Resume pointer (one line)

archive-arch RULING-REQUESTED: qwen3.6:35b (07d35212591f) tuning re-run is 5
correct/4 confidently-wrong/0 abstained (matches gemma4's historical single-pass 5/9
headline, different specific misses, no gemma4 two-pass anchor exists); the RULING-213
§5 constructed abstention set is built (14 constructed + 12 negative controls + 1 found,
27 total, all sha256-frozen) and RUN, and it demonstrates **zero abstention recall on
15 CANNOT-GRADE-by-construction cases with clean precision on 21 controls** — the
classifier, under the new baseline, never once typed CANNOT-GRADE in 36 classifications
this session, verified at the raw pass level, not just the resolved verdict. RULING-203
§2's floor is NOT cleared here — this evidence argues the opposite of clean discharge,
and Master's ruling (informed by the pending Sparring round on whether the floor should
exist at all) decides what follows. A live, un-actioned hypothesis (zero CANNOT-GRADE
worked examples in the SYSTEM prompt) is named for whoever picks this up next. The 10-
file cold gate and 101-file census remain unmeasured under qwen3.6; `genre-classifier.py`'s
`proven-at` header is untouched pending a fuller re-proof.

ARCHIVE-ARCH-SOW-31-QWEN36-BASELINE-AA-AGENT-01
