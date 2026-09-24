# Brief: author the closing "LLM extension" cells for one book chapter

You are writing the last teaching section of two Jupyter notebooks (units A and B of one
chapter) in *Build Your Always-On AI Agent From Scratch* by Prof Rod. The book teaches Lucy's
ice cream shop assistant from first principles, Sebastian-Raschka style: every mechanism is
built by hand, every claim is checked against an observed value, prose predicts before code
runs, and nothing is dressed up as more than it proves. Your section must read as if the same
author wrote it. Read the exemplar first and match its voice, density and structure exactly.

## Files (all under the scratchpad directory this brief lives in)

- `cells_ch02.py` — THE EXEMPLAR. Read it in full before writing anything. Your file must have
  the same shape: `CELLS = [("md"|"code", text, tags), ...]` with `{UNIT}` placeholders. If
  units A and B need different content, expose `cells_for(unit)` instead of `CELLS`.
- `cells_ch05.py` — a second, earlier example (memory chapter) for voice; its code uses an
  older module, do not copy its imports.
- `llm_lab.py` — the module your cells import from `sovereign_agent.llm_lab`. Read it. Public
  names: `DEFAULT_MODEL`, `resolve_api_key`, `scripted_turn`, `ScriptedModel`, `OpenAIModel`,
  `build_model`, `tool_trace`, `describe`. It implements the book's `Model` protocol so the
  book's own loop, `sovereign_agent.agent_loop.run_loop(model, dispatcher, messages,
  limits=Limits(...))`, is what runs. Never write a second loop.
- `rt3/` — the extracted, Colab-ported teaching runtime the notebooks embed (`src/sovereign_agent`,
  `src/reference_organizations`, `book/always_on/{learner,checkpoints,exercises,educator,skills}`).
  Read the modules your chapter is about. `book/always_on/learner/ch02.py` and `ch03.py` are the
  reference constructions for those chapters; `book/always_on/exercises/source-tasks-v1.json`
  describes every chapter's task; `book/always_on/educator/runtime-experiments-v1.json` names the
  target file per chapter.
- `digest.md` — the existing prose of every exercise unit (objectives, main practical, hints,
  transfer task). Find your chapter's two units and read them completely. Your section extends
  that lesson; it must use the chapter's own mechanism and vocabulary.
- `try_cells.py` — run it to execute your cells exactly as the harness will:
  `venv312/bin/python try_cells.py chNN --replay` and `--unit b`. It must print `OK`.
- `runtime-surface.txt` — one line per runtime module.

## What the section must do (mirror the exemplar's five beats)

1. **Bridge (md).** Why a model behind *this chapter's* mechanism is the natural next question.
   Name the boundary the chapter built and say what the model can and cannot do through it.
   End with a **Prediction:** the learner writes down before running the next cell.
2. **Tools and contract (code).** Build a `Dispatcher` (from `sovereign_agent.tool_dispatch`)
   whose tools wrap the chapter's real mechanism from the embedded runtime: real functions,
   real SQLite where the chapter uses it, Pydantic argument classes with
   `ConfigDict(extra="forbid", strict=True)`. Mark any tool that changes durable state
   `consequential=True` and attach a `before_write` gate that can refuse; reading tools stay
   non-consequential. Print the schemas the model will see. Define the system + user messages.
3. **Scripted run (md + code).** A hand-written `RECORDED_TURNS` list of `scripted_turn(...)`
   that tells a small honest story: search/read first, propose, one proposal refused by the
   chapter's rule (schema, business rule, gate or loop limit), adapt, finish. Run
   `run_loop(ScriptedModel(RECORDED_TURNS), dispatcher, messages, limits=LOOP_LIMITS)`, print
   `describe(...)`, and **assert** the concrete outcomes (status, which call was refused and
   why, what durable state now holds). The prose asks for a prediction first.
4. **Live run (md + code).** `build_model(RECORDED_TURNS, model=DEFAULT_MODEL)`; explain Colab's
   Secrets pane (`OPENAI_API_KEY`), that no key means the scripted model runs again and the
   record says so, that `gpt-5.1` is used through the `openai` library (preinstalled on Colab).
   Assert only invariants that hold whatever the model does (the chapter's rule enforced by
   the handler/gate, transcript accounting), never the model's choices.
5. **Challenge + evidence (md + code).** One tightened rule or changed input the learner
   predicts before running (a limit that ends the loop early, a gate refusing more, a changed
   snapshot), asserted on the scripted path. Save `{UNIT}-llm-lab-report-v1.json` under
   `COURSE_WORK` keeping scripted and live results separate, and print one line
   `LLM_LAB_REPORT=` + JSON. Close any database connections you opened.

## Hard constraints (the release gates enforce these)

- Names available from the notebook: `COURSE_ROOT` (runtime root, a `Path`), `COURSE_WORK`
  (retained work folder, the current directory), `ROOT` (= `COURSE_ROOT`), `json`, `Path`. Import
  everything else explicitly in your first code cell. Load learner modules with
  `runpy.run_path(str(COURSE_ROOT / "book/always_on/learner/chNN.py"))` inside
  `contextlib.chdir(COURSE_ROOT)` because they resolve checkpoints relative to the runtime root.
- Cells run twice in one kernel (replay) and must produce the same asserted outcomes both
  times: create any SQLite file fresh (unlink the file, `-wal`, `-shm` and the `.authority`
  marker next to it, see the exemplar in `cells_ch05.py`) and close connections at the end.
- Every code cell must pass `ruff format --check` and `ruff check` with rules E, F, W, I, N,
  UP, B at line length 100. Sort imports (stdlib, blank line, `sovereign_agent`/
  `reference_organizations`). No unused imports. Double quotes.
- No network in the scripted path. The live cell is the only cell that may call the API, and
  only through `build_model`. Never print or read a key. Do not run the live path yourself
  unless `OPENAI_API_KEY` is already in your environment; the scripted path is your test.
- Never print `COURSE_REPORT=` and never mention `3.14`. Keep each cell under 30 seconds.
- Do not modify anything under `rt3/` or the repository. Only write `cells_chNN.py` for your
  chapters. Keep everything in the cells; the runtime archive gains only `llm_lab.py`.
- Prose: British-neutral plain English, no em-dashes, no hype, no "simply". Each markdown cell
  roughly 120–220 words, one idea per paragraph, predictions in bold as in the exemplar. Use the
  chapter's own product names, Lucy, the shop. Do not invent runtime functions: every name you
  call must exist in `rt3/`; check with grep.
- The dispatcher's `invoke` flattens handler exceptions to `{"ok": false, "error":
  "tool_failed"}` and validation failures to `invalid_arguments`; if the chapter's lesson needs
  the *reason* of a refusal, keep your own ledger in the gate/handler as `cells_ch05.py` does.

## Deliverable

Write `cells_chNN.py` for each chapter you were given. Run `try_cells.py` for unit a and unit b
with `--replay`; fix until it prints `OK`. Then run
`venv312/bin/ruff format --check --config /Users/rodbot/code/zeroemployeeorg/sovereign-agent/pyproject.toml <a temp .py containing your code cells>`
or simply keep lines short and formatted like the exemplar. Report back: which runtime
functions your tools wrap, the story of the scripted transcript, the invariants the live
cell asserts, and the `try_cells.py` output tail for both units.
