**Created:** 2026-09-03 · **Last-updated:** 2026-09-03 · **Status:** `ACTIVE`

## Outcome

Builds the reusable bridge that imports the Sovereign Agent manuscript into the profrod-site book content collection at an exact upstream commit, then grades every derived chapter with a deterministic, book-specific readiness score.

The committed projection is pinned to `profrodai/sovereign-agent@d185b481c5b8f873b8c93fed521c756614050f48`. All 13 chapters retain `publishedAt: "9999-12-31"`; this PR does not publish the book.

## What changed

- Strengthens `derive-book.mjs` so each generated chapter carries an upstream SHA, lineage, title, order, publication hold, and a description derived from its learning objective.
- Adds a dedicated `book` lint pack instead of grading chapters as generic frontmatter.
- Scores depth, pedagogy, practice, visuals, SEO metadata, and prose craft with transparent weights and concrete next actions.
- Adds `sync-book.mjs` to perform exact-SHA import, verify all chapter stamps, score the result, and write a stable JSON report.
- Adds reusable package/Make entry points and tests for directory linting, book metrics, deterministic reports, and SHA mismatch refusal.
- Re-derives all 13 content-collection chapters at the pinned upstream commit.

## Baseline

- Target: 90 per chapter
- At target: 0/13
- Average: 84
- Range: 80 (`ch02`) to 88 (`ch09`)

This is intentionally a deterministic editorial proxy, not a claim of publisher acceptance. The report names the next measurable improvement for every chapter. The most systematic current gap is figure captioning: 0 figures are captioned.

Committed report: `quality/books/sovereign-agent/latest.json`.

## Commands

```bash
npm run book:sync -- --source /path/to/sovereign-agent --sha <40-hex-sha>
npm run book:score
make check-book-ready
```

`book:score` reports the baseline without blocking ordinary site work. `check-book-ready` enforces the 90-per-chapter target and remains red until the manuscript reaches it.

## Verification at exact head

- `npm run lint:ci` — pass
- focused content-lint/sync tests — 19 passed
- complete test suite from push hook — 61 files, 428 tests passed
- `npm run typecheck` — 0 errors, 0 warnings
- `npm run build` — pass
- book sync, structure, link, Mermaid, and two-run determinism gates — pass for all 13 chapters
- `make lint-content` — pass
- `git diff --check` — pass

The aggregate `make verify` currently stops before its book stages on a pre-existing unrelated social-card inventory failure (38 missing course/video/stack cards). This PR does not alter or suppress that failure; the directly affected gates and full test/build/typecheck surfaces pass.

## Boundary

Sovereign Agent remains the canonical clean Markdown source. profrod-site owns the derived YAML-frontmatter content collection, score policy, stable reports, and eventual rendering. Upstream prose improvements flow through the exact-SHA sync rather than being edited in the generated projection.
