---
sow: quackverse-track-A
project: quackverse
corpus: org
rev: 18
n: 18
predecessor: quackverse-track-A-SOW-39-tracka-core-fs-completion.md
legacy_name: SOW-TrackA-core-fs-completion-Rev18.md
schema_rev: 12
created: 2026-07-09
updated: 2026-07-12
supersedes: 17
status: RULING-REQUESTED
resolved_by: "ruling: RULING-070"   # §2 CLOSED moot-superseded-by-events; merged 33126122, closeout 2646c6c6. Written by GOVERNANCE Master per RULING-020 §7 (Master writes for dormant streams) and RULING-214 §2. 2026-08-07
lifecycle: ESCALATION
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: quackverse
work_worktree: /Users/riverar/repos/profrodai/ducktyper-ai/quackverse-fs
branch: feat/core-fs-completion
last_host: riverar
last_head_sow_repo: 8db6575
last_head_work_repo: fd36bff0
issue_first: true
ledger:
  - claim: typedebt-style-cleanup-mypy-clean
    state: SHIPPED
    commit: pending-uncommitted-working-tree
    check: "cold mypy --strict --no-incremental -p quack_core.core.fs → 'Success: no issues found in 41 source files' (38→0). 33 anchored edits + 2 Any-import fixes + types-PyYAML. Applied via fix-typedebt-v2.py (idempotent, count-checked, HALT-on-mismatch; self-tested against a 9-file mock: clean-apply + idempotent re-run + halt-on-bad-anchor all pass). NOTE: state is SHIPPED-behaviorally but commit is HELD pending Master ruling R-A (below) — the gate passes, the commit awaits the go."
  - claim: types-pyyaml-dev-dep
    state: SHIPPED
    commit: pending-uncommitted-working-tree
    check: "pyproject.toml dev extra += types-PyYAML (Master-granted; stub for already-declared runtime pyyaml>=6.0.1). Installed via 'uv pip install -e .[dev]'; +types-pyyaml==6.0.12.20260518. Cleared serialization_ops.py:16 import-untyped — the one error the code edits do not touch. TOML-VALID re-parsed post-edit."
  - claim: directionality-invariant-preserved
    state: FINDING
    commit: fd36bff0
    check: "Ran Track C's KEPT contracts against my changed tree: _internal↛service CLEAN, _ops↛results CLEAN (I did not touch _ops). My 4 added imports: 3× stdlib typing.Any (always legal), 1× service→protocols (FsPathLike; protocols.py confirmed leaf — imports only os/pathlib/typing). Track C's merge-time re-run of the 4 fs-directionality contracts will show KEPT on my edits, not BREAK. B→C unblock not jeopardized by my landing."
  - claim: sows-durability-e5e05f8-resolved
    state: FINDING
    commit: 8db6575
    check: "Boot flagged Rev15/16/17 landings (e5e05f8) unpushed on this desktop (SOW-13 class). RE-VERIFIED at checkpoint: git merge-base --is-ancestor e5e05f8 origin/main → rc=0 (now on origin). DOCS-SORT SOW-39 independently flagged the foreign track-a e5e05f8; operator push made it durable. Finding RESOLVED, not open — recorded for the chain."
---
# SOW — Track A: core/fs Completion (Rev 18 — CHECKPOINT + RULING-REQUESTED: cleanup gate-proven, commit HELD on gate-definition ruling)

**Created:** 2026-07-09 · **Last-updated:** 2026-07-12 · **Status:** `RULING-REQUESTED` (cleanup done and mypy-clean; commit and push both gated on Master rulings below — this is a checkpoint after deep work, per §9, filed because a decision/ruling-request belongs in the SOW not chat, §CHANNEL-DISCIPLINE)

