# Chapter 5 on Google Colab, with a model managing Lucy's memory

Created 2026-09-22. Public change: https://github.com/profrodai/sovereign-agent/pull/101 (branch `master/ch05-colab-llm-memory-20260922`). This folder holds the verification logs that do not belong in the public tree.

## What changed

The two Chapter 5 exercise units (`ch05-a` durable memory, `ch05-b` memory repair transfer) and
their byte-identical educator copies now run on Google Colab's current interpreter and close with
an extension in which the model, not the learner, decides what Lucy's shop remembers.

**Colab port.** The notebooks demanded a Python 3.14 kernel. The only 3.14-specific construct
was PEP 758 syntax (`except A, B:` without parentheses) at 20 sites across 14 of the 89 embedded
teaching files. `except A, B:` and `except (A, B):` parse to an identical AST, so parenthesizing
is a semantics-preserving rewrite, not a port. The notebook cells themselves use
`sqlite3.connect(autocommit=True)`, which needs 3.12, so the setup gate now requires 3.12 or newer:
the version Colab ships today. Each notebook header carries an *Open in Colab* badge, prose no
longer names 3.14, and the kernel metadata advertises a generic `python3` kernel.

**LLM extension.** Two modules join the embedded archive (now 91 files):

- `src/sovereign_agent/memory_tools.py` wires `remember_fact` and `recall_facts` to the book's
  existing `Dispatcher`. Writing is `consequential`, so the dispatcher refuses it unless a
  `before_write` gate is attached; `MemoryWritePolicy` (write budget, banned phrases, duplicate
  check) lives in that gate and records every refusal. The model proposes; the shop disposes.
- `src/sovereign_agent/memory_agent.py` is the agent loop written out as four steps, plus two
  interchangeable models behind one `propose` method: `ScriptedModel` replays a recorded transcript
  and runs everywhere; `OpenAIModel` calls `gpt-5.1` through the `openai` library when a key is
  found in Colab's Secrets pane (`google.colab.userdata`) or the environment. Every record carries
  `source: scripted|live`; a missing key selects the scripted path and says so.

Ten new cells (five prose, five code) sit before the closing invitation in both units: tool
contracts and hand-built tool calls against SQLite, the scripted session, the same loop against
the live model, a tightened-policy challenge, and a saved `*-llm-memory-report-v1.json` that keeps
the two sources separate. The exercise guide describes the Colab path and the extension.

`pyproject.toml` declares `sovereign_agent` and `reference_organizations` as first-party for Ruff's
import sorting, because the archive-only modules do not exist under `src/` and Ruff otherwise sorts
one import block by what `src/` happens to hold.

## Verification

- Both units executed through `scripts/verify_book_assets_v2.py:execute_one` (fresh kernel,
  same-kernel replay, Markdown parity, embedded-import isolation) on Python 3.14.3 and on Python
  3.12.13, the Colab floor.
- `docs/evidence/book-four-assets/verification-v2.json` was removed and recreated with
  `verify_book_assets_v2.py --execute --workers 4`: all 64 active notebooks and 16 handoffs.
- `package_book_assets_v2.py` rebuilt the exercises and educator packs and `archives-v2.json`.
- `ruff format --check`, `ruff check`, `mypy` and `pytest` pass.
- The live path was exercised with a fake client mirroring the SDK response shape (tool calls,
  malformed JSON arguments, conversation echo) and then once against the real `gpt-5.1` API
  with an operator-supplied key on Python 3.12: three turns, two `recall_facts` searches, one
  accepted write (the Friday mango order) and one write refused by the shop policy as
  `content_not_permitted` (the card number), which the model then explained to Lucy. The key
  was held only in the shell environment and is not part of this change.

## Limits

Colab's preinstalled `openai` package version is not pinned by this edition; the cell uses only the
long-stable `chat.completions.create(model, messages, tools)` surface. The solutions units for
Chapter 5 still declare the 3.14 gate; porting them is a separate change.
