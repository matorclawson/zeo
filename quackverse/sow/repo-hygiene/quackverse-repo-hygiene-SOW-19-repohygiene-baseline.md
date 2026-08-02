---
sow: quackverse-repo-hygiene
project: quackverse
corpus: org
rev: 8
n: 19
predecessor: quackverse-repo-hygiene-SOW-18-repohygiene-baseline.md
legacy_name: SOW-RepoHygiene-baseline-Rev8.md
schema_rev: 12
created: 2026-07-14
updated: 2026-07-14
supersedes: 7
status: PROGRESS
lifecycle: SELF-CORRECTION
issue_first: true
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: quackverse
work_worktree: /Users/riverar/repos/profrodai/ducktyper-ai/quackverse
branch: chore/repo-hygiene
last_host: riverar
last_head_sow_repo: 7532370
last_head_work_repo: 29b34eea
ledger:
  - claim: py310-fstring-expression-backslash-fix
    state: SHIPPED
    commit: 29b34eea
    check: "AST probe /tmp/rh_fstring_probe_v1.py walks every f-string FormattedValue segment across quack-core/src for a backslash (the exact construct py3.10 rejects, version-independent). BEFORE fix expr-backslash count 1 (core.py line 503). AFTER fix expr-backslash count 0 VERDICT CLEAN. Fix hoists the newline join out of the f-string braces into a local examples_joined, examples guard preserved, behavior identical. collect-only diff vs /tmp/rh-collect-before.txt IDENTICAL (inert). format-check GREEN. diff +5/-1 core.py only. ast.parse clean."
  - claim: fstring-bug-location-correction
    state: FINDING
    commit: 29b34eea
    check: "Master ruling + Rev 6 named the site as core.py:457. RECON found line 457 is now render_fn=render_multimodal_prompting (a plain kwarg, no f-string). The real construct is at core.py:503 inside render_react_prompting. Cause the site moved because commit 717ea120 (Stage-1 ruff format) reflowed the file (795 lines now); 457 was a pre-Stage-1 line number. Verified by grep+AST, not by stale number."
---
# SOW — Repo Hygiene Baseline (Rev 8 — SELF-CORRECTION: py3.10 f-string break SHIPPED, at line 503 not 457)

**Created:** 2026-07-14 · **Last-updated:** 2026-07-14 · **Status:** PROGRESS · **Lifecycle:** SELF-CORRECTION · **Supersedes:** Rev 7

> Authored against schema_rev 12. Records the ruled py3.10 f-string fix as SHIPPED, and corrects one premise on the record plainly (section SELF-CORRECTION): the bug was real exactly as Master ruled, but at line 503 in render_react_prompting, NOT line 457. Stage-1 ruff format (717ea120) reflowed the file and moved the site; 457 was a pre-reflow line number. I found the true site by content+AST rather than trusting the stale number — which is why the recon-before-edit discipline mattered here. The mypy scope FORK from Rev 7 remains OPEN and awaiting Master; this rev does not touch it.

## SHIPPED this rev (on chore/repo-hygiene, main untouched at d60cafbe)
| Commit | What | Gate proof |
|---|---|---|
| 29b34eea | py3.10 f-string-expression backslash fix in render_react_prompting | AST probe expr-backslash 1 -> 0 VERDICT CLEAN; collect-only identical; format green; +5/-1 core.py |

Branch now 6 ahead of main.

## What the bug actually was (byte-grounded)
Line 503 (post-Stage-1) read:
    examples_section = f-string "\nExamples:\n{('\n\n'.join(examples))}\n" if examples else ""
The backslash sequence was INSIDE the {...} expression slot. That is the construct py3.10 rejects (SyntaxError f-string expression part cannot include a backslash). Python 3.12+ tolerates it (PEP 701), which is why the file parses under this machine 3.13 yet the declared target python_version 3.10 (pyproject [tool.mypy]) would break. Real incompatibility, not style.

## The fix (behavior-identical, guard-preserved)
Hoisted the join to a local computed only in the truthy branch:
    if examples:
        examples_joined = "\n\n".join(examples)
        examples_section = f-string "\nExamples:\n{examples_joined}\n"
    else:
        examples_section = ""
