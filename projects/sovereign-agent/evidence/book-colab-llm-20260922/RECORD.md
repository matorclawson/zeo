# Every exercise unit on Google Colab, each closing with a live-model section

Created 2026-09-22. Public change: `profrodai/sovereign-agent` branch `master/book-colab-llm-20260922`
(https://github.com/profrodai/sovereign-agent/pull/102). This folder holds the verification logs that do not belong
in the public tree.

## What changed

All 32 exercise units (chapters 1, 2, 3, 5, 6, 8, 9, 10, 11, 12, 14, 15, 16, 17, 18, 19; units A
and B) and their byte-identical educator copies now run on Google Colab's current interpreter and
close with a chapter-specific extension in which a language model works behind the chapter's own
mechanism through the book's own loop.

**Colab port (mechanical, identical for every unit).** The embedded 89-file runtime used PEP 758
syntax (`except A, B:`) at 20 sites; parenthesized without changing the AST. Interpreter gate
lowered to Python 3.12 (notebook cells use `sqlite3.connect(autocommit=True)`). Four units
(chapters 3 and 11) also carried a hard `assert sys.version_info >= (3, 14)` in a code cell; now
`(3, 12)`. The runtime's `runtime-experiments-v1.json` pins a SHA-256 per target file; the six
rewritten targets were re-pinned. The runtime's reviewed subprocesses (`http_transport`, the supplier fixture, the sandbox) run under deliberately minimal environments and locate the teaching packages only when a package is installed, which is true in the authoring venv and false on Colab; the setup cell now registers the scratch runtime through a `.pth` file in the interpreter's site-packages (the editable-install mechanism), falling back to the user site, and also exports `PYTHONPATH`. This was found by running Chapter 11 Unit B on a bare 3.12 interpreter. Headers carry an *Open in Colab* badge; kernel metadata is generic
`python3`; prose no longer names 3.14. Setup pages for exercises, educator and the book README
describe the Colab path and the optional `OPENAI_API_KEY` secret.

**LLM extension (per chapter, same five beats).** One new archive module, `llm_lab.py`,
implements the book's `Model` protocol twice (`ScriptedModel` replays authored turns;
`OpenAIModel` calls `gpt-5.1` through the `openai` SDK), so `agent_loop.run_loop` and the real
`Dispatcher` are what run: no second loop anywhere. Each unit gains eight cells (Chapter 5 ten):
bridge prose with a prediction; the chapter's mechanism wrapped as tools with Pydantic contracts
and, where state changes, a `consequential` write behind a `before_write` gate; a recorded
transcript run with asserted outcomes; the same loop against the live model, asserting only
invariants the gate and handler enforce; a challenge that tightens a rule or changes the shop; a
saved `*-llm-lab-report-v1.json` and one `LLM_LAB_REPORT=` line. Chapter 5 embeds
`memory_tools.py` (gated memory tools) whose policy gained a regex rule after a live run
paraphrased "card number ending 4421" into "card ending 4421" and walked past the phrase list.

`pyproject.toml`: `sovereign_agent` and `reference_organizations` declared first-party for Ruff's
import sorting (archive-only modules do not exist under `src/`).

## Verification

- Every unit executed through `scripts/verify_book_assets_v2.py:execute_one` (fresh kernel,
  same-kernel replay, Markdown parity, embedded-import isolation) on Python 3.14.3 as each chapter
  landed, and all 32 units again on Python 3.12.13, the Colab floor (`harness-python3.12-all.log`).
- `verification-v2.json` removed and recreated with `--execute --workers 3`: 64 notebooks and 16
  handoffs (`receipt-regeneration.log`). Packs and `archives-v2.json` rebuilt.
- `ruff format --check`, `ruff check`, `mypy`, `pytest` (`pytest.log`).
- Live `gpt-5.1` runs with an operator key (voided afterwards, never written to disk) for the
  extension cells of chapters 1, 2, 3, 5, 9, 10, 14, 15 and the remaining chapters
  (`live-spot-checks.log`): in every case the loop completed and the chapter's gate or handler
  held, including refusals the model then explained to Lucy.

## Limits

Colab's preinstalled `openai` version is not pinned; the cells use only
`chat.completions.create(model, messages, tools, max_completion_tokens, reasoning_effort)`. The
solutions units still declare the 3.14 gate. Live model behaviour is by nature not deterministic;
the notebooks assert only what the gates enforce and label every run `scripted` or `live`.
