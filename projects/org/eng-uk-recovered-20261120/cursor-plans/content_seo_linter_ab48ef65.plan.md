---
name: Content SEO Linter
overview: Add a Node CLI content linter that hard-fails on SEO/richness/format requirements (every tip is a fixable requirement), scores every piece 0–100 even on green runs, and wires into Makefile gates plus Husky via make hooks—so humans and LLMs can iterate toward ultra-polished content.
todos:
  - id: scaffold-cli
    content: Scaffold scripts/content-lint/ (parse, collections, score, report, CLI flags including --json)
    status: completed
  - id: rules-hard
    content: Implement must-pass schema, asset, directive-validity, and placeholder rules
    status: completed
  - id: rules-seo-rich
    content: Implement must-pass SEO + richness rules; every finding carries a concrete fix tip
    status: completed
  - id: scoring
    content: Implement weighted 0–100 scorecard with dimension breakdown and ranked next actions
    status: completed
  - id: make-hooks-ci
    content: Add make lint-content + hooks; wire into gates, husky pre-commit, and CI (fail on errors or score below floor)
    status: completed
  - id: tests-fixtures
    content: Add Vitest fixtures for fail/pass, score bands, and JSON report shape
    status: completed
  - id: land-green
    content: Run corpus lint and enrich failing published articles to pass floor + score threshold
    status: completed
isProject: false
---

# Content SEO / richness linter

## Defaults

- **Full rule pack:** [`content/articles/`](content/articles/) and [`content/courses/**/lessons/`](content/courses/) (directive kit + scoring).
- **Light pack:** notes (frontmatter + basic SEO/structure; score on a thinner rubric).
- **Frontmatter-only:** videos, `_course.md`, workflows, stack (schema + SEO field quality; no body-block density).
- **Visual density:** directives, tables, fenced code, inline images, `:::embed`, and `:::diagram` count as visual units.
- **Tips are never optional:** every check that can fail produces a concrete required fix. Former “soft suggestions” (FAQ without `:::solution`, platform commands without `:::tabs`/`:::run`, how-tos without `:::steps`, etc.) are **must-pass** when their heuristic matches.
- **Every run is scored:** a green gate at 60% is not the same as 90%. The CLI always prints a scorecard and ranked next actions so an AI can keep improving formatting, structure, and presentation.

## Two layers: gate + score

```mermaid
flowchart TD
  Parse[parse frontmatter + mdast] --> Must[must-pass rules]
  Parse --> Score[weighted scorecard]
  Must --> Findings[findings with required tips]
  Score --> Card[dimension scores + next actions]
  Findings --> Gate{any must-pass fail OR score below floor?}
  Gate -->|yes| Fail[exit 1 + full report]
  Gate -->|no| Pass[exit 0 + scorecard still printed]
```

| Layer | Role |
|-------|------|
| **Must-pass** | Absolute floors: schema, broken directives, placeholders, prose walls, SEO minima, matched content-shape heuristics. Fail = exit 1 with fix tip. |
| **Score (0–100)** | Continuous quality above the floor: density, block diversity, media, SEO craft, structure, CTA/internal linking polish. Always reported. |

**Gate fails when:** any must-pass finding exists, **or** overall score &lt; **score floor** (default **70** for articles/lessons; lower for notes). Raising the floor later is a one-line config change.

Passing at 72 vs 94 both exit 0 for the floor check, but the scoreboard and next-action list make the gap obvious and actionable.

## Architecture

```
scripts/content-lint/
  index.mjs           # CLI: paths | --staged | --all | --json | --min-score=N
  parse.mjs           # gray-matter + unified/remark-* → mdast
  collections.mjs     # path → collection + rule/score pack
  score.mjs           # weighted dimensions → 0–100 + next actions
  report.mjs          # human + JSON: findings, tips, scorecard
  rules/*.mjs         # must-pass checks (each returns finding + tip + optional score contrib)
  config.mjs          # floors, weights, word thresholds (single knob file)
```

Reuse: `gray-matter`; same remark stack as [`scripts/md-to-html.mjs`](scripts/md-to-html.mjs); Zod mirrors of [`src/content.config.ts`](src/content.config.ts); image conventions from [`scripts/check_card_images.py`](scripts/check_card_images.py).

## Must-pass rules (all tips required)

Every finding: `{ id, message, tip, fixHint? }` — **no severity enum for soft/hard tips**; if it fires, it must be fixed to pass (unless it is purely a score opportunity listed under next actions—see scoring).

### Schema / assets / directives / placeholders

- Required frontmatter per collection; slug ↔ filename; ISO `publishedAt`; enums.
- `image` / `thumbnail` / `avatar`: root-absolute `.webp`, exists under `public/`.
- Known directives only; required attrs; checkpoint answer in range; tabs labels = panels; callout/cta enums.
- No `Placeholder` / `placeholder.svg` outside the same allowlist spirit as [`scripts/check-content-ready.mjs`](scripts/check-content-ready.mjs).

### SEO floors

- Title ~30–70 chars; excerpt/description ~120–165.
- Articles: `tags` (≥2), `keyTakeaways` (3–7 full claims), `category`, `readTime`.
- Body `##` only (no body H1); no skipped heading levels; unique heading ids.
- Long articles: ≥1 internal link; must end with `:::cta`.

