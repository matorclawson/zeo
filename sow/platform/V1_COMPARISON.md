<!-- MOVED-FROM: sovereignagents-platform/docs/V1_COMPARISON.md
     last-code-commit: ee410086ded2324c6459cd04f3e3caae15ed1a71
     moved-by: DOCS-SORT (SOW-02-Rev2, uid DS-02-MOVEPREP-Rev2), 2026-07-09 -->
**Created:** 2026-05-09 · **Last-updated:** 2026-05-24 · **Status:** MOVED-FROM-CODE  (§13)

# V1 Comparison — Episode 001 New vs Legacy

**Status:** template — populated as M11 evidence pack during week 3, finalised in week 4.

**Generated:** _(fill in once renders complete)_

---

## §1 — §1 success-criteria check

The five week-3 success criteria from `WEEK3_PLAN.md §1`:

| # | Criterion | Status |
|---|-----------|--------|
| 1 | New Remotion entry point at `episodeRoot.tsx` registers a single composition driven by IR | [ ] |
| 2 | Composition consumes `CompiledEpisode` from disk and dispatches per event | [ ] |
| 3 | `make episode-render-fast episode=<slug>` runs end-to-end | [ ] |
| 4 | Episode 001 reauthored in moment format, compiles, renders | [ ] |
| 5 | Render time for episode 001 ≤ 20 minutes (current baseline) | [ ] |

Smoke-test gates from M11:

- [ ] Living background visible in at least one moment
- [ ] Palette varies across moments (≥ 2 distinct palettes used)
- [ ] At least one camera move spans multiple moments
- [ ] Pacing is not uniform (≥ 3 distinct moment durations)

---

## §2 — Render times

| Path | Wall-clock | MP4 size | Notes |
|------|------------|----------|-------|
| Legacy `make animated-comic-render protocol=memory-architecture` | _seconds_ | _MB_ | _baseline_ |
| New `make episode-render-fast episode=001-memory-architecture` | _seconds_ | _MB_ | _comparable to legacy?_ |

Verdict: _(record after M11)_

---

## §3 — Pacing analysis

Per-moment duration breakdown (new pipeline):

| Moment id | Duration (ms) | Audio kind | Notes |
|-----------|--------------|------------|-------|
| hook-01   | _ms_ | speech | _expected ~1300_ |
| hook-02   | _ms_ | hold   | _0.7s beat_ |
| intro-01  | _ms_ | speech | |
| explain-01..04 | _ms_ | speech | |
| aside-quackster-01 | _ms_ | speech | _whisper bubble_ |
| cta-01    | _ms_ | voiceOnly | |

Distinct moment durations observed: _N_ (≥ 3 to satisfy smoke test).

---

## §4 — Visual differences

Side-by-side stills at matched beats. Frame captures live in
`docs/v1-comparison-stills/`.

| Beat | Legacy | New | Notes |
|------|--------|-----|-------|
| Hook open | `legacy/01-hook.png` | `new/hook-01.png` | _delta description_ |
| Intro     | `legacy/02-intro.png` | `new/intro-01.png` | _delta description_ |
| Explainer | `legacy/03-explainer.png` | `new/explain-01.png` | _delta description_ |
| Quackster aside | _(new only)_ | `new/aside-quackster-01.png` | _whisper bubble_ |
| CTA       | `legacy/04-cta.png` | `new/cta-01.png` | _delta description_ |

---

## §5 — Asset usage

Counts of which living-bg variants, world-prop scenes, character
variants, and palettes are used in each version:

### Living-background variants (new pipeline)
- drift-field — hook moments
- diamond-wave-lattice — intro / explain moments
- marble-atmosphere — aside-quackster
- gradient-atmosphere — cta

### Character variants used
- mator: confused, studying, celebrating
- rod: pointing
- quackster: default

### Palettes used
- atomic
- blueprint
- lounge
- solar_radiance

---

## §6 — Known gaps and bug list

Captured during M10–M11. These become inputs to weeks 4–6.

- [ ] _(populated during smoke testing)_
