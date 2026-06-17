# SOW — Phase LS · LLM-as-Language-Server (Intent Authoring) — Master Implementation Guide (Rev P)

**Status:** 🟢 **Rev O is RATIFIED by Master Claude as the as-built record and the operator-lane spec, with five amendments — Rev P folds them in.** The LS-lane spine (10a→10e) is complete, shipped, committed, green; **LS-10f (the reducer guard) is now also shipped, gated, and green** (the one code ruling: *build the `isEmphasis` guard — the core defending its invariant is doctrine, not optional*), bringing `npm test -w @sa/narrative-author` to **106 green, no skips**. Rev P records LS-10f as-built (§Y.10), **sharpens the single most important reconciliation in the doc** — *why* LS-10d resolves rather than evades Rev N's deferral (§Z.7 #3, re-amended to Master Claude's discriminator) — **demotes the R2 honesty rule from "solved" to "prose-enforced invariant, candidate for structural hardening" and specs the structural version** (§Z.8.2, amended), and **elevates the two structural confirmations to owed-before-Piece-A** with a runnable recon (§Z.9). No vision changes; the architecture from Rev K stands.

**Supersedes:** Rev O. **Carries forward verbatim** the entire vision (Rev I §N–§W), the §Y authoring-ledger design (incl. the §Y.1/Y.4 JSON-Schema correction, §Y.8 `charactersOf` injection, and §Y.9 as-built LS-10c/d/e), the Rev L guards (R1, R2), the Rev M storage decision, the entire §Z sidecar ruling (§Z.1–Z.6), the §Z.8.1 Piece-A wiring spec, and the live-action §L design. Rev P **adds §Y.10** (as-built LS-10f), **re-amends §Z.7 #3** (the sharpened discriminator), **amends §Z.8.2** (R2 demotion + the evidence-of-presentation hardening spec), **adds §Z.9** (the two pre-Piece-A confirmations), and updates the roadmap.

