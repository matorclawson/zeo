# SOW — Phase LS · Live-Action (Rod the human / the `recording` moment kind) — **Design Proposal, Rev A**

**Status:** 🟡 **DESIGN PROPOSAL — NOT RECON'D, NOT RULED, NOT BUILT.** This is a pre-build design to put before the architect *in the same batch* as the pending emphasis-seam fork and the §J.2 / cc-directory-correction queue. Nothing here is implemented. The **grep-first recon (§7) is the gating first step** — it confirms or kills the central assumption that live-action Rod slots into the *existing* video-overlay-variant machinery rather than needing a parallel binding. Claims below are marked **[fact]** (from the Makefile or the 923 IR, both in hand), **[inferred]** (a strong prior from those anchors, to be confirmed by recon), or **[decision]** (an open call for the architect).

**Doctrine (unchanged, governing):** *the model proposes source; humans freeze it; everything downstream is deterministic.* Plus the operator's three standing principles, which this design is built to honour: **convention over configuration**, **one best way to do things**, **explicit is better than implicit**. And the standing lesson freshly re-learned: *reality wins — re-grep before trusting* (this doc asserts a design, not a verified mechanism).

---

## 0. The problem, in one paragraph

Some episodes feature **Rod, the actual human**, as one or more **pre-recorded video clips** — not an animated sprite, not TTS. Two kinds of clips exist: **durable, always-reused segments** (intro, outro, sponsor thanks, like-and-subscribe CTA) whose identity is finite and stable, and **unique per-episode takes** whose *content* (what Rod says in this episode) is not knowable at type-authoring time and would bloat the TypeScript registry if forced in. The authoring question is: a writer writes a brief in plain narration — how does the system know *which clip* is Rod, without the writer ever typing a filename, and without putting a fuzzy guess inside the deterministic compiler? This SOW answers: the clip is a **`variant` binding** resolved from the words Rod actually says, where "the words" are a committed **ASR sidecar** beside each clip. The file is known because the words are — written down, on both sides, before any match is made.

---

## 1. Doctrine alignment (why this shape, not the obvious one)

**The obvious-but-wrong shape** is a filename in the prose: *"Rod appears in file123.mp4 and says Hello."* It couples a human story to asset paths, breaks on re-encode/rename, and points a deterministic parser at non-deterministic text — the exact anti-pattern the cast-model ruling rejected for option (b). We do not do this.

**The right shape reuses the seam the project already runs on.** The cast ruling (§D, ruled **(a)**) split authoring cleanly: the model says *who* and *what* (speaker, text, cast); the freeze/compile gate says *which concrete asset*. Live-action Rod is the same split applied to a *recorded* asset:

- The model extracts, from narration, exactly what it always extracts — `speaker: rod`, `text`, `beat`, `register`, `cast`. **No new intent vocabulary; `@sa/intent` stays frozen** (beats/registers/emphasis untouched — this is a moment-*kind* + character-*species* + resolution feature, orthogonal to the intent enums).
- The concrete clip is a `variant` — and `variant` is **already excluded from `@sa/intent`** by design ("per-character, asset-registry-driven"), precisely because it resolves at the freeze/compile gate, not from prose. **[fact, from the cc recon / SOW §B]**
- The resolution from words → variant is **proposal + exact ratification**: the model proposes a candidate, a deterministic string check ratifies it. Same trust model as cast extraction, and the reason it is safe to let the model do.

The three principles, made concrete (and the design point each one forces):
- **Explicit > implicit** → the match is **checked equality**, never similarity. The chosen clip's transcript must *equal* the moment's `text`; ASR drift fails loud. No cosine-similarity-and-hope.
- **One best way** → **one resolution rule**, total and documented: a moment's `text` matches exactly one candidate transcript → that's the clip. Ambiguity (two clips transcribe alike) or no-match is **not** a heuristic tiebreak — it is a **loud error the human resolves** (edit the brief, or re-record).
- **Convention over configuration** → the sidecar's existence and location are **derivable, not declared**: `<take>.mp4` ⟹ `<take>.asr.json`, always. No manifest pointing clips at transcripts.

