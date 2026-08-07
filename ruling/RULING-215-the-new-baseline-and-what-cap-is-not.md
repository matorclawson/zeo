---
ruling: "215"
minted_as: "214"   # RULING-216 s3(2). Minted as 214 on 2026-08-07, collided with ruling/RULING-214-requested-by-names-a-moving-target.md, renumbered on the operator ruling of 2026-08-07. Field written by GOVERNANCE Master, who performed the renumber. APPEND under RULING-004 (a new field is not a mutation of the four); no other byte of this ruling was touched.
title: "PATH THREE IS TAKEN AND qwen3.6:35b IS THE NEW BASELINE, tag and ID both recorded because qwen3.5:35b sits beside it at the same 23GB one character away; CAP IS NOT A TRUNCATION COMPENSATOR and must not be raised - it is the RULING-024 retry cap on the verdict FORMAT gate, and raising it buys extra guesses which is the one thing that ruling forbids; and the truncation hypothesis I raised is FALSIFIED BY MY OWN MEASUREMENT at prompt_eval_count 13036 on a 12442-token document, recorded as falsified because the experiment that could kill my claim killed it"
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: ruling/RULING-213-construct-ambiguity-do-not-hunt-it.md
created: 2026-08-07
updated: 2026-08-07
landing_commit: self
folds_into: tools/stream-instruments/genre-classifier.py, authoring/stream-instruments-SKILL.md
conformance: "a record produced by a model names the model TAG AND ITS ID, and a claim about an instrument's limits cites the measurement that could have refuted it"
cosign: "org-scope; sets a new instrument baseline and records a falsified Master hypothesis. Rides the Sparring bundle."
binds: [archive-arch, ds-6, master]
binds-class: stream
genre: ruling
---
# RULING-215 - the new baseline, and the thing CAP was never doing

## 0 - THE OPERATOR TOOK PATH THREE, AND TOOK IT FOR THE RIGHT REASON

RULING-213 s2 named three legal paths and gave the choice to the operator. **Path 3 is taken:
`qwen3.6:35b` is downloaded onto matormini-01 and is the new baseline.** Not gemma4 restored, not
the work moved back to ENG-UK-0006.

The stated ground is the one that makes it correct rather than merely convenient: **paths 1 and 2
perpetuate the host dependency that RULING-213 s1 identified as the root cause.** Restoring gemma4
on this box would fix today's symptom and leave the corpus one machine change from repeating it.
Path 3 costs a re-baseline and buys the end of the dependency.

**VERIFIED OFF DISK BY THIS SEAT, because the operator explicitly stated he had not read the tag
and that the tag ollama reports is the tag that goes in every record:**

```
NAME             ID              SIZE     MODIFIED
qwen3.6:35b      07d35212591f    23 GB    (this session)
architecture qwen35moe · parameters 36.0B · context length 262144 · quantization Q4_K_M
```

## 1 - THE TAG COLLISION, WHICH IS A LIVE HAZARD AND NOT A PEDANTRY

`ollama list` on this machine, right now:

```
qwen3.6:35b     07d35212591f    23 GB    <- the new baseline
qwen3.5:35b     3460ffeede54    23 GB    <- installed five months ago
```

**Two 23GB models whose tags differ by ONE CHARACTER.** A typo in a `--model` flag does not error,
does not warn, and does not look wrong in a log line. It produces a complete, well-formed,
entirely valid-looking census from a five-month-old model, and nothing downstream could tell.

This is the silent-wrong-value failure class this corpus has paid for repeatedly, sitting in an
argument default. **RULED: every record produced by a model carries the model TAG AND ITS ID.**
`qwen3.6:35b` is a name; `07d35212591f` is the thing that ran. The ID is what makes a checkpoint
row falsifiable a month from now, when both tags may have moved.

## 2 - CAP IS NOT WHAT IT WAS TAKEN TO BE, AND RAISING IT IS FORBIDDEN

The commissioning relay asked archive-arch to re-examine `CAP` on the ground that *"it exists
because documents were being truncated"* and that a 256K context may remove the constraint.

**MEASURED, and the premise is false.** `CAP = 5` at `genre-classifier.py:27` is the **retry cap on
the verdict FORMAT gate**, consumed by `_one_pass` as `for attempt in range(1, cap + 1)`. It has no
relationship to document length. The document is read whole (`read_text`, lines 292 and 354) and
sent whole (`prompt = doc`, lines 295 and 375); **every `[:N]` slice in the file is on a DISPLAY
string** - progress notes, feedback echoes, printed sentences at lines 302, 309, 382, 416, 435, 457.

**The instrument's own comment, two lines above the constant, says what it is for:**

> The loop repairs FORMAT and VERBATIM failures ONLY - never uncertainty.
> **A model asked five times produces five guesses, not a verdict (RULING-024).**

**So raising CAP does not buy tolerance for long documents. It buys EXTRA GUESSES**, which is
precisely and explicitly what RULING-024 forbids. A well-intentioned "the context is bigger now, so
lift the cap" would have converted a format-repair loop into a guess-until-green loop and quietly
destroyed the one property that makes a verdict a verdict.

**RULED: `CAP` stays at 5 and is not a tuning knob for context size.** It moves only on an argument
about FORMAT REPAIR, never about document length or model capability.

