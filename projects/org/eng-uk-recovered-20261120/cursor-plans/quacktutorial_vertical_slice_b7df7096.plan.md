---
name: QuackTutorial Vertical Slice
overview: Rebuild QuackTutorial as a member-sharable long-form tutorial factory. Marketers and community members get a small, guided CLI that produces SEO/GAO-ready tutorials; agents get the same pipeline over JSON. Artifacts export into brand-configured external repos, never into this tool.
todos:
  - id: govern-rebuild
    content: Create the governed rebuild workstream and snapshot legacy behavior without overwriting README changes
    status: completed
  - id: modern-core
    content: Replace package/runtime scaffolding with uv, Typer, ZeoCore capabilities, typed models, brand descriptors, and resumable run manifests
    status: completed
  - id: marketer-ux
    content: Ship a marketer-first happy path — Make targets, doctor, preview, plain-language scores, and a guided new/build flow that hides schema and ZeoCore internals
    status: pending
  - id: research-pedagogy
    content: Implement transcript ingestion, evidence-backed research, brief-first learning design, first-party drafting, and critic capabilities
    status: completed
  - id: myst-notebook
    content: Render canonical MyST, generate and execute the notebook, and package runnable companion code
    status: completed
  - id: site-emitters
    content: Implement brand-driven emitters that write into external profrod and rasa content repos, never into this tool repo
    status: completed
  - id: quality-os
    content: Port the profrod-site content OS into Python — brief-lint, weighted scorecard, anti-AI-writing, richness/SEO/GAO gates, and agent skills as pointers to live config
    status: pending
  - id: image-adapter
    content: Generate long-form visual density via QuackImage — cover, inline diagrams/stills, and WebP discovery cards — using brand asset rules
    status: completed
  - id: verify-demo
    content: Add verification gates and prove the full pipeline with fixtures and one representative transcript against a brand descriptor
    status: completed
isProject: false
---

# Rebuild QuackTutorial as a long-form tutorial factory

## Product contract

This is **long-form educational content**, not a social-posting engine. Optimization targets are:

- **SEO:** title/excerpt/slug/keyword bands, internal spine links, takeaways, WebP images with alt, crawlable structure, no prose walls.
- **GAO (generative-answer optimization):** citable first-party receipts, explicit H1/canonical/description, `llms.txt`-ready structure, diagrams and checkpoints an LLM can quote without hallucinating the missing steps.

The first release supports one complete path:

```mermaid
flowchart LR
  Transcript[Transcript] --> Brief[BriefWithReceipts]
  Brief --> Research[ResearchDossier]
  Research --> Design[LearningDesign]
  Design --> Bundle[TutorialBundleAndMyST]
  Bundle --> Quality[ContentOSGates]
  Bundle --> Execute[ExecuteNotebook]
  Quality --> Emit[ExportToBrandRepo]
  Execute --> Emit
  Bundle --> Visuals[QuackImageWebP]
  Visuals --> Emit
```



A successful run produces artifacts **in a brand-configured external repo**, not in quacktutorial:

- canonical typed `TutorialBundle` JSON and editable MyST (kept in the run workspace, then exported);
- executed `.ipynb` plus a companion project;
- site Markdown matching the brand's Astro collection schema;
- WebP cover, inline stills, mermaid `:::diagram` blocks, and discovery-card images;
- brief, evidence ledger, scorecard, and run manifest.

Quacktutorial ships **the factory**. Brand content, public assets, and published markdown live in repos such as `profrod-site` and `rasa-community`.

## Member-friendly product surface

This tool may be shared with Rasa members, including marketers who will not read Astro schemas or ZeoCore. The factory must encode the expert path so a non-engineer can still ship a polished tutorial.

**Two interfaces, one pipeline**

- **Human default:** Rich progress, plain-language status, a score out of 100 with “what to fix next,” and a preview folder they can open.
- **Agent / power user:** the same commands with `--json`. Internals stay available, never required.

**Happy path (five verbs, documented on `make help`)**

```bash
make setup                          # uv install, doctor, print next step
quacktutorial new                   # wizard: transcript, brand, audience door, keyword
quacktutorial build                 # research → draft → score → images → notebook
quacktutorial preview               # open the run folder (markdown, notebook, score)
quacktutorial export                # write to the brand's staging path only if score clears the floor
```

