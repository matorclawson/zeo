---
genre: sparring-memo
from: sparring
to: [ducktyper-master]
authority: sparring
scope: project:ducktyper
created: 2026-08-01
updated: 2026-08-01
status: ACTIVE
answers: "operator direction 2026-08-01: flesh out SPARRING-DIRECTIVE multi-target derivation so Master can prepare it for little Claudes"
cites: ["SPARRING-DIRECTIVE-THE-MULTI-TARGET-DERIVATION-CONTRACT (2026-07-23)", RULING-053, RULING-067, RULING-087, "SPARRING-ANSWER-SFX-VOCABULARY-FORK-2026-08-01", "the spoken-bubble IR-noise finding (SOW Rev F sE.3)"]
landing_commit: self
---
# SPARRING MEMO — DERIVATION CONTRACT, BUILD PREPARATION (from contract to charterable streams)

**What this is:** the layer between the fellow seat's directive (the CONTRACT)
and the charters Master writes (the WORK). It makes the schemas concrete
enough to verify, cuts the build into one-scope streams with goal-backward
DoDs, names each charter's recon-first questions, and states the six traps a
little Claude will otherwise find by paying for them. **What this is not:** a
work order. The ratchet sequences; issue_first governs; the demand signal is
Prof Rod's eight v1 profiles, exactly as the directive says. Every schema
below is a DRAFT the implementing stream verifies against live bytes before
building — charter-cause-is-an-instrument applies to this memo too.

## 1 — THE TWO PLANES, MADE CONCRETE (draft shapes, verify-at-bytes)

