# SOW — Phase LS · LLM-as-Language-Server (Intent Authoring) — Master Implementation Guide (Rev S)

**Status:** 🟢 **Option C is ruled and built: `generateEpisode` (LS-10g), the deterministic generation orchestration that the recon found was missing, is shipped, gated, and green (111 tests, 110 + 1 skip).** Master Claude ruled C *"because it's the only option that respects the freeze line,"* with the precise constraint that **the label-source injection point IS the freeze line** — the orchestration must take a source-blind, already-validated `LabelledBeat[]` and never branch on origin (LS-11 later swaps only the caller, never the orchestration's bytes). Built exactly so. The two pre-build confirmations Master Claude required: **(1) cleared by read** — the canned `923` labels carry emphasis and are byte-pinned to the committed episode (the potential third §Z.3-class finding did **not** materialize); **(2) owed before Piece B** — the duplicate `cycle.schema.json` diff. The `923` backfill (C's first run, which lights up Piece B on a real artifact) is ready and its exact bytes are shown below.

**Supersedes:** Rev R. **Carries forward verbatim** the vision, the §Y design (10a–10f as-built), the §Z sidecar ruling + boundary closure (§Z.1–Z.3 corrected, §Z.9 closed), the §Z.8.2 review-shell spec + R2 structural-hardening question, and the live-action §L design. Rev S **resolves §Z.10** (Option C ruled + built), **adds §Y.11** (as-built LS-10g), records the **freeze-line-as-signature** realization, confirms **§Z.10's confirmation (1)** by read, and carries **confirmation (2)** (schema diff) as owed-before-Piece-B. Roadmap updated.

**Governing doctrine (unchanged):** *search proposes; the freeze line ratifies; lowering is deterministic.* Rev S is the turn where that doctrine became a **type signature**: `generateEpisode(labels: readonly LabelledBeat[], …)` — the model proposes labels above the line, the orchestration lowers them deterministically below it, and the boundary between is the function's input, not a branch inside it.

---

## §Z.10 (RESOLVED) — Option C ruled, and why the ruling shaped the build

Master Claude ruled **Option C** — build the deterministic generation orchestration with the label source as an injected input — and the reason given is load-bearing for *how* it was built: **C is the only option that respects the freeze line.** A bundles the model (`suggestLabels`) into the deterministic cut (couples the two halves the doctrine separates); B one-offs the `923` sidecar the same out-of-band way the episode was made (digs the same hole one fixture deeper); C builds the missing *lowering* half with the model kept in its deferred lane.

The specific consequence Master Claude drew, and the build honors: **the label-source injection point is the freeze line, and it must be a clean seam — a source-blind validated `LabelledBeat[]` in, episode + sidecar out, with no branch on where the labels came from.** The test of the seam: *when LS-11 lands, it changes only the caller that supplies labels; `generateEpisode`'s bytes do not change at all.* Built to pass that test by construction — there is no source parameter, no canned-vs-LLM flag, nothing model-shaped in the orchestration.

---

## §Y.11 (new) — as-built: the generation orchestration (LS-10g)

*Tarball `phase-ls-10g-generate-episode` (sha8 `e07382b7`).*

