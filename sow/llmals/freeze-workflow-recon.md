# Freeze-workflow recon — findings (LS-10, pre-review-surface)

Master Claude's reframe was right, and the tree-read makes it concrete: the next cut is **not** the diff function. This memo records what the bytes say, why the diff is inert today, what the review surface must therefore do, the recon still owed on the full tree, and two folded items (the `stage` grep, the `charactersOf` purity pin).

## 1. What the freeze loop actually persists (sandbox-reachable, strong)

`brief-to-episode.ts` is the loop. The chain is:

```
brief (## Story)  ->  suggestLabels  ->  LabelledBeat[]  ->  stageBeats  ->  emitMoments  ->  episode.md (```yaml moments block)
```

Three findings, each load-bearing:

- **The episode persists the LOWERED MOMENTS, not the labels.** `briefToEpisode` calls `emitMoments(stageBeats(labels))` and writes the moments block into the episode `.md`. The `LabelledBeat[]` are an **intermediate** — produced, consumed by `stageBeats`/`emitMoments`, then **discarded**. They are not written to the episode file or any sidecar.
- **The freeze gate is "human edits the episode `.md` + commits" (the git diff).** The episode's own provenance block says it: *"the fenced moments block… is the suggester's proposal… a human FROZE it by committing."* So the surface the human interacts with at freeze is the **moments YAML + the `## Story` narration** — the lowered form, plus the prose.
- **`emphasis` is SUPPRESSED from the emitted moments (LS-09a).** `emit.ts` confirms it: the emphasis label is dropped from the block, to return only after LS-10's gate. So the field the trust gate is *about* is **not even visible** in what the human reviews.

## 2. The consequence — the emphasis loop has a chicken-and-egg the current workflow can't break

Put the three findings together against the trust query (LS-10b):

> emphasis is suppressed from the moments → the human never sees emphasis at the freeze gate → `reviewed[]` never contains `emphasis` → the trust query's clean run for emphasis is always 0 → `earned` is always false → emphasis stays suppressed.

The loop **cannot close** under the freeze workflow the sandbox shows, and not for lack of a diff function — for lack of a **surface that shows the human the labels (including the suppressed ones) for review**. A generated-vs-frozen diff over the *moments* can't help, for two compounding reasons: (a) Master Claude's general point — a diff sees what *changed*, never what was *shown-and-approved-unchanged*, so it can't produce `reviewed[]`; and (b) the specific one — emphasis isn't in the moments at all, so a moments diff is blind to it by construction.

This is the ledger's own discipline applied symmetrically: the emphasis-flip is correctly deferred because trust can't be earned yet; the **diff function must be deferred for the same reason one layer up** — it would produce a `reviewed[]` that cannot be honestly populated until the surface exists. Building it now is inert-ahead-of-forcing-function.

## 3. Master Claude's label-vs-YAML question, answered with bytes

**It must be label-level, and YAML-only-today is a finding, not a build instruction** — exactly as Master Claude framed it. The human is ratifying **intent** ("did the model label this beat's emphasis right?"), and the ledger records **intent-level** corrections (`emphasis: high → null`), not moments diffs (`size: md emitted correctly?`). The moments are a lowering artifact, below the freeze line in spirit; diffing them and parsing back to labels would couple the review surface to the lowered shape. So the diff's input contract is `LabelledBeat[]` (generated) vs `LabelledBeat[]` (human-corrected) — **but that corrected-labels representation does not exist in the current workflow**, because the human edits moments and the labels are discarded. So the diff isn't buildable as label-level *until the surface persists corrected labels*. The surface is the gate.

## 4. What the review surface must do (requirements for the operator-lane cut)

Derived from the findings, so the operator/architect has a precise target. The surface (a freeze-step change) must:

