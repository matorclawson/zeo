---
sow: quackverse-track-B
n: 6
predecessor: quackverse-track-B-SOW-5-trackb-forward-fixes.md
legacy_name: SOW-TrackB-forward-fixes-Rev5.md
project: quackverse
corpus: org
rev: 5
created: 2026-07-09
updated: 2026-07-11
supersedes: 4
status: SHIPPED                # both items shipped + verified — where the work is
lifecycle: CLOSEOUT-RECORD     # document genre — the stream's closeout record
issue_first: true
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: quackverse
work_worktree: /Users/riverar/repos/profrodai/ducktyper-ai/quackverse-fixes
branch: feat/forward-fixes
last_host: riverar
last_head_sow_repo: 0c80570      # Rev-4's commit, confirmed DURABLE on origin/main (SOW-13 tripwire green)
last_head_work_repo: 8ace0138    # Item-2 commit; two commits on base a0797158 (4253ec39 + 8ace0138)
ledger:
  - claim: gmail-import-forward
    state: SHIPPED
    commit: 4253ec39
    check: "RATIFIED by Master (B-VERIFY-1 vs 4253ec39): import quack_core.integrations.google.config → IMPORT_OK; _normalize_path.__module__ == quack_core.config.loader; _normalize_path('x/y') → 'x/y'; grep -c _normalize_path config/models.py → 0."
  - claim: quack-runner-packaged
    state: SHIPPED
    commit: 8ace0138
    check: "uv pip install -e quack-runner → exit 0 (quack-core via package-local [tool.uv.sources] path pin, NO index lookup); env -u PYTHONPATH python -c 'from quack_runner.workflow import ToolRunner' → exit 0; env -u PYTHONPATH python -c 'import quack_runner.workflow.results, quack_runner.workflow.output.writers' → exit 0 (Master's honest-manifest proof — the two modules using pydantic/yaml import directly); importlib.metadata.version('quack-runner') → 0.1.0 (real installed dist, no PYTHONPATH hack)."
---
# SOW — Track B: Forward-Fixes (Rev 5 — CLOSEOUT: both items SHIPPED, Stream B complete)

**What changed from Rev 4:** both forks that Rev 4 escalated were ruled by Master (Item 2 = Option B package-local path-pin; deps = D1 declare-all-three mirroring quack-core's ranges). Item 2 authored and verified against all checks including Master's honest-manifest proof. `quack-runner-packaged` flips `HELD → SHIPPED` (`8ace0138`). **Both items done; Stream B is complete.** Rev-4 confirmed durable on origin (`0c80570`), closing the SOW-13 tripwire.

## A. What shipped
- **Item 1 (`gmail-import-forward`, `4253ec39`):** `config.py:23` import moved from `config.models` (which never defined `_normalize_path`) to `config.loader:117` (which does; `base_dir` default satisfies the single-arg call site at `:337`). Anchored count-checked one-line edit. Master-ratified via B-VERIFY-1.
- **Item 2 (`quack-runner-packaged`, `8ace0138`):** authored `quack-runner/pyproject.toml` — the package had none and ran only via a PYTHONPATH hack. Hatchling, src-layout (`packages=['src/quack_runner']`), `requires-python>=3.10`. Deps: `quack-core`, `pydantic>=2.6.0`, `pyyaml>=6.0.1` (D1 — declared because the runner imports pydantic at `workflow/results.py:16` and yaml at `workflow/output/writers.py:42` in live code, not by transitive luck). `quack-core` wired via package-local `[tool.uv.sources]` path pin.

## B. Doctrine ledger (what the process caught, honestly)
- **A `&&`-chained read-only recon block short-circuited** on a legitimately-empty grep (STEP-4, R4 empty → chain aborted, no sentinel). Caught by the missing sentinel (§2 truncation tell); re-run `;`-separated. Banked: read-only diagnostic batches are `;`-separated, never `&&`.
- **Item 2's "copy the sanctioned convention" premise was FALSE** — recon proved no first-party local-dep convention existed in the monorepo (no `[tool.uv.sources]`, no workspace; the only quack_core ref was the root metapackage's own stale build listing). Correctly converted "don't guess" into "escalate the mint" rather than inventing a precedent. Master ruled B.
- **A second fork surfaced mid-authoring** — the runner directly imports two third-party packages (pydantic, yaml) that a quack-core-only manifest would carry only by transitive luck. Escalated per §8 (a manifest-contract declaration is not a stream's unilateral act) even though the answer was an easy yes; Master ruled D1.
- **"You never stop" correction (operator):** a checkpoint stated in chat prose but not filed as a SOW is a silent wait — the relay has no dark channel. Corrected: every ask is a filed, pushed SOW Master can pull. Rev-4 pushed + durability-checked as a result.

## C. Precedent recorded (for future streams)
Master ruled the `[tool.uv.sources]` path pin a **package-local precedent, NOT a repo-wide workspace mint**. A future stream needing the same wiring may cite this ruling; the repo-wide workspace decision stays deliberately unmade. No root `[tool.uv]` config was added; no other package's pyproject was touched.

## D. Warts carried forward (RECORDED, not fixed — §7 circle-of-control; Master concurred)
- Root `pyproject.toml` references nonexistent `quackster/` in its wheel `packages` list (aspirational; operator: possibly → `quack-cli`, a quacktool layer if it ships). Belongs to whoever owns root packaging.
- Overall monorepo pyproject health unverified ("a minefield" — operator). This stream verified only that the *runner* installs + imports honestly; the broader packaging audit is unchartered.

## E. Resume pointer / state
- Work repo `quackverse-fixes` @ `feat/forward-fixes`, base `a0797158`, two commits: `4253ec39` (Item 1) + `8ace0138` (Item 2). Clean tree. **NOT pushed** (no push without Master — merge is Master's call from the main-holding worktree).
- Both ledger claims SHIPPED with real commits + passing checks. Nothing open on Track B's charter.
- SOW chain Rev-1..Rev-5 all on origin (`0c80570` = Rev-4 durable; Rev-5 pending its own push — operator owns sows-repo pushes).
- **Carry-forward (not yet chartered to me):** Master flagged possibly routing the `examples/http_adapter_usage.py` parse-error fix (§FORMAT-ROUTE, from Stream A) to this stream once Item 2 landed — "small, isolated, mechanical, exactly your shape." Held as a pointer only; I do not pick it up until Master hands it over with its own charter.
