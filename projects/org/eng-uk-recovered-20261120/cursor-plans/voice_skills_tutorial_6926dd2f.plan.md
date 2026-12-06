---
name: Voice Skills Tutorial
overview: Rewrite the CALM retail-banking starter into a Rasa 3.19 Skills + Maestro voice banking agent with Deepgram ASR/TTS, full feature parity, and a paste-ready live-session tutorial designed for an unrehearsed Zoom presenter.
todos:
  - id: bootstrap
    content: Create pyproject.toml (rasa 3.19.0.dev2), uv lock, .env.example, modern Makefile
    status: completed
  - id: agent-core
    content: Add agent.yml + integrations.yml with OpenAI and Deepgram ASR/TTS voice defaults
    status: completed
  - id: shared-backend
    content: Port SQLite seed/DB helpers; rewrite banking actions as shared/skill @tool functions
    status: completed
  - id: skills-parity
    content: "Implement full-parity skills: intro, balance, payees, transfer, block_card, faq, handoff, goodbye"
    status: completed
  - id: progressive-control
    content: Apply tool_constraints, if:/utter, composition, and ordered blocks on the showcase skills
    status: completed
  - id: tutorial-pack
    content: Write TUTORIAL.md, PRESENTER.md, and paste-ready tutorial/snippets/step-NN
    status: completed
  - id: readme-rules
    content: Rewrite README for voice Skills tutorial; add .cursor/rules for skill.md conventions
    status: completed
  - id: cleanup-tags
    content: Remove obsolete CALM artifacts; document/create tutorial/step-* recovery tags
    status: completed
isProject: false
---

# Voice Banking Skills Tutorial (Rasa 3.19 + Deepgram)

## Format choice (for unrehearsed Zoom)

**Ship the finished agent as the default repo state**, plus a timed live script with paste-ready snippets and git-tag recovery points.

Why this over pure live-coding or branch hopping:
- Presenter can always fall back to a working agent (`uv run rasa inspect`) if a step fails
- No dry-run required: every step is copy-paste from [`tutorial/snippets/`](tutorial/snippets/), not typed from memory
- Tags (`tutorial/step-00` … `tutorial/step-08`) are a parachute (`git checkout tutorial/step-N -- .`) without branch confusion
- Audience still gets a true “build with me” arc: scaffold → skill → tool → control → composition → voice

```mermaid
flowchart LR
  subgraph live [Live session]
    S0[Scaffold voice]
    S1[FAQ prose]
    S2[check_balance tool]
    S3[Tool constraints]
    S4[block_card controls]
    S5[Composition transfer]
    S6[Deepgram voice demo]
  end
  Finished[Complete agent on main]
  live --> Finished
```

## Target stack

- **Rasa** `3.19.0.dev2` (pre-release via pip / uv)
- **Tooling**: `uv` + [`pyproject.toml`](pyproject.toml), [`.env`](.env) / [`.env.example`](.env.example), [`Makefile`](Makefile)
- **LLM**: OpenAI (via `OPENAI_API_KEY`)
- **Voice**: Deepgram ASR + TTS end-to-end (`DEEPGRAM_API_KEY`)
- **License**: `RASA_LICENSE` / Developer Edition as required by 3.19

## Project shape (replace CALM layout)

Remove / stop using: `config.yml` pipeline+FlowPolicy, split `domain/`, CALM `data/*.yml` flows, classic `actions/` Action classes, `chatwidget/` as primary UX, EnterpriseSearchPolicy FAISS setup as-is.

New layout (aligned with Skills docs):

```text
├── agent.yml              # identity, persona (Rasano), model
├── integrations.yml       # LLM, Deepgram ASR/TTS, channels, knowledge
├── pyproject.toml
├── .env.example
├── Makefile
├── tools/                 # shared banking tools + DB access
├── skills/
│   ├── intro/
│   ├── check_balance/
│   ├── list_payees/
│   ├── add_payee/
│   ├── remove_payee/
│   ├── transfer_money/
│   ├── block_card/        # progressive-control showcase
│   ├── banking_faq/
│   ├── human_handoff/
│   └── goodbye/
├── data/                  # keep seed JSON + SQLite helper (reuse)
├── docs/bank_of_rasa_faq/ # keep curated FAQ content as skill references/RAG
├── tutorial/
│   ├── TUTORIAL.md        # audience-facing live script
│   ├── PRESENTER.md       # timing, recovery, what to skip
│   └── snippets/step-NN/  # exact files to paste per step
└── .cursor/rules/rasa-skills.mdc
```

## Feature parity map (today → Skills)

| Today (CALM) | New skill | Teaching role |
|---|---|---|
| Greeting / session | `agent.yml` persona + `intro` skill | Session open |
| `check_balance` | `check_balance` | First tool + first `tool_constraints` |
| `list_payees` / `add_payee` / `remove_payee` | three focused skills | Small reusable skills |
| `transfer_money` | `transfer_money` composing `@skill.add_payee` | Composition |
| `block_card` | `block_card` | Progressive control showcase (constraints, `if:`, `utter:`, optional ordered block) |
| Enterprise search / FAQ | `banking_faq` | Prose references first; retrieval tool if knowledge_sources supported |
| `help` | fold into `intro` / short `help` skill | Routing descriptions |
| `human_handoff` | `human_handoff` | Confirmation + tool |
| `goodbye` / feedback | `goodbye` | Soft close |

