# SOW — Phase LS · LLM-as-Language-Server (Intent Authoring) — Master Implementation Guide (Rev L)

**Status:** 🟢 Architecture + as-built unchanged from Rev K (LS-00→LS-08 shipped; LS-09a/b shipped+committed+green; LS-09c scoped; LS-10 rescoped as the authoring ledger). **Rev L is an enforcement revision:** it carries Rev K's design verbatim and adds the five guards that keep it right once three other Claudes are implementing against it. Four close real gaps in the ledger schema and the build boundary; one escalates the explicit-path-commit doctrine to attach its origin incident. No architecture changes; no code ships in Rev L.

**Supersedes:** Rev K. **Carries forward verbatim** the entire vision and the §Y authoring-ledger design. Rev L **amends Y.1** (two schema constraints), **Y.3 + Y.5** (the trust query's review-dependency), **Y.4** (the build-graph guard), **Y.7** (the vector forcing-function), and **§X/§W** (the deleted test as the doctrine's worked example).

**Governing doctrine (unchanged):** *search proposes; the freeze line ratifies; lowering is deterministic.* Rev L's through-line: **enforce structurally what Rev K stated as intent** — the schema, not anyone's discipline, is what keeps the loop learning from reality instead of from the model's story about reality.

---

## Y.1 (amended) — the record, with two structural constraints

The per-cycle record gains a `reviewed[]` field and a `humanNote` field, and two hard rules govern what may enter which array:

```jsonc
{
  "cycleId":   "923-2026-06-14T…",
  "ts":        "2026-06-14T…Z",
  "briefPath": "briefs/923-…md",  "briefHash": "sha256:…",
  "suggesterVersion": "…",
  "episodeId": "923",
  "generated": { /* raw labels/Moment the suggester emitted */ },

  "rejected": [
    { "stage": "compile", "code": "E234", "field": "cast",
      "message": "<copied BYTE-FOR-BYTE from the compiler's emitted diagnostic>" }
  ],
  "reviewed":    [ "cast", "emphasis", "register" ],   // fields surfaced for review at the gate
  "outcome":     "corrected",                          // or "accepted"
  "corrections": [ { "field": "emphasis", "from": "high", "to": null, "note": "…" } ],

  "humanNote":   "optional free text; queries #1 and #4 MUST NOT read this"
}
```

**Constraint R1 — the rejection array is engine-ground-truth; no generator narration, ever.** `rejected[].code` and `rejected[].message` are copied **verbatim** from the compiler's emitted diagnostic. **No model-generated text may enter the `rejected` array** — not a paraphrase, not an enrichment, not a "the E-code is too terse so I added a gloss." The hallucinated-memory trap (§7.2 of the memory research) does not announce itself; it creeps in the day someone finds `E234` unfriendly and "helps." The two queries that read `rejected[]` — trust (#1) and lock-split (#4) — are the ones that drive **freeze-line moves and department splits**, so they must stand on the adversary's literal verdict. If a human gloss is genuinely wanted, it goes in `humanNote`, which **queries #1 and #4 never read.** The schema should make polluting `rejected[]` with generator prose structurally hard, not a thing everyone has to remember not to do. *This is the single most important guard in Rev L: the day a model gloss leaks into `rejected[]` is the day the loop starts learning from fiction.*