> **Authored against `schema_rev: 12`** — live CLAUDE.md doctrine. NOTE for the record (banked finding, routes to DOCS-SORT, not fixed here): the sow-authoring skill's header still teaches Rev 11 ("synced 2026-07-11") while canonical is Rev 12 — the skill's own §13 staleness tripwire has fired. Rev 12's deltas are process rules (self-lint-before-file, channel-discipline, governance-docs-first), not new frontmatter fields, so the schema I author against is unchanged; but the stale skill header is exactly the recurrence Rev 12 exists to catch. DOCS-SORT owns the skill re-sync.

## A. What this session did (A2, inheriting Rev 17's HANDOVER)
The Rev 17 handoff was correct: substance (R-1 through walk-back/restore-forward, §STEP-6, R-2 ratified, R-3, file_info) was SHIPPED; what remained was one specified mechanical cleanup + a doc + the R-1 re-declaration. A2 executed the cleanup and hit the gate green. Concretely:
- **Base verified behaviorally, not just by hash** (§HANDOVER-VERIFY): HEAD `fd36bff0` confirmed; cold-mypy baseline == 38 (full enumeration, not a tail window); file_info size strings (`0 B / 512 B / 1.50 KB / 1.00 MB / 1.50 MB / 1.00 TB`) intact; the `_ops` `_get_file_size_str` confirmed a pure delegator to the ratified `_internal` one (not a divergent second copy — a real second-instance check that could have hidden a bug).
- **Cleanup applied** via a self-contained idempotent editor (`fix-typedebt-v2.py`), anchored count-checked edits, NOT a regex sweep — the decoy `dict` sites (docstring, `isinstance(data, dict)`, error strings, already-typed `dict[str,int]`) were correctly skipped, which is what a `\bdict\b` sweep would have corrupted (the exact trap the prior session scrapped).
- **Gate verdict: 38 → 0** on `mypy --strict --no-incremental -p quack_core.core.fs`. types-PyYAML (Master-granted) cleared the 1 yaml error; the 33 edits + 2 Any-import fixes cleared the 37 code errors.

## B. Discipline ledger — every gap a check caught (honest, per §5/§6)
Two self-inflicted misses this session, **both caught by an instrument before commit, both cheap** — recorded because a stream stating its own misses plainly is the expected move (§SELF-CORRECTION), and the *pattern* is worth banking:
1. **Idempotency bug in the editor** — the import-add edit's replacement was a superset of its anchor, so a second run would have duplicated the import. Caught in my OWN dry-run/self-test against a mock tree, before the script ever touched the live repo. Fixed with a marker-based already-applied probe; re-verified idempotent.
2. **`Any` used but not imported** — my G-edits added `-> Any` to two `__init__.py` `__getattr__` defs without confirming those files import `Any`. mypy caught it (38→2, `name-defined`), NOT my script's green self-count. Fixed by adding the imports (read each file's import head first, then anchored).
   - **§-lesson for DOCS-SORT:** *an edit that introduces a name must verify that name is in scope in THAT file — sibling files having the import proves nothing.* And the meta-point both misses share: the script's `applied=N` is an instrument (edits made); the GATE is the verdict (result type-checks). Green self-count is necessary, never sufficient — §6 at the tooling layer.

## C. Findings — resolved and standing
- **Directionality preserved (verified)** — see ledger `directionality-invariant-preserved`. Ran Track C's own KEPT contracts against my tree; my edits are directionality-clean. This protects the A→B→C merge sequence: Track C's merge-time re-run (SOW-TrackC Rev 5, lines 32/75 — "these contracts ARE A's migration audit") will show KEPT on my landing.
- **sows-durability e5e05f8 — RESOLVED** (was open at boot, self-resolved via operator push + DOCS-SORT SOW-39 flag; re-verified on origin).
- **Ruff/format-check pre-existing dirt — NOT a blocker, NOT mine, NOT even Track C's to fix.** The `core/fs` tree is pre-existingly ruff-dirty (369 errors, 41-file reformat) at base `fd36bff0` — verified by A/A-diagnose (stashed my changes → same dirt at base). Per Track C Rev 5, ruff is "already in the stack" for standard lints and is NOT an enforced blocking gate; Track C ratified `passes-clean-on-current-tree` with "zero enumerated known-broken spots" on the gates that ARE enforced (arch-check, hygiene-secrets, plugin-boundary). My cleanup introduced ZERO new ruff/format violations vs base. Recorded as an observation, not a ruling-request — I do NOT run `ruff format` across 41 files (massive scope creep into baseline/Track-C territory; circle of control).