---

## 2. The data model

### 2.1 `rod` is a character whose *species* is `recording`
Live-action-ness is a property of the **character**, not the beat. The character registry marks `rod` (the human — **distinct from the animated `profrod`**) with a new species `recording`, alongside the existing `human` / `duck-mage`. **[fact]** species is already an IR concept — the 923 IR carries `"species": "human"` / `"duck-mage"`, resolved from the charactersDir. **[inferred]** `rod` may already be a known character id (the Makefile references a `recordings/rod/` vault dir and `link-media` symlinks it; the 902 fixture used `observe-rod`); recon §7 confirms whether `rod` exists or must be added to `CHARACTER_IDS`.

Consequence: **`speaker: rod` auto-implies `audio.kind: recording` at compile.** The LLM never has to know a clip exists; it labels `speaker: rod` like any other speaker. The compiler reads the species off the registry and branches. This is the convention that keeps the authoring surface unchanged.

### 2.2 A new `audio.kind: recording`
**[fact]** `audio.kind` is already a discriminant — the 923 IR shows `"kind": "speech"`. So this **extends an existing enum**, it does not invent a field. A `recording` moment's audio:

```yaml
- id: hook-01
  intent: { beat: hook }
  audio:
    kind: recording                         # NEW — pre-rendered AV, not TTS
    speaker: rod
    text: "Hey everyone, welcome back."      # == the clip's sidecar transcript (see §3/§4)
    register: warm-cta                       # still labelable (caption/bubble styling); does NOT route TTS
  characters:
    - id: rod
      variant: welcome-take-2                # the clip binding → resolves to recordings/rod/welcome-take-2.mp4
      action: speaking
```

Notes: `register` is still a valid label (it can style captions/bubbles) but for a recording it does **not** route Rime TTS — Rod's real voice is in the clip. `bubbleStyle` for a recording is an **[decision]** (does Rod get a speech bubble, or does the composited clip replace it?) — recon the video-overlay renderer, then rule.

### 2.3 The brief carries no filename, ever
The writer writes narration:

> Rod looks into the camera. "Hey everyone, welcome back." Then Quackster pops in…

The suggester emits the moment above **minus the `variant`** in the first increment (the human binds it), or **with a proposed `variant`** once §4's deduction lands. Either way the filename lives only in the frozen moments YAML and the sidecar — **never the brief.**

---

## 3. The sidecar — the clip's committed metadata (the keystone)

When a clip lands in the recordings vault, it is **ingested once**: ASR'd and ffprobed into a sidecar committed beside (a pointer to) the asset.

### 3.1 Convention (derivable, no manifest)
`recordings/rod/welcome-take-2.mp4` ⟹ `recordings/rod/welcome-take-2.asr.json`. Always. The sidecar's path *is* the clip's path with a swapped extension — no registry entry maps one to the other. **[decision]** the vault lives under `SA_MEDIA_ROOT` (git-ignored binaries); the **sidecar is committed source** (text, reviewable), so it likely lives in-repo keyed to the clip identity — recon §7 settles where committed sidecars sit relative to the vault.

### 3.2 Contents
```json
{
  "clip": "rod/welcome-take-2.mp4",
  "clipHash": "sha256:…",        // bytes of the mp4 — re-encode invalidates loudly
  "asrVersion": "speechmatics-…",// ASR isn't byte-deterministic; version it
  "transcript": "Hey everyone, welcome back.",
  "durationMs": 1840,            // ffprobe — the clip's real length
  "wordTimings": [ … ]           // optional, for caption sync
}
```

### 3.3 The keystone insight — the sidecar decouples compile from the binary
Because the sidecar carries **transcript + durationMs + clipHash**, the **compiler reads the sidecar (committed source), not the mp4 (vault binary).** This buys two things at once:
1. **Compile stays pure** — it reads committed, deterministic source, never reaches into the media vault. (The vault mp4 is touched only at **render**, for compositing.)
2. **Recording moments get *real* durations at compile** — better than TTS moments, which must wait for materialize. The sidecar is the compile-time proxy for the clip.