**Governing doctrine (unchanged):** *search proposes; the freeze line ratifies; lowering is deterministic.* + convention over configuration, one best way, explicit > implicit. + *reality wins — re-grep before trusting* (§E.4 / §E.7). + **make the guard structural, not behavioral** (the schema's `additionalProperties:false`, the glob-exclusion lock, the enclosure-by-construction). Rev P's through-line, in Master Claude's words: ***the one thing that won't pass as solved is R2-honesty-by-prose — a property enforced only by a SOW sentence is the same enforcement class as the seam-scan that lied and the emphasis no-op that passed silently; make the input unconstructable-without-presentation, and the loop closes on a guarantee instead of a promise.***

---

## §Y.10 (new) — as-built: the reducer guard (LS-10f), shipped and green

Master Claude's ruling was unambiguous: *build the `isEmphasis` reducer guard; it's the core defending its invariant for all future callers, which is doctrine, not belt-and-suspenders.* Built, gated, committed.

*Tarball `phase-ls-10f-reducer-guard` (sha8 `7836530b`).*
- **`src/ledger/emphasis-review.ts` (edited)** — `reviewEmphasis` now re-validates every decision at runtime via a private `assertDecision(d: unknown, i)` that throws unless `d` is `null` or `isEmphasis(d)`. Taking `unknown` makes the guard a *genuine* runtime check rather than a type-narrowed no-op (the same shape `validateBeat` uses for untrusted input). The rationale is exactly Master Claude's: `reviewEmphasis` is a shipped, exported core whose callers are **not** limited to the one review shell — an LV loop, a test harness, or a second review surface could pass a value that type-checks at its own boundary but is malformed at runtime, and a correction carrying a non-frozen emphasis must never reach a cycle. This is the same discipline as `readLabelsSidecar` delegating to `validateLabels` rather than trusting on-disk bytes: **the core defends its own contract so shells can be thin.**
- **Additive, not a behavior change.** A new throw on previously-undefined-behavior input; valid `Emphasis | null` decisions are unaffected (the 8 LS-10d tests pass unchanged). A clean follow-on, not a rewrite — which is why it was safe to edit a shipped cut.
- 4 tests (`test/emphasis-review-guard.test.ts`): valid decisions pass; a non-frozen string (`"HIGH"`), a non-string (`5`), and a bogus value each throw with the offending index. The installer is the first to **edit** a shipped source file: full-file sentinel state-machine on `emphasis-review.ts` (`assertDecision` present → applied/skip; `reviewEmphasis` present + guard absent → the LS-10d state, replace; neither → fail-loud, "apply phase-ls-10d first"), plus a sha-gated add of the test. House-tar byte-identical; explicit-path commit line.

---

## §Z.7 #3 (re-amended) — the discriminator, sharpened to Master Claude's ruling

Rev O framed LS-10d's resolution of the deferred diff as "the reducer produces both halves." **Master Claude ruled that framing slightly too comfortable, and it is — a dishonest diff could also produce both halves by hardcoding `reviewed:["emphasis"]`.** The discriminator is not *that* the reducer produces a denominator; it is *where the denominator comes from*:

> The Rev N deferral was of a core that **fabricates its own denominator** — a thing that emits `corrections[]` alongside a `reviewed[]` it invents, handing the trust gate a number with no backing. The reducer instead treats the denominator as **an unverifiable claim it pushes to the shell** — `reviewEmphasis` does not invent `reviewed`; it returns `reviewed:["emphasis"]` as a claim the shell must *earn* by genuinely presenting emphasis (the R2 honesty rule, §Z.8.2), and the reducer trusts that claim rather than fabricating it. **That is why this is resolution, not violation: the reducer did not absorb the thing that was deferred — it correctly refused to.** The deferred artifact would have manufactured its own review signal; the reducer deliberately declines to, pushing the one fact it cannot verify to the one place R2 says honesty must live.

This phrasing makes the resolution airtight. The original deferral stands as written (a core that fabricates `reviewed[]` would still be inert and dishonest); LS-10d sidesteps it not by cleverness but by *refusal* — it never claims to know what it cannot know.

---

## §Z.8.2 (amended) — the R2 honesty rule: demoted from "solved" to prose-enforced, with the structural-hardening spec

**Rev O presented the R2 honesty rule as the single most important property and, in doing so, presented it as *solved*. Master Claude ruled — correctly — that it is not solved; it is a *prose-enforced invariant*, and prose is the wrong enforcement class for the property the entire trust gate's integrity depends on.** This amendment demotes it honestly and specs the structural version Piece B must answer.

### The soft spot, named
As written, the rule is *"a skip-review / accept-all path must not call `appendEmphasisReviewCycle`."* That is correct, and it is the load-bearing honesty guarantee — but **nothing structurally prevents it.** A future shell author, under deadline, could wire an "accept all" button that calls `appendEmphasisReviewCycle` with `decisions` = the generated values, producing `reviewed:["emphasis"], corrections:[]` — *a clean accept for an episode nobody looked at.* That is the inattention-poisons-trust failure (the self-amplifying-silence risk) re-entering through the shell, and the reducer cannot catch it because the reducer's whole design is to trust the shell's honesty (§Z.7 #3). **"Don't do that," enforced by a sentence in a SOW, is the same enforcement class as the seam-scan that lied and the emphasis no-op that passed silently.** The program's doctrine is *make the guard structural, not behavioral* — so R2-honesty is hereby **reclassified as a prose-enforced invariant that is a candidate for structural hardening, not a solved property.**

### The structural version Piece B must answer
The hardening question: *can the honesty of `reviewed[]` be made structural rather than prose-enforced?* The likely shape — **require evidence of presentation, not just a `decisions` array.** Concretely, `appendEmphasisReviewCycle` (or the reducer) would require, per beat, an explicit *"this beat was presented"* signal that **only the prompt loop sets** — a per-entry `presented: true`, or a decision type whose only constructor is the presentation step. Then an "accept all without prompting" path **cannot construct a valid input** without *explicitly* fabricating the presentation signal — which moves R2 from *"the shell promises it presented"* to *"the input is unconstructable without having presented,"* i.e. from accidental/convenient dishonesty to deliberate, auditable dishonesty.

Two honest bounds on this, which Piece B's design must resolve (and which is why it is **specced, not yet built** — Master Claude did not rule it must be built a particular way, only that it must not be presented as solved):
1. **Trust bottoms out somewhere.** A `presented` flag the shell sets can still be faked by a shell that lies deliberately — honesty about *what a human actually saw* is irreducibly a property of the presentation. The structural hardening **raises the bar** (conscious, per-beat fabrication) rather than making honesty unfakeable. That is still a real and worthwhile improvement — it converts the convenience-button failure into a deliberate-lie failure.
2. **Partial presentation vs. a field-granular `reviewed[]`.** `reviewed:["emphasis"]` is a *per-cycle, field-granular* claim (the granularity bank, no schema change). If only *some* beats were presented, what does it mean for "emphasis" to be reviewed? Counting the cycle as clean-for-emphasis when an unshown beat's emphasis was wrong-but-uncorrected would be the exact dishonesty we're closing. **The conservative resolution that keeps the schema unchanged: `reviewed:["emphasis"]` requires that *every* beat's emphasis was presented; partial presentation yields `reviewed:[]` (the field was not fully surfaced, so it earns nothing).** This avoids reopening the field-granular ruling and refuses to let partial attention masquerade as review. Piece B settles the exact mechanism; this is the semantics it must honor.

**Net:** §Z.8.2 still names R2-honesty as the single most important property of Piece B — but now as **the structural question Piece B answers**, not a guarantee a SOW sentence provides. The rest of §Z.8.2 (the five-step flow, the async-baseline rule, the provenance inputs, the reference skeleton) carries forward verbatim from Rev O, with one correction to the skeleton's intent: the "intentionally no accept-all" comment is **necessary but not sufficient** — the durable version is the evidence-of-presentation input above, which makes the accept-all unconstructable rather than merely discouraged.

---

## §Z.9 (new) — the two pre-Piece-A confirmations (owed before generation writes a single sidecar)

Master Claude ruled both of these from *inference* to *read*, and both are cheap reads of the most load-bearing structural claims. **Runnable recon shipped:** `pre-piece-a-recon.sh` (auto-detects repo root; filters the course noise). Run it before Piece A.

### §Z.9.1 — the closed set of `.labels.json` writers (closes the async-baseline rule to structural)
The async-baseline rule (§Z.8.2) depends on the sidecar being **immutable during review**: the *only* writer may be `writeLabelsFile` (generation, with `force` on regeneration); the review path must **never** write it. The recon greps for any raw fs write targeting a labels path and lists every `writeLabelsFile` / `labelsSidecarPath` call site, so the writer set is eyeballed closed. **Pass criterion:** the sole writer is `writeLabelsFile`, called once at generation; the review shell calls `readLabelsSidecar` + `appendEmphasisReviewCycle` and never `writeLabelsFile`. If any other path writes a `.labels.json`, the immutability guarantee is false and the async-baseline rule is prose, not structure — fix before Piece A.

### §Z.9.2 — the `episodes` collection's exact `include:` line (closes the §Z.3 glob-exclusion lock to 100%)
This is the structural lock the **entire** sidecar-vs-in-block ruling rested on (§Z.2/§Z.3). 11-of-11 md-scoped collections is strong *inference*; the exact `include:` for `content/episodes` is one line, and it was cut off by the `head -40` in the original recon. **Pass criterion:** the glob is `.md`-scoped (e.g. `**/*.md` or `content/episodes/*.md`), not extension-agnostic and not `*.json`. **If it ingests `.json`, STOP** — the sidecar's compile-invisibility (the whole reason it beat in-block) is false, and you want to know that *before* wiring generation to write sidecars, not after. Master Claude: *"it's the cheapest possible confirmation of the most load-bearing structural claim; close it."*

---

## Roadmap (Rev P)

| Track | Cut | Contents | Status / Blocked on |
|---|---|---|---|
| LS | **LS-10a/b** | Ledger write path + trust query. | ✅ shipped, committed, green. |
| LS | **LS-10c** | `emitLabels` + the label sidecar write (emphasis preserved). | ✅ shipped (sha8 `2be06ce3`). |
| LS | **LS-10d** | The emphasis-review reducer (review → ledger; the honest core). | ✅ shipped (sha8 `780f8882`). |
| LS | **LS-10e** | The sidecar reader (async-freeze loader; delegated validation). | ✅ shipped (sha8 `5e649ab7`). |
| LS | **LS-10f** | The reducer guard (`reviewEmphasis` re-validates decisions; core defends its invariant). | ✅ **shipped (sha8 `7836530b`)** — Master Claude ruling. |
| LS·op | **§Z.9 pre-Piece-A recon** | Closed `.labels.json` writers + `episodes` `include:` read. | **Owed before Piece A** (`pre-piece-a-recon.sh`); operator-run, cheap. |
| LS·op | **Piece A — sidecar-write wiring** | Wire `emitLabels`+`writeLabelsFile` into the brief→episode loop. | Operator-lane, spec'd (§Z.8.1). Gated on §Z.9 passing. |
| LS·op | **Piece B — emphasis-first review shell** | Load → present → capture → append → report. **Must answer the R2 structural-hardening question (§Z.8.2): make `reviewed[]` honesty unconstructable-without-presentation, not prose.** | Operator-lane, spec'd (§Z.8.2). Gated on Piece A. |
| LS | **Emphasis-flip wiring** | Leave `size` unset when `trustQuery` earned → `applyEmphasisSeam` fires. | Deferred; gated on real accumulated trust (needs Pieces A+B + real cycles). |
| LS | **Re-derive (cut two)** | `moments = f(labels)`; freeze-line migration; byte-identical re-emit golden. | Banked (§Z.4); own evidence gate. |
| LS | **v2 schema tightenings** | `stage` enum, `code` capture, field-name enum. | Off the critical path (full-tree compiler grep). |
| LS | **`charactersOf` purity pin** | Extractor pure/deterministic. | **Ratified + banked** (§Z.8.2 instantiates it for emphasis); trust-query doc one-liner rides the next trust-query-touching cut. |
| LS | **LS-09c / LS-11** | `922` hold fixture; polished C2 CLI. | Scoped; after the emphasis loop closes. |
| LV / LS·LA | **LV-1/2, LA-0→2** | Hard-reject loop, editorial coalescence; live-action. | After LS-10 closes; LV-1 is the vector forcing-function trigger. |
| hygiene | **§K.1** | cc-directory-correction. | Other-episode frontmatter recon. |

**Sequencing:** the LS-lane is **done and green** for the emphasis loop (10a→10f). The next move is operator-lane and gated: **run the §Z.9 recon → Piece A (wire the sidecar write) → Piece B (the review shell, which must answer the R2 structural-hardening question).** Then cycles accumulate, the shipped trust query returns real verdicts, and the emphasis-flip earns its place. Re-derive and the all-fields review stay cut two.

---

*Rev P is the doc absorbing a ruling that did real work: it caught the one place Rev O let a promise stand where the program demands a guarantee. The reducer guard is built — the core now defends its own contract against every future caller, not just the shell in front of it. The discriminator is sharpened to the truth — LS-10d resolves the deferred diff not by producing both halves (a dishonest core could fake that) but by **refusing to fabricate the denominator it cannot verify**, pushing that one fact to the shell where R2 says honesty must live. And the property the whole trust gate rests on — that `reviewed:["emphasis"]` means a human actually saw emphasis — is demoted from solved to **the structural question Piece B must answer**, with the evidence-of-presentation shape specced and its two honest bounds named (trust bottoms out somewhere; partial presentation earns nothing). Two reads close before generation writes a sidecar: the writer set, and the one `include:` line the entire sidecar ruling rested on — because inference, however strong, is not the read. The loop is still one operator-lane build from closing — but Rev P makes sure that build closes it on a guarantee, by naming the soft spot as the soft spot instead of letting "the shell must be honest" pass for a lock.*
