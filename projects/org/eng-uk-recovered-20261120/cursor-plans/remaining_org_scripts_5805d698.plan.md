---
name: Remaining Org Scripts
overview: After session cost, the org shared scripts still missing from sow-lint are doctrine re-derive (--resync-apply), hook packaging (install templates that call sow-lint), and org scaffold. Digest, resync-check, commit gates, orientation verbs, and cost are already covered.
todos:
  - id: resync-apply
    content: Port resync-inherited-corpus.sh re-derive to Python --resync-apply (generic, no auto-push)
    status: completed
  - id: hooks-install
    content: Add sow-lint hooks install templates; Stop calls --session-cost; install pre-commit into .git/hooks
    status: completed
  - id: scaffold-later
    content: Defer --scaffold-org port of scaffold-org-corpus.sh to a later PR
    status: completed
isProject: false
---

# Remaining shared-script work for sow-lint

Source of truth for the bash still living in the corpus: [`sovereignagents/org/tools/doctrine/`](file:///Users/riverar/repos/profrodai/sovereignagents/org/tools/doctrine/) and [`sovereignagents/org/tools/hooks/`](file:///Users/riverar/repos/profrodai/sovereignagents/org/tools/hooks/).

## Already covered (do not re-port)

| Org script | sow-lint today |
| --- | --- |
| `zeo-digest.sh` | `--digest` |
| `resync-inherited-corpus.sh` **check** half | `--resync-check` + `UPSTREAM-SHA` |
| `pre-commit` gate logic | `--commit-check`, `--commit-check-corpus` |
| `cc-session-start.sh` orientation | `--triage`, `--progress`, `--restaufwand`, `--board`, `--inbox`, `--locate` |
| `cc-stop.sh` cost math | `--session-cost` / `--repo-cost` / dated [`model_rates.toml`](src/sow_lint/data/model_rates.toml) (on `cursor/session-cost-subsystem`) |

## Still to implement

### 1. `--resync-apply` (highest remaining doctrine gap)

[`resync-inherited-corpus.sh`](file:///Users/riverar/repos/profrodai/sovereignagents/org/tools/doctrine/resync-inherited-corpus.sh) still does the real **re-derive** (upstream bytes + fixed transform list + rewrite `UPSTREAM-SHA`, skip files without the marker). sow-lint only **reports** CURRENT/STALE/SKIP via [`resync_check`](src/sow_lint/core.py).

Port next to `resync_check` as Python:

- Generic transforms (no hardcoded `profrodai` origin checks)
- Skip + report files lacking `UPSTREAM-SHA`
- Write files; **no** auto `git commit` / push (agent/human owns that)
- CLI: `sow-lint --resync-apply <upstream> [target]`

### 2. `sow-lint hooks install` (packaging, not new logic)

Org still owns thin wrappers that duplicate discovery and (in Stop) a **second rate table**:

- [`pre-commit`](file:///Users/riverar/repos/profrodai/sovereignagents/org/tools/hooks/pre-commit) → `--commit-check` + `--commit-check-corpus`
- [`cc-session-start.sh`](file:///Users/riverar/repos/profrodai/sovereignagents/org/tools/hooks/cc-session-start.sh) → triage/progress/restaufwand
- [`cc-stop.sh`](file:///Users/riverar/repos/profrodai/sovereignagents/org/tools/hooks/cc-stop.sh) → should call `--session-cost` and append jsonl; delete embedded rates
- [`cc-pretooluse-git.sh`](file:///Users/riverar/repos/profrodai/sovereignagents/org/tools/hooks/cc-pretooluse-git.sh) → advisory pathspec / multi-stream warn (keep as small template; no sow-lint verb required)
- [`install.sh`](file:///Users/riverar/repos/profrodai/sovereignagents/org/tools/hooks/install.sh) → only copies pre-commit into `.git/hooks`

Ship **templates** from the sow-lint package into a corpus `tools/hooks/` (and optionally install the git pre-commit), all calling installed `sow-lint`. Logic stays in Python.

### 3. `--scaffold-org` (largest; defer after 1–2)

[`scaffold-org-corpus.sh`](file:///Users/riverar/repos/profrodai/sovereignagents/org/tools/doctrine/scaffold-org-corpus.sh) founds a new org corpus from canonical (structure, inherited files, founding ruling, real project trees). Worth a Python port eventually so new orgs are not bash-only, but it is bigger and more org-topology-specific than apply/hooks.

## Explicitly out of scope (keep refusing)

- Auto commit/push inside resync/scaffold
- Re-implementing pricing inside Stop bash once `--session-cost` exists
- Re-porting digest / triage / commit-check as shell

## Recommended next slice

**`--resync-apply` + `sow-lint hooks install`** (former “Slice A”), with Stop templates wired to `--session-cost`. Scaffold as a later PR.