This means **materialize for a recording moment is a near-noop** (duration is already real; no Rime synthesis; ASR already done at ingest). The expensive per-moment Speechmatics/Rime cost that materialize pays for TTS moments is, for recordings, **pre-paid once at ingest** and cached on `clipHash` forever. **[inferred → confirm]** that the materializer can be taught to skip synthesis for `kind: recording` and trust the sidecar.

### 3.4 Ingest is a new make target, in the `normalize-recordings` family
A `make ingest-recordings` (working name) target: for each clip lacking a current sidecar (or whose `clipHash` changed), ASR + ffprobe → write the sidecar. Idempotent, cache-keyed on `clipHash`. **[fact]** the local ASR/TTS microservice already exists (`make voice-worker`, `services/audio-ml`), and `normalize-recordings` already establishes the "process clips in the vault" pattern.

### 3.5 The sidecar is derived-data-committed-as-source (same category as the generated moments file)
So it inherits that category's discipline: it carries `asrVersion` + `clipHash`, and a **regenerate-and-diff gate** (re-ASR, assert the committed sidecar still matches) catches model/version drift — exactly the suggester's own provenance pattern. A human can read `welcome-take-2.asr.json` and see Rod's words; git-diff-is-review applies.

---

## 4. Resolution — words → variant, at authoring time

### 4.1 Where it runs: **authoring/suggest time, never compile**
The sidecar→variant match is the model's **authoring-time** job, frozen by commit. **Compile stays pure and just trusts the frozen `variant`.** Pushing the match into compile would put a fuzzy-adjacent step inside the deterministic core — the one place it must never live. The human reviews the chosen file in the git diff (the frozen moments), as with every other suggester proposal.

### 4.2 The rule (one, total, explicit)
For a given episode, the resolver loads the candidate transcripts (see §4.4) and matches the brief's narration line for a `rod` beat against them:
- **Exactly one transcript equals the moment's `text`** → bind that clip's `variant`. The suggester sets `moment.text` *to* the matched transcript, so text == transcript **by construction** (no "intended vs actual" drift).
- **Zero or ≥2 matches** → **loud error** at suggest/freeze time, human resolves (edit the brief to match a real take, or record/ingest one). Never a heuristic pick.

### 4.3 Defense-in-depth ratification (the explicit-equality gate)
Even though §4.2 makes text == transcript by construction, the **freeze gate / compile re-asserts** `moment.text === sidecar(variant).transcript`. This is cheap and catches: a human hand-editing `text` after the fact, a sidecar regenerated under a new `asrVersion`, or a `clipHash` mismatch. Fail loud, never silently mismatch.

