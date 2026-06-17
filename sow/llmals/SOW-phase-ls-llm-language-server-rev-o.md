# SOW — Phase LS · LLM-as-Language-Server (Intent Authoring) — Master Implementation Guide (Rev O)

**Status:** 🟢 **The LS-lane review-surface spine is complete, shipped, committed, and GREEN on the operator's real tree.** LS-10c (label sidecar write), LS-10d (emphasis-review reducer), and LS-10e (sidecar reader) are built, gated (`tsc` + whole-package `eslint .` + `vitest`), applied, and committed; `npm test -w @sa/narrative-author` runs **102 green with no skips**. The full chain now exists end-to-end as pure, gateable cores: **`emitLabels`/`writeLabelsFile` (write the baseline) → `readLabelsSidecar` (load it at freeze) → `reviewEmphasis`/`appendEmphasisReviewCycle` (review → ledger) → `trustQuery` (read the ledger).** Rev O records the as-built (§Y.9), **reconciles the Rev N §Z.7 next-cuts list with what actually shipped** — the emphasis-review reducer (LS-10d) is the *resolution* of the deferred "label-diff core," not a violation of its deferral — and adds **§Z.8: the operator-lane build-spec** (the sidecar-write wiring + the emphasis-first review shell), the two thin shells that close the loop. No vision changes; the architecture from Rev K stands.

**Supersedes:** Rev N. **Carries forward verbatim** the entire vision (Rev I §N–§W), the §Y authoring-ledger design including the Rev N §Y.1/Y.4 JSON-Schema correction and §Y.8 (as-built LS-10a/b + `charactersOf` injection), the Rev L enforcement guards (R1, R2), the Rev M storage decision (top-level `authoring-ledger/cycles.jsonl`), **the entire §Z label-sidecar ruling (§Z.1–Z.6: the named circularity, the boundary-reuse sidecar ruling, the byte-confirmed glob exclusion, the re-derive keystone banked as cut two, the artifact model, the resolved recon)**, and the live-action §L design. Rev O **adds §Y.9** (as-built LS-10c/d/e), **amends §Z.7** (reconciles the next-cuts list), **adds §Z.8** (the operator-lane build-spec), and updates the roadmap.

**Governing doctrine (unchanged):** *search proposes; the freeze line ratifies; lowering is deterministic.* + convention over configuration, one best way, explicit > implicit. + *reality wins — re-grep before trusting* (§E.4), extended by *re-render, don't just re-grep, for downstream claims* (§E.7). Rev O's through-line: **the LS-lane has shipped every pure piece the emphasis loop needs; the only work left to close the loop is two operator-lane shells, and the discipline that governs them is the functional-core/imperative-shell contract — the cores trust honest inputs, and producing honest inputs (genuinely surfacing emphasis at the gate) is the shell's load-bearing obligation.**

---

## §Y.9 (new) — as-built: the LS-lane review-surface spine (LS-10c/d/e), shipped and green

Rev N §Z.7 scoped LS-10c and named the cuts after it. Three cuts shipped, gated, and committed; together they are the complete LS-lane spine of the emphasis review surface. All three: house-tar **byte-identical** twice, **sentinel-gated installers** (each refuses to apply before its predecessor — 10c⇐10b, 10d⇐10c, 10e⇐10d — so cut ordering is enforced structurally), **explicit-path commit lines** (never `git add -A`, per the shared-log entanglement doctrine).