1. **Surface the generated labels — including fields suppressed from the moments (emphasis).** The human reviews intent, not lowered YAML. This is the piece that breaks the chicken-and-egg.
2. **Record `reviewed[]` = the fields actually shown** (R2 — silence ≠ approval; a diff cannot supply this).
3. **Record `corrections[]` = the human's intent-level edits** (the deltas between generated labels and corrected labels).
4. **Persist enough to append one ledger cycle** at freeze: `generated` (the labels), `reviewed`, `corrections` → `appendCycleRecord` (already shipped, LS-10a).

The **LS-lane core** of #3 is the label-level diff `(generatedLabels, correctedLabels) -> corrections[]` — pure, buildable, and a clean cut **once #1/#2 give it a corrected-labels representation and a reviewed-set to attach to**. Until then it is the easy half with no honest denominator, so it waits.

## 5. Recon still owed — on the FULL tree (beyond the sandbox)

The sandbox shows the `@sa/narrative-author` half. The operator's full freeze workflow (the `make` targets, the `content/episodes` acceptance step, `make verify-full` / `make episode-midpoints`) is not reachable here. Before designing the surface, look at:

- **How does a human freeze an episode today, step by step?** Is it purely "edit the moments `.md` and commit," or is there any step that surfaces labels/intent for review?
- **Is there any persisted label-level artifact** (a sidecar, a `--emit-labels` mode) anywhere in the full loop, or are labels always discarded as in the sandbox?
- **Where would a label-level review surface attach** — a new `make` target between suggest and freeze? An interactive review step? This is the operator/architect's design call, informed by the above.

The sandbox finding (labels discarded, moments-only, emphasis suppressed) is strong but is about one package; the full-tree look either confirms "no label surface exists, build one" or reveals a surface the sandbox can't see.

## 6. Folded: the `stage`-emitter grep (one tree-read, two recons)

While in the tree: the reachable emitter is `intent/src/validate.ts`, which emits issue **kinds** — `unknown-register`, `beat-id-mismatch`, `unknown-beat` — that the **compiler** maps to E-codes (`unknown-register → E209`; `unknown-beat → a new E234–E239`). So:

- One stage = the **intent validate pass** (emits lowercase kinds).
- Other stages = the **compiler** (cross-validate → E209; compile → E234+) — **still not reachable from the sandbox.**

So the `stage` enum **still cannot be closed** from here — confirming the v1 "string pending derivation" choice was right, and the `code` field must keep accepting both lowercase kinds and E-codes (the relaxed pattern). The full-tree grep for the compiler's emitter/stage set is still owed, and it folds into the same freeze-workflow tree-read (you're already looking at where diagnostics surface).

## 7. Folded: the `charactersOf` purity pin (trust query contract)

Ratified `charactersOf` as the opacity boundary defending itself — with one contract clause to pin while fresh: **the injected extractor must be pure and deterministic over the cycle record — no I/O, no clock, no environment.** An injected function is a determinism surface (the `createRng(undefined)` risk one layer up); a non-pure extractor would make the M-guard's verdict vary by caller, and the trust gate's `earned` would stop being reproducible. This is a one-line strengthening to the `trustQuery` doc comment, to ship with whatever cut next touches the ledger (not worth re-shipping 10b alone).

## 8. Banked (no schema change, regardless of how the recon lands)

The granularity question resolves without a schema move: per-cycle/field corrections work, beat context goes in the correction `note`, and both the trust query and the lock-split detector are field-granular — no beat-id field needed. The schema doesn't move whether the surface lands as labels-in-a-make-target or labels-in-an-interactive-step.

---

**Net:** the freeze workflow today is moments-level with labels discarded and emphasis suppressed from the surface, so `reviewed[]` cannot be honestly populated and the trust gate cannot fire — confirming, with bytes, that the **review surface is the gate, not the diff**. The diff function is deferred (inert until the surface yields corrected labels), symmetric with the emphasis-flip deferral. The next move is the operator-lane review surface, which needs the full-tree freeze-workflow recon in §5 (and that same tree-read closes the `stage`-emitter grep). The label-level instinct is proven, not assumed.
