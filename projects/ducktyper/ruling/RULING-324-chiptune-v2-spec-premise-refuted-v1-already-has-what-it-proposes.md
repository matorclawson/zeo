---
ruling: "324"
title: "The relayed 'Chiptune Engine v2' spec (a full composer/expression/synth
  rewrite, milestones M0-M7) was investigated against the REAL, current
  @sa/chiptune v1 codebase before any charter, SOW, or ruling was filed
  against it -- and 4 of its 5 checkable factual premises are REFUTED, the
  5th misleadingly framed. v1's real module layout bears no resemblance to
  the spec's proposed src/score/theory/compose/expression/synth/mood/select
  reshuffle. The spec's own named 'failure mode' (mood parameters hardcoded
  as constants in src/) does not exist in v1 -- content/music/moods.yaml
  already externalizes this data, with a header literally reading
  'descriptor data (not code).' The spec's own §8a ('new' work: a DPP
  variety gate + PreferenceGP ranking + content-hash caching) already
  exists in full in v1's real bake.ts/gate/dpp.ts/gate/preference.ts,
  shipped and wired. Most consequentially: the spec's proposed
  compose(brief)/render(score)/composeAndRender(brief) API with a new
  Brief/Score type shape is a HARD BREAKING CHANGE against the real,
  concrete bakeBed()/computeBedCacheKey() API this SAME SESSION merged
  two real production consumers against (packages/hud-sm-shorts/src/audio/
  chiptuneBed.ts and the pre-existing packages/episode-materializer/src/
  music-bed/chiptune-adapter.ts) -- chartering the spec as written would
  mean rewriting both call sites for a rewrite whose own premises do not
  hold. NOT chartered as submitted. The spec's real, substantive design
  ideas (the discrete/continuous separation principle, the loop-bed
  product contract with an exact-fit tempo solve and emitted beat grid,
  a GP-based expression layer with bounded humanization) are named as
  genuinely worth pursuing -- but as a real gap analysis against CURRENT
  v1, scoped as incremental evolution, not a from-scratch rewrite framed
  against a stale or imagined mental model of the codebase"
authority: master
scope: "project:ducktyper"
status: ACTIVE
supersedes:
requested_by: "operator: live in-session 2026-08-20, relaying a chiptune
  v2 spec from 'technical sparring' and asking Master to prepare SOWs,
  rulings, and designs to launch it"
created: 2026-08-20
updated: 2026-08-20
landing_commit: self
binds: [chiptune-hud-wiring, chiptune]
binds-class: stream
conformance: "no stream charters or builds against the relayed v2 spec's
  own literal module layout, Brief/Score API shape, or §8a selection
  machinery as new work until a fresh gap analysis (chartered in this
  ruling's own §4) is filed against CURRENT v1 (packages/chiptune/src/
  at or after ducktyper@eaf1cd97) and confirms what, if anything, from
  the spec's real design ideas is not already present"
genre: ruling
---

# RULING-324 — the v2 spec's own premise does not match the real v1 codebase

## 0 — what happened, and why this ruling exists instead of a charter

The operator relayed a large, detailed "Chiptune Engine v2" spec and
asked Master to prepare SOWs, rulings, and designs to launch it
immediately. Before doing so — this session's own standing discipline,
applied here at real scale rather than skipped because the ask was
urgent — Master dispatched a dedicated, read-only investigation checking
the spec's own five most load-bearing, checkable claims about the real
`@sa/chiptune` v1 codebase directly, then independently re-confirmed the
two most consequential findings a second time before writing this
ruling. **Four of five checkable claims are refuted by direct reading of
the real code; the fifth is technically accurate but misleadingly
framed.** This is not a rejection of the spec's own real ideas — several
are genuinely sound and worth pursuing — but chartering it as submitted
would mean building against a codebase that does not exist.

## 1 — the five claims, checked against real bytes

**Claim: v1's module layout should be "adapted" to
`src/{score,theory,compose,expression,synth,mood,select}/` +
`src/cli.ts` + top-level `test/`.** REFUTED. v1's real layout
(`packages/chiptune/src/`) is `bake.ts`, `types.ts`, `rng.ts`, plus
`grammar/`, `gate/`, `humanize/`, `synth/`, `wav/`, `midi/`, `sting/`
— confirmed by direct `find` on this filing's own machine, matching the
investigation's own citation exactly. Only `synth/` survives naming-
wise. There is no `cli.ts` — v1 is a library invoked via `bakeBed()`,
not a CLI tool. Tests are colocated per-module, not centralized. This is
not an adaptation of the real layout; it describes a codebase that does
not exist here.

**Claim: v1 has "mood parameters as constants in code," a "named
failure mode" v2 fixes.** REFUTED. `content/music/moods.yaml` already
exists, is real, and its own header reads verbatim: "Chiptune mood
envelopes — descriptor data (not code)." Confirmed by direct read on
this filing's own machine. `loadMoods()` parses it at runtime; `types.ts`
only defines the shape. The failure mode the spec names as unfixed was
already fixed before this spec was written.

**Claim: v1's frozen sting is MIDI, and a `.score.json` format is "an
upgrade."** Technically accurate, misleadingly framed. v1's real sting
does write a `.mid` file. But it is a secondary/debug artifact alongside
the real playback format (`.wav`) and a content-hash `.fingerprint` for
drift detection — v1 is not "stuck on MIDI" in any sense the word
"upgrade" implies a real deficiency being fixed.