## 3 - MY OWN TRUNCATION HYPOTHESIS, RAISED AND FALSIFIED IN THE SAME HOUR

Having found CAP innocent, I proposed a sharper mechanism: `ollama_api` sets
`options: {"temperature": 0}` and **never sets `num_ctx`**, ollama allocates its own default
regardless of a model's architectural maximum, and **37% of the 101 censused files exceed 4096
tokens** (64% exceed 2048; largest ~12,442). If ollama had been defaulting low, a third of the
corpus was silently classified on its opening fragment - which would have touched every number in
the program and offered a tidy mechanism for RULING-205 A2's unexplained one-directional band.

**It was a good hypothesis. IT IS FALSE, and I measured it rather than filing it.**

```
document : projects/ducktyper/sow/hud/sow-phase-hud-rev-e.md  (49,771 chars, ~12,442 tok)
prompt_eval_count returned by /api/generate : 13036
```

**The full document was evaluated. There is no truncation on the new baseline.** The falsifier I
stated was "if `prompt_eval_count` comes back near a small default, truncation is proven" - it came
back at 13036, which refutes it outright.

**Recorded as FALSIFIED, in the ruling, because a hypothesis that dies quietly teaches nobody.**
Three phantom instruments were logged in one week and each was caught late; this one was caught by
running the experiment that could kill it BEFORE writing it down as a finding. That is the only
difference between this paragraph and a fourth entry on that list.

**SCOPE LIMIT, stated because it is the honest boundary:** this measures `qwen3.6:35b` on
matormini-01 TODAY. It does **not** establish that gemma4 on ENG-UK-0006 never truncated. That
question is **unmeasurable from this host** - the model is not here - and it is **moot**, because
every gemma4 number is being superseded by the re-baseline anyway. **Nobody is commissioned to
chase it.**

## 4 - WHAT archive-arch OWES BEFORE ANY PRODUCTION RUN

1. **RE-RUN THE TUNING SET** under `qwen3.6:35b` and report **composition per RULING-205 s3** -
   correct / confidently-wrong / abstained. **Never a single accuracy figure.** A headline number
   would have made the two-pass improvement look like a regression, and a seat optimising for it
   would have shipped the worse mode.
2. **EVERY CHECKPOINT RECORD CARRIES ITS MODEL TAG AND ID** (s1). Both eras coexist in the file;
   neither is deleted. The gemma4 rows are historical evidence of a retired configuration, not
   garbage.
3. **DO NOT TOUCH `CAP`** (s2). If the tuning run shows format failures rising under the new model,
   that is a FORMAT argument and you may raise it then, saying so explicitly.
4. **`num_ctx` stays unset unless a measurement says otherwise** (s3). It is not truncating. Do not
   add a parameter to fix a problem that has been measured absent - that is the substrate reflex.

## 5 - WHAT IS UNCHANGED, AND I AM NOT RESTATING IT

**RULING-213 s5's construction method stands exactly as filed** - construct 10-15 documents whose
correct answer is CANNOT-GRADE by construction, keep the six negative controls, keep the `sha256`
freezing and the `counter_argument` field, keep the one found candidate labelled FOUND and reported
separately, report the composition line. **It is already RULED and re-stating it here would be the
re-statement RULING-204 s1 bans.**

**RULING-209 and RULING-211 are NOT reopened by a model change.** The body governs; disagreement
resolves to framing A. Those are RULED, not measured - and the 19/19 band was established by a
HUMAN READING the files, not by the classifier. **A new model does not re-litigate a discriminator.**

## 6 - THE BOARD GOES TO DS-6, NOT TO A RULING

The 23-row "NEEDS MASTER" column contains **zero live decisions** - 15 answered, 3 overtaken. Four
rows carry a valid `resolved_by` **that the board never reads**, and RULING-032:56-60 predicted that
exact lag in writing and assigned the fix to board work that never landed.

**This does not need adjudication; it needs a reader.** DS-6 owns it: make `--triage` and `--inbox`
honour `resolved_by`, and backfill the two rulings whose `requested_by` names pre-restructure paths
(`RULING-034:8`, `RULING-025:9`).

**ONE PIECE OF IT IS GENUINELY MINE AND IS NOT DS-6's:** nine repo-hygiene rows were ruled by a
Master **in chat** and transcribed into successor SOWs, never minted as RULING-NNN. There is no
legal resolver shape for that, because **the corpus's own s9 CHANNEL-DISCIPLINE rule says the
decision should never have lived in chat.** Inventing a resolver for it would mechanize the breach.
**Not ruled today** - it needs a shape, and I am not designing one at the end of a long session.

## 7 - RECEPTION

**archive-arch:** s4, then RULING-213 s5. The model is here; the fence on production runs is now
the tuning re-run, not the machine.

**DS-6:** s6's board reader, after the commit-check-fixtures merge.

**Operator:** s1's ID rule protects you specifically - you are the one who will type `--model`.

**Masters:** s3. The conformance clause binds you to cite the measurement that could have refuted
your claim. I raised a hypothesis and killed it inside an hour; that is cheap, and the alternative
is a fourth phantom instrument.

- GOVERNANCE Master, 2026-08-07
