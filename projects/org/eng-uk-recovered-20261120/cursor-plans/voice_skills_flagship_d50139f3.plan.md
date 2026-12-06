---
name: Voice Skills Flagship
overview: "Build a flagship travel voice-agent tutorial on the new Rasa Skills API with Deepgram end-to-end: a dedicated companion repo for runnable code, plus evolve rasa.community to host the long-form tutorial via Astro content collections (Shiki, zero client JS) with hybrid Library cards."
todos:
  - id: scaffold-companion
    content: "Create sibling repo rasa-voice-agent-tutorial: Atlas travel agent on new Skills API + Deepgram (agent.yml, integrations.yml, skills, tools, SQLite demo, Makefile, verify)"
    status: completed
  - id: snippets-curriculum
    content: Add tutorial/snippets + TAGS.md + AGENTS.md matching chapters 1–8 progressive-control ladder
    status: completed
  - id: community-collections
    content: Add Astro content collections, TutorialLayout, Shiki prose styles, hybrid LibraryEntry, routes under /library/tutorials/
    status: completed
  - id: write-hosted-tutorial
    content: Author flagship tutorial chapters 0–10 in src/content/tutorials/voice-ai-agent/ (didactic, beginner-friendly, voice-deep chapters)
    status: completed
  - id: register-and-verify
    content: Add Library + Showcase entries; update README; pass make verify (incl. check-static) and companion smoke path
    status: completed
isProject: false
---

# Flagship Voice AI Agent Tutorial (Skills + Deepgram)

## Decisions (locked)

| Decision | Choice |
| --- | --- |
| Companion code | New sibling repo under `rasahq/` |
| Tutorial prose | Hosted on **rasa.community** via content collections |
| API surface | **New Skills API** from the unpublished docs (`skill.md`, Maestro, `rasa_sdk` tools, progressive control) |
| Domain | Travel / trip assistant |
| Speech | Deepgram ASR + TTS end-to-end |

## Two deliverables

```mermaid
flowchart LR
  subgraph community [rasa-community]
    Lib["/library/ cards"]
    Tut["/library/tutorials/voice-ai-agent/"]
    Show["/showcase/ entry"]
  end
  subgraph companion [rasa-voice-agent-tutorial]
    Code["Working Atlas agent"]
    Snips["tutorial/snippets/"]
    Make["make verify/train/inspect"]
  end
  Lib -->|"internal href"| Tut
  Tut -->|"Clone and run"| companion
  Show -->|"repoUrl"| companion
```