### Richness floors

- Prose wall: max consecutive prose words without a visual unit — fail with tip naming the right block.
- Minimum visual-unit density and minimum distinct directive types above a word floor.
- ≥1 media-like unit on long articles: inline `![alt](/….webp)`, `:::diagram`, or `:::embed`.
- Inline images: non-empty alt, `.webp`, file exists.

### Content-shape heuristics (formerly “optional tips” → now must-pass)

When the body matches a shape, the corresponding kit block is required:

| Heuristic | Required block |
|-----------|----------------|
| FAQ / “common question” sections, or multiple Q-shaped headings | `:::solution` (or checkpoint where appropriate) |
| Ordered procedure language (“first… then… finally…”) | `:::steps` |
| Platform/OS-specific commands | `:::tabs` and/or `:::run` |
| Claim readers routinely get wrong + quiz-shaped copy | `:::checkpoint` |
| Structure/flow that a paragraph is struggling to describe | tip demands `:::diagram` when density/structure rules fire |
| Piece ends without a next step | `:::cta` |

Tips cite [`content/articles/the-content-kit.md`](content/articles/the-content-kit.md) and give paste-ready directive skeletons so an LLM can apply the fix in one pass.

## Scoring (always printed)

Weighted dimensions (tunable in `config.mjs`), summing to 100:

| Dimension | What raises the score |
|-----------|------------------------|
| **seo** | Title/excerpt in ideal bands; strong takeaways; tags; internal links |
| **structure** | Heading rhythm; section length balance; no orphan stubs |
| **richness** | Visual-unit density above floor; block diversity; appropriate block choice |
| **media** | Inline images with good alt; diagrams/embeds; hero present |
| **engagement** | CTA quality; checkpoints/solutions; scrolly/tabs where earned |
| **craft** | Low filler; callout types used with intent; tables for true comparisons |

Each dimension: raw metric → 0–100 → weighted into overall score.

**Next actions (always, even on pass):** ranked list of the highest-ROI improvements, each with:

- `action` — what to change
- `tip` — how / which block
- `estGain` — approximate points if fixed
- `ruleId` — stable id for agents

Example (pass, but improvable):

```
✓ content/articles/foo.md  score 72/100  (floor 70)

  seo          80  ████████░░
  structure    75  ███████░░░
  richness     60  ██████░░░░
  media        55  █████░░░░░
  engagement   70  ███████░░░
  craft        78  ███████░░░

  Next (raise toward 90+):
  1. [+8 media] Add one inline .webp or :::diagram after "## What scales"
     tip: :::diagram{title="…"} … see the-content-kit.md
  2. [+6 richness] Replace the third callout-only stretch with :::steps
  3. [+4 engagement] Add :::checkpoint after the verification claim
```

Failing run still shows the scorecard **and** must-pass findings first (fix blockers before polish).

### Machine-readable mode for AI loops

`--json` emits a stable schema:

```json
{
  "files": [{
    "path": "content/articles/foo.md",
    "ok": true,
    "score": 72,
    "floor": 70,
    "dimensions": { "seo": 80, "richness": 60, "...": 0 },
    "findings": [{ "id": "…", "message": "…", "tip": "…" }],
    "nextActions": [{ "ruleId": "…", "action": "…", "tip": "…", "estGain": 8 }]
  }],
  "summary": { "ok": true, "avgScore": 72, "minScore": 72 }
}
```

Agents can: lint → read `findings` + `nextActions` → edit → re-lint until `ok` and `score` meet a target (e.g. ≥90 for publish).

## CLI UX

```bash
node scripts/content-lint/index.mjs --all
node scripts/content-lint/index.mjs content/articles/foo.md
node scripts/content-lint/index.mjs --staged
node scripts/content-lint/index.mjs --all --json
node scripts/content-lint/index.mjs --all --min-score=85   # stricter local/publish bar
```

Exit `1` if any file has must-pass findings or `score < min-score` (default from `config.mjs`). Exit `0` only when all files clear the floor; **scorecard and next actions still print on success**.

Corpus summary line:

```
✓ content-lint: 10 files  avg 81  min 72  max 94
```

## Makefile + hooks

1. **`make lint-content`** → `--all` (human report).
2. Add **`lint-content` to `make gates`**.
3. **`make hooks`** → ensure Husky + [`.husky/pre-commit`](.husky/pre-commit) runs `node scripts/content-lint/index.mjs --staged` after WebP steps.
4. Document `make hooks` beside `make install` in Makefile help.
5. CI: `make lint-content` in [`.github/workflows/verify.yml`](.github/workflows/verify.yml).

Default `--min-score` for gates/CI = config floor (70). Authors chasing excellence use `--min-score=90` or read next actions after a green 70+ run.

## Tests + landing green

- Fixtures: must-pass fail, pass-at-floor (~70), high-score (~90+), JSON shape, shape-heuristic failures.
- Enrich thin published articles until they clear must-pass **and** score floor; prefer pushing flagship pieces toward the high band so the corpus average is honestly strong.

## Out of scope

- Replacing Astro `content-check` / build-time Zod.
- Changing React directive renderers.
- Auto-rewriting content in the linter (diagnose + tip + score only; humans/LLMs apply fixes).