No backslash in any expression slot. examples can be None (was guarded by the trailing if examples else "") so the join is only reached when examples is truthy — same as before. Same string produced.

## How it was proven (the version-independent check)
Standard ruff cannot flag this here: E999 was REMOVED in ruff 0.14.11 (Rule E999 was removed and cannot be selected), so the two baseline invalid-syntax findings do not surface as a selectable ruff class on this toolchain. Proof is therefore an AST probe (/tmp/rh_fstring_probe_v1.py) that walks each f-string FormattedValue source segment for a backslash — flagging the CONSTRUCT regardless of the running interpreter version, so it is a valid py3.10-grammar proof without a 3.10 interpreter installed. count 1 -> 0 after fix.

## SELF-CORRECTION note for Master and the next Claude
- The ruled/Rev-6 line number 457 is STALE. Do not chase it. The site was 503 (render_react_prompting) at time of fix. Root cause Stage-1 reflow. This is exactly why recon-before-edit reads by content not by remembered line numbers.
- The "2 baseline invalid-syntax findings" framing assumed a ruff syntax class that this ruff version no longer exposes. The one genuine construct in quack-core/src was found by AST, count 1, now 0. If a second invalid-syntax site was expected elsewhere (tests/examples), the probe covered quack-core/src only; extending the probe to tests+examples is a cheap follow-up if Master wants the whole-tree assurance.

## OPEN — carried from Rev 7 (unchanged, still awaiting Master)
- **mypy gate-scope FORK (RULING-REQUESTED in Rev 7).** -p quack_core is src-only; cannot combine with tests+examples paths (mypy CLI forbids it). Options A src-only / B drop stray quack-core/src/__init__.py keep full scope (my lean, Chesterton-recon first) / C split invocation. mypy config itself SHIPPED f1c0f9ea (runs, 335 errors/60 files). The 335 mypy errors are NOT being fixed until scope is ruled (avoid misdirected work).

## NEXT (ordered) — resume HERE
1. If Master has ruled the mypy scope fork -> act on it (B recon-then-remove stray __init__.py if authorized; else C or A as ruled), then the 335 mypy errors become Stage-3 lint-class work.
2. Else proceed Stage-3 ruff batched-by-class independent of the fork. Largest class first E501 (~961 tree-wide; 13 in core.py alone). Gate method (file,rule) set-diff class-gone + nothing-new via /tmp/rh_setdiff.py, ruff format after each --fix batch, collect-only vs /tmp/rh-collect-before.txt, one class per commit. NOTE most E501 are NOT ruff-autofixable (line wrapping is semantic) — E501 will be substantially hand-work or --unsafe-fixes per-class-with-review, not a bulk --fix.
3. 5x F821 undefined-name recon each (real -> behavioral fix; runtime-injected -> scoped noqa with reason).
4. Downstream unchanged Stage-4/8 collection blocker (QuackToolLifecycleMixin), RULING-2 hygiene 6 sites (recon-then-file-before-edit), Stage-5 fresh-checkout DoD.

## Env traps (banked, unchanged)
cat=bat (sed -n / /bin/cat) · no complex python -c in a paste (script-to-disk via quoted heredoc) · Makefile tab-sensitive · rc-through-a-pipe is the pipe rc (read the TEXT) · flat commit messages · git add explicit-scope path only never git add . · SOWs are written via pasted heredoc into the operator shell (the file-creation tool writes to a separate container not the operator disk — paid at Rev 7, RH2-SOW-03 confirmed the tool-written Rev7 never reached disk).

## Resume pointer (ONE LINE)
chore/repo-hygiene at 29b34eea; py3.10 f-string break SHIPPED (line 503 render_react_prompting, NOT 457 which was stale post-Stage-1); mypy config SHIPPED f1c0f9ea but scope FORK still OPEN awaiting Master (A/B/C, my lean B drop stray quack-core/src/__init__.py Chesterton-first); 335 mypy errors deferred until scope ruled; NEXT independent Stage-3 E501 batch (mostly hand-work, not autofixable) unless mypy fork ruled; collection blocker + hygiene RULING-2 + fresh-checkout DoD downstream. last_head_work_repo 29b34eea last_head_sow_repo 7532370.
