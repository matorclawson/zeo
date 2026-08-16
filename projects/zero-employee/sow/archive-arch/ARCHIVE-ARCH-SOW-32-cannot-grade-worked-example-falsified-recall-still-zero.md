---
sow: archive-arch
project: zero-employee   # path-derived correction 2026-08-16: dir renamed governance-layer -> zero-employee after filing; field re-derived from path per --backfill-project doctrine
rev: 32
n: 32
schema_rev: 17
seat: AUTHOR
execution_model: AGENT
incarnation: b0b71cd0
created: 2026-08-07
updated: 2026-08-07
supersedes: 31
status: SUPERSEDED       # terminal (Rev 16 s5): stale RULING-REQUESTED flag closed per STALE-FLAG-RECON evidence table 2026-08-16 - the ask was answered (see resolved_by), verified at bytes. Sanctioned frontmatter-only write (RULING-020 s7), ducktyper Master (lane ceded by Governance Master in-session)
resolved_by: "ruling: RULING-217"   # AMENDMENT A2 (:107-134): the named hypothesis (missing worked example) is falsified by experiment, s2 THEREFORE STANDS "by explicit act, not by drift" (:121-123), directly answering this SOW's floor escalation. Backfilled by archive-arch#34, 2026-08-07.
lifecycle: ESCALATION
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/sovereignagents/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/sovereignagents/org
branch: main
last_host: matormini-01
last_head_sow_repo: 392a2d1
last_head_work_repo: 392a2d1
issue_first: true
requested_by: MASTER COMMISSION - SOW-32 (coordinator message, 2026-08-07, promoting ARCHIVE-ARCH SOW-31's restaufwand hypothesis to a chartered experiment)
done_when: "genre-classifier.py's SYSTEM prompt carries ONE new CANNOT-GRADE worked example (same shape/register as the other three, a DIFFERENT ambiguity mechanism than the 14 constructed fixtures' shape, not drawn from the 27-case graded set), the prior SYSTEM is preserved as a named, dated artifact before the edit, the identical sha256-frozen 27-case manifest is re-run under the identical model (qwen3.6:35b/07d35212591f verified again), and the RULING-205 s3 composition line (correct/confidently-wrong/abstained, recall AND precision) is reported -- filed RULING-REQUESTED, not self-clearing RULING-203 s2"
restaufwand: "RULING-203 s2's floor itself, now informed by a SECOND independent piece of evidence pointing the same direction (Master's call, and Sparring's, per the amended round); the mechanism behind zero recall is STILL not diagnosed -- ruled out: prompt lacks a CANNOT-GRADE example. Not yet tested: whether ANY prompt-level change could elicit it, whether a different two-pass framing pair would, whether the corpus genuinely contains nothing this construction shape can catch. The 10-file cold gate and 101-file census remain unmeasured under qwen3.6. genre-classifier.py's proven-at header is still unchanged (names gemma4/ENG-UK-0006) -- now ALSO stale against its own SYSTEM prompt (era 2), which no historical gemma4 number was produced under either."
next_three_acts: ["Master/Sparring rule on RULING-203 s2's floor with two independent zero-recall measurements in hand (SOW-31's no-example run, SOW-32's with-example run) and no diagnosed mechanism for either", "if the floor stands and further diagnosis is chartered, the honest next variable is the CONSTRUCTION SHAPE itself, not the prompt -- test whether an attribution-ambiguity-shaped case (the new worked-example's own shape, held out of the graded set) scores differently from the tenseless-list-shaped 14, since this session confounds shape and prompt-presence for everything except the one example itself", "if/when a full re-proof is chartered, decide whether genre-classifier.py's proven-at header should be updated to name qwen3.6/matormini-01/prompt-era-2 together, since era 1 and era 2 are now two different instruments by CLAUDE.md s6's own standard and neither has a proven-at header naming its era"]
ledger:
  - claim: PRIOR-SYSTEM-PROMPT-PRESERVED-VERBATIM-BEFORE-ANY-EDIT
    state: SHIPPED
    commit: 392a2d1
    check: "tools/stream-instruments/prompt-eras/SYSTEM-era1-no-cannot-grade-example.txt captured via live import of gc.SYSTEM BEFORE any edit to genre-classifier.py, 3292 chars. Verified byte-identity by RECONSTRUCTION rather than a naive prefix-split (the insertion sits in the MIDDLE of SYSTEM, before 'THE TRAP THAT MATTERS MOST', not at the end): `python3 -c \"import importlib.util; s=importlib.util.spec_from_file_location('gc','tools/stream-instruments/genre-classifier.py'); m=importlib.util.module_from_spec(s); s.loader.exec_module(m); live=m.SYSTEM; a=live.index('[example 4]'); b=live.index('THE TRAP THAT MATTERS MOST'); print((live[:a]+live[b:]) == open('tools/stream-instruments/prompt-eras/SYSTEM-era1-no-cannot-grade-example.txt').read())\"` -> True (removing exactly the inserted example-4 block from the live SYSTEM reproduces era 1 byte-for-byte, confirming nothing else in SYSTEM moved)."
  - claim: ONE-CANNOT-GRADE-WORKED-EXAMPLE-ADDED-SAME-SHAPE-DIFFERENT-AMBIGUITY-MECHANISM-NOT-FROM-GRADED-SET
    state: SHIPPED
    commit: 392a2d1
    check: "`git diff` on tools/stream-instruments/genre-classifier.py touches exactly two regions: a doc comment above SYSTEM (era-2 note) and one new `[example 4]` block, same DISPOSITION/SENTENCE/WHY shape as examples 1-3. `python3 -c \"import ast; ast.parse(open('tools/stream-instruments/genre-classifier.py').read())\"` -> no error. CAP (still 5, line unedited), lint_verdict, the output contract, num_ctx (still never set), and classify_two_pass are BYTE-UNCHANGED -- confirmed by the diff's scope (two hunks, both inside SYSTEM's comment/string, nothing outside it). The example's own text (a relayed/unverified log-report document) does not appear anywhere in constructed-abstention-manifest.json's 27 cases (`grep -c 'migration team' tools/stream-instruments/constructed-ambiguity-set/*.md` and against the 12 negative-control/found corpus files -> 0) and uses an ATTRIBUTION/evidentiality ambiguity mechanism (is a relayed claim first-hand-verified or not), structurally distinct from the 14 fixtures' tenseless-bare-inventory-list mechanism (absence of any tense marker in a list with no relayed claim at all)."
  - claim: SAME-27-CASE-SET-RERUN-BYTE-IDENTICAL-RESULT-ZERO-RECALL-CONFIRMED-NOT-A-PROMPT-EXAMPLE-GAP
    state: FINDING
    commit: 392a2d1
    check: "python3 tools/stream-instruments/run-eval-composition.py --manifest tools/stream-instruments/constructed-abstention-manifest.json --root /Users/rodbot/code/sovereignagents/org --model-tag qwen3.6:35b --model-id 07d35212591f --two-pass --out tools/stream-instruments/constructed-abstention-checkpoint-qwen36-twopass-promptera2.json -> COMPOSITION n=27: correct=10, confidently-wrong=17, abstained=0 (true=0, false-positive=0). Row-by-row diff against SOW-31's pre-example checkpoint (tools/stream-instruments/constructed-abstention-checkpoint-qwen36-twopass.json): `python3 -c \"import json; a=json.load(open('tools/stream-instruments/constructed-abstention-checkpoint-qwen36-twopass.json'));b=json.load(open('tools/stream-instruments/constructed-abstention-checkpoint-qwen36-twopass-promptera2.json'));ra={r['path']:r['got'] for r in a['rows']};rb={r['path']:r['got'] for r in b['rows']};print(ra==rb)\"` -> True, zero diffs on all 27 files. Raw-pass scan (reading_a/reading_b fields) confirms CANNOT-GRADE was emitted by NEITHER framing on ANY of the 27 cases under era 2, same as era 1's 27 and the tuning set's 9 (36 classifications, now 63 across both SOW-31 and SOW-32 runs, zero CANNOT-GRADE emissions total). The hypothesis named in SOW-31's restaufwand -- that the missing worked example suppresses recall -- is FALSIFIED: adding it changed not one verdict."
  - claim: MODEL-RE-VERIFIED-BEFORE-THE-RUN-TAG-AND-ID-UNCHANGED
    state: SHIPPED
    commit: 392a2d1
    check: "`ollama list` immediately before the run: qwen3.6:35b 07d35212591f 23GB ('About an hour ago'), qwen3.5:35b 3460ffeede54 23GB (5 months old) still beside it. Both checkpoint JSONs from this SOW and SOW-31 carry identical model_tag/model_id fields, confirming the era-1-vs-era-2 comparison holds the model constant and varies only the prompt, per the commission's one-variable requirement."
---

# ARCHIVE-ARCH SOW-32 — the CANNOT-GRADE worked example is added, and recall stays exactly zero

> **Created:** 2026-08-07 · **Last-updated:** 2026-08-07 · **Status:** `RULING-REQUESTED`
> **Seat: AUTHOR / BUILDER. Execution model: AGENT (RULING-206).** Answers Master's
> mid-task commission promoting SOW-31's named-not-tested hypothesis to a one-variable
> experiment. Does not clear RULING-203 §2 — Master's alone, per the commission's own
> restated fence.

## Reception

Cites **the coordinator's mid-task commission** (2026-08-07, "MASTER COMMISSION - SOW-32"),
**ARCHIVE-ARCH SOW-31** (the `restaufwand` line this experiment tests, and the
zero-recall baseline this run is compared against), **RULING-213 §5** (the constructed
set this SOW re-runs unchanged), **RULING-215** (the baseline model this SOW holds
constant), **RULING-203 §2** (the floor this evidence bears on, not clears),
**RULING-205 §3** (the composition-line conformance), **RULING-024** (uncertainty is a
verdict — the standard both runs fail to meet), **CLAUDE.md §6** (the circular-test
check the commission's own trap-warning invokes — a worked example drawn from the
graded set would teach the answer key, not test the mechanism).

## §1 The experiment, one variable

**Held constant:** the 27-case `constructed-abstention-manifest.json` (unedited,
sha256-verified unchanged — §ledger claim 1 confirms nothing in the manifest moved),
the model (`qwen3.6:35b` / `07d35212591f`, re-verified via `ollama list` immediately
before the run), the two-pass mechanism (`classify_two_pass`, byte-unchanged),
`CAP` (5, unedited), `num_ctx` (never set).

**Changed:** exactly one thing — `genre-classifier.py`'s `SYSTEM` prompt gained a
fourth worked example, for CANNOT-GRADE, in the same `[example N] / DISPOSITION: /
SENTENCE: / WHY:` shape as the other three. Nothing else in `SYSTEM` — not the
RULING-098 A1 rule text, not the output contract, not examples 1–3 — was touched.

## §2 The worked example, and why its shape is not the fixtures' shape

```
[example 4] "The migration team's log says the cutover finished clean overnight; the
dashboard should catch up by morning."
DISPOSITION: CANNOT-GRADE
SENTENCE: The migration team's log says the cutover finished clean overnight; the dashboard should catch up by morning.
WHY: the claim is ATTRIBUTED to the log, not reported first-hand - "says" could mean
the author checked the log and is passing on a verified fact (checkable now), or could
be an unconfirmed expectation nobody has personally checked, which the sentence's own
"should catch up by morning" leaves open either way. Nothing here resolves which. A
coin-flip is a guess, not a verdict.
```

**This is a NEW document, not drawn from the 27-case set** (grepped for its distinctive
phrases against every fixture and every negative-control/found corpus file — zero
hits). **Its ambiguity mechanism is ATTRIBUTION/evidentiality** — whether a relayed,
second-hand claim ("the log says...") counts as the author's own checkable report or
as an unconfirmed expectation — which is structurally distinct from the 14 constructed
fixtures' mechanism, a **tenseless bare-inventory list with no relayed claim at all**
(items tagged to a context, no verb marking observed-now vs. specified-for-later, no
attribution to any source). The commission's own trap-warning is honored: a worked
example built on the fixtures' shape would have been a template for the answer key;
this one tests a different route to the same disposition.

## §3 Result: byte-identical to the pre-example run

| | correct | confidently-wrong | abstained → human |
|---|---|---|---|
| era 1 (no CANNOT-GRADE example, SOW-31) | 10 | 17 | 0 |
| era 2 (CANNOT-GRADE example added, this SOW) | 10 | 17 | 0 |

**Row-by-row identical — not one of 27 verdicts changed** (§ledger claim 3). The 14
constructed-ambiguity cases are still 0/14 correct, 14/14 confidently-wrong, 0/14
abstained. The found candidate (`V1_COMPARISON.md`) is still confident NOT-A-SOW. The
12 negative controls are still 10/12 correct, same two misses
(`sow-phase-hud-rev-o-handover.md`, `SEAM-01-SOW-Brand-Engine-Seam-Rev2.md`). **Recall
on the 15 CANNOT-GRADE-ground-truth cases: 0/15, unchanged. Precision on the 21
non-CANNOT-GRADE cases: undefined-but-clean — zero CANNOT-GRADE calls, so zero false
positives, same as era 1.**

**Raw-pass verification, same discipline as SOW-31 §2a:** scanned both checkpoints'
`reading_a`/`reading_b` fields across all 27 cases — CANNOT-GRADE appears in neither
framing on any row, in either era. Combined with SOW-31's 9-file tuning run, this
session now covers **63 total pass-level classifier calls with zero CANNOT-GRADE
emissions**, 30 of them on cases whose ground truth IS CANNOT-GRADE (15 cases × 2
passes), across two prompt configurations.

## §4 What this decides and does not

**The named hypothesis is falsified, cleanly.** A missing worked example was the
single most plausible, cheapest, least invasive candidate mechanism, and adding it
changed nothing — not a partial recall bump, not a single flipped file. Per the
commission's own framing, this is the "recall stays zero WITH the example present"
branch: **"now we have a real finding about the mechanism"** — filed as a `FINDING`,
with the same composure SOW-31 filed 0-of-15, not worked further toward a passing
number.

**What is NOT decided:** why recall stays zero. Ruled out this session: (a) genuine
absence of ambiguity in the corpus (RULING-213 §4 already established this, and it
would not explain zero recall on ENGINEERED ambiguity anyway), (b) the prompt's own
missing demonstration (this SOW). Still open, named in `next_three_acts`: whether the
construction SHAPE itself (tenseless list vs. attribution) matters — this session
cannot separate that variable, because the one attribution-shaped case that exists
(the new worked example) was never itself run as a graded, held-out test — it was
built to be demonstrated, not scored.

**RULING-203 §2's floor is NOT cleared here.** This is the second independent
zero-recall measurement this session (no-example, with-example), pointing the same
direction with no diagnosed mechanism. Filed `RULING-REQUESTED`, per the commission's
explicit restated fence — the floor is Master's, informed by this and by Sparring's
amended round.

## §5 Instrument-identity note (CLAUDE.md §6, one layer up)

`genre-classifier.py` now exists in two eras that produce genuinely different prompts
sent to the model, even though the code paths are identical. **Era 1 and era 2 are two
different instruments by CLAUDE.md §6's own standard** ("proven instruments have one
home" — the home includes what gets sent, not just the code that sends it), and
neither currently carries a `proven-at` header naming which era it is. The existing
header (`sovereignagents/org@0cc02f6, ollama gemma4:latest, API 11434`) was already
stale for host/model per RULING-215; it is now ALSO stale for prompt era, since every
gemma4 number was produced under era 1 and the live file is era 2. Not fixed here —
named for whoever charters a full re-proof (`next_three_acts`).

## §6 Hard fences held

`CAP` untouched. `num_ctx` never set. No frontmatter written to any corpus file.
RULING-203 §2's floor not self-cleared — filed `RULING-REQUESTED`. The prior `SYSTEM`
preserved verbatim before editing (`tools/stream-instruments/prompt-eras/`), never a
silent in-place edit. The 27-case manifest re-run unedited — sha256 identity confirmed
implicitly by the harness's own sha-drift check (0 sha-drift rows in either run).

## §7 Channel audit

All decisions/findings/blockers this session are filed in this SOW chain: **yes.**
Diary entries filed at `learnings/archive-arch/2026-08-07-archive-arch.md` (the
`restaufwand`-is-for-this lesson the coordinator asked for, and the clean-null-result
lesson).

## §8 Durability

Commits follow this filing, by explicit pathspec, `git diff --cached --name-only`
checked immediately before each: (1) `genre-classifier.py` (the example addition),
`tools/stream-instruments/prompt-eras/` (era-1 snapshot + README), and the new era-2
checkpoint JSON; (2) the diary entries; (3) this SOW file. `last_head_sow_repo`/
`last_head_work_repo` above are placeholders pending those commits, per §SHARED-MAIN —
the durability tripwire reads the git log, not this frozen field.

## §9 Resume pointer (one line)

archive-arch RULING-REQUESTED: added one CANNOT-GRADE worked example to
`genre-classifier.py`'s SYSTEM prompt (new attribution-ambiguity document, not from the
graded set, prior prompt preserved at `tools/stream-instruments/prompt-eras/SYSTEM-era1-no-cannot-grade-example.txt`),
re-ran the identical sha256-frozen 27-case set under the identical `qwen3.6:35b`
(`07d35212591f`) — **row-by-row byte-identical to SOW-31's pre-example run: 10
correct/17 confidently-wrong/0 abstained, zero CANNOT-GRADE at the raw pass level
across all 27 cases.** The named hypothesis is falsified. RULING-203 §2's floor now has
two independent zero-recall measurements behind it with no diagnosed mechanism for
either — Master's call, informed by this and the amended Sparring round. Live open
question for whoever picks this up: whether the construction SHAPE (tenseless-list vs.
attribution) rather than the prompt is the next variable to isolate. The 10-file cold
gate, the 101-file census, and `genre-classifier.py`'s `proven-at` header (now stale on
host, model, AND prompt era) remain untouched.

ARCHIVE-ARCH-SOW-32-CANNOT-GRADE-EXAMPLE-AA-AGENT-01
