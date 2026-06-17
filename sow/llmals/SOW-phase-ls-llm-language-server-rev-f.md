# SOW — Phase LS · LLM-as-Language-Server (Intent Authoring) — Master Implementation Guide (Rev F)

**Status:** 🟢 LS-00→LS-08 shipped & green (the product loop is proven through compile — see Rev E). 🟡 **Rev F adds the design for live-action authoring — teaching the suggester to write *Rod-the-human* (video-overlay) moments — grounded in a live read of the existing video-overlay implementation (fixture-902's source + IR).** Rev F does **not** resolve Rev E's open emphasis-seam fork; that and the §J.2 / cc-directory-correction queue remain before the architect, and the live-action decisions (§L.9) join that same batch.

**Supersedes:** Rev E. **Carries forward verbatim** everything not amended here — the doctrine (D-1…D-7), the determinism HARD invariant (§7), the divergence log (§A), frozen vocabulary (§B), the as-built ledger (§C, with one row added below), the cast ruling (§D), lessons (§E), architecture (§F), coordination (§G), acceptance (§H), enhancement ledger (§I), LS-08 as-built (§J), and the tracked-cuts queue (§K). Rev F **amends** the roadmap and **adds §L** (live-action authoring).

**Governing doctrine (unchanged):** *the model proposes source; humans freeze it; everything downstream is deterministic.* Plus the operator's three standing principles, which §L is built to honour: **convention over configuration**, **one best way**, **explicit > implicit**. And the freshly-relearned lesson: *reality wins — re-grep before trusting* — which is why §L is rewritten around the fixture-902 evidence rather than my earlier (partly wrong) proposal.

---

## 0.2 Current status & open queue (Rev F snapshot)

**Settled and green:** LS-00→LS-08 applied to `feat/54-arxiv`; `content:gen` builds 15 collections / 123 documents; 920 renders clean and is pinned by `compile-920`; 923 (the product-loop canary) compiles clean — 0 diagnostics, 7/7 invariants, hash-consistent end to end (`d9e16176`). The brief is a first-class schema-validated source; `briefToEpisode` derives a frozen, compiling episode.

**Open before the architect (one batch):**
1. **The emphasis-seam fork (from Rev E review).** The `emphasis → size` lowering **no-ops on suggester-generated episodes** because cinematographer-v0 pre-fills `size`, so authored-wins keeps the cinematographer's value and `emphasis: high` never bumps anything (923's `explain-01` is `md`, not the `lg` §B predicts). Decision: (a) emphasis is a *hand-author override*, the no-op is correct, fix the doc (§B/§H/§I.2) + add a divergence row; or (b) emphasis should drive size even on generated paths → a code cut (suggester leaves `size` unset when it emits `emphasis`, or `stageBeats` applies it) + a re-pinned 923 golden. **Until ruled, 923 must not be described as "exercising" the seam, and the render is "pending stills," not "mechanical."**
2. **§J.2 / cc-directory-correction (§K.1).** The migration gap (live episode tree cc-unvalidated; `001` duplicated; `999` stranded). Not a one-liner — once episodes go cc-validated, every episode must pass the strict moment-protocol schema (923 passes via the comment-block; the others are unverified). Recon gates the scope.
3. **Live-action authoring (§L, new).** Designed below; recon-gated (§L.7).

**Standing hygiene (elevated):** the **LS-07 labeled commit is still uncommitted across three cuts** (the `compile-920` golden + `.snap` + the 920 fixture + the staged `content/episodes/920` + the `git rm` of `002-loops-forever.json.bak`). 920 and 923 are now entangled in one uncommitted tree — **land this before LS-09 or the live-action work.** Two stills reviews (920, 923) remain the only check on whether cinematographer-v0 output is *usable*; they also confirm-or-kill the emphasis fork in one pass.

---

## C (amended) — ledger row

Add to the as-built ledger; everything else in §C stands:

| # | Tarball | What it did | State |
|---|---|---|---|
| **LS-08 ②** | `phase-ls-08-brief-to-episode` (+lint-fix) | The loop core; goldens (45 narrative-author tests; the freeze round-trip); 923 derived + compiles clean. **Post-apply fix:** three strict-rule violations in the goldens file (`no-confusing-void-expression` ×2, `no-non-null-assertion`) escaped because the sandbox linted `src/` only; `lint:ci` runs `eslint .` (tests included) and caught them. Corrected; generation logic untouched (923 byte-identical). **New standing lesson §E.6: gate with `eslint .`, not a hand-listed file set — strict rules that fire only on test files never get checked otherwise.** | Applied, green |

---

## L. Live-action authoring — the `video-human` moment, written by the suggester **[Rev F — design, recon-gated]**