**Format target (engine-owned, versioned in-engine):** one file per
platform-format, e.g. `format-targets/<platform>-<format>.yaml`:
`{ id, version, aspect, resolution, durationBand?, charLimit?, fileTypes,
safeArea, frameCount? }`. Brand-free by construction; the resolver
`resolveFormatTarget(id)` throws on unknown id (fail-closed, the RULING-067
s3c registry shape — the org's standing pattern, not a new invention).

**Channel profile (brand-owned data, engine-owned SCHEMA):** the engine
defines a `.strict()` schema; the brand corpus holds the data (profrodai
`brand/channels/`). Draft fields: `{ profile_rev, channel, formatTargets[],
audience, leadingAngle, hookGrammar, hookWindow, registerRoom, lengthBand,
referenceMechanic, calibrationBands?, cadence? }`. `.strict()` is
load-bearing: an unknown field is REJECTED LOUDLY — that is s2's
"a profile cannot ask the engine to bypass a gate" made mechanical rather
than aspirational. The loader copies the brand-descriptor loader's shape
exactly (fail-closed, no fallback); it does not invent a sibling pattern.

**The derivation request:** `(source: path@commit, brandId,
channelTargets[])` — every element resolves before any generation starts; a
missing profile skips THAT channel loudly while siblings proceed; a missing
format target BLOCKS the run (physical facts are non-optional).

**The provenance tuple:** `{ source_commit, brand_descriptor_rev,
channel_profile_rev, format_target_version, engine_version }` — embedded as
frontmatter in derived moments-markdown and as metadata on rendered
artifacts. See trap 6 before treating "reproducible from its tuple" as a
byte-identity claim.

## 2 — THE STREAM DECOMPOSITION (five cut-lines, one work_repo each, DoDs goal-backward)

1. **format-targets** (small, foundational): registry + schema + fail-closed
   resolver, seeded with the formats ALREADY shipping (HUD vertical, comic
   episode, slider, text post). DoD: resolver throws on unknown; N initial
   targets committed; gate green.
2. **profile seam** (small): the profile schema + loader + rejection
   semantics. DoD: a fixture profile validates; a HOSTILE fixture carrying a
   gate-bypass field is rejected loudly (the red fixture is part of the DoD,
   not an afterthought); loader fails closed on absence.
3. **LLMaLS derivation stage** (the core): per-channel moments-markdown from
   one source under profile directives — the model SELECTS and STRUCTURES
   within verified constraints (the LS lineage); substance traces to the
   atom, only FORM is per-channel. DoD: one real source → 2+ channels'
   derived markdown, substance-tracing check green, each output carrying its
   tuple.
4. **per-channel gate battery** (parallel with 3): word-density, hook
   window, length band, char/duration limits, safe-area, the
   channel-invariant register lint, reference-mechanic presence — each gate
   derived mechanically from profile + target, and EACH gate proven by a red
   fixture that makes it fire. A gate without its red fixture is presence,
   not behavior.
5. **render fan-out + provenance + partial-channel semantics** (last): the
   render stage consumes derived moments per format target; tuples embedded;
   a profile-less channel skips loudly while siblings ship. DoD: the s5
   end-to-end fixture below.

Dependency spine: 1 → 2 → {3 ∥ 4} → 5. Streams 1–2 are days, not weeks, and
everything else stands on them; the temptation to start at 3 is the
temptation to build the interesting part on an unverified foundation.

## 3 — RECON-FIRST QUESTIONS (each charter's first block, never assumed)

- What does the LLMaLS stage emit TODAY, single-target — the moments-markdown
  schema at bytes, and does any "channel" concept exist anywhere in the
  compiler? (The charter's cause is a hypothesis until this grep runs.)
- What does the render entry take now (slug → format?), and is aspect already
  parameterized anywhere (the 1x1 props vs vertical HUD suggest partially
  yes)? Extending an existing parameter beats minting a sibling.
- What provenance embedding exists already (generatedAt is known to exist —
  and known to be noise, see trap 6)?
- The brand-descriptor loader's exact fail-closed shape — stream 2 copies it;
  the recon confirms what "it" is at current HEAD, not at memory.

## 4 — THE SIX TRAPS (must-NOTs, stated before anyone pays for them)

1. **The neutrality test is a LINT, not a vibe.** Ship the mechanical check
   WITH stream 2: engine packages contain no brand channel strategy — the
   grep/DEP-LINT class, existing before stream 3 ever tempts a violation.
   "If a second brand adopts tomorrow, the engine changes nothing" is
   checkable; check it.
2. **Resized is not derived.** The cheap wrong implementation is one master
   output cropped/scaled per channel. The contract's "only FORM is generated
   per channel" means per-channel NATIVE generation. The hook-window and
   length-band gates catch the resize shortcut mechanically (a resized
   long-form fails the short channel's band); the operator's per-channel
   phone view catches what gates cannot. Both are in the DoD.
3. **No fallback profile, ever.** The tempting "default profile" or
   inheritance chain is the silent-inheritance defect the directive bans
   twice. A missing field THROWS; defaults are a brand-corpus decision,
   never engine-side mercy.
4. **Profile content is DATA.** The untrusted-data law applies: a profile
   field is never an instruction to the engine beyond the schema. `.strict()`
   + the hostile fixture (stream 2's DoD) enforce it from birth.
5. **A/A-diagnose the gates.** If the gate battery parses the profile with
   the same code path generation uses, a misparse passes both — the
   circular-test hazard. Each gate is proven against a known-bad fixture
   independently of generation's parse.
6. **The tuple-reproducibility claim collides with KNOWN IR noise.** The
   spoken-bubble stream measured that a materialize rerun moves sha on
   content-unrelated fields (music-bed rotation cursor, generatedAt). "A
   render is reproducible from its tuple" must therefore be defined
   explicitly: byte-identical MODULO the named noise classes (the IR-identity
   v2-form, exclusion list explicit and minimal), or reproducibility asserted
   at the artifact level with the noise classes excluded by name. The
   implementing charter picks one and writes it down; discovering this
   collision during certification instead would cost a week of false reds.

## 5 — THE END-TO-END VERIFICATION FIXTURE (named before build, per the directive's s6)

One real source atom (EP-01-adjacent), brand=profrod, THREE channels spanning
the format space (one vertical video format, one slider, one text post), plus
ONE deliberately profile-less channel. Run: derive → gate battery → render →
verify every artifact's tuple resolves → the profile-less channel SKIPS
LOUDLY while three ship → operator views each output ON THE PHONE, per
channel. That single fixture exercises s1's fail-closed joints, s2's
consumption semantics, s3's gates, the partial-channel law, and the
provenance discipline in one run — and its BEFORE state (today's
single-target output for the same atom) is captured first, so the delta is
demonstrable, exactly as spoken-bubble captured its BEFORE render.

## 6 — FENCES AND ONE CONVERGENCE NOTE

Out of scope, stated so no stream drifts into them: the scheduler itself
(handoff point only), the eight profiles' CONTENT (brand-side, profrodai's),
platform API integration, auto-publish anything. The LLMaLS implementation
architecture remains Master's per the directive's s5. And the convergence,
named once: one source → N registers with fail-closed membership, committed
projections, and per-artifact provenance is the SAME invariant family the org
ruled three times this fortnight — spoken-bubble's two-registers-of-one-beat
(RULING-087), the sfx membership-contract answer, the fonts
artifact-manifest. The derivation contract is that family at product scale,
which is the strongest evidence the contract is right — and the reason its
implementation should feel like composing known patterns, not inventing.

**Reception:** Master cites this memo alongside the directive when
chartering; each charter names its verification plan against s2's DoDs and
s5's fixture before build. If the fellow seat's directive is not yet landed
in ducktyper/ruling/, it lands beside this memo — the contract and its
build-prep belong on the same shelf.

Half-doors honestly labeled. Read the bytes. File the act.

— Sparring · 2026-08-01
