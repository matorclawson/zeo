# SOW — Phase LS · LLM-as-Language-Server (Intent Authoring) — Master Implementation Guide (Rev R)

**Status:** 🟠 **The Piece-A wiring recon found possibility 3: there is no committed brief→episode generation orchestration.** `@sa/narrative-author` has **zero production importers** (every hit is a comment or the eslint purity-boundary rule); nothing in the tree writes `content/episodes/<slug>.md` from a brief; the `923` fixture episode was generated **out-of-band** and committed as a human-owned artifact. So §Z.8.1's load-bearing premise — *"the labels are already in hand at the `briefToEpisode` call site, so this is purely additive"* — **rests on a call site that does not exist.** This is the §Z.3-class error one step later: an inference in the load-bearing evidence (this time, that an orchestration site exists) turned out wrong on the read. Rev R **escalates the re-scope rather than choosing it** (presenting options A/B/C for ruling), **closes §Z.9.2's residual to 100% read** (the coverage script never touches `content/episodes/`), and **flags a duplicate `cycle.schema.json`**. The boundary question (§Z.9) is fully settled; the **wiring** question is reopened by this finding.

**Supersedes:** Rev Q. **Carries forward verbatim** the entire vision, the §Y design (10a–10f as-built), the R1/R2 guards, the §Z sidecar ruling (§Z.1–Z.7), the §Z.8.2 review-shell spec + R2 structural-hardening question, and §Z.9.1 (closed writer set). Rev R **corrects §Z.8.1** (the call-site assumption), **closes §Z.9.2** (residual read), **adds §Z.10** (the finding + re-scope options for ruling), and updates the roadmap (Piece A reopened pending ruling).

**Governing doctrine (unchanged):** *search proposes; the freeze line ratifies; lowering is deterministic.* + *reality wins — re-grep before trusting* (§E.4). Rev R is §E.4 firing a second time in two turns, exactly where Master Claude aimed it: *"don't treat the empty grep as a search to retry until it hits — treat it as a question to answer… if it doesn't exist, that's the finding to escalate, because Piece A's spec assumed a call site and the assumption needs correcting the same way §Z.3 did."* It does not exist. Escalating.

---

## §Z.8.1 (CORRECTED) — the call site assumed by Piece A does not exist

Rev O/P/Q §Z.8.1 read: *"At generation, alongside the existing `emitMoments → writeEpisodeFile`, emit and write the sidecar. The labels are already in hand at the `briefToEpisode` call site, so this is purely additive."* **The full-tree read corrects this:**

- **`@sa/narrative-author` has zero production importers.** `grep -rn "@sa/narrative-author"` across the whole tree (all JS/TS extensions, no `node_modules`) returns only: comments (`content-collections.ts:1367`, `llm/providers/fake.ts`, `llm/types.ts`, `episode-compiler/.../compile-920.test.ts`, `04-resolve.ts`) and the **eslint purity-boundary rule** (`eslint.config.mjs:441–442`, which lists the package as a *restricted* import for the compiler/render path). No app, script, CLI, or make target imports `briefToEpisode`/`writeEpisodeFile`/`emitLabels`. The only caller is the in-package test suite, which writes to a **temp dir** (`mkdtempSync`), never to `content/episodes/`.
- **No production code writes `content/episodes/<slug>.md`.** `writeEpisodeFile` (`write-episode.ts:26`) is the definition with no caller; the compiler's `_gen.mjs` writes *compiler test fixtures*; every other episode-adjacent writer emits `.ir.json` / `.actions.json` / audio (compile + materialize outputs).
- **The `923` fixture was generated out-of-band.** `.episode-cache/923-…ir.json`'s own description: *"the suggester proposed this from the brief… and a human froze it by committing."* The episode exists, compiles, and renders — but the reusable "LS-08 suggester CLI" the briefs-collection comment references is **not in the committed tree.** It was run once, by hand or an uncommitted script, and the output frozen.

