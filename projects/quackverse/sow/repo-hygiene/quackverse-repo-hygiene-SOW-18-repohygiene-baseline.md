---
sow: quackverse-repo-hygiene
project: quackverse
corpus: org
rev: 7
n: 18
predecessor: quackverse-repo-hygiene-SOW-17-repohygiene-baseline.md
legacy_name: SOW-RepoHygiene-baseline-Rev7.md
schema_rev: 12
created: 2026-07-14
updated: 2026-07-14
supersedes: 6
status: RULING-REQUESTED
resolved_by: "ruling: RULING-111"
lifecycle: ESCALATION
issue_first: true
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: quackverse
work_worktree: /Users/riverar/repos/profrodai/ducktyper-ai/quackverse
branch: chore/repo-hygiene
last_host: riverar
last_head_sow_repo: pending
last_head_work_repo: f1c0f9ea
ledger:
  - claim: mypy-config-package-mode-RULING-1
    state: SHIPPED
    commit: f1c0f9ea
    check: "Added mypy_path=quack-core/src + explicit_package_bases=true to [tool.mypy] (root pyproject, +2 lines, diff-stat confirms only pyproject.toml). BEHAVIORAL proof mypy now RUNS via .venv/bin/python -m mypy -p quack_core => 335 errors in 60 files (checked 225 source files), a real type result. Previously invocation-abort quack-core is not a valid Python package name. format-check GREEN gated the commit (438 files, 0 reformat). RULING-1 prove-it-runs satisfied; py.typed NOT added (fenced)."
  - claim: mypy-gate-scope-fork-FINDING
    state: FINDING
    commit: f1c0f9ea
    check: "mypy CLI forbids combining -p with paths: mypy -p quack_core quack-core/tests examples/ => mypy: error: May only specify one of module/package, files, or command. So Master ruled -p quack_core covers SRC only, NOT the gate SRC TESTS examples. Path-way form STILL aborts under new config (explicit_package_bases alone does not rescue it). Root cause found stray quack-core/src/__init__.py (no sibling src root has one) makes mypy walk up to illegal name quack-core."
---
# SOW — Repo Hygiene Baseline (Rev 7 — RULING-REQUESTED: mypy config SHIPPED, gate-scope fork to Master)

**Created:** 2026-07-14 · **Last-updated:** 2026-07-14 · **Status:** RULING-REQUESTED · **Lifecycle:** ESCALATION · **Supersedes:** Rev 6

> Authored against schema_rev 12. RULING-1 config half is SHIPPED and proven-runs (f1c0f9ea). This rev escalates ONE fork the ruling surfaced but could not have foreseen: the ruled invocation form -p quack_core cannot be extended to the gate other two scope targets, so applying it as-is silently narrows Stage-3 mypy scope. Cutting gate scope is Master call (section 3 SCOPE-REDUCTION-PROHIBITION), so I hold it here rather than decide it. I proceed with pre-ruled independent Stage-3 ruff work while this rules — nothing below the mypy invocation depends on this ruling.

## SHIPPED this rev (on chore/repo-hygiene, main untouched at d60cafbe)
| Commit | What | Gate proof |
|---|---|---|
| f1c0f9ea | RULING-1 mypy config mypy_path + explicit_package_bases | mypy -p quack_core runs -> 335 errors/60 files (was invocation abort); format-check green; +2 lines pyproject only |

Branch now 5 ahead of main (0 5). .venv instruments re-proven this session (ruff 0.14.11, mypy 1.19.1, pytest 9.0.2, import-linter 2.13, python 3.13.11). /tmp set-diff artifacts SURVIVED — no regen needed.

## THE FORK (needs Master ruling before the mypy invocation is finalized)

**Given** the gate typecheck target (Makefile:219) runs PYTHON -m mypy SRC TESTS examples/ — three scope targets quack-core/src, quack-core/tests, examples/.

**The constraint (proven, RH2-MYPY-03)** mypy CLI refuses -p combined with file/dir paths (May only specify one of module/package, files, or command). So the ruled -p quack_core form is src-only; it cannot cover tests + examples in the same invocation.

**Root cause of why the path-way form ever failed (byte-grounded)** there is a stray quack-core/src/__init__.py (174 bytes, dated Jan 13 2026). No sibling src root has one (quack-runner/src, quack-integrations/src — checked, none). That __init__.py makes mypy treat src itself as a package and derive the parent name quack-core, an illegal Python identifier -> the abort. explicit_package_bases alone does not override it (proven, form C still aborts).

