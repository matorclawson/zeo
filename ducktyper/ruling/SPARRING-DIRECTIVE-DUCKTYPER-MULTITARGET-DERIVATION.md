# SPARRING DIRECTIVE — THE MULTI-TARGET DERIVATION CONTRACT (engine side)
## One source in, N channel-native outputs out — brand-agnostic by construction

**Created:** 2026-07-23 · **Last-updated:** 2026-07-23 · **Status:** ACTIVE
**Genre:** directive (Sparring-to-Master, binding down) · **Authority:** sparring, operator-directed · **Scope:** project:ducktyper (the engine)
**Landing home:** `ducktyper/ruling/` in sovereignagents/org. **Companion (the consumer side):** `profrodai/ruling/SPARRING-DIRECTIVE-PROFROD-CHANNEL-NATIVE-DERIVATION.md` — that file rules Prof Rod's channel STRATEGY; this file rules the engine MECHANISM. The seam between them is this directive's §0, and keeping it clean is the point of having two files.
**Governance:** the build is sequenced by the DUCKTYPER Master through the ratchet (issues unlock engineering; priced against PAID demonstrated per-issue costs). This directive is the demand signal and the contract specification — never a work order that bypasses the lane.

---

## 0 — THE TWO DATA PLANES (the engine/brand seam, stated as law)

The multi-target derivation capability (LLMaLS generating per-channel moments-markdown from one source; DuckTyper rendering per-channel artifacts) operates on two kinds of data, and confusing them is the defect class this directive exists to prevent:

- **FORMAT TARGETS — engine-owned.** The PHYSICAL facts of each platform: aspect ratios, resolutions, duration bands, character limits, file types, safe areas, slider frame counts. Versioned IN the engine, maintained by the engine lane, updated when a platform changes its specs. Brand-free: a 9:16 vertical at 1080×1920 is the same fact for every brand.
- **CHANNEL PROFILES — brand-owned, engine-CONSUMED.** The STRATEGY facts of each platform for one brand: audience slice, leading angle, hook grammar, register room, character allowance, reference mechanic, calibration bands, cadence. These live in the consuming brand's corpus (Prof Rod's at profrodai/org `brand/channels/`), are versioned there, and the engine reads them the way it reads a brand descriptor: as data, at render time, fail-closed.

**The neutrality test (binding):** if a second brand adopts this system tomorrow, the ENGINE changes nothing — the brand writes its own profiles. Any per-brand strategy found hardcoded in engine code is a defect against this directive, not a style choice. Anything a profile cannot express is a schema-extension request through the lane, never an inline special case.

## 1 — THE CONTRACT (input → output, with fail-closed semantics throughout)

**INPUT:** one source artifact (episode script or article — the atom, by path + commit) · one brand id (resolving a live brand descriptor) · one channel-target set (each entry resolving a live channel profile + a live format target).
**OUTPUT:** per-channel moments-markdown (LLMaLS stage) → per-channel rendered artifacts (DuckTyper stage: HUD cards, comic episodes, comic image sliders, text posts — per the format target) → handed to the scheduler.
**FAIL-CLOSED, every joint:** a channel with no current profile does NOT render for that channel (skip is LOUD — reported, never silent); a missing format target BLOCKS; a profile field the generation needs but cannot resolve THROWS; nothing inherits across channels, and nothing inherits across brands (the brand-descriptor law, extended one layer). Missing-profile skip does not fail the whole run: the other channels ship (the partial-channel-launch-counts-as-a-launch law, applied at derivation time).
**PROVENANCE, every artifact:** each output records the tuple it was built from — source commit · brand descriptor rev · channel profile_rev · format-target version · engine version. A render is reproducible from its tuple or it is not conformant. This is what makes a profile revision auditable: the before/after artifacts name their profile revs.

## 2 — WHAT THE ENGINE DOES WITH A PROFILE (consumption semantics)

A channel profile is consumed as two things at once: **generation directives** for LLMaLS (leading angle, hook grammar, length band, register room, reference mechanic — the instructions that make the derived moments-markdown NATIVE rather than resized) and **verification constraints** for the gates (§3). The engine treats profile content as DATA, never as instructions to itself beyond this schema — a profile cannot ask the engine to bypass a gate, skip provenance, or touch another brand's assets; such a field is rejected loudly.

## 3 — THE GATES (machines gate; the operator verdicts — unchanged law, extended per-channel)

Per-channel lints derive mechanically from profile + format target and run BEFORE any human looks: word-density ceilings per format · hook inside the profile's hook window · length inside the band · character/duration limits per format target · safe-area containment per aspect · register lint (the banned-vocabulary and banned-framing lists — including the anti-labor ban — are channel-invariant and run on every derived output) · reference-mechanic presence (the canonical URL rides where the profile says). Brand-resolution matrix extends to profiles: a source that would fail derivation under any targeted channel's profile fails before rendering. Computational green remains necessary, never sufficient: the scheduler's outputs are verified viewed-on-a-phone per channel, and the operator's eyes are the verdict on every published artifact. Nothing in multi-target derivation dilutes the render-is-verdict law — it multiplies what the gates catch before the verdict is asked for.

## 4 — THE UPDATE SEAM (who changes what, when platforms move)

- A platform changes its PHYSICAL specs (new aspect, new duration cap, new char limit) → **engine-side**: format-target version bump, engine lane's maintenance, no brand involvement.
- A platform changes its STRATEGIC weather (algorithm reweighting, feature emphasis, audience drift) → **brand-side**: a channel-profile revision under the consumer ruling's evidence triggers (calibration evidence / documented platform change / paid failure), filed in the brand corpus; the engine simply consumes the new rev.
- A change that needs BOTH (a new format the platform introduced AND a strategy for using it) → two filings, two lanes, cross-cited — never one lane deciding for the other.
This seam is why the system survives platform churn: each side revises at its own cadence under its own evidence discipline, and the provenance tuple (§1) keeps every artifact attributable to the exact versions that produced it.

## 5 — RELATION TO THE LLMaLS LINEAGE (so the build lands on the right foundation)

The derivation stage inherits the LLMaLS doctrine already proven in the corpus: the model SELECTS and STRUCTURES within verified constraints rather than free-authoring — derived moments-markdown is checked against its source (no invented claims, no hallucinated quotes: substance traces to the atom; only FORM is generated per channel), exactly as the language-server work bound model output to verbatim-verified spans. The DUCKTYPER Master decides the implementation architecture; this directive binds only the contract: source-faithful substance, profile-native form, fail-closed resolution, full provenance.

## 6 — RECEPTION

DUCKTYPER Master: cite this directive when the capability is chartered/sequenced (the citation is the receipt); the implementation charter names its verification plan against §1–§3 before build. PROFROD Master: already bound by the companion ruling (qualified cite above); the eight v1 profiles are the first consumer. Any future brand (Sovereign Agents' cards, AIPE if it wakes): writes profiles, changes no engine code — and if that sentence ever becomes false, the defect is filed against THIS directive.

*The engine knows formats; the brand knows why. One source, N doors, zero inheritance, full provenance.*

— Sparring · 2026-07-23