- **`src/generate-episode.ts`** — `generateEpisode(input) → {episodeOutPath, sidecarOutPath, episodeWritten, sidecarWritten}`. Sequences the shipped deterministic functions — `briefToEpisode → writeEpisodeFile → emitLabels → writeLabelsFile` — over a **source-blind `labels: readonly LabelledBeat[]`** (validation is the label source's job; the orchestration receives validated labels and lowers them). 
- **Freeze-consistency, the detail that makes the `923` backfill work.** Before writing, if the episode exists and is **byte-identical** to what the labels reproduce, it is frozen-and-consistent and left **untouched** (`episodeWritten: false`) — the runtime enforcement of the freeze round-trip the test pins, and what lets `generateEpisode` add a sidecar to an already-committed episode **without clobbering it**. If it exists and **differs**, that is drift between the committed episode and the labels: **fail loud** unless `force`. The sidecar gets the same skip-if-identical / fail-on-drift treatment, so a re-run with unchanged labels is a **no-op (idempotent)**.
- **5 tests** (`test/generate-episode.test.ts`), run against the real `923` brief + committed episode + canned labels: new-episode (both written, sidecar carries emphasis), **the `923` backfill** (committed episode proven byte-unchanged, sidecar written carrying `emphasis: "high"`), idempotent re-run, freeze-drift fails loud, force overwrites. Gated: tsc + `eslint .` + vitest, **111 green** (110 + 1 skip). Installer: sentinel state-machine (requires LS-10e), byte-identical, explicit-path commit line.

---

## §Z.10 confirmation (1) — CLEARED BY READING: the canned `923` labels carry emphasis and are the real source

Master Claude flagged this as the potential **third §Z.3-class finding**: the `923` episode was frozen out-of-band, its moments are emphasis-stripped (`MomentSchema.strict()` has no emphasis field), so the pre-suppression labels *might* have been discarded — in which case C-on-`923` would have no emphasis to put in the sidecar. **The read clears it:**

- `test/fixtures-923-labels.ts` (`CANNED_923`) **carries emphasis** — the explain beat is `{ …, beat: "explain", emphasis: "high", … }`. The pre-suppression intermediate survived the out-of-band freeze, committed as this fixture (because the freeze round-trip test needs it).
- It is the **real source, not a divergent stand-in**: the test's freeze round-trip asserts `briefToEpisode(923 brief, CANNED_923, NOW) === content/episodes/923-…md` **byte-for-byte**, and that assertion runs and passes on the real tree. So `CANNED_923` lowers exactly to the committed episode *and* additionally carries the emphasis the lowering drops — precisely the emphasis-bearing source the backfill needs.

So "the canned labels are in hand" — the load-bearing assumption this option rested on — was **read, not inferred**, and it held. The third §Z.3-class finding did not materialize.

### The exact bytes the backfill writes
`emitLabels(CANNED_923, {episodeId:"923", suggesterVersion:"ls-08-v0"})` → `content/episodes/923-fixture-brief-to-episode.labels.json`:

```json
{
  "schemaVersion": 1,
  "episodeId": "923",
  "suggesterVersion": "ls-08-v0",
  "labels": [
    { "speaker": "profrod",   "text": "Everyone asks which agent framework to start with.",                  "register": "explainer", "beat": "hook",  "cast": ["profrod", "quackster"] },
    { "speaker": "quackster", "text": "All of them. None of them. Pick one and ship something.",             "register": "deadpan",   "beat": "aside", "cast": ["quackster", "profrod"] },
    { "speaker": "profrod",   "text": "He's blunt, but he's right -- the framework matters less than finishing.", "register": "explainer", "beat": "explain", "cast": ["profrod", "quackster"], "emphasis": "high" },
    { "speaker": "profrod",   "text": "Start small. Ship one agent this week. Then iterate.",                "register": "warm-cta",  "beat": "cta",   "cast": ["profrod"] }
  ]
}
```

The explain beat's `"emphasis": "high"` is the field the committed episode's moments cannot carry — and the exact field Piece B will surface for review. This is the artifact that lights up the review loop.

---

## §Z.10 confirmation (2) — OWED before Piece B: the duplicate `cycle.schema.json`

Master Claude elevated this from hygiene to a single-source-of-truth gate: two copies of the cycle contract are in the tree — `sow/llmals/cycle.schema.json` and the runtime-loaded `authoring-ledger/cycle.schema.json` (LS-10a). Before Piece B appends cycles validated against the runtime schema, collapse to one owner:

```bash
diff sow/llmals/cycle.schema.json authoring-ledger/cycle.schema.json \
  && echo "IDENTICAL — keep sow/ as a read-only snapshot or remove it" \
  || echo "DIFFERS — authoring-ledger/ is canonical (runtime); reconcile or remove the sow/ copy"
```

The runtime-loaded copy is the single source of truth (§A.3); the `sow/` copy is at most a snapshot pointing at it. Resolve before the review loop goes live.

---

## Roadmap (Rev S) — delta only

| Track | Cut | Status change |
|---|---|---|
| LS | **LS-10g — `generateEpisode`** | ✅ **shipped, gated, green (sha8 `e07382b7`).** The deterministic orchestration; source-blind labels (freeze line as signature); freeze-consistent backfill. Resolves the reopened Piece A. |
| LS·op | **Piece A — sidecar-write wiring** | ✅ **RESOLVED via Option C.** Not "two additive lines"; it was the missing orchestration, now built. Wiring = calling `generateEpisode` with a label source. |
| LS·op | **`923` backfill — C's first run** | **READY.** Run the backfill harness (calls `generateEpisode` on the committed `923` with the canned emphasis-bearing labels): the frozen episode is left untouched, `content/episodes/923-…labels.json` is written carrying `emphasis: high`. Commit the sidecar (explicit path). This is the real artifact Piece B reviews. |
| LS·op | **`cycle.schema.json` diff** | **OWED before Piece B** (confirmation 2). `diff` the two copies; collapse to the runtime owner. |
| LS·op | **Piece B — review shell** | Next. Gated on the backfill (needs a real sidecar) + the schema diff. **Must answer the R2 structural-hardening question (§Z.8.2)** — evidence-of-presentation, partial-presentation semantics. |
| LS | **LS-11 (real-LLM suggester)** | The label **source** that swaps into `generateEpisode` later — changing only the caller, never the orchestration's bytes (the clean-seam test). |

*(All other rows carry forward from Rev R: emphasis-flip deferred on real trust; re-derive cut two; v2 tightenings off critical path; `charactersOf` pin banked; LV/LA scoped.)*

---

*Rev S is the turn the missing half got built along the line it was missing from. Master Claude ruled C because it's the only option that keeps the model above the freeze line and the lowering below it — and the build made that boundary a function signature: source-blind labels in, episode + sidecar out, no branch on origin, so LS-11 swaps the caller and the orchestration never moves. The confirmation that could have been a third §Z.3 finding was read instead of assumed, and it held: the `923` labels carry emphasis and lower byte-for-byte to the committed episode, so the backfill produces a sidecar with `emphasis: high` that is consistent with the frozen episode by construction. The orchestration backfills that sidecar without touching the human-owned episode — the freeze-consistency check is the freeze round-trip test, enforced at runtime. What's owed before Piece B is one `diff` to collapse two schema copies to one owner, and then the review shell — where the last open question, R2 honesty made structural rather than promised, still waits. The loop now has a producer instead of a one-off, and its first run writes a real, emphasis-bearing artifact for the shell to review.*