**Claim: a DPP variety gate + PreferenceGP ranking + content-hash
caching are new work for "§8a."** REFUTED — all three already exist,
shipped, and wired. `bakeBed()` generates 4 seeded candidates
(`bake.ts`), filters via a real DPP (`gate/dpp.ts`), ranks via a real
Bradley-Terry `PreferenceGP` (`gate/preference.ts`), and content-hash-
caches via `computeBedCacheKey()` (`bake.ts`) — the exact same
architecture pattern this session's own covers work uses for its own
DPP/PreferenceGP palette selection, already present in chiptune before
this spec was drafted.

**Claim (implicit in the proposed API): `compose(brief): Score` /
`render(score): RenderResult` / `composeAndRender(brief): RenderResult`
is a natural evolution of v1's real surface.** REFUTED — it is a hard
breaking change. v1's real, concrete, currently-in-production API is
`bakeBed({episodeId, mood, targetSeconds, seed?, ...}) → BakeResult`
and `computeBedCacheKey(...)`. **This exact session already merged two
real production consumers calling that exact API directly**:
`packages/hud-sm-shorts/src/audio/chiptuneBed.ts` (merged this session,
`ducktyper@6ce021c5`) and the pre-existing
`packages/episode-materializer/src/music-bed/chiptune-adapter.ts`. Both
import `bakeBed`/`computeBedCacheKey` from `@sa/chiptune` directly and
consume `BakeResult`'s real shape (`.wav`, `.mid`, `.grid`, `.meta.features`).
A `Brief`/`Score`-shaped API would require rewriting both call sites'
own request/response mapping — not an incremental evolution, a breaking
rewrite of the only two real integrations that exist, one of which
Master personally verified end-to-end with a fresh render and `ffprobe`
inspection earlier this same session.

## 2 — why this matters, stated plainly

The spec's own §0 ground rule 1 says "recon before build... read the v1
repo in full at module level... adapt this spec's module names to the
repo's conventions... where this spec contradicts v1's architecture, the
spec wins — note the divergence." That is the right discipline. It does
not appear to have been followed before this spec was drafted — the
spec's own factual claims about v1 do not match v1's real, current
state, closely enough and consistently enough (4 of 5 checked claims
wrong) that this reads as evaluation against a stale or imagined mental
model of the codebase, not the real one. Filing a charter against it as
submitted would send an implementing stream to "recon" a codebase the
spec's own author already believed they had reconned — the exact
failure this whole session's own standing discipline (verify before
building) exists to prevent, now applied to a design spec rather than a
render or a citation.

## 3 — what is NOT wrong with the spec, named plainly

The spec's own real, substantive design content is not rejected wholesale:

- **The discrete/continuous separation principle** (§0.2: grammars/
  constraint-solvers own discrete choices, GPs/1/f noise own continuous
  shaping, no exception) is a real, well-reasoned architectural
  discipline — worth checking against v1's own real `grammar/`/
  `humanize/` split (not yet investigated; a real open question for the
  gap analysis in §4).
- **The loop-bed product contract** (§1a: exact-fit tempo solve so a
  bed matches a video's length exactly, no intro/outro/ritardando in a
  loop, an emitted `grid.json` the render gate can assert against) is a
  real, concrete product requirement not obviously already met by v1's
  own real `grid` output (`BakeResult.grid` already exists per the
  investigation — whether it already satisfies the EXACT-FIT solve or
  only approximates duration is a real, unanswered, checkable question).
- **The GP-based expression layer's own bounded-humanization table**
  (§5.4: per-lane, per-mode timing/velocity/vibrato bounds, zero
  humanization on drums in loop-bed mode) is a real, specific, testable
  design that may or may not already be how v1's own real
  `humanize/` module works — another real, unanswered question.

## 4 — the ruling

**Not chartered as submitted.** No stream builds against the spec's own
literal module layout, `Brief`/`Score` API, or §8a selection machinery
as new work. Instead: a fresh, real gap analysis is chartered — read
v1's real, CURRENT `grammar/`, `humanize/`, `synth/`, `sting/`, `gate/`
modules in full (the recon the spec's own §0 rule 1 already prescribes,
actually performed this time, against `ducktyper@eaf1cd97` or later) and
answer, concretely, with file:line citations: does v1's real grammar/
humanize split already implement the discrete/continuous separation
principle, or is there a real gap? Does v1's real `grid` output already
solve the loop-bed exact-fit problem, or does HUD's own real render gate
(this session's own `chiptuneBed.ts`/`shellTimeline.ts` work) reveal a
real, un-solved duration-matching gap? Does v1's real `humanize/` module
already bound its own output per the spec's own §5.4 table, or is that
real, new, worth building? **Charter incremental work against what that
analysis actually finds missing — not a rewrite of what already
exists.**

## 5 — what this does NOT do

Does not reject the spec's own real design thinking — several of its
principles are sound and may turn out to name real, genuine gaps once
checked against current v1 rather than assumed. Does not fault the
spec's own author for drafting against a wrong mental model — a spec
written before this session's own chiptune-HUD wiring landed may simply
predate the codebase state it should have been checked against; this
ruling does not speculate about why the mismatch exists, only that it
is real and must be resolved before code is built. Does not block or
reopen the `chiptune-hud-wiring` merge this session already landed and
independently verified — that work stands, unaffected by this ruling
either way.

## CHANNEL AUDIT

Before writing this ruling, Master dispatched a dedicated, read-only
investigation checking the spec's own five most load-bearing claims
against the real v1 codebase, with file:line citations for each. Master
then independently re-confirmed the two most consequential findings a
second time, personally, before writing this ruling — the module-layout
claim (direct `find` on the real source tree) and the mood-externalization
claim (direct read of `content/music/moods.yaml`'s own header). No claim
in this ruling is presented as verified beyond what was actually checked;
§3's three open questions are named as genuinely unanswered, not
resolved by assumption in either direction.

— DUCKTYPER Master, 2026-08-20