### LS-10c — the label sidecar write (the §Z unblocker)
*Tarball `phase-ls-10c-label-sidecar` (sha8 `2be06ce3`).*
- **`src/emit-labels.ts`** — `emitLabels(labels, {episodeId, suggesterVersion}) → string`: the pure serializer, the authoring-side analog of `emitMoments`, with the **load-bearing inversion** — `emitMoments` *suppresses* `emphasis` (LS-09a); `emitLabels` *preserves* it, because the sidecar is the intent the human reviews and emphasis is the field the trust gate is about. `canonicalLabel` normalizes field order so the serialization is byte-stable regardless of model key order; refuses an empty set. Exports `LABELS_SIDECAR_SCHEMA_VERSION = 1`, types `LabelsSidecar`/`LabelsSidecarMeta`. Reading from **before** the suppression point is what breaks the self-locking loop of §Z.1.
- **`src/write-labels.ts`** — `labelsSidecarPath(episodePath)` swaps `.md` → `.labels.json` (the `.json` extension *is* the glob-exclusion lock of §Z.3); `writeLabelsFile` mirrors `writeEpisodeFile`'s no-clobber-without-force discipline.
- **The load-bearing contrast test** is in the suite, not asserted in prose: `emitLabels` output contains `"emphasis": "high"`; `emitMoments(stageBeats(...))` output contains no emphasis at all — the chicken-and-egg break of §Z.1, proven.
- 12 tests (byte-exact determinism golden, faithfulness round-trip, the contrast, the path convention, the clobber discipline).

### LS-10d — the emphasis-review reducer (review → ledger; the functional core)
*Tarball `phase-ls-10d-emphasis-review` (sha8 `780f8882`).*
- **`src/ledger/emphasis-review.ts`** — `reviewEmphasis(labels, decisions) → {reviewed:["emphasis"], corrections[]}`: pure; `decisions` parallel to `labels`; a correction is recorded only where the decided emphasis differs from the generated one (normalising absent↔none), with the beat index + kind in `note` (the field-granular shape the granularity bank settled). `appendEmphasisReviewCycle(sidecar, decisions, freeze, opts) → CycleRecord`: the convenience that assembles + appends; **the `corrections ⊆ reviewed` invariant holds by construction** (only emphasis is ever corrected and emphasis is always reviewed), so `appendCycleRecord`'s guard can never fire from this path. `generated` snapshots `{labels: sidecar.labels}` — also what a `charactersOf` extractor reads (cast lives on each label).
- **This is the *resolution* of Rev N §Z.7 #3, not a violation of it** — see §Z.7 (amended) below. The deferral was of an *inert diff* (a numerator with no honest denominator). The reducer produces **both** halves: `reviewed[]` (the denominator) comes from the shell's presentation facts; `corrections[]` (the numerator) from the diff. The honesty of `reviewed[]` is the shell's obligation — the functional-core/imperative-shell contract, made explicit in §Z.8.
- 8 tests (no-correction-on-match, change `high→none`, add `none→low`, length-mismatch throw, `reviewed` always `["emphasis"]`, and `appendEmphasisReviewCycle` end-to-end against the canonical schema with outcome derivation + the invariant holding).