The question Rev F answers: when **Rod-the-human appears as one or more pre-recorded clips**, how does a writer get that into an episode from plain narration — without ever typing a filename, and without a fuzzy guess inside the deterministic compiler? The answer is grounded in a fact that narrows the work dramatically: **the downstream already exists.**

### L.0 — What already exists (fixture-902, read directly — `[fact]`)
`content/episodes/902-fixture-attention-video-overlay.md` is the **hand-authored** smoke test for the pre-Phase-LS **T5 `phase-e1-video-overlay`** pipeline. Its source + compiled IR establish the real shape — this is not a proposal, it is the implemented contract:

- **`rod` is a character with species `video-human`** (distinct from the animated `profrod`, species `human`). `meta.characters: [rod, profrod, mator, quackster]`; the IR stamps `"species": "video-human"` on rod's entries. The sprite `actions.json` (`idle`/`speaking`) lists `compatibleWithCharacters: [mator, profrod, quackster]` — **`rod` is excluded**, because a video-human is composited, not sprite-animated.
- **The clip is selected by `variant`**, resolved by convention to `recordings/<character>/<variant>.mp4`. Rod's speaking moments author `variant: intro` → `recordings/rod/intro.mp4`; `variant: closing` → `recordings/rod/closing.mp4`. **(This corrects my earlier proposal: the binding is `variant`, not a new field, and not register-keyed — register and variant merely coincided in the fixture.)**
- **There is NO new `audio.kind`.** `audio.kind` stays `speech`; the compiler **derives `audio.audioSource: "video"`** (from the species) and resolves `audio.audioFile` from the variant. The audio-report confirms the materializer treats these as on-disk video (`ttsCalls: 0`, `recordings/rod/intro.mp4` `ok-on-disk`) and uses the clip's **real duration** (18,920ms / 13,440ms) rather than a text estimate.
- **`videoShape`** is an authored per-character field — the on-screen mask/frame (`rounded-rect`, `circle`, `sticker-card-tilted`).
- **A silent video-human observer** uses `variant: "default"`, `action: "idle"` (rod in the corner while profrod teaches) — **cast-(a) vindicated a third time, on a new species:** presence is extraction (rod is in the beat's cast, silent), speaking binds a content clip.
- **`text` is, today, a hand-authored placeholder.** The fixture's own comment says it plainly: *"His on-screen caption text comes from his recorded clip's transcription, so the `text:` for rod is an expected/placeholder line — the real caption is whatever Rod actually says on tape."* The real caption is produced by transcription in the **extract+transcribe** path at materialize.

**Caveat (`[fact]`, gates recon):** the fixture IR is `schemaVersion: 3`; the current compiler is at **8** (923). These fields (`species: video-human`, `audioSource: video`, `videoShape`, variant→clip resolution) are real but may have evolved. §L.7 confirms them against the *current* compiler before anything is built.

### L.1 — What LLMaLS actually owes (the authoring side only)
Because compile/materialize/render of video-humans already works, Phase LS's job is narrow and authoring-only: **teach the suggester to emit a `video-human` moment from narration, and resolve *which clip* the writer means.** Three pieces:

1. **The suggester emits video-human moments.** From a brief's `## Story`, it extracts what it always extracts — `speaker: rod`, `text`, `beat`, `register`, `cast` — and emits a moment whose rod character entry carries the video-human staging (variant + videoShape). `speaker: rod` needs **no new vocabulary**; `video-human` is read off the character registry at compile, exactly as today. `@sa/intent` stays frozen.
2. **cinematographer-v0 learns a `videoShape` opinion.** `videoShape` is a staging decision (like position/size), so `stagingDefault` must assign a default for video-human characters (speaking vs silent-observer), the same authored-wins way it assigns size. New v0 staging concern — small, and it is the one place the suggester path differs from a sprite character.
3. **Variant resolution — the heart of the question** (§L.3).

### L.2 — The durable / unique split (now precisely shaped by the evidence)
- **Durable, always-reused segments** — intro, outro/closing, sponsor, like-and-subscribe CTA — are **finite, named variants** whose clips already live in the vault (`recordings/rod/intro.mp4`, `…/closing.mp4`). Their identity is stable; the variant name *is* the segment.
- **Unique per-episode takes** — Rod saying something specific to this episode — have content the registry can't hold; their variant is episode-specific and their selection must come from the words.

### L.3 — Resolution (one rule; explicit; convention-bound)
- **Durable segments:** the suggester binds the named variant by a small, total **convention** — e.g. an opening rod beat → `variant: intro`, a closing rod beat → `variant: closing` (recon §L.7 reads how 902-class episodes signal these; beat/register are the candidates, since `intro`/`closing` are both). Finite set, deterministic, no matching needed. (Or the human binds it — trivial, it's a short enum.)
- **Unique takes:** resolved from the words via the **ASR sidecar** (§L.4). The suggester matches the narration line to the clip transcripts and proposes the variant; **exactly one transcript-equality match → that clip**; zero or ≥2 → a **loud error** the human resolves (edit the brief, or record/ingest a take). Never a similarity heuristic.
- **One resolver, two candidate sources** is the *aspiration* (durable variants with sidecars + episode sidecars in one pool) — but **deferred** until recon (§L.7 item 7) shows durable segments are referenced by content, not purely by role. First cuts keep the durable path as named-variant binding and reserve transcript-deduction for unique takes. *(Don't over-unify ahead of the evidence — the Rev E lesson.)*

### L.4 — The sidecar (the keystone, and the LLMaLS-specific contribution)
When a clip lands in the vault, it is **ingested once** — ASR'd + ffprobed into a sidecar committed beside the clip identity: `recordings/<char>/<variant>.mp4` ⟹ `recordings/<char>/<variant>.asr.json` (derivable, no manifest). Contents: `{ clip, clipHash (sha256 of the mp4), asrVersion, transcript, durationMs, wordTimings? }`.

What the sidecar buys, sharpened by the fixture evidence:
- **It replaces the placeholder.** Today `text` is an expected/placeholder line and the real caption is transcribed at materialize (§L.0). With the sidecar, the suggester **freezes the clip's real transcript as `text` at authoring time** — `text == transcript` by construction, verified, reviewable in the git diff. The placeholder problem the fixture comment flags **goes away**, and captions stop depending on a materialize-time transcription.
- **It decouples compile from the binary.** Because the sidecar carries `transcript + durationMs + clipHash`, **compile reads the sidecar (committed source), never the vault mp4** — so compile stays pure *and* a video-human moment gets its **real duration at compile** (today the real duration appears via the materialize/clip path; the sidecar lets compile have it from committed source). The mp4 is touched only at render (compositing). Materialize for a video-human becomes a near-noop.
- **It is derived-data-committed-as-source** (same category as the generated moments file): `asrVersion` + `clipHash` + a regenerate-and-diff gate; a re-encode changes `clipHash` and invalidates loudly.

`make ingest-recordings` (working name) writes/refreshes sidecars, idempotent on `clipHash`, in the `normalize-recordings` family, using the existing local ASR (`make voice-worker` / `services/audio-ml`).

### L.5 — The ratification gate (explicit equality, defense-in-depth)
Even though §L.4 makes `text == transcript` by construction, the **freeze gate / compile re-asserts** `moment.text === sidecar(variant).transcript`. Cheap; catches a hand-edited `text`, a sidecar regenerated under a new `asrVersion`, or a `clipHash` drift. This is the explicit-equality discipline the operator's principles demand — never "close enough."

### L.6 — Doctrine fit (why this isn't a hack)
The filename never appears in a brief; it lives in the frozen moments (`variant`) and the sidecar (transcript), both reviewable source. The model proposes *who/what/which-take*; a string-equality gate ratifies; a human commit freezes; compile reads committed source and trusts the variant. Convention (sidecar path derivable), one best way (one transcript-match rule), explicit (checked equality) — all three principles hold, and the seam is identical to cast extraction.

### L.7 — Recon checklist (grep-first, **gating** — confirm the current compiler, since the fixture IR is schemaVersion 3)
1. **Species:** confirm `video-human` exists in the **current** character registry / `@sa/episode-ir` and how `audioSource: video` is derived from it.
2. **Variant → clip:** the resolution rule `recordings/<char>/<variant>.mp4` in the current renderer/materializer; how `verify-variant-coverage` checks it.
3. **`audio.kind`/`audioSource`/`audioFile`:** their current schema (the fixture is v3; we're at v8) — additive cost, validator, consumers.
4. **`videoShape`:** the current enum + where it's authored/validated; how the renderer masks the clip.
5. **The extract+transcribe path:** how the materializer transcribes a clip today (the path the sidecar would *pre-empt*); can it consume a committed transcript instead?
6. **Silent video-human:** how `variant: default`/`action: idle` renders for a non-speaking video-human (held frame? loop?).
7. **Durable-segment reference:** how 902-class episodes signal intro/closing — by beat, register, or explicit variant? (Settles §L.3's convention.)
8. **Sidecar location:** where committed sidecars sit relative to the git-ignored vault binaries.

### L.8 — Proposed cut sequence (de-risks; downstream already exists so LA-1 is small)
- **LA-0 — recon (§L.7).** A findings memo; upgrade §L from "design" to "as-built contract." No code.
- **LA-1 — the suggester emits a video-human moment, durable-segment variant.** Suggester recognizes `rod`/`video-human`; cinematographer-v0 defaults `videoShape`; durable variant bound by the §L.3 convention (or human-bound). Acceptance: a **brief** with a Rod intro/closing → derived moments → **compiles + renders** through the existing video-overlay path. (Proves the *authoring* of an already-working downstream.)
- **LA-2 — the sidecar + unique-take deduction.** `make ingest-recordings`; the sidecar schema; the suggester transcript-matches unique takes, freezes `text = transcript`; the ratification gate (§L.5); ambiguity/no-match errors. Acceptance: a brief with a unique Rod take → variant **deduced**, freeze round-trip golden green, negative golden for the error case, captions now from frozen transcript (no materialize-time transcribe).
- **LA-3 (maybe) — unify the resolver** (durable + unique in one pool), only if §L.7-item-7 earns it.

Each cut: its own reproducible, repo-root/no-arg, macOS-portable tarball; gated against the real `tsconfig.base.json` and **`eslint .`** (whole package, tests included — §E.6); `verify.sh` before `make verify-full`. Fixtures in the LS-reserved block (924+, since 920–923 are taken).

### L.9 — Open decisions for the architect (join the §0.2 batch)
1. **Ownership** — LS, Phase MS / video-overlay, or a joint track? (The downstream is MS's; the authoring is LS's.)
2. **Durable-variant signal** — beat, register, or explicit cue maps to the named variant? (§L.3)
3. **Sidecar vs the existing extract+transcribe** — does the sidecar *replace* the materialize-time transcription (freeze the transcript as source), or coexist? My lean: replace — it makes captions deterministic source and removes the placeholder. (§L.4)
4. **Compile reads the sidecar** — confirm compile may read the committed sidecar for `text`/`durationMs` (purity holds; it's committed source, not the vault binary). (§L.4)
5. **`videoShape` defaulting** — the cinematographer-v0 opinion for speaking vs silent video-human. (§L.1)
6. **Unify resolver now or later** (§L.3) — my lean: later.
7. **`bubbleStyle` for a speaking video-human** — fixture-902 uses `speech`; keep, or let the composited clip stand alone? (§L.0)

### L.10 — Out of scope (creep fence)
Picking the "best" of several equal-transcript takes (that's the §L.3 *error* case, human-resolved, not a ranking); multiple clips per beat / b-roll / PiP; non-Rod live-action humans (the design generalizes per-species, but first cuts target `rod`); in-pipeline clip trimming (vault-side); ever *synthesizing* Rod (a no-match is an error, never a generate path).

---

## Roadmap (amended)

| Track | Cut | Contents | Blocked on |
|---|---|---|---|
| LS | **LS-09** | `922` register-enum superset guard + the **hold-pad-boundary** coverage (§I.3 — 920 and 923 are both all-speech; still unexercised on suggester source). | LS-07 commit landed |
| LS | **LS-10** | Eval harness vs the **human** gold set; HUD easy-mode lane. | Human gold set (parallel) |
| LS | **LS-11** | The polished C2 CLI (real-llm wiring around the LS-08 core), then editor Tab-accept. | LS-10 |
| LS·LA | **LA-0/1/2(/3)** | **Live-action authoring (§L):** recon → suggester emits video-human + durable variant → sidecar + unique-take deduction → (maybe) unified resolver. | §L.7 recon + §L.9 rulings; ownership call |
| hygiene | **§K.1** | cc-directory-correction (the §J.2 migration gap). | Other-episode frontmatter recon |
| hygiene | **§K.3** | The LS-07 labeled commit; the 920 + 923 stills reviews. | — (do now) |

Sequencing recommendation unchanged from the Rev E review: (1) re-derive the 923 emphasis/size from the IR and rule the fork; (2) land the LS-07 commit; (3) eyeball 920 + 923 stills (closes both acceptance pixels and the emphasis question); (4) then finalize the doc to what the stills showed; (5) recon other-episode frontmatter before scoping §K.1. The live-action track (§L) slots after the tree is clean, or in parallel if the architect assigns it to the MS surface.

---

*Rev F's contribution: the live-action question — "how does it know which file?" — is answered without a filename in the brief and without a guess in the compiler, by reusing the binding the repo already has (`variant` → `recordings/<char>/<variant>.mp4`, species `video-human`, `audioSource: video`) and adding only what's missing upstream — a suggester that emits video-human moments and an ASR sidecar that turns the clip's words into committed, verified source. The file is known because the words are written down, on both sides, before the match is made. The downstream already renders it; LLMaLS only has to learn to write it. **Pending the §L.7 recon and the §L.9 rulings — nothing here is built; and Rev E's emphasis fork is still the architect's to settle first.***