1. **[`rasa-voice-agent-tutorial`](https://github.com/RasaHQ/rasa-voice-agent-tutorial)** (new sibling) — runnable flagship agent + paste-first snippets  
2. **[`rasa-community`](src/)** — content-collections tutorial pages + hybrid Library + Showcase registration

---

## Part A — Evolve rasa.community for hosted tutorials

Today the site only outbound-links ([`src/data/content.ts`](src/data/content.ts)). Evolve Library so cards can point **internal or external**, without breaking the zero-client-JS gate ([`make check-static`](Makefile)).

### Content infrastructure

- Add Astro content collections (`src/content.config.ts`) with a `tutorials` collection under `src/content/tutorials/`
- Prefer **Markdown** (Astro built-in + Shiki) over MDX first; add `@astrojs/mdx` only if callout/step components need it. Shiki highlighting is build-time — compatible with zero client JS
- Configure Shiki theme to match brand (IBM Plex Mono already in [`src/styles/global.css`](src/styles/global.css)); add prose styles for tutorial pages (headings, code blocks, tables) using existing tokens (`rasa-navy`, `rasa-purple`, etc.) — no new purple-gradient look, stay on the existing design system
- Routes:
  - `/library/tutorials/` — index of hosted tutorials
  - `/library/tutorials/[slug]/` — multi-chapter tutorial (or nested `[tutorial]/[chapter]/` if we want chapter URLs)
- Layout: `TutorialLayout.astro` extending [`BaseLayout.astro`](src/layouts/BaseLayout.astro) with:
  - Chapter nav (prev/next)
  - Sticky TOC for long chapters
  - Companion-repo CTA (clone / `make inspect`)
  - No client hydration

### Hybrid Library cards

Extend [`LibraryEntry`](src/data/content.ts):

```ts
{
  title: string;
  source: string;
  url: string;           // absolute external OR site-relative e.g. /library/tutorials/voice-ai-agent/
  type: ContentType;
  description: string;
  topics: string[];
  date: string;
  hosted?: boolean;      // true → internal tutorial; omit/false → external
}
```

Update [`library.astro`](src/pages/library.astro): if `hosted` (or `url` starts with `/`), skip `rel="noopener"`, use internal arrow icon, CTA becomes “Read” / “Start” to the hosted path.

### Quality gates

- Keep `check-static` green (no `<script>`, no `.js` in `dist/`)
- Tutorial prose must pass `check-copy` (no hype, no `!`)
- Update README “Where to edit content” table for the new collection
- Sitemap already via `@astrojs/sitemap` — new tutorial URLs auto-included

### What lands in this repo for the flagship

Full didactic tutorial as content-collection chapters (see curriculum below), plus:

- Showcase entry in [`src/data/showcase.ts`](src/data/showcase.ts) → companion `repoUrl`
- Library entry in [`src/data/content.ts`](src/data/content.ts) → internal tutorial URL, `type: 'tutorial'`, topics `voice`, `skills`, `rasa`

---

## Part B — Companion repo: Atlas travel voice agent

**Path:** `/Users/riverar/repos/rodriveracom/rasahq/rasa-voice-agent-tutorial`  
**Agent:** Atlas — Horizon Travel voice assistant  
**Demo customer:** seeded SQLite itinerary (one traveler with flights, hotel, upcoming trip)

### Target project layout (new Skills API)

```text
rasa-voice-agent-tutorial/
├── agent.yml              # Atlas persona + voice: deepgram
├── integrations.yml       # OpenAI LLM + Inspector ASR/TTS Deepgram Flux + Aura
├── memory.yml             # project session (demo traveler)
├── responses.yml          # greet + shared utters
├── skills/
│   ├── intro/
│   ├── trip_faq/          # prose + references/
│   ├── check_itinerary/   # first tool skill
│   ├── flight_status/     # tool_constraints + if: scoping
│   ├── change_booking/    # composition parent
│   ├── find_booking/      # sub-skill
│   ├── report_baggage/    # ordered_block showcase + recording notice
│   ├── authenticate/      # skill requires / memory export
│   ├── human_handoff/
│   └── goodbye/
├── tools/                 # shared @tool (rasa_sdk)
├── lib/database.py
├── data/source/           # JSON seed itineraries
├── scripts/verify_setup.py
├── tutorial/snippets/     # paste-first checkpoints mirroring chapters
├── Makefile
├── AGENTS.md              # coding-agent ground rules (from docs)
├── .env.example           # RASA_LICENSE, OPENAI_API_KEY, DEEPGRAM_API_KEY
└── README.md              # quick start → points to rasa.community tutorial
```

### Skills API conventions (from pasted docs — not calm_v2)

- Tools: `from rasa_sdk import tool, ToolContext, ToolResult`
- Constraints: `tool_constraints` + `requires` + `ask_confirmation`
- Branching: `if:` / `else:` + `memory.yml` categoricals
- Verbatim: `utter:` + `responses.yml`
- Sequence: `:::ordered_block` with `execute_tool` / `instructions` + `complete_when`
- Composition: `@skill.<name>`, `@tool.<name>`, `@block.<name>`
- Scaffold: `uv run rasa init --template voice` as the documented starting point; commit the finished tree + snippets

**Version pin:** use the Skills-capable Rasa package that matches the new API (document exact version in `pyproject.toml` once verified against available builds). Do not teach CALM v1 flows or `calm_v2` import paths.

### Deepgram voice (end-to-end)

Mirror the proven Inspector config, updated to Skills layout:

```yaml
# integrations.yml (inspector channel)
asr:
  name: deepgram
  language_map:
    en:
      model: flux-general-en
  eot_threshold: 0.7
  eot_timeout_ms: 5000
tts:
  name: deepgram
  language_map:
    en:
      model: aura-2-andromeda-en
```

Plus `agent.yml` `voice: { enabled: true, asr: deepgram, tts: deepgram }`.

### Progressive-control showcase mapping (travel)

| Lever | Skill |
| --- | --- |
| Prose + references | `trip_faq` |
| First tool | `check_itinerary` |
| `tool_constraints.requires` | `flight_status` (needs `booking_ref`) |
| `ask_confirmation` | `change_booking` / irreversible cancel |
| `if:` scoped instructions | delay vs cancel vs seat change |
| `utter:` on activate / when | recording notice on `report_baggage`; stolen-passport-style warning if needed |
| `:::ordered_block` | `report_baggage` collect → verify → submit |
| `@skill` composition | `change_booking` → `@skill.authenticate` → `@skill.find_booking` |
| Skill `requires:` | gated skills until `authenticated` |

Go beyond the three Maestro demos with dedicated **voice** chapters (not just a final “talk to it” pass): EOT tuning, spoken number formatting, ASR mishearing recovery patterns, verbatim vs rephrase for voice, Inspector mic workflow.

### DX (steal best of insurance/telco/banking)

- Telco-aligned `verify_setup.py` (keys, structure, Deepgram + OpenAI connectivity)
- Insurance-style `tutorial/snippets/` + `TAGS.md` for presenter recovery
- Banking-style progressive-control spectrum table in README
- Root `.env.example`, `make tutorial`, `make show-demo-data`, `AGENTS.md` + `.cursor/rules`

---

## Part C — Tutorial curriculum (hosted on community)

Flagship, didactic, beginner-friendly. Each chapter: teach one idea → paste/copy from companion → verify utterance → talking point.

| Ch | Title | Student outcome |
| --- | --- | --- |
| 0 | Why Skills + voice | Mental model: Maestro, skills folders, Deepgram in the loop; how this differs from old CALM flows |
| 1 | Scaffold a voice agent | `rasa init --template voice`, `.env`, `rasa inspect`, first spoken hello |
| 2 | First skill (FAQ) | `trip_faq` + `references/` — no tools |
| 3 | First tool | `check_itinerary` + `@tool` auto-discovery |
| 4 | First hard guarantee | `tool_constraints` on booking lookup |
| 5 | Scoped instructions | `if:` delay vs cancel paths + `memory.yml` |
| 6 | Verbatim for voice | Recording notice, compliance lines, `{memory}` interpolation |
| 7 | Ordered blocks | `report_baggage` strict sequence |
| 8 | Compose skills | `change_booking` + authenticate + find_booking |
| 9 | Voice deep dive | Flux EOT params, spoken formatting, ASR recovery, persona rules for speech |
| 10 | Coding agents + flywheel | `AGENTS.md`, simulate → tighten constraint → re-inspect |

Tone: British-neutral, factual, no hype (matches site `check-copy`). Extremely explicit for Rasa newcomers: every chapter states prerequisites, exact files touched, and a verify checklist.

Companion README stays short: quick start + architecture diagram + link to `/library/tutorials/voice-ai-agent/`.

---

## Implementation order

1. **Scaffold companion repo** (Atlas travel agent finished tree + Makefile + verify)  
2. **Author paste snippets** aligned to chapters 1–8  
3. **Add content-collections infrastructure** to rasa-community  
4. **Write hosted tutorial chapters** (link to companion paths/snippets)  
5. **Register** Library (hosted) + Showcase (repo) entries; update README  
6. **Verify** community gates (`make verify`) and companion `make verify` / train / inspect smoke path

## Out of scope (explicit)

- Telephony / SIP production channels (document Inspector-first; note production channels as next step)
- Multilingual Deepgram maps (English-only in v1; mention `language_map` extension)
- Publishing the unpublished Rasa docs upstream (we implement against the Skills API you provided)
- Migrating the three existing Maestro vertical demos