**Consequence:** Piece A is not "two additive lines at an existing site." The generation orchestration it was specified to attach to **must first exist.** The "purely additive, already in hand" framing was an inference about a call site; the read shows the call site is absent. This is precisely the correction §Z.3 received — and the same discipline (read, don't infer the load-bearing thing) is what surfaced it.

---

## §Z.9.2 (CLOSED — 100% read, zero residual)

The residual eyeball on `verify-variant-coverage.mjs` is closed by the read, and it strengthens §Z.9.2: the script does **not** glob `content/episodes/` at all. Its own header comment (lines 11–13) states *"the repo has NO `episodes` content-collection,"* and it `readdirSync`s the **staged IR directories** (`packages/assets/public/episodes`, `.episode-cache/`) filtering `.ir.json` (line 225). It never reads `content/episodes/`, so a `.labels.json` sibling is invisible to it by construction. **Every consumer of `content/episodes/` is now read, not inferred: the compiler reads by name, the CLI/preview/inspect read by name, the Makefile fixture glob is `*.md`-scoped, and the coverage script reads staged `.ir.json` elsewhere. The sidecar's compile-invisibility is total and structural.**

---

## §Z.10 (new) — the re-scope, presented for ruling (not chosen)

The finding reopens *what Piece A is*. Per the fork-handling discipline (present, don't unilaterally decide a ruling-level re-scope — the same way the sidecar-vs-in-block fork was put to Master Claude), three options, with analysis:

### Option A — build the full real-LLM generation CLI now, sidecar native
The "LS-08/LS-11 suggester CLI": read brief → **`suggestLabels` (real LLM)** → `briefToEpisode` → `writeEpisodeFile` → `emitLabels` → `writeLabelsFile`.
- **Pro:** builds the real product loop; sidecar native from line one.
- **Con:** pulls in the real-LLM suggester (LS-11, currently deferred) — the largest unbuilt cut — and couples Piece A to it. The LLM is the *"search proposes"* half; bundling it with the deterministic half is a big-bang.

### Option B — one-off the `923` sidecar to unblock the review loop, defer the CLI
Generate `content/episodes/923-…labels.json` once from the canned `923` labels (`emitLabels(CANNED_923, meta) → writeLabelsFile`), commit it, and build Piece B (the review shell) against it. Real review cycles then accumulate on the fixture; the shipped trust query starts returning real verdicts. The reusable generation CLI defers to LS-11.
- **Pro:** smallest path to exercising the *entire* emphasis loop end-to-end (sidecar → review → ledger → trust) on a real artifact, today, with no LLM.
- **Con:** the `923` sidecar is a one-off (mirrors how the episode itself was made), not produced by a reusable loop; the "real wiring" still waits for LS-11.

### Option C — build the deterministic generation orchestration (brief + labels → episode + sidecar), label-source pluggable  ‹recommended›
Build the orchestration that sequences the **deterministic** shipped functions — `briefToEpisode` → `writeEpisodeFile` → `emitLabels` → `writeLabelsFile` — taking the **labels as an injected input** (canned/file now; the real-LLM `suggestLabels` is the pluggable source LS-11 supplies). Run it on `923` (canned labels) to produce the `923` sidecar.
- **Pro:** builds the *reusable* orchestration spine that was simply missing — the *"lowering is deterministic"* half — with the sidecar native; subsumes Option B (running C on `923` yields B's artifact) and cleanly seams to Option A/LS-11 (which only swaps the label source from canned to LLM). Keeps the LLM out of the deterministic path, honoring the doctrine boundary.
- **Con:** slightly more than B (a small orchestration module + its make/CLI harness); the harness is operator-lane, though the sequencing logic is a thin reference over shipped exports.

**Recommendation: Option C.** It corrects §Z.8.1 honestly — there was no orchestration; build the deterministic one with the sidecar native — without dragging in the deferred LLM cut, and it unblocks the review loop on `923` as a side effect. But this is a re-scope of a spec'd cut, so it is **put to Master Claude for ruling, not taken.** Whichever option is ruled, the R2 structural-hardening question for Piece B (§Z.8.2) is unchanged and still owed.

### Side-finding (flagged, not yet ruled): a duplicate `cycle.schema.json`
The recon surfaced `sow/llmals/cycle.schema.json` alongside the shipped `authoring-ledger/cycle.schema.json` (LS-10a). Two copies of the contract is a single-source-of-truth risk (§A.3): if they diverge, the documented schema and the runtime-loaded schema disagree. **To confirm:** are they byte-identical, or is `sow/llmals/` an earlier draft? The runtime validator loads `authoring-ledger/cycle.schema.json`; the `sow/` copy should be either kept in lockstep, marked explicitly as a design snapshot, or removed. A `diff` of the two settles it.

---

## Roadmap (Rev R) — delta only

| Track | Cut | Status change |
|---|---|---|
| LS·op | **§Z.9 pre-Piece-A recon** | ✅ **COMPLETE, 100% read.** §Z.9.1 (writer set of one) + §Z.9.2 (sidecar invisible to every consumer, including the coverage script) both pass. §Z.3 corrected (no episodes collection; stronger lock). |
| LS·op | **Piece A — sidecar-write wiring** | 🟠 **REOPENED.** §Z.8.1's call-site assumption is wrong: no generation orchestration exists. Re-scope options A/B/C in §Z.10; **awaiting ruling.** Recommended: C (build the deterministic orchestration, sidecar native, label-source pluggable). |
| LS·op | **Piece B — review shell** | Unchanged: gated on Piece A's resolution; must answer the R2 structural-hardening question (§Z.8.2). |
| LS | **LS-11 (real-LLM suggester CLI)** | Now explicitly the **label-source** for the Option-C orchestration: swaps canned/file labels for `suggestLabels`-via-LLM. Sequencing clarified by this finding. |
| hygiene | **duplicate `cycle.schema.json`** | New: `diff sow/llmals/cycle.schema.json authoring-ledger/cycle.schema.json`; reconcile to one source of truth. |

*(All other rows carry forward from Rev Q.)*

---

*Rev R is the recon discipline paying off a second time in two turns — and this time it reopened a cut rather than confirming one. Master Claude said to treat the empty grep as a question, not a failed search, and to escalate if the call site didn't exist; it doesn't. The package is a complete, tested library with zero production callers; the product loop that the briefs-collection comment describes was never committed; the `923` fixture was frozen out-of-band. So Piece A's "purely additive two lines" was the same shape of error §Z.3 carried — an inference about the load-bearing thing (there, that an `episodes` collection existed; here, that a `briefToEpisode` call site existed) that the read overturned. The boundary question is now fully closed by reading, not inferring — the sidecar is invisible to every consumer of `content/episodes/`, full stop. What's owed is a ruling on the re-scope: build the deterministic generation orchestration that was simply missing (Option C), keep the LLM in its deferred lane, and unblock the review loop on the `923` canned labels as the orchestration's first run. The patch that would have been a guess is correctly not written; the orchestration that should exist is named, and put up for the ruling that §Z.3 taught us to ask for.*