## D. ▶ RULING-REQUESTED (what blocks me — Master owns these)
**R-A · The commit gate in a pre-dirty tree.** `make verify` cannot be my per-commit gate: the tree is pre-existingly ruff/format-dirty tree-wide, and the whole-tree `make typecheck` also reds on the `examples/http_adapter_usage.py` parse error Master still owns. My verifiable claim is scoped: **package mypy `-p quack_core.core.fs` == 0 (38→0), zero new ruff/format violations vs base, directionality invariant preserved.** My lean: that IS the correct commit gate for this change, and I may commit the DIFF-CLEAN cleanup now. **Requesting Master's go** — because "DIFF-CLEAN commit" is ambiguous in a pre-dirty tree, and committing across that ambiguity without the ruling is the §8 checkpoint-3 case. I am HOLDING the commit until this rules.

**R-B · §BASE-FINDING-A2 — branch upstream misconfigured (blocks PUSH).** Local `feat/core-fs-completion` has its upstream set to `origin/feat/7-quacktools-descriptions` (a foreign, unrelated remote branch; the branch's own name was never pushed). Commit-content base is fully intact (all 6 ratified ledger commits present, correct lineage from origin/main@cc0485df, fd36bff0 verified) — the defect is PURELY the upstream pointer. **Risk:** a bare `git push` trusting this upstream would target core/fs commits at `feat/7-quacktools-descriptions`, cross-contaminating an unrelated branch; and ahead/behind counts against it are meaningless (the ⇡10 measures distance to the wrong branch). **Proposed fix (Master's call — shared-repo branch mutation, not mine to force):** `git branch --unset-upstream` on `feat/core-fs-completion` (leaves it upstream-less until Master pushes it under its own name at merge), OR re-point to a correct ref. I do NOT unilaterally re-point or push.

## E. What remains after R-A clears (the rest of the DoD)
1. Commit the cleanup (one DIFF-CLEAN commit, flat message per §COMMIT-MSG-HAZARD, core/fs scope + pyproject; base.py integrations stays OUT — separate concern).
2. Write `core/fs/SERVICE-CONTRACT.md` (public FileSystemService contract; must contain "never raises").
3. Re-declare R-1 SHIPPED against the F13 whole-tree gate: `grep -rn '\.success\b' src/quack_core/core/fs/` core/fs-INTERNAL readers → 0 (NOT product-wide — the 52-read sweep is Master's `migrate-fs-result-consumers-to-ok` charter).
4. Report whole-subsystem-green to Master → his trigger for the A→B→C merge sequence.

## Resume pointer (fresh Claude starts HERE)
Boot §1: worktree `quackverse-fs`, branch `feat/core-fs-completion`, HEAD **fd36bff0** + the working-tree cleanup edits UNCOMMITTED (10 files: 9 core/fs source + pyproject.toml; `git status --short` shows them). The cleanup is mypy-clean (38→0) but HELD-uncommitted pending Master ruling R-A. §0: you are NOT in the worktree until BOOT proves it; anchor every block, one cwd per block (§PATH-ANCHOR-CONSISTENT — cost me one wrong-dir block this session). Interpreter absolute: `$WT/.venv/bin/python`. The editor is `~/Downloads/fix-typedebt-v2.py` (already applied; re-running is idempotent/safe). Do NOT `ruff format` the tree (pre-existing dirt, not ours). Do NOT push (R-B open). SOWs: commit yourself, Track-A path only, supersede this rev's `^status: RULING-REQUESTED$`. last_head_sow_repo `8db6575`. Two rulings block: R-A (commit gate) and R-B (upstream fix, push only).