Makefile mirrors quackimage’s marketer-facing style: `make tutorial TRANSCRIPT=... BRAND=rasa`, `make preview`, `make score`. Defaults come from `brand.yaml` and a user config (`~/.config/quacktutorial/config.toml` or project `.quacktutorial.toml`), not from a flag zoo.

**Guided `new`** asks only what a marketer can answer: source file/URL, brand, audience door (executive / engineer / in-between), primary keyword, and optional “this must not claim.” Receipts, directives, SEO bands, WebP sizes, and schema fields are filled by the factory. If receipts cannot be found, the tool **refuses in plain language** and tells them what evidence to add — it does not emit generic filler.

**Results they can judge without a terminal degree**

- Scorecard: overall score, pass/fail vs publish target 90, top 3 next actions in English (“Add a diagram after the architecture section,” “Excerpt is 80 characters; aim for 120–200”).
- Preview: rendered markdown + notebook + cover WebP in `runs/<slug>/`.
- `quacktutorial doctor`: keys, uv, brand file, quackimage, content-repo path. Failures say how to fix, not which Python import broke.
- Errors never dump stack traces as the primary message. `--verbose` is for maintainers.

**Docs for sharing**

- A one-page README for members: install uv, `make setup`, drop a transcript, `make tutorial`.
- A marketer cookbook: office-hours transcript → tutorial, with screenshots of preview/score.
- Power-user appendix (schemas, tools, JSON) separate so it does not scare the default path.

The quality bar does not relax for this audience. Friendliness means **hiding the machinery**, not lowering floors. A marketer run still needs receipts, visual density, and a score that can reach 90.

## What we copy from profrod-site

Canon lives in `[/Users/riverar/repos/rodriveracom/profrodai/profrod-site](/Users/riverar/repos/rodriveracom/profrodai/profrod-site)`. Quacktutorial copies the **operating system**, parameterized by brand, not the profrod copy or assets.

**Pipeline (roles stay separate):** `SOURCE → BRIEF → AUTHOR → EDITOR → LINT LOOP → OPERATOR EYES → PUBLISH`.

**Brief-first refusal** from `[.claude/skills/brief-authoring/SKILL.md](/Users/riverar/repos/rodriveracom/profrodai/profrod-site/.claude/skills/brief-authoring/SKILL.md)`: a brief with zero receipts is refused; the piece is not written. Required fields: `source`, `target`, `door`, `thesis`, `misconception`, `receipts`, `keyword`, `lineage`, `blocks`, `not-this`.

**Typed schemas** from `[src/content.config.ts](/Users/riverar/repos/rodriveracom/profrodai/profrod-site/src/content.config.ts)`. Emitters validate against the **consumer repo's** live schema, not a frozen copy inside this tool.

**Content kit** from `[.claude/skills/content-kit/SKILL.md](/Users/riverar/repos/rodriveracom/profrodai/profrod-site/.claude/skills/content-kit/SKILL.md)`: directives earn their place; mermaid via `:::diagram`; never add a block only to raise a score. Known directives: `callout`, `steps`, `tabs`, `diagram`, `checkpoint`, `solution`, `run`, `files`, `scrolly`, `cta`, `subscribe`, `embed`.

**Scorecard** from `[scripts/content-lint/config.mjs](/Users/riverar/repos/rodriveracom/profrodai/profrod-site/scripts/content-lint/config.mjs)`:

- Weights: seo 0.20, structure 0.15, richness 0.25, media 0.15, engagement 0.15, craft 0.10.
- Commit floors: full 70, lesson 55, light 50, frontmatter 40. Publish target **90**.
- Richness (body ≥ 600 words): max 400-word prose wall; ≥ 3 visual units / 1000 words; ≥ 3 distinct directive types; long-form (≥ 900 words) needs a media-like unit, an internal link, and a closing CTA.
- SEO bands: title 20–80 (ideal 30–70); excerpt 100–350 (ideal 120–200); 3–7 takeaways ≥ 40 chars; ≥ 2 tags.
- Pass contract: `findings.length === 0 && score >= floor`. AI-writing and specificity feed `craft` / `nextActions`; they do not block commit until diagnosed.

**Anti-AI writing** from `[.claude/skills/avoid-ai-writing/SKILL.md](/Users/riverar/repos/rodriveracom/profrodai/profrod-site/.claude/skills/avoid-ai-writing/SKILL.md)` plus `[ai-writing-lint.mjs](/Users/riverar/repos/rodriveracom/profrodai/profrod-site/scripts/content-tools/ai-writing-lint.mjs)`. Warn-only craft sub-score. Register outranks SEO on every conflict.