**Constraint R2 — review is not silence; the schema must distinguish them.** A field ends up uncorrected two ways: the human **looked at it and approved** it, or the human **never engaged with it** (it wasn't salient; they rubber-stamped the freeze). These are not the same signal, and reading silence as endorsement accumulates false confidence (the §7.3 self-amplifying-drift risk in its most mundane form — a *non-review* recorded as an approval). So `corrections[]` is **human-ground-truth** (what the human changed) and `reviewed[]` is **the review record** (which fields were actually surfaced to the human at the gate). A field counts toward a trust run **only if it is in `reviewed[]` and not in `corrections[]`.** A field absent from `reviewed[]` is *neither* evidence for nor against trust — it was not judged. `reviewed[]` is populated by whatever **review surface** is live (Y.3-#1 below); until one is, `reviewed[]` is empty and **no trust accrues for any field** — the honest, conservative default.

---

## Y.3 (amended) — query #1 reads only reviewed fields; the dependency named

Query #1 (trust / the §S freeze-line-move gate) is restated:

> *"Has field F been **surfaced-and-accepted-without-correction** — i.e. `F ∈ reviewed[] AND F ∉ corrections[]` — across the last N consecutive cycles spanning ≥ M distinct characters?"*

The added clause `F ∈ reviewed[]` is load-bearing: it ties query #1's validity to **a review surface actually running.** Without one, `reviewed[]` is empty, the query returns false for every field, and nothing moves below the freeze line — which is correct, because absent a review surface the ledger cannot tell approval from inattention.

**The dependency is on *a* review surface, not on full §R editorial coalescence.** The minimal surface — **a per-field generated-vs-frozen diff shown to the human at the freeze gate** ("emphasis: model proposed `high`; rendered `md`; you kept it — confirm?") — populates `reviewed[]` honestly and is **much lighter than §R** (which adds the narrated diff-against-brief and the generated explanation). The minimal surface ships with LS-10 (it is part of the write path: surfacing a field at the gate is what *records* it into `reviewed[]`); full §R editorial (query #3, LV-2) is a *richer* surface that improves review quality but is **not a prerequisite for the trust gate to be honest.** This decouples the emphasis flip (LS-10b) from LV-2 while preserving the guarantee: the trust gate is only ever as trustworthy as the review surface that fed it, and an empty `reviewed[]` yields no false confidence.

## Y.5 (amended) — the threshold, with the review-surface floor

The human-set threshold (N, M) stands as the acceptance floor. Rev L adds: the floor is only *measured against reviewed fields* (Y.3 R2). So the bootstrap is doubly conservative — early on, both "the human corrects everything" (corrections present) *and* "no review surface is live yet" (`reviewed[]` empty) keep every field above the freeze line. A field earns its move only when a review surface has been **surfacing** it and the human has **stopped correcting** it, across the N/M window. That is exactly the Pixar bar: the director must have *seen* the cut and *not asked for a fix*, N times running — silence from someone who never watched does not count.

---

## Y.4 (amended) — the ledger must not perturb the build graph

Rev K pinned the ledger to the **search side** so `compile()` never reads it. Rev L closes the adjacent leak: even un-read, a ledger file *under* `content/` can be swept into a **content-collection glob** by `content:gen`, changing the collection/document counts — not a `compile()` determinism break, but a **build determinism break**, the "green but the document count silently changed" surprise this project keeps getting bitten by (and the same `content-collections.ts` sentinel the installer keys its repo-root detection off).

Two guards, both required:

1. **Location.** The ledger lives **outside `content/` entirely** (e.g. repo-root `authoring-ledger/*.jsonl` or `.sa-authoring-ledger/`), so it is *structurally* unsweepable by any content glob. If co-location under `content/` is ever argued for, it is permitted **only** with an explicit glob exclusion — but outside-`content/` is the default precisely because exclusions rot.
2. **Verification.** LS-10a's smoke test **asserts the collection/document sentinel is unchanged after a ledger write** (write a cycle record → re-run the collection count → assert identical). Belt-and-suspenders: even outside `content/`, prove the build graph is unperturbed.

---

## Y.7 (amended) — the vector forcing-function is associativity, not scale

Rev K's deferral table deferred vectors behind a *scale* forcing-function ("ledger grows past trivial scan"). That bundles two different triggers and names the wrong one as primary. The real near-term trigger is **associativity**, and it fires at LV-1, not at some far-off scale horizon:

| Deferred (SOTA) | What it would add | Corrected forcing function |
|---|---|---|
| **Vector retrieval** (Mem0 / LanceDB) over the ledger | Associative "find prior cycles *like this brief*" for query #2 | **Query #2 (loop feedback) is live (LV-1) AND structured/metadata matching on brief features measurably fails to retrieve relevant priors.** The brief is unstructured NL, so "is this brief like one where the human corrected emphasis?" is the one genuinely *similarity* read in the design. Until LV-1 exists, query #2 does not exist — so there is **nothing to reach LanceDB for now.** When LV-1 is built, the implementer **measures structured/metadata match first** (brief features, beat counts, register spread) and reaches for embeddings **only when that measurably misses.** |

(The other deferrals — temporal/graph, reflection-LLM/sleep-time, stored procedural — keep their Rev K forcing functions, all still years out.)

---

## X / W (amended) — the deleted test is the doctrine's origin incident

Rev K moved the `characterBand.test.ts` deletion from "cosmetic" to "confirm-before-proceeding." Rev L finishes the job: it is the **explicit-path-commit doctrine's founding incident**, and it is written up as such in §W, not left as a loose end.

**What it was:** a `git add -A` swept a **coverage-removing change** — the deletion of `packages/comic-episodes/tests/characterBand.test.ts` — into commit `00e1a558`, **labeled for unrelated work** ("LS-09b: register vocabulary guard"), discovered only because someone read `git status` line by line. The risk was never that the deletion was wrong (it may have been a correct part of the scene-engine track). The risk is the **mechanism**: a test vanished from history with **no decision record**, under a label that **actively hides it.**

**Doctrine note (§W), with the scar attached:**
> *Commit cuts with explicit paths, never `git add -A`. Origin incident: commit `00e1a558`, labeled "register vocabulary guard" (LS-09b), silently swept in two `actions.json` edits, an `EnvironmentDispatcher` change, and the **deletion of `characterBand.test.ts`** — a test removed from coverage under a label that mentions none of it, because the shared `.sa-applied-tarballs.log` left unrelated tracks uncommitted in the working tree at commit time. This is why cuts commit with explicit paths: so a coverage-removing change cannot enter history without a decision record naming it. A doctrine with its origin incident attached gets followed; an abstract rule gets forgotten by the third sibling Claude.*

**Open action (operator):** confirm the deletion was intentional (yes/no). If **no**, restore `characterBand.test.ts` in its **own** commit. Either way, the §W note stands as the worked example.

---

*Rev L changes no architecture — Rev K got the hard part right, and the five-gate posture, the authoring-ledger reframe, and the Pixar-bar-not-answer-key resolution all hold. What Rev L adds is enforcement where Rev K stated intent: the schema now structurally rejects generator narration in the rejection records (R1) and refuses to read silence as endorsement (R2); the trust query is honest about its dependency on a review surface, while staying decoupled from full editorial so the emphasis flip need not wait for LV-2; the vector forcing-function names associativity-at-LV-1 rather than far-off scale, so no one reaches for LanceDB before query #2 even exists; the ledger is pinned outside the content glob with a sentinel smoke-test so a search-side artifact cannot perturb a deterministic build; and the deleted test becomes the explicit-path-commit doctrine's worked example instead of a loose end. The one that matters most is R1: the day a model gloss leaks into the `rejected` array is the day the loop learns from fiction, and the schema is the only thing that can prevent it structurally rather than by everyone remembering to be careful. The next build is LS-10a — the ledger schema (R1 + R2), the write path (including the minimal freeze-gate review surface that populates `reviewed[]`), and the sentinel smoke-test — in `@sa/narrative-author`, sandbox-gateable, with the trust query specified for LS-10b.*