Reuse the existing mock backend: port [`actions/database.py`](actions/database.py) and [`data/system/source/*.json`](data/system/source/) into shared helpers used by `@tool` functions (`ToolContext` / `ToolResult`). Keep demo user **John Smith** as the default session identity (same as today).

## Voice (Deepgram end-to-end)

1. Start from voice-project conventions (`rasa init --template voice` shape): `.env` with `OPENAI_API_KEY` + `DEEPGRAM_API_KEY`
2. Configure ASR + TTS both as Deepgram in the channel / integrations config the 3.19 voice template uses (browser voice inspector by default)
3. Prefer Flux / Nova settings that work out of the box for English banking demos; document one recommended model pair in `.env.example` and `PRESENTER.md`
4. Primary demo UX: `uv run rasa inspect` (speech by default for voice projects). Keep text path as fallback if mic fails on Zoom

## Progressive-control teaching spine (live chapters)

Each chapter in [`tutorial/TUTORIAL.md`](tutorial/TUTORIAL.md) is ~8–12 minutes, paste-only, with a “verify” checklist:

0. **Scaffold** — `uv` project, `agent.yml`, `integrations.yml`, env keys, `make inspect`
1. **Prose skill** — `banking_faq` / hours-policy style answers from `references/`
2. **First tool** — `check_balance` skill + auto-discovered tool (hardcoded then wired to DB)
3. **First hard guarantee** — `tool_constraints.requires` on `account_number`
4. **Card block showcase** — add `ask_confirmation`, `if:` scoped instructions, `responses.yml` verbatim recording/stolen notice
5. **Composition** — `transfer_money` calls `@skill.add_payee`; shared memory keys only
6. **Fill remaining skills** — payees, handoff, goodbye (presenter can fast-forward by checking out finished files / tag)
7. **Voice pass** — talk through balance + card block with Deepgram; call out latency/turn-taking briefly
8. **Flywheel close** — simulate edge case → add one constraint → re-inspect (conversation-driven refinement)

`PRESENTER.md` includes: total runtime (~75–90 min), skip paths if behind, mic/Deepgram failure fallback (text inspector), and “show finished agent” escape hatch.

## Implementation work (code)

1. **Bootstrap modern Python project**: `pyproject.toml` (rasa `3.19.0.dev2`, deps), `uv.lock`, `.env.example`, rewrite `Makefile` (`install`, `inspect`, `run`, `test`/`lint` if available, `clean`)
2. **Agent core**: `agent.yml` (Rasano voice banking persona), `integrations.yml` (OpenAI + Deepgram ASR/TTS + browser channel)
3. **Shared layer**: move DB seed + query helpers under `tools/` / `data/`; rewrite former actions as `@tool` functions returning `ToolResult` and writing memory keys used by constraints
4. **Implement all skills** to full parity with progressive control applied where the old flows had hard steps (funds check, confirm transfer, card lock confirmation, etc.)
5. **Tutorial assets**: write `TUTORIAL.md`, `PRESENTER.md`, and `tutorial/snippets/step-NN/` mirroring each chapter’s paste set
6. **Cursor/coding-agent context**: `.cursor/rules` pointing at skill.md format and control levers (per Skills “Set Up Your Coding Agent” docs)
7. **Rewrite README**: voice banking Skills tutorial, prerequisites (Rasa license, OpenAI, Deepgram), `uv sync`, `make inspect`, link to tutorial
8. **Cleanup**: remove obsolete CALM-only artifacts that confuse beginners (`domain/`, flow YAMLs, old action classes, Docker-only CALM Makefile flow) once Skills equivalents exist; keep FAQ docs content by relocating into skill `references/` or knowledge source config
9. **Recovery tags**: after implementation, create annotated tags `tutorial/step-00` … matching snippet boundaries (document in `PRESENTER.md`)

## Didactic constraints (non-negotiable in the material)

- One concept per chapter; never introduce Maestro jargon before a skill has run
- Every paste block is a complete file (no “add this somewhere”)
- Always show the before/after of a control lever (soft LLM guidance → runtime guarantee)
- Voice is introduced early enough to feel magical (scaffold speaks), then skills deepen the agent
- Full parity lives in the finished tree; the live path prioritizes teaching order, with a fast-forward for remaining skills

## Risks / assumptions

- Exact `integrations.yml` / channel keys for Deepgram in 3.19.dev2 will be taken from the voice template defaults at install time (`uv run rasa init --template voice` as reference) and adapted; speech docs’ older `credentials.yml` examples are secondary
- Knowledge/RAG wiring may differ from CALM EnterpriseSearchPolicy; if vector store config in 3.19 is awkward for live demo, ship FAQ as `references/` + optional retrieval tool and document that in the FAQ chapter
- Pre-release APIs may shift slightly; pin `3.19.0.dev2` and keep snippets matching that pin