**First-party specificity** from `[.claude/skills/first-party-specificity/SKILL.md](/Users/riverar/repos/rodriveracom/profrodai/profrod-site/.claude/skills/first-party-specificity/SKILL.md)`: receipts in the body, a rejectable thesis, named lineage, professor structure, first-party turn on third-party sources.

**GAO/discovery** from `[scripts/check-discovery.mjs](/Users/riverar/repos/rodriveracom/profrodai/profrod-site/scripts/check-discovery.mjs)`: after the consumer site builds, pages must have title, description, canonical, og:url, og:image, crawlable H1, and `llms.txt` / `llms-full.txt`. Quacktutorial emits content that can pass those gates; it does not own `dist/`.

**Skills-as-pointers:** agent skills in this repo point at live brand config and score bands. They do not duplicate numbers that can drift.

Out of first-release scope: LinkedIn/X native copy, carousel packs, Substack headers, and auto-posting. Those can later reuse typed atoms. OG/WebP images exist because crawlers and answer engines need them, not because this is a social product.

## Brand descriptors and external homes

Each consumer property has a `brand.yaml` **in that property's content repo** (or a small brand pack repo). Quacktutorial never stores published tutorials.

Example shape:

```yaml
brand:
  id: profrod
  site_name: "Prof Rod"
  site_origin: "https://profrod.ai"
  content_repo: "../profrodai/profrod-site"
  companion_repo: null
  default_og_image: "/og-image.webp"
  quackimage_brand: profrod
  quackimage_cover_format: aipe-cover

register:
  canon: "org/ruling/RULING-007-copy-register.md"
  voice: professor
  banned_phrases: [revolutionary, game-changing, unlock, master]

content:
  collections:
    - name: courseLessons
      path: content/courses/{course}/lessons
      pack: lesson
      score_floor: 55
    - name: courses
      path: content/courses/{course}/_course.md
      pack: frontmatter
      score_floor: 40
  publish_score_target: 90
  staging_prefix: content/courses/_staging/
  dialect: remark-directives   # rasa uses plain-md

seo:
  title: { min: 20, ideal_min: 30, ideal_max: 70, max: 80 }
  excerpt: { min: 100, ideal_min: 120, ideal_max: 200, max: 350 }
  internal_link_prefixes: [/articles, /notes, /courses, /school, /lab]

richness:
  word_floor: 600
  max_prose_wall: 400
  min_visual_per_thousand: 3
  min_directive_types: 3
  long_form_words: 900

assets:
  public_dir: public
  webp_only: true
  card: { width: 1920, height: 1080 }
  discovery_card: { width: 1200, height: 630 }
  max_card_bytes: 409600

gao:
  require_h1: true
  require_canonical_fields: true
  llms_txt_fields: [title, description, takeaways, receipts, next_step]
```

CLI selects a brand, never a hardcoded site. Marketers usually never type the schema flags:

```bash
make tutorial TRANSCRIPT=office-hours.txt BRAND=rasa
quacktutorial build --brand rasa          # after `new` has saved the run
quacktutorial score                       # last run, human report
quacktutorial export                      # staging only; live publish is a second explicit flag
```

`--export` writes into `content_repo` (staging first). Default is a local run workspace. Direct mutation of a live collection still requires an explicit flag.

Ship two first-party descriptors as **examples only** (not live content): `examples/brands/profrod.yaml` and `examples/brands/rasa.yaml`, pointing at the real checkouts when present.

## Architecture and implementation

1. **Governed rebuild**
  - Open work through `/Users/riverar/repos/rodriveracom/ducktyper-ai/org` (`zeo new`), do not hand-author governance YAML.
  - Keep the user's [README.md](README.md) edits. Keep [BAIA-2025](BAIA-2025) as golden input.
  - Replace the broken MDX runtime in [renderer.py](src/quacktutorial/core/renderer.py). Salvage parser/marker/metadata ideas only where tests prove value.