### 4.4 The registered-vs-unique candidate pool — **OPEN DESIGN QUESTION**
This is the one place the elegant "one resolver" framing may over-unify, and I will not assert it as settled:
- **Unique per-episode takes** are unambiguously transcript-matched (their whole point is content the registry can't hold).
- **Durable registered segments** (intro/outro/sponsor/CTA) are finite and typed (the existing `new-video-variant` registry). They may be referenced by the brief two ways: **(a) by content** (the writer writes the intro's words → transcript-match, same pool) or **(b) by role/slot** (the writer writes "[intro]" / "Rod opens" → no transcript to match → resolved by *named role*, a different binding).
- If only (a) ever happens, one resolver / two candidate sources (typed-registry-with-sidecars **+** episode sidecars) is genuinely "one best way." If (b) is real, role-slots are a *second* binding mechanism and forcing them through transcript-match is a stretch.
- **[decision]** which reference modes are in scope, and whether registered segments get sidecars too (unifying the pool) or stay typed-name picks. **My recommendation:** first increment binds registered segments by their **typed variant name** (finite, human/suggester picks the name — explicit and trivial) and reserves **transcript-deduction for unique takes**; unify into one resolver only if recon shows registered references are consistently content-bearing. Defer, don't over-build.

---

## 5. Pipeline branches (what actually changes downstream)

The genuinely new code, by stage. **[inferred]** pending recon of the video-overlay path:
- **Ingest (new):** clip → sidecar (ASR + ffprobe + hash). §3.4.
- **Suggest/author:** resolve `rod` beats → `kind: recording` + bound `variant` (§4); the `speaker ∈ cast` assertion already covers `rod`.
- **Compile:** read species off the registry → `rod` ⟹ `kind: recording`; read the sidecar (not the vault) for `text`/`durationMs`; re-assert the transcript-agreement (§4.3). **Stays pure** (reads committed source only).
- **Materialize:** for `kind: recording`, **skip Rime synthesis and ASR** — trust the sidecar (near-noop). TTS moments unchanged.
- **Render:** composite the clip through the **existing video-overlay path** (the `verify-variant-coverage` machinery already proves a variant resolves to a real clip on disk) instead of drawing an animated sprite.

The determinism story improves, not worsens: a recording moment's full timing is fixed at compile from committed source, so the IR is *more* deterministic than a synthesized one.

---

## 6. Coordination & ownership

**[decision]** This straddles **Phase LS** (authoring: the suggester emitting `recording` moments + the sidecar resolution) and **Phase MS / video-overlay** (the recordings vault, the variant registry, `verify-variant-coverage`, `normalize-recordings`, the compositing renderer). The discussion's framing stands: *the grep-first move is to read the existing video-overlay-variant registry and slot `rod` into that, not invent a parallel binding.* Ownership of the cut series — LS-branded, MS-branded, or a joint track — is the architect's call. The new `recording` audio kind + species touch `@sa/episode-ir` (the IR contract), which is a shared, locked surface — additive only, and gated like any IR change (`SCHEMA_VERSION` implications are a §7 recon item).

---

## 7. Recon checklist (grep-first, **gating** — nothing is built before this lands)

The honest unknowns. Each is a `grep`/read against the live repo, not an assumption:
1. **The variant registry:** where is the video-overlay-variant union/registry defined, and how does a `variant` string resolve to a concrete clip path today? (`new-video-variant`, `verify-variant-coverage.mjs`.) Does live-action slot in additively?
2. **The character registry / species:** where do `CHARACTER_IDS` / species live? Is `rod` already an id? Where would species `recording` be added? Is `rod` distinct from `profrod` there?
3. **`audio.kind` enum:** where is it defined in `@sa/episode-ir`, and what does adding `recording` cost (schema version? the throwing validator? downstream consumers)?
4. **The materializer:** how does it branch on `audio.kind` today, and can it be taught to no-op synthesis for `recording`?
5. **The renderer / video-overlay composite path:** how are existing video-overlay variants composited, and does a `rod` speaking-clip ride that path unchanged? What happens to `bubbleStyle`?
6. **The recordings vault + sidecar location:** `recordings/rod/` layout, `normalize-recordings`, `SA_MEDIA_ROOT`; where do *committed* sidecars sit relative to git-ignored binaries?
7. **Registered-segment reference today:** how are intro/outro/sponsor/CTA referenced in existing episodes — by content or by role/name? (Settles §4.4.)
8. **ASR determinism:** what ASR does ingest use (the `voice-worker`?), and what `asrVersion` discipline do we need for the regenerate-and-diff gate?

---

## 8. Proposed cut sequence (phased; de-risks the new moment kind before the smarts ride on it)

- **LA-0 — recon (§7).** Output: a one-page findings memo + this doc upgraded from "proposal" to "design", with the open decisions ruled. No code.
- **LA-1 — the `recording` moment kind, human-bound.** Add species `recording` + `rod`; the `audio.kind: recording` enum; compile/materialize/render branches; the sidecar schema + `make ingest-recordings`; `verify-variant-coverage` integration. **The human binds `variant` explicitly** (no deduction yet). Acceptance: a fixture brief with a Rod beat → a hand-bound moment → **compiles + renders** with the real clip composited. This proves the *kind* end-to-end before any matching intelligence.
- **LA-2 — sidecar deduction for unique takes.** The suggester loads the episode's sidecars, transcript-matches (§4), proposes the `variant`, sets `text` = transcript; the freeze/compile gate ratifies (§4.3); ambiguity/no-match errors loud. Acceptance: the same fixture, now with the variant **deduced**, freeze round-trip golden green.
- **LA-3 (maybe) — unify the resolver / registered-segment deduction**, only if §7 item 7 shows it earns its place.

Each cut is its own reproducible, idempotent, repo-root-no-arg, macOS-portable tarball, gated against the real `tsconfig.base.json` and `eslint .` (the whole package, tests included — the freshly-relearned lesson), with `verify.sh` before `make verify-full`.

---

## 9. Open decisions for the architect (enumerated, batchable with the current queue)

1. **Ownership** — LS, MS, or joint track? (§6)
2. **`bubbleStyle` for recordings** — speech bubble, or the composited clip stands alone? (§2.2)
3. **Registered-segment reference** — content-matched into one pool, or typed-name picks kept separate? My lean: keep separate for LA-1/2, unify only if earned. (§4.4)
4. **Sidecar location** — committed-in-repo keyed to clip identity vs beside the vault binary. (§3.1)
5. **Compile reading the sidecar** — confirm compile may read the committed sidecar for `text`/`durationMs` (my recommendation: yes — it's committed source, not the vault binary, so purity holds). (§3.3)
6. **`audio.kind: recording` IR change** — additive enum extension; does it bump `SCHEMA_VERSION`? (§7.3)
7. **The agreement direction** — suggester sets `text` = transcript (recommended), vs human authors `text` and the gate checks it. (§4.2/4.3)

---

## 10. Out of scope (creep fence)

- **Auto-proposing among many takes by quality/delivery** (the model picking the "best" of several near-identical takes) — LA-2 matches by transcript equality only; choosing among equal-transcript takes is the §4.2 *error* case, resolved by the human, not a ranking heuristic.
- **Multiple clips per beat / b-roll / picture-in-picture** — a recording moment is one clip; multi-clip composition is a later, separate feature.
- **Non-Rod live-action characters** — the design generalizes (species `recording` is per-character), but the first cuts target `rod` only; other humans are grandfathered in later.
- **Editing/trimming clips in-pipeline** — clips are ingested as-is; trimming is a vault-side concern, not authoring.
- **The brief proposing recordings it has no sidecar for** — a no-match *error*, not a "generate a clip" path. We never synthesize Rod.

---

## 11. Acceptance criteria (for the built cuts)

- **LA-1:** a Rod fixture brief → a hand-bound `recording` moment → `compile` clean (real duration from the sidecar, transcript-agreement asserted) → `materialize` no-ops synthesis for the recording → `render` composites the real clip; `verify-variant-coverage` green. Determinism: same frozen `.md` + same sidecars → byte-identical IR.
- **LA-2:** the same fixture with the `variant` **deduced** by the suggester from sidecars; freeze round-trip golden (regenerate → committed episode, byte-for-byte); a negative golden for the ambiguity/no-match error; the agreement-ratification gate covered.
- **Throughout:** `@sa/intent` vocabulary unchanged; `compile-002` / `determinism` / `compile-920` goldens still green; no LLM in `compile()`; the clip filename never appears in a brief.

---

*The file is known because the words are. The writer writes what Rod says; ingest writes the words down beside the clip; the model matches words to words and proposes the binding; a string-equality gate ratifies it; a human commit freezes it; and compile — reading committed source, never the binary — trusts the frozen variant. Model proposes, human freezes, downstream is deterministic — the same line the whole project runs on, now pointed at a camera. **Pending recon (§7) and the architect's rulings (§9); nothing here is built.***
