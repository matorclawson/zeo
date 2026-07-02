# QuackResearch Act 1 — Execution Topology (where each lane runs)

**For the little Claudes on Lanes 1–4.** Lane 5 (install/packaging/config) has already run and reported GREEN. This tells you where to work and how to get a runnable checkout, using the base Lane 5 established. Read your lane in the SOW for *what* to investigate; read this for *where* to do it.

---

## The base Lane 5 established (verified, trust it)

- **Branch:** `feat/9-make-setup-work`, forked from `feat/7-quacktools-descriptions` @ `c445ee0f`.
- **Card drift, corrected:** the directory cards claim `feat/9-make-setup-work @ f4879df3`. That commit did **not** exist on the live repo. Lane 5 created the `feat/9` branch fresh. **Trust the live repo, not the cards.** Your recon runs against the live branch above.
- **Base install is clean.** `quack_core` installs editable via `make install-quackcore` and imports from any CWD with zero `sys.path` hacks. You start from a known-good base — you are not debugging the install.
- **The one `sys.path` hack** lives only in `quack_core/_dev/run_local.py` and is outside the import chain. **Never import from `quack_core._dev`.**

---

## Where you run: one worktree per lane

Each lane works in **its own git worktree with its own venv**, all off the same branch. This isolates your install state from the other lanes — which matters, because Lanes 1/2/3 each install a *different* integration extra, and separate venvs mean those installs can't collide.

Lane 5's worktree (for reference to the pattern):
```
/Users/riverar/repos/profrodai/ducktyper-ai/quackverse-lane5
```

**Create yours the same way, with your lane number.** Ask the operator to run (adjust `<N>` to your lane):
```bash
cd /Users/riverar/repos/profrodai/ducktyper-ai && \
  echo "=== create lane <N> worktree on the shared branch ===" && \
  git worktree add quackverse-lane<N> feat/9-make-setup-work
```
Then create and populate the venv in that worktree:
```bash
cd /Users/riverar/repos/profrodai/ducktyper-ai/quackverse-lane<N> && \
  echo "=== env + base install ===" && \
  make env && make install-quackcore
```

**Your working directory for every command is your own worktree root:**
```
/Users/riverar/repos/profrodai/ducktyper-ai/quackverse-lane<N>
```

---

## The install step your lane needs BEFORE running real code

Lane 5 installed only the **base** package — the integration extras were **not** resolved. So before your run-to-observe step, install the extra your lane touches. (Reading/grepping needs nothing extra; only the *real call* does.)

- **Lane 1 (LLMs):** install the `llms` extra.
  ```bash
  cd /Users/riverar/repos/profrodai/ducktyper-ai/quackverse-lane1 && \
    echo "=== install llms extra ===" && \
    cd quack-core && uv pip install -e ".[llms]" --python ../.venv/bin/python
  ```
- **Lane 2 (Gmail):** install the `gmail` extra (or `google`).
  ```bash
  cd /Users/riverar/repos/profrodai/ducktyper-ai/quackverse-lane2 && \
    echo "=== install gmail extra ===" && \
    cd quack-core && uv pip install -e ".[gmail]" --python ../.venv/bin/python
  ```
- **Lane 3 (Pandoc):** install the `pandoc` extra (note: also needs the `pandoc` binary on the machine — confirm with the operator).
  ```bash
  cd /Users/riverar/repos/profrodai/ducktyper-ai/quackverse-lane3 && \
    echo "=== install pandoc extra ===" && \
    cd quack-core && uv pip install -e ".[pandoc]" --python ../.venv/bin/python
  ```
- **Lane 4 (tools + runner):** no external extra needed. `tools/` and the runner are core. If a real invocation needs a demo capability, note that `_dev/run_local.py` uses `quack_core.contracts.capabilities.demo` — but you never *ship* an import from `_dev`.

**If your extra fails to resolve, that is a finding** (it means the integration isn't installable as declared) — record it and report; do not try to fix packaging (that's out of scope for Act 1).

---

## Config + secrets (proven by Lane 5 — use this, don't re-derive)

- Config precedence: **defaults → YAML → `QUACK_`-prefixed env**, deep-merged. Env format is `QUACK_SECTION__KEY=value` (double-underscore nests).
- **Secrets come from env at call time, never from config, never hardcoded, never in your findings doc.** The Anthropic key is `ANTHROPIC_API_KEY` in the operator's env. If you *see* a hardcoded key in the code, that's a SECURITY FINDING — report it, don't reproduce it.
- Per-tool config (for Act 2, not needed to investigate) lives under `custom["quack-research"]` via a `QuackToolConfigModel` subclass.

---

## The rules that still apply (from the SOW PART 0)

- **Grep first, live bytes win.** Cite file:line. Mark unknowns UNKNOWN — never guess.
- **Read-only except your one run-to-observe step.** No editing repo code in Act 1.
- **Smallest possible real call.** One completion, one fetch, one conversion — not a pipeline.
- **Record warts, don't fix them.** Findings, not repairs.
- **Deliver** `findings-lane-<N>-<topic>.md` with a one-paragraph verdict: is your piece ready for QuackResearch to lean on, and if not, what's the minimal thing needed.

---

## Cleanup (when your lane is done)

Your worktree is disposable. When your findings are delivered, the operator can remove it:
```bash
cd /Users/riverar/repos/profrodai/ducktyper-ai && \
  git worktree remove quackverse-lane<N>
```
(Don't remove it until your findings are accepted — you may need to re-run something.)
