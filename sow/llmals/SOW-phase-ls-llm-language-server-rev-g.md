# SOW — Phase LS · LLM-as-Language-Server (Intent Authoring) — Master Implementation Guide (Rev G)

**Status:** 🟢 LS-00→LS-08 shipped & green. 🟡 Three decisions are batched before the architect/operator (consolidated in the **Decision Memo — Batch 1**, the companion doc): the **emphasis-seam fork** (reframed below — the binary Rev F stated hid the best option), the **§J.2 / §K.1 cc-correction scope**, and the **§L live-action rulings + ownership**. **Rev G incorporates Master Claude's review of Rev F**: it reframes the emphasis fork, hardens the live-action design (§L) against the schemaVersion-3-vs-8 risk and three real holes, adds lesson §E.7, and records the retirement of the standalone live-action proposal.

**Supersedes:** Rev F. **Carries forward verbatim** everything not amended here (§A, §B, §C, §D, §F, §G, §H, §I, §J, §K, and §L's spine). Rev G **amends** §0.2 (the emphasis fork), §E (adds §E.7), §L (the corrections below), and the roadmap.

**Doc hygiene (Master Claude's catch):** the standalone *Live-Action Design Proposal Rev A* — the pre-recon draft that invents a `recording` species + `audio.kind: recording` — is **retired and bannered SUPERSEDED**. The live, correct live-action design is **§L of this Master Guide only**. There is no separate live-action design document going forward; §L is it. Glossary, pinned so the wrong model can't creep back (e.g. via a `make ingest-recordings` name): **`recording`** = the *asset* (an mp4 in the vault + its sidecar); **`video-human`** = the character *species*. Not interchangeable; **there is no `recording` species and no `recording` audio kind.**

**Governing doctrine (unchanged):** *the model proposes source; humans freeze it; everything downstream is deterministic.* + convention over configuration, one best way, explicit > implicit. + *reality wins — re-grep before trusting* (now extended by §E.7: re-grep is necessary but not sufficient when the evidence is a stale-schema artifact — re-*render* it).

---

## 0.2 (amended) — The emphasis-seam fork, reframed

Rev F framed this as "(a) doc-only override vs (b) code cut." That binary hides the real question and the cleanest answer. Corrected:

**The diagnosis (unchanged, correct):** on suggester-generated episodes the `emphasis → size` seam **no-ops**, because cinematographer-v0 pre-fills `size`, so authored-wins keeps the cinematographer's value and `emphasis: high` never moves a pixel (923's `explain-01` is `md`, not the `lg` §B's `high→lg` predicts).

**The wart pure-(a) hides:** the suggester *does* emit `emphasis: high` (923's canned labels carry it). So under "(a) it's just a hand-author override, the no-op is correct" the model emits a **first-class vocabulary label guaranteed to do nothing on every generated episode** — a *dead label*. Worse than inert: a human reading the frozen episode sees `emphasis: high` and reasonably expects meaning. We would be teaching the model to write a label that lies.

**The two (b) sub-options are not equal:**
- ✗ *`stageBeats` applies emphasis itself* — duplicates the `high→lg` mapping in two owners (cinematographer **and** the compiler seam). Two sources of truth — exactly what §A.3's rule-of-three / single-owner discipline forbids.
- ✓ **The single-owner (b):** the **suggester leaves `size` unset on any beat it labels with `emphasis`**. Then the existing `applyEmphasisSeam` lands `high→lg` with **zero compiler change**, and `emphasisToSize` stays the **sole owner** of the mapping. The cinematographer keeps owning `size` for every non-emphasis beat; authored-wins is preserved exactly. Cost: a **two-package contract** (`stageBeats` must not pre-fill `size` where `emphasis` is present; the seam fills it) + a guard test + a re-pinned 923 golden.

**The deeper reframe (the actual decision):** this is a **trust question**, the same class as deferred **Decision D** (the precision/recall bar, gated on the LS-10 human gold set). *"Should model-extracted emphasis move pixels?"* cannot be answered well before LS-10 measures whether the model extracts emphasis **reliably**. So the honest ruling is likely **phased**: until emphasis extraction is eval'd, either **suppress `emphasis` emission on generated paths** or **gate the single-owner seam-wiring behind a test**; after LS-10, let emphasis drive size. **What must not ship is the current state** — an unvetted model label that also no-ops while the doc claims 923 "exercises" the seam. (Rev F already demoted that claim; it stays demoted until the stills + a ruling.)

This is Decision 1 in the companion memo. Until ruled: 923 is **not** described as exercising the seam; render is **pending stills**, not "mechanical."

---

## E (amended) — add lesson §E.7

**§E.7 — A stale-schema fixture cannot carry the weight of a current build; re-render, don't just re-grep.** Fixture-902 — the entire evidentiary basis for §L's "the downstream already exists" — is a `schemaVersion: 3` IR; the compiler is at **8**. Five versions of drift sit under the claim. Confirming the *fields* still exist in the current schema (the Rev F §L.7 wording) is **necessary but not sufficient** — it is the exact "green but misleading" trap from the living-backgrounds lesson (the fields existed; the render was wrong). The gating recon must **render** a video-human through the *current* `compile → materialize → render` and **eyeball that a clip composites**, before any "authoring-only" scope is trusted. "Does 902 still render on v8?" is a **yellow flag of the same family** as the §J.2 stale tree and the abandoned `.bak` — the program keeps finding artifacts that quietly fell out of the gate. Generalization of §E.4: re-grep is the floor; for downstream claims, re-*render* is the bar.

---

## L (amended) — live-action authoring, hardened

§L's spine stands (the design is grounded in fixture-902's real IR: species `video-human`, `variant`-keyed clips `recordings/<char>/<variant>.mp4`, `audioSource: "video"` derived at compile with `audio.kind` unchanged, `videoShape` authored, silent observers as `variant: default`/`action: idle` — cast-(a) a third time). Master Claude's review adds these corrections, all folded in:

### L.4/L.5 (amended) — the ratification gate, made safe and defined
Two holes Rev F's gate had:

1. **The gate contradicts fixture-902's existing convention — decide before it fails at apply.** §L.0 records that today rod's `text:` is a *placeholder*, with the real caption coming from materialize-time transcription. §L.5's gate asserts `moment.text === sidecar.transcript`. **Both cannot hold for 902** — its placeholder text ≠ the real transcript, so turning the gate on would fail the one existing video-human exemplar. **Decision up front (Decision 3-c in the memo):** either (i) **migrate 902's `text` to the real transcript** (and any other extant video-human episodes), or (ii) **scope the gate to fire only when a sidecar exists** for the bound variant. My lean: (i) for the long run (the placeholder is the thing the sidecar exists to kill), with (ii) as the safe transition while sidecars are backfilled.

2. **"Checked equality" needs a normalization spec, or it is secretly brittle.** Raw ASR transcripts vary in casing, punctuation, and whitespace, and the sidecar is explicitly versioned (`asrVersion`) precisely because ASR isn't byte-deterministic. A literal `===` will **false-fail the moment a sidecar is regenerated under a new ASR version** — conflating a genuine drift with cosmetic re-punctuation (which §L.5 even lists as a case the gate "catches"). So **pin the canonical form** the equality is checked against: a documented normalization (case-fold, punctuation strip/normalize, whitespace collapse) applied to *both* sides before comparison. "Explicit > implicit, equality not similarity" is right — but it must be **defined equality**, or it becomes a recurring loud-failure source on every ASR bump.

3. **Compile trusts `clipHash` from the sidecar; it never reads the binary.** Reading the mp4 at compile to *verify* the hash would break compile purity (compile would reach into the vault binary). The hash is computed/verified at **ingest** (sidecar creation) and may be re-checked at **render**; **compile reads only the committed sidecar text** (`transcript`, `durationMs`, `clipHash` as an opaque token). This preserves "compile reads committed source, never the vault binary."

### L.7 (amended, ELEVATED) — the recon must RENDER, not just confirm fields
The schemaVersion-3-vs-8 gap is the **load-bearing risk** (§E.7). §L.7's checklist stands, but its **gating bar is raised**: LA-0 recon must **render fixture-902 (or a fresh minimal video-human fixture) through the current `compile → materialize → render` and eyeball that a clip actually composites** — *before* LA-1 is scoped. If 902 hasn't been exercised since v3 and does **not** render clean on v8, then **"authoring-only, downstream works" is false and LA-1 secretly contains downstream repair** (an MS-surface cost, not an LS one). Treat "does 902 render on v8?" as a first-class recon output, not an assumption.

### L.1 (amended) — `videoShape` defaults are evidence-gated
The cinematographer-v0 `videoShape` opinion (speaking vs silent video-human) **cannot be tuned until a video-human actually renders on v8** — there is no current stills exhibit, so do **not** hard-code a default before the render-proof (§L.7). Same evidence-gating discipline as every other v0 staging opinion (§I).

### L.8 (amended) — LA-1's blocked-on is an ownership + downstream dependency
LA-1's acceptance bar ("compiles + renders through the existing video-overlay path") **runs on the MS / video-overlay surface** (the recordings vault, `verify-variant-coverage`, the compositing renderer, the materialize transcribe path — which the FX SOW listed as a blocked/out-of-lane MS-08 gate). If the video-human downstream is **not green at the current schema on the MS side**, no authoring-side correctness lets LA-1 pass. So **§L.9-1 (ownership) must resolve before LA-1**, and LA-1's blocked-on list explicitly reads: **"video-human downstream green at current schema (MS)."** This is the render-proof (§L.7) viewed from the org side.

### L.9 (amended) — flag which rulings are recon-gated
Several §L.9 items **cannot be ruled until §L.7 recon lands** — flag them as such in the memo rather than asking for a premature call:
- *Item 3 (sidecar replaces vs coexists with the extract+transcribe path)* — **un-rulable** until recon shows how transcribe works on the current compiler.
- *Item 5 (videoShape defaulting)* — **un-rulable** until a video-human renders on v8 (§L.1).
- *Items 1 (ownership), 2 (durable-variant signal), 7 (bubbleStyle)* — rulable now from fixture-902 + the org structure.
- *Items 4 (compile reads sidecar), 6 (unify resolver later)* — settled by Rev G above (yes; later).

---

## Roadmap (amended)

| Track | Cut | Contents | Blocked on |
|---|---|---|---|
| hygiene | **§K.3 (do now)** | The **LS-07 labeled commit** (still uncommitted across three cuts — 920+923 entangled); the **920 + 923 stills** (close both acceptance pixels; confirm-or-kill the emphasis fork). | — |
| LS | **emphasis ruling** | Per the reframed fork (single-owner (b), phased on LS-10 trust). | Memo decision 1 + 923/920 stills |
| hygiene | **§K.1** | cc-directory-correction (§J.2 migration gap). | Other-episode frontmatter recon |
| LS | **LS-09** | `922` register-enum + hold-pad coverage (§I.3). | LS-07 commit landed |
| LS | **LS-10** | Eval harness vs the human gold set (also unblocks the emphasis trust ruling). | Human gold set |
| LS | **LS-11** | Polished C2 CLI + editor Tab-accept. | LS-10 |
| LS·LA | **LA-0** | Recon — **must render a video-human on v8** (§L.7/§E.7), confirm downstream green (MS). | ownership call (§L.9-1) |
| LS·LA | **LA-1** | Suggester emits video-human + durable variant. | **video-human downstream green at current schema (MS)** + LA-0 |
| LS·LA | **LA-2** | Sidecar + unique-take deduction + normalized-equality gate (§L.4/L.5). | LA-1 |

**Sequencing (unchanged from the Rev F review, reaffirmed):** re-derive the 923 emphasis/size from the IR *(done)* → land the LS-07 commit → eyeball 920 + 923 stills *(closes both pixels and the emphasis fork)* → finalize the doc to what the stills showed → recon other-episode frontmatter before scoping §K.1. The live-action track slots after, and **LA-0's first move is non-negotiable: render a video-human on the current schema before §L is upgraded from "design" to "as-built contract."** Do not let "the downstream already exists" carry a v3 fixture's weight into a v8 build — that is the emphasis-seam trap, one layer down.

---

*Rev G's contribution is discipline, not new scope: it refuses to let two quiet rots set in — a model label that no-ops while the doc claims it fires (emphasis), and a v3 fixture asserting a v8 capability (live-action). Both are the same failure — prose a half-step ahead of evidence — and both are now gated on the same thing: render it and look. The decisions are consolidated in the companion memo; nothing in §L is built; LA-0 renders before §L hardens.*
