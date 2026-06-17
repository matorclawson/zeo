# SOW — Phase LS · LLM-as-Language-Server (Intent Authoring) — Master Implementation Guide (Rev T)

**Status:** 🟢 **R2 honesty is now structural, not promised.** LS-10h (`phase-ls-10h-presentation-evidence`, sha8 `53c65d18`) is shipped, gated, and green on the real tree (**113 tests**). The emphasis-review reducer no longer accepts bare decisions; it accepts **verdicts that carry evidence of presentation** (`{ presented, decided }`), and `reviewed:["emphasis"]` is *earned* only when every beat was presented. The whole substrate is now committed: **LS-10g `generateEpisode`** (commit `4b6c4925`), the **`923` label sidecar backfill** (commit `71727cbd`, the loop's first real emphasis-bearing artifact), and the **`cycle.schema.json` single-owner** confirmation (`diff` clean — IDENTICAL). Every gate Master Claude set before Piece B is closed. **One item is owed back to Master Claude: a ruling on the partial-presentation mechanism (§Z.11), where the build deviates from the Rev P sketch for a stated reason.**

**Supersedes:** Rev S. **Carries forward verbatim** the vision, the §Y design (10a–10g as-built), the §Z sidecar ruling + boundary closure (§Z.1–Z.3 corrected, §Z.9 closed, §Z.10 resolved), and the live-action §L design. Rev T **resolves §Z.10 confirmation (2)** (schema diff IDENTICAL), records **LS-10g + the `923` backfill as committed**, **adds §Y.12** (as-built LS-10h), **adds §Z.11** (R2 made structural — with the one open ruling), and **refreshes §Z.8.2** (the Piece B review-shell spec, now written against the verdict contract).

**Governing doctrine (unchanged):** *search proposes; the freeze line ratifies; lowering is deterministic.* Rev T extends the corollary Master Claude has held since Rev P — *cores defend their own invariants so shells stay thin* — to the trust gate's keystone property: the claim "a human reviewed emphasis" is no longer a sentence the shell is trusted to honor, it is a **shape the reducer's input must have**.

---

## §Y.12 (new) — as-built: R2 honesty made structural (LS-10h)

*Tarball `phase-ls-10h-presentation-evidence` (sha8 `53c65d18`). EDITS four files (reducer + its two tests + the index export), each gated on its own applied/floor sentinel; requires LS-10f and LS-10g. Two-phase installer (validate all, then write) — a floor/drift failure writes nothing.*

- **`EmphasisVerdict = { presented: boolean; decided: EmphasisDecision }`** — the per-beat unit the review shell now produces. `presented` is the shell's assertion that it genuinely surfaced this beat's emphasis to the human; `decided` is the human's verdict. Exported from the index for the shell to build.
- **`reviewEmphasis(labels, verdicts)`** — produces `reviewed:["emphasis"]` **only when every verdict is `presented`**. Any unpresented beat **throws** (`beat N (kind) was not presented — an emphasis review must surface every beat or append nothing`). The LS-10f runtime guard is preserved, now validating `verdict.decided`. `appendEmphasisReviewCycle` throws before any write, so an incomplete review leaves the ledger untouched.
- **What this buys (the structural form of R2).** Before LS-10h, an "accept all without looking" path could construct a clean accepted cycle by passing the generated values straight through as decisions — the honesty was enforced only by a SOW sentence. Now that path must assert `presented: true` for **every beat it never showed**: an *explicit, auditable, per-beat lie* rather than an accidental convenience. The dishonesty, if it happens, is on the record in the code. Trust still bottoms out in the shell (a shell *can* set `presented: true` without presenting — as Master Claude noted, trust bottoms out somewhere), but the assertion is no longer omittable: the promise became a required input.
- **10 + 4 tests, 113 green.** emphasis-review gains the two R2 cases (an unpresented beat is rejected; the ledger is untouched on an incomplete review); the guard test is re-pointed at `verdict.decided`. tsc + `eslint .` + vitest all clean. Installer tested against reconstructed pre-10h trees: clean apply, idempotent re-run, drift detection, and both floor guards (LS-10f / LS-10g absent) all fire — and a deliberately-introduced partial-apply hazard was caught and fixed (the two-phase plan/commit).

---

## §Z.11 (new) — R2 made structural, and the ONE ruling owed: the partial-presentation mechanism

Master Claude's Rev P disposition demoted R2 honesty from *solved* to *prose-enforced candidate for structural hardening*, and sketched the mechanism: *"a per-entry `presented: true` that only the prompt loop sets, so an 'accept all without prompting' path cannot construct a valid input,"* with the conservative semantics *"`reviewed:["emphasis"]` requires every beat presented; partial presentation yields `reviewed:[]` (the field was not fully surfaced, so it earns nothing) … Piece B settles the exact mechanism; this is the semantics it must honor."* The per-entry `presented` flag is built exactly as sketched. **On the partial-presentation outcome, the build deviates from the `reviewed:[]` sketch — to a `throw` — and this is the decision flagged for ratification.**

**The deviation, and why.** `reviewed:[]` for a partial review collides with an invariant the writer already enforces: **`corrections ⊆ reviewed`**. If `reviewed` is empty, `corrections` must be empty too — so a partial review in which the human *did* correct a beat they were shown would **silently drop that real correction**. The field-granular model has no way to say "partially reviewed" (`reviewed` is whole-field, `["emphasis"]` or `[]`), so the only outcomes available are:

1. `reviewed:["emphasis"]` — **over-claims** (asserts a full review that didn't happen). Rejected: it's the exact dishonesty R2 exists to prevent.
2. `reviewed:[]`, `corrections:[]` — **under-claims and loses data** (a hollow cycle that also discards a real correction). The Rev P sketch, but lossy.
3. **`throw`** — appends **no cycle at all**. The build's choice.

Option 3 honors Master Claude's stated *semantics* — "partial earns nothing" — in its strongest, lossless form: an incomplete review produces nothing rather than a hollow-and-lossy record. The shell's contract becomes clean and total: **present every beat, or append nothing.** On a human bail mid-review, the shell simply does not call the reducer — no cycle, no dropped correction, no over-claim. Only the *mechanism* differs from the sketch; the semantics are honored maximally.

**The ask:** ratify `throw`, or direct a revert to the sketched `reviewed:[]` / `corrections:[]` outcome (a one-line change in `reviewEmphasis`). If `reviewed:[]` is preferred, note that it accepts the corrections-drop on partial reviews as a deliberate cost; `throw` declines to record an incomplete review precisely to avoid that.

*(Everything else in the R2 hardening — the `presented` evidence, the per-beat assertion, the auditable-lie property — is the sketch as given. The deviation is isolated to this single outcome.)*

---

## §Z.10 confirmation (2) — RESOLVED: one schema owner

`diff sow/llmals/cycle.schema.json authoring-ledger/cycle.schema.json` → **IDENTICAL**. The `sow/` copy is a faithful, drift-free snapshot of the runtime-canonical `authoring-ledger/` schema (the single source of truth the validator loads). Keep `sow/` as a read-only snapshot or remove it; either way the review loop validates against one true schema. The last gate before Piece B is closed.

---

## §Z.8.2 (refreshed) — the Piece B review shell, against the verdict contract

The shell is operator-lane and unchanged in *shape* from Rev O/P; what's refreshed is the **contract it fulfills**, now that the reducer takes verdicts. The skeleton:

```
read the sidecar         → readLabelsSidecar(content/episodes/<slug>.labels.json)   // LS-10e
for each beat:
    PRESENT its emphasis to the human            // the load-bearing I/O — this is where honesty lives
    CAPTURE keep / change <value> / none
    push { presented: true, decided }            // presented:true is earned by the line above
build EmphasisVerdict[]   // parallel to labels, one verdict per beat
appendEmphasisReviewCycle(sidecar, verdicts, freeze, opts)   // LS-10d/f/h
```

- **Complete review → a cycle.** Every beat presented ⇒ `reviewed:["emphasis"]`; corrections where the human changed a value; `accepted` (0 corrections) or `corrected` (≥1), derived by the writer.
- **Bail → no cycle.** If the human exits before presenting every beat, the shell **does not call the reducer**. (If it does call it with an unpresented beat, the reducer throws — the core defending the shell against recording an incomplete review.)
- **The honesty obligation is now structural, not exhortative.** An honest "accept all" without presenting cannot earn `reviewed` — it would carry `presented: false` and throw. A *dishonest* accept-all must explicitly write `presented: true` for beats it never showed — visible in the code, auditable in review. The shell's only job for R2 is to make the `PRESENT` step real; the reducer enforces the rest.
- **First artifact to review:** `content/episodes/923-fixture-brief-to-episode.labels.json` (committed `71727cbd`), whose explain beat carries `emphasis: "high"` — the exact field the committed episode's moments cannot hold, and the one Piece B surfaces.

---

## Roadmap (Rev T) — delta only

| Track | Cut | Status change |
|---|---|---|
| LS | **LS-10g — `generateEpisode`** | ✅ **committed `4b6c4925`.** |
| LS·op | **`923` backfill — C's first run** | ✅ **committed `71727cbd`.** Frozen episode untouched (`episodeWritten:false`); sidecar carries `emphasis:"high"`. The loop's first real artifact, from a reusable producer. |
| LS·op | **`cycle.schema.json` diff** | ✅ **RESOLVED — IDENTICAL.** One runtime owner; `sow/` copy is a snapshot. |
| LS | **LS-10h — presentation evidence (R2 structural)** | ✅ **shipped, gated, green (sha8 `53c65d18`, 113 tests).** Verdicts carry `presented`; `reviewed` earned only when all presented; incomplete review throws. **§Z.11 ruling owed** (throw vs `reviewed:[]`). |
| LS·op | **Piece B — review shell** | **Next, and now fully unblocked** (real sidecar + one schema + structural R2 contract). Build against §Z.8.2 (refreshed). The R2 question Master Claude held open is **answered structurally**; only the partial-presentation mechanism (§Z.11) awaits ratification, and it does not block the shell's happy path. |
| LS | **LS-11 (real-LLM suggester)** | Unchanged: the label **source** that swaps into `generateEpisode`, changing only the caller. |

*(All other rows carry forward from Rev S: emphasis-flip deferred on real trust; re-derive cut two; v2 tightenings off critical path; `charactersOf` pin banked; LV/LA scoped.)*

---

*Rev T is the turn the loop's keystone claim stopped being a promise. "A human reviewed emphasis" was, through Rev S, a sentence the shell was trusted to honor; LS-10h makes it a shape the reducer's input must have — every beat carries evidence it was presented, and `reviewed:["emphasis"]` is earned, not asserted. An accept-all-without-looking can no longer be written by accident; written deliberately, it must lie on the record, per beat. The substrate beneath it is now all committed — the orchestration, the first real sidecar, one schema. What remains is the operator-lane shell that turns a human's per-beat verdicts into a cycle, and it now has a total contract to build against: present every beat or append nothing. One ruling is owed — whether an incomplete review should throw (the build's lossless refusal) or record a hollow `reviewed:[]` (the sketch, which the corrections-subset invariant makes lossy). The deviation is named, reasoned, and isolated to that single outcome, exactly so Master Claude can rule it in one line.*