### LS-10e — the sidecar reader (read-complement; the async-freeze loader)
*Tarball `phase-ls-10e-sidecar-reader` (sha8 `5e649ab7`).*
- **`src/read-labels.ts`** — `parseLabelsSidecar(json)` / `readLabelsSidecar(path) → LabelsSidecar`. The freeze is **asynchronous** (§Z.5: review happens on persisted artifacts), so the shell must load the generated baseline back from disk. It is **adversarial on purpose**: a sidecar on disk may have drifted or been touched, so it is re-validated to exactly the standard a fresh suggestion meets. **Label validation is not re-implemented — it delegates to `validateLabels`**, the single owner of "raw → guarded `LabelledBeat[]`" (§A.3), the same `@sa/intent`-guarded validator the suggester runs. A persisted sidecar therefore cannot smuggle an invalid register/beat/emphasis into the review→cycle path (consistent with the LS-09b register-guard-as-adversary stance). Only the sidecar *wrapper* (schemaVersion + provenance) is the reader's own concern.
- 7 tests including the load-bearing **write→read round-trip** (`emitLabels` then `parseLabelsSidecar` returns the same sidecar, emphasis intact) and the adversarial cases (bad JSON, wrong schemaVersion, empty provenance, non-array labels, and a smuggled `register:"bogus"` rejected by the delegated guard with the validator's own error).

**Net:** the LS-lane is now **complete for the emphasis loop**. Every pure, gateable piece exists, is committed, and is green. What remains to close the loop is operator-lane (§Z.8).

---

## §Z.7 (amended) — the next-cuts list, reconciled with what shipped

Rev N §Z.7 listed four cuts. Reconciled against the as-built:

1. **LS-10c — `emitLabels` + the sidecar write.** ✅ **Shipped** (§Y.9). Build-not-wire, `.json`-glob-excluded, co-located — exactly as the recon predicted.
2. **The review surface (operator-lane, emphasis-first).** **Now fully spec'd (§Z.8)**, and the LS-lane spine it stands on is shipped (10c/d/e). This is the real unblocker for the emphasis loop and the bulk of the remaining work — but it is operator-lane: an interactive presentation + a make-target/CLI harness in the operator's environment.
3. **The label-diff core.** **Superseded by LS-10d (the reducer) — resolved, not deferred.** Rev N deferred building "the diff in isolation" because *that* artifact (generated-vs-frozen → `corrections[]`, with no `reviewed[]`) hands the trust gate a numerator with no honest denominator. The reducer is the **honest** version: it produces `reviewed:["emphasis"]` *and* `corrections[]`, where `reviewed[]` comes from the shell's presentation facts (the parallel `decisions` array *is* the record of what was surfaced). The original deferral still stands as written — a bare diff with no review signal would still be inert — but the reducer sidesteps it by construction, and it ships **with** its forcing-function spec (§Z.8) rather than in isolation. So §Z.7 #3 is closed by §Y.9 + §Z.8 together, which is precisely the discipline the deferral asked for.
4. **The emphasis-flip wiring.** **Unchanged — deferred, gated on real accumulated trust.** When `trustQuery(...).earned` for `emphasis`, the suggester leaves `size` unset on emphasis beats so the existing `applyEmphasisSeam` lands `high→lg` (single-owner seam, zero compiler change). It changes lowering, so it waits until cycles accumulate and trust is earned — which cannot happen until the §Z.8 shells run real authoring cycles.

The sequencing is now: **ship the two §Z.8 operator-lane shells → real cycles accumulate → the shipped trust query (LS-10b) returns real verdicts → the emphasis-flip earns its place.** Re-derive (`moments = f(labels)`) and the all-fields review remain **cut two** (§Z.4) — a freeze-line migration with its own byte-identical golden, explicitly not smuggled in.

---

## §Z.8 (new) — the operator-lane build-spec: sidecar wiring + the emphasis-first review shell

Two operator-lane pieces close the loop. **Both are thin shells over shipped LS-lane cores; neither contains business logic beyond I/O, presentation, and assembling call arguments.** This is the functional-core / imperative-shell split the rest of the codebase uses: the cores (`emitLabels`, `readLabelsSidecar`, `reviewEmphasis`, `appendEmphasisReviewCycle`) are pure and gated; the shell supplies the side effects (read disk, prompt the human, hash the brief, write the line) and — critically — the **honest inputs** the cores trust.

### §Z.8.1 — Piece A: wire the sidecar write into the brief→episode loop
At generation, alongside the existing `emitMoments → writeEpisodeFile`, emit and write the sidecar. The labels are **already in hand** at the `briefToEpisode` call site (they are passed to it), so this is purely additive:

```ts
const sidecarJson = emitLabels(labels, { episodeId, suggesterVersion });
writeLabelsFile({ labelsJson: sidecarJson, outPath: labelsSidecarPath(episodeOutPath) });
```

- `episodeId` — from the brief frontmatter (the same `id` the episode `.md` carries).
- `suggesterVersion` — `SUGGESTER_VERSION` (or the override passed to `briefToEpisode`).
- `episodeOutPath` — the episode `.md` path; `labelsSidecarPath` derives the `.labels.json` sibling.

This is the **only** change to the generation path — additive, search-side, **freeze line unmoved**. After it, every generated episode has its `.labels.json` baseline on disk. **Forcing function:** without Piece A, the review shell has nothing to read; it is the first wiring and a prerequisite for Piece B.

### §Z.8.2 — Piece B: the emphasis-first review shell (the R2-honest populator)
A step run at freeze (make target or `@sa/narrative-author` subcommand — the harness is the operator's choice). The **logic is five steps over shipped cores**; everything else is I/O.

1. **Load the baseline** — `const sidecar = readLabelsSidecar(labelsSidecarPath(episodePath))` (LS-10e). **Fail loud** if absent ("no sidecar for `<episode>` — generate with Piece A first").
2. **Present, per beat** — for each `sidecar.labels[i]`, show: beat kind, speaker, truncated text, register, and the **generated emphasis** (`high`/`low`/`normal`/`(none)`). Prompt: keep / high / low / normal / none. **This is where R2 honesty lives** (the honesty rule below).
3. **Capture decisions** — build `decisions: EmphasisDecision[]` parallel to `sidecar.labels`: keep → `sidecar.labels[i].emphasis ?? null`; a chosen value → that `Emphasis`; none → `null`. The shell maps human input to a **valid** `EmphasisDecision` (only `high`/`low`/`normal`/`null` are offered).
4. **Append the cycle** — `appendEmphasisReviewCycle(sidecar, decisions, {ts, briefPath, briefHash}, {ledgerPath, schemaPath})` (LS-10d). Computes `reviewed:["emphasis"]` + `corrections[]`, appends one JSONL line; the `corrections ⊆ reviewed` invariant holds by construction.
5. **Report** — accepted / corrected (N corrections); confirm the cycle was appended.

**The async-baseline rule (load-bearing).** The human does **not** edit the sidecar; corrections are captured as `decisions`. The sidecar is the **generated baseline** — the reducer needs it intact to compute `corrections = diff(generated, decisions)` and to snapshot `generated` in the cycle. If the human edited the `.labels.json` in place, the baseline would be lost and `corrections[]` would come out empty (generated would already equal corrected). So the shell captures the human's intent as the parallel `decisions` array and leaves the sidecar immutable. (Regeneration overwrites the sidecar **with `force`**; review never writes it. This is exactly why `writeLabelsFile` carries the no-clobber-without-force discipline.)

**The R2 honesty rule (the shell's load-bearing obligation).** `reviewed:["emphasis"]` is a *claim* that emphasis was surfaced; the reducer trusts it. So the shell **must genuinely present** emphasis per beat (step 2) before appending (step 4). **A "skip review / accept all without looking" path must not call `appendEmphasisReviewCycle`** — if the human did not review, no cycle is appended (an un-reviewed field earns nothing; silence ≠ approval, R2). The reducer computes the record faithfully from honest inputs; producing honest inputs is the shell's job. This is the single most important property of Piece B, and it cannot be moved into the LS-lane core — honesty about *what a human saw* is irreducibly a property of the presentation.

**Provenance inputs.**
- `ts` — the review time, ISO 8601 UTC.
- `briefPath` — from the episode frontmatter (the brief it was generated from).
- `briefHash` — `sha256` of the brief file, formatted `sha256:<64 hex>`.

**Reference skeleton** (operator owns harness/UX; this is the logic, using only shipped exports):

```ts
import {
  readLabelsSidecar, labelsSidecarPath,
  appendEmphasisReviewCycle, type EmphasisDecision,
} from "@sa/narrative-author";

export async function reviewEpisodeEmphasis(episodePath: string, briefPath: string): Promise<void> {
  const sidecar = readLabelsSidecar(labelsSidecarPath(episodePath));        // 1  load (fail-loud)

  const decisions: EmphasisDecision[] = [];
  for (const [i, label] of sidecar.labels.entries()) {                      // 2  present + 3 capture
    const shown = label.emphasis ?? "(none)";
    const choice = await prompt(
      `beat ${i} [${label.beat}/${label.register}] ${label.speaker}: "${truncate(label.text)}"\n` +
      `  generated emphasis: ${shown}\n` +
      `  [k]eep  [h]igh  [l]ow  [n]ormal  [x]none > `,
    );
    decisions.push(toDecision(choice, label.emphasis));                     // valid Emphasis|null only
  }

  const rec = appendEmphasisReviewCycle(                                    // 4  append
    sidecar, decisions,
    { ts: new Date().toISOString(), briefPath, briefHash: await sha256File(briefPath) },
    { ledgerPath: LEDGER_PATH, schemaPath: SCHEMA_PATH },
  );

  report(rec.outcome, rec.corrections.length);                             // 5  report
}
```

`prompt`, `truncate`, `toDecision`, `sha256File`, `report` are the shell's I/O. `toDecision` maps `k → label.emphasis ?? null`, `h/l/n → the Emphasis`, `x → null` — only valid `EmphasisDecision` values. **There is intentionally no "accept all" that bypasses the per-beat prompt** (the R2 honesty rule).

**Two hardening notes for Master Claude's ruling:**
- **Optional reducer guard.** `reviewEmphasis` types `decisions` as `EmphasisDecision[]` but does not re-validate the values at runtime (it trusts the shell to pass `Emphasis | null`). If belt-and-suspenders is wanted, a one-line `isEmphasis`-or-`null` guard in the reducer would reject a malformed decision before it enters a cycle. Low-risk given the shell controls the prompt choices; flagged rather than assumed, since it would touch a shipped cut.
- **Optional trust display + the owed purity pin, concretely instantiated.** The shell may show current emphasis trust (informational) via `trustQuery(cycles, threshold, currentVersion, charactersOf)`. For the emphasis-first generated shape (`generated = { labels }`), `charactersOf = (r) => distinctCastAcross((r.generated as {labels: LabelledBeat[]}).labels)` — and **per the purity pin owed since §Y.8, this extractor must be pure and deterministic** (no I/O, no clock, no environment), or the M-guard's verdict varies by caller and `earned` becomes non-reproducible. This is the concrete instantiation of that pin for the emphasis case. The display is optional; the flip wiring (deferred) is the real consumer of `earned`.

---

## Roadmap (Rev O)

| Track | Cut | Contents | Status / Blocked on |
|---|---|---|---|
| LS | **LS-10a** | Authoring ledger write path: `cycle.schema.json` + dependency-free validator + builder + `appendCycleRecord` + Y.4 guard + sentinel. | ✅ **shipped, committed, green** (`make verify-full`). |
| LS | **LS-10b** | The trust query (pure §S gate): version-aware, reviewed-and-not-corrected, N/M, `charactersOf` injected. | ✅ **shipped, committed, green**. Dormant until a review surface + real cycles. |
| LS | **LS-10c** | `emitLabels` + the **label sidecar** write — persist the discarded intermediate (emphasis preserved). | ✅ **shipped, committed, green** (sha8 `2be06ce3`). |
| LS | **LS-10d** | The **emphasis-review reducer** (`reviewEmphasis` + `appendEmphasisReviewCycle`) — review → ledger; the honest functional core (resolves Rev N §Z.7 #3). | ✅ **shipped, committed, green** (sha8 `780f8882`). |
| LS | **LS-10e** | The **sidecar reader** (`readLabelsSidecar`) — read-complement; the async-freeze loader; delegates validation to the single owner. | ✅ **shipped, committed, green** (sha8 `5e649ab7`). |
| LS·op | **Piece A — sidecar-write wiring** | Wire `emitLabels`+`writeLabelsFile` into the brief→episode loop (additive, freeze line unmoved). | **Operator-lane, spec'd (§Z.8.1).** Prerequisite for Piece B. |
| LS·op | **Piece B — emphasis-first review shell** | Load sidecar → present emphasis per beat → capture decisions → `appendEmphasisReviewCycle` → report. R2 honesty lives here. | **Operator-lane, spec'd (§Z.8.2).** The real unblocker; gated on Piece A. |
| LS | **Emphasis-flip wiring** | Leave `size` unset when `trustQuery` earned → `applyEmphasisSeam` fires. | Deferred; gated on **real accumulated trust** (needs Pieces A+B + real cycles). |
| LS | **Re-derive (cut two)** | `moments = f(labels)`; move the freeze line onto labels; byte-identical re-emit golden. | Banked (§Z.4); own evidence gate. |
| LS | **Optional reducer guard** | `isEmphasis`-or-`null` runtime guard on `decisions` in `reviewEmphasis`. | Flagged for ruling (§Z.8.2); touches a shipped cut. |
| LS | **v2 schema tightenings** | `stage` enum, `code` capture, field-name enum. | Recon-gated on a full-tree compiler grep; **off the critical path**. |
| LS | **`charactersOf` purity pin** | One-line doc strengthening (extractor must be pure/deterministic). | Concretely instantiated for emphasis in §Z.8.2; the trust-query doc one-liner still rides the next trust-query-touching cut. |
| LS | **One eyeball owed** | The `episodes` collection's exact `include:` line (close the §Z.3 glob-exclusion inference to 100%). | Operator-run; inference already strong (11/11 md-scoped). |
| LS | **LS-09c** | `922` hold-beat fixture (compiler-lane). | Scoped; doesn't block LS-10. |
| LS | **LS-11** | Polished C2 CLI (real-LLM suggester) + editor Tab-accept. | After the emphasis loop closes. |
| LV | **LV-1 / LV-2** | Hard-reject loop (query #2); judge + stills + editorial coalescence (query #3). | After LS-10 closes; LV-1 is the vector forcing-function trigger (Y.7). |
| LS·LA | **LA-0 → LA-2** | Live-action: render a video-human on v8 first, then suggester emits video-human + sidecar + normalized-equality gate. | Unchanged; gated on the render-proof + ownership call. |
| hygiene | **§K.1** | cc-directory-correction (§J.2 migration gap). | Other-episode frontmatter recon. |

**Sequencing:** the LS-lane is **done and green for the emphasis loop** — the whole spine (sidecar write → read → reduce → append → trust) is shipped. The next move is **operator-lane: Piece A (wire the sidecar write) then Piece B (the emphasis-first review shell, §Z.8)**. Then cycles accumulate, the **shipped** trust query starts returning real verdicts, and only then does the emphasis-flip wiring earn its place. Re-derive and the all-fields review stay **cut two** — a freeze-line migration with its own golden.

---

*Rev O is the doc catching up to a complete, green LS-lane spine — and to the recognition that the next mile is honestly operator-lane, not more LS-lane code. Five cuts (10a→10e) now compose the full chain the emphasis loop needs: the sidecar persists the field the lowering path deletes; the reader loads it back at the asynchronous freeze, re-validated to the suggester's own standard so nothing invalid can enter; the reducer turns a human's per-beat emphasis review into a ledger cycle that carries **both** halves the trust gate reads — and that two-halves property is exactly why it is the resolution of the deferred diff, not a violation of its deferral. What is left is two thin shells, and the spec for them (§Z.8) draws the one line that matters: the cores trust honest inputs, and honesty about what a human actually saw at the gate is irreducibly the shell's job — so `reviewed:["emphasis"]` may be claimed only when emphasis was genuinely surfaced, and an un-reviewed field earns nothing. Persist-and-review now, freeze line unmoved; re-derive banked as cut two; the emphasis-flip deferred until real trust is earned — the same restraint, carried one cut further. The loop is one operator-lane build away from closing.*