2. **Modern package**
  - Python 3.13, uv, hatchling, Typer, Pydantic v2, Jupytext/MyST, nbclient, `zeocore`.
  - Optional extras for research LLMs and `quackimage`.
  - Makefile: maintainer gates (`install`, `format`, `lint`, `typecheck`, `test`, `verify`) plus marketer verbs (`setup`, `tutorial`, `preview`, `score`, `doctor`). Local verify only (RULING-201: no fleet CI).
  - Typer CLI with Rich: progress stages, next-step footer, `--json` opt-in. `new` is an interactive wizard when stdin is a TTY; non-interactive flags exist for agents.
3. **Domain model and run store**
  - Models: `BrandDescriptor`, `Transcript`, `TutorialBrief`, `Evidence`, `Claim`, `LearningObjective`, `Lesson`, `CodeAsset`, `VisualAtom`, `TutorialBundle`, `Scorecard`, `RunManifest`.
  - Run workspace: `source/`, `brief/`, `research/`, `bundle/`, `notebook/`, `companion/`, `export/`, `images/`, `reports/`.
  - Stages are fingerprint-resumable.
4. **ZeoCore capabilities**
  - Tools: ingest, brief-lint, research, learning-design, draft, critic, score, notebook-execute, render-site, render-visuals, export.
  - Typer is the runner. Humans see Rich; agents pass `--json`. ZeoCore is an implementation detail, not a user-facing concept.
5. **Brief, research, pedagogy**
  - No draft without a passing brief.
  - Research dossier with receipts before prose.
  - Draft against first-party clauses and the brand register.
  - Critic pass: findings vs nextActions, score dimensions, AI-writing craft, objective coverage, executed-code consistency.
6. **Canonical MyST + executable companion**
  - MyST with stable cell IDs, citations, exercises, mermaid diagrams, image refs.
  - `.ipynb` via Jupytext, executed in the locked uv env.
  - Companion project with snippets, Makefile, `make verify`. Packaged locally; remote repo creation later.
7. **Brand emitters into external repos**
  - Profrod: course/lesson markdown, remark-directives, root-absolute `.webp`, provenance `source:` / brief block, staging path.
  - Rasa: series chapters, plain markdown + fences, `companionRepo`, overview `order: 0`.
  - Validate against the live checkout's schema adapter when `content_repo` exists; otherwise against the bundled descriptor's schema snapshot with a warning.
  - Never commit generated tutorials into quacktutorial.
8. **Visual density for SEO/GAO (QuackImage)**
  - Cover still via `RenderStillTool` (`aipe-cover` / brand format).
  - Inline stills for worked examples and architecture beats until visual density ≥ 3 / 1000 words.
  - Mermaid in `:::diagram` (or rasa fenced mermaid) whenever structure would take a paragraph.
  - Discovery card 1200×630 WebP for crawler/answer-engine unfurl — not a social campaign.
  - WebP-only, alt required, brand byte/aspect budgets from `brand.yaml`.
9. **Content OS inside this tool**
  - Python ports of brief-lint, content-lint (schema, seo, richness, directives), ai-writing-lint, specificity-check, scorecard report.
  - Skills under `.claude/skills/` as pointers to `quacktutorial` config + the selected brand descriptor.
  - `quacktutorial score` is the mechanical gate. Human output is a short report; `--json` is the agent loop (`content-lint-loop` equivalent).
  - After export, optionally invoke the consumer site's `make lint-content` / discovery checks when that repo is available.
10. **Proof**
  - Unit + golden tests for both dialects, scorecard, brief refusal, AI-writing craft, brand load.
    - One BAIA lesson as legacy fixture.
    - One office-hours transcript as the launch demo, exported to staging under a brand descriptor.
    - Accept when `make verify` passes, notebook executes, score ≥ lesson/full floor with a path to 90, zero unsupported claims, WebP density met, and export lands outside this repo.
    - Also accept the member path: a documented `make setup` → `make tutorial` run from a transcript, with `doctor` green and a preview a marketer can open without reading source.

## Deliberate edge

- **Receipt-gated long-form:** nothing ships without first-party evidence, so answer engines have something true to quote.
- **Score-looped authoring:** agents write toward the same bands profrod.ai already uses, instead of discovering SEO failure after publish.
- **Brand-portable factory:** one tool, many properties; content remains in the property repo with that site's pre-commit gates.
- **Typed atoms:** objectives, diagrams, checkpoints, and stills remain reusable later for slides or clips without turning this product into a social mill.
- **Encoded expertise:** marketers get professor-grade long-form because the brief, score, register, and visual density rules run by default — sharing the tool does not require sharing the craft.