### Options I see (with my lean)
- **Option A — ruled-literal, src-only.** Change Makefile:219 to PYTHON -m mypy -p quack_core. Pro exactly Master ruled form, zero structural risk. Con narrows the gate — quack-core/tests and examples/ stop being typechecked. That is a real DoD reduction (Stage 3 = mypy strict over what was a 3-target scope).
- **Option B — drop the stray quack-core/src/__init__.py, keep the path-way invocation (my lean).** With explicit_package_bases=true already in config and the stray marker gone, the existing mypy SRC TESTS examples/ should resolve quack_core correctly AND preserve full 3-target scope — no Makefile change, no scope loss. Chesterton first I have NOT yet git log-traced why that __init__.py exists (it may be load-bearing for a namespace/packaging reason); I will not delete it until I have read its origin and its 174 bytes. If its removal is clean, this is the least-invasive full-scope fix. Requesting Master clearance to recon-then-remove.
- **Option C — split invocation.** mypy -p quack_core for src, plus a second mypy quack-core/tests examples/ line for the rest. Pro full scope, no file deletion. Con two mypy runs (slower), and the tests/examples run may itself hit the same walk-up problem unless they have clean package roots — unverified.

**My recommendation** authorize Option B recon (Chesterton git log + read the 174-byte file); if the marker is safely removable, B restores the ruled config intent (mypy strict over the real gate scope) with the smallest change and no scope cut. If B recon shows the marker is load-bearing, fall back to C (full scope, no deletion) over A (A silently cuts scope). A only if both B and C prove unsafe.

## Independent work I proceed with WHILE this rules (no dependency on the fork)
Per Master standing rulings, these need no further escalation and do not touch the mypy invocation:
1. **prompt/strategies/core.py:457** — py3.10 backslash-in-f-string break. Ruled fix-here (1-line, pull the escape out; prove it parses on target Python). Likely the same site as the 2 baseline invalid-syntax findings — check; one fix may clear both. Starting here next.
2. **Stage-3 ruff batched-by-class** — E501 (~961), then ANN201/ANN001/ANN401 (~1477), N999 (96 -> per-file-ignore-with-reason, rename routes to repo-restructure, PRE-RULED), S-security (recon per-site), B904, C901, F841. Gate method unchanged (file,rule) set-diff class-gone + nothing-new via /tmp/rh_setdiff.py, ruff format after each --fix batch (F16), collect-only vs /tmp/rh-collect-before.txt for inertness, one class per commit.
3. **5x F821 undefined-name** — recon each; real -> behavioral fix, runtime-injected -> scoped noqa F821 with reason.

The 335 mypy errors themselves become ordinary Stage-3 lint-class work once the invocation scope is ruled — I will NOT start fixing the 335 until the scope form is settled (fixing them under a scope that then changes would be wasted/misdirected work).

## Still-pending downstream (unchanged from Rev 6)
- Stage 4/8 collection blocker QuackToolLifecycleMixin missing from quack_core.tools.mixins.lifecycle (imported by quack-core/tests/test_tools/conftest.py:22) — recon by-cause, fix by cause; unblocks full suite + strong test-count-inertness proof.
- RULING-2 hygiene-check 6 sites — recon-then-file-before-edit (pandoc/operations/md_to_docx.py:482,528, pandoc/operations/utils.py:410, llms/clients/anthropic.py:67,70,78).
- Stage-5 DoD make verify green from a FRESH checkout (clone -> make setup -> 8 green), not green-on-this-venv (relocation quirk routed to makefile-hardening).

## Env traps (banked, unchanged)
cat=bat (use sed -n / /bin/cat) · no complex python -c in a paste (script-to-disk via quoted heredoc) · Makefile tab-sensitive (script with explicit tab, count-asserted anchored replace) · rc-through-a-pipe is the pipe rc (read the tool TEXT) · flat commit messages · git add explicit-scope path only, never git add . (foreign files in sows tree arch-sep + docs-sort — stay out).

## Note for Master (non-blocking)
- The greeting referenced postmortem/RepoHygiene-Postmortem-Rev1.md; that dir does not exist under quackverse/repo-hygiene/ on this machine. Flagging in case it lives elsewhere or awaits a push.
- last_head_sow_repo still pending — Rev 6 operator-action 1 (push the sows trunk) not yet confirmed on origin from my side. Revs 1–6 are committed to local sows main (log RH2-SOW-01 7); the origin push + last_head clear is the standing operator action.

## Resume pointer (ONE LINE)
chore/repo-hygiene at f1c0f9ea; mypy config SHIPPED+proven (-p quack_core -> 335 errors/60 files); FORK OPEN = mypy gate scope (A src-only / B drop stray quack-core/src/__init__.py keep full scope [my lean, Chesterton-recon first] / C split invocation) awaiting Master; proceeding independent Stage-3 ruff starting core.py:457 f-string fix; 335 mypy errors deferred until scope ruled; collection blocker + hygiene RULING-2 + fresh-checkout DoD still downstream. last_head_work_repo f1c0f9ea.
