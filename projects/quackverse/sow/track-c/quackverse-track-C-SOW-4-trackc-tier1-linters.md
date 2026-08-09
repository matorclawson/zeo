---
sow: quackverse-track-C
n: 4
predecessor: quackverse-track-C-SOW-3-trackc-tier1-linters.md
legacy_name: SOW-TrackC-tier1-linters-Rev4.md
project: quackverse
corpus: org
rev: 4
created: 2026-07-09          # chain origin (Rev 1)
updated: 2026-07-11
supersedes: 3
status: SHIPPED             # Tier-1 linters landed + gated + fire-proven
lifecycle: CLOSEOUT-RECORD  # document genre — distinct from status
issue_first: true

# ── §15 identity block ──────────────────────────────────────────────────
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
sow_branch: main
work_repo: quackverse                     # ducktyper-ai/quackverse — ONE work_repo
work_worktree: /Users/riverar/repos/profrodai/ducktyper-ai/quackverse-linters
branch: feat/tier1-linters
last_host: riverar
last_head_sow_repo: 6f82b26               # Rev 3's commit — resuming Claude checks origin/main contains it
last_head_work_repo: a3f0e10f             # THIS rev's Tier-1 landing commit (NOT yet pushed — see push request)

ledger:
  - claim: directional-import-contracts
    state: SHIPPED
    commit: a3f0e10f
    gate: "make arch-check  (lint-imports, gated as verify step [4/8])"
    check: "import-linter 2.13 on .importlinter → 4 contracts KEPT on 225 files/540 deps (baseline rc=0). FIRE-PROVEN: temp module in contracts/capabilities importing quack_core.tools → BROKEN, names edge 'quack_core.contracts.capabilities.<f> -> quack_core.tools.base (l.3)'; remove → 4 kept rc=0. Contracts: capabilities↛tools, integrations-leaf, fs _internal↛service, fs _ops↛results."
  - claim: fs-directionality-linters
    state: SHIPPED
    commit: a3f0e10f
    gate: "make arch-check"
    check: "fs _internal↛service AND fs _ops↛results both KEPT in baseline; expressed as import-linter forbidden contracts (both are imports — see Dep-2 note). Split from Rev 3: the _ops↛Result half needed NO ast-grep (proven below)."
  - claim: hygiene-grep-bans
    state: SHIPPED
    commit: a3f0e10f
    gate: "make hygiene-secrets ([6/8]) ; make plugin-boundary ([7/8])"
    check: "both rc=0 on untouched a3f0e10f (no false-positive; .pyc/binary excluded via -I --exclude-dir=__pycache__). FIRE-PROVEN in sandbox: inject sk-<key>/ /Users/ path → RED file:line; inject plugin.py importing tools → RED file:line; remove → clean. Scope = PKG_SRC (production only). test-detection ban NOT duplicated — already covered by existing hygiene-check L205."
  - claim: success-data-linter-nonblocking
    state: HELD
    commit: none
    check: "none — HELD on Track A (unchanged from Rev 2/3). Not built this rev; flips to hard-fail as A's final step, Master coordinates. Correctly NOT shipped — no false SHIPPED."
  - claim: passes-clean-on-current-tree
    state: SHIPPED
    commit: a3f0e10f
    gate: "make arch-check ; make hygiene-secrets ; make plugin-boundary"
    check: "all HARD linters pass clean on untouched a3f0e10f: arch 4/4 kept, hygiene-secrets rc=0, plugin-boundary rc=0. Zero enumerated known-broken spots — no exceptions needed."
---

# SOW — Track C: Tier-1 Linters (Rev 4 — SHIPPED closeout)

**What changed from Rev 3.** Rev 3 was `RULING-REQUESTED`; Master ruled (import-linter approved into `.[lint]`; ast-grep HELD pending proof; zero-dep work GO). This rev records the **as-built**: the Tier-1 linters are landed at `a3f0e10f`, gated in `make verify`, and every claim is fire-proven. Four of five ledger claims are `SHIPPED` with runnable checks; `success-data` remains correctly `HELD` on Track A.

## A. What shipped (commit `a3f0e10f`, work_repo `quackverse`)
Four durable artifacts, committed by name (seven throwaway edit-scripts deleted, never committed — per operator's durable-vs-disposable rule):
- **`quack-core/pyproject.toml`** — new `[project.optional-dependencies] lint` extra pinning `import-linter>=2.5` (resolved **2.13**).
- **`Makefile`** — `install-lint` target (standalone + wired into `verify-full`'s clean-install chain); `arch-check` target running `lint-imports`; the `verify` gate renumbered to a clean 8 steps with arch-check as `[4/8]` and the two grep-bans as `[6/8]`/`[7/8]`.
- **`.importlinter`** — 4 directional `forbidden` contracts against RECON'D live paths (Capability = `quack_core.contracts.capabilities`, NOT the doc's `quack_core.capabilities` — a contract on the doc name would have resolved to nothing and never fired).
- **`hygiene-grepbans.mk`** — `hygiene-secrets` + `plugin-boundary` grep-bans, cloning the L205 `hygiene-check` shape; `include`d by the Makefile. This is a durable, recurring gate component (belongs in the repo); the edit-scripts that installed it were disposable (deleted).

Every SHIPPED claim's check is the **add-violation → RED(file:line) → remove → clean** loop, not "the gate is green." A linter that never fires is green and useless; each check proves it FIRES.

## B. ▶ DEP-2 VERDICT (the proof Master asked for) — ast-grep-cli is UNNECESSARY, not merely deferred
Master held `ast-grep-cli` pending proof the `_ops`↛Result rule can't be expressed in import-linter/grep. **Recon settled it against the bytes:** the `_ops` package (`quack_core.core.fs._ops`) contains **zero** `Result` imports and **zero** `TYPE_CHECKING` guards — the only `Result` mentions are two docstrings reading *"Not a public Result."* So the rule is a plain **import** contract (`_ops` must not import `...fs.results`), which import-linter expresses natively and which sits KEPT in the baseline. There is no type-annotation-only case for ast-grep to catch. **Recommendation: ast-grep-cli stays HELD permanently unless a future rule appears — no install.** The whole HARD-now bundle is import-linter + grep. No cathedral.

## C. Reclassifications (recorded, not silently dropped)
- **producer↛consumer** (quackcore/quackintegrations/quackplugins ↛ consumer): cross-PACKAGE names that do not resolve inside the `quack-core`-only work_repo. This is a **monorepo-level** contract, outside Track C's single-work_repo scope (§15 — a stream can't grade across repos). Recommend it be chartered to whatever linter owns the monorepo import graph. NOT written here as a can't-fire contract.
- **Plugin↛Tool/Cap**: `plugin.py` is a per-subsystem MODULE (core/paths, core/fs, config, prompt) — no package target for import-linter. Implemented instead as the `plugin-boundary` grep-ban (scoped to `plugin.py` files). Fire-proven.
- **"nothing imports a Tool" (global)**: tools legitimately import their own submodules, so a blanket forbidden would false-fire. Shipped the enforceable core (non-tool layers ↛ tools). The broad form needs an allowlist/independence design — flagged for Master if wanted broader.

## D. Operator note relayed
Operator raised pydantic for linter schema validation. Evaluated: NOT applicable to import-linter (fixed INI/grimp schema, no plug point) — adding it would couple the arch-linter to an unused lib (§8 anti-pattern). It IS a fit for the SOW-frontmatter linter (B). Operator confirmed already relaying to DOCS-SORT. Recorded here for completeness; no Track C action.

## E. Discipline ledger (gaps a gate/recon caught this rev)
- **v1 grep-ban matched `__pycache__/*.pyc` binaries** → false-positive RED on the real tree. Sandbox missed it (no compiled artifacts present — a green-instrument/different-ground gap, §6). Caught by the mandatory real-tree baseline BEFORE commit; fixed with `-I --include='*.py' --exclude-dir=__pycache__`, re-proven in sandbox WITH a `__pycache__` present. Nothing broken shipped.
- **Duplicate `[7/7]` gate label** (my off-by-one) → renumbered to clean 1/8..8/8 by step NAME (robust to wrong inputs). Caught pre-commit.
- **Transport churn** (download name-collisions `hygiene-grepbans.mk` vs `-2.mk`; paste-mangling converting recipe tabs→spaces). Resolved by writing the fragment via inline heredoc + a tab-normalization pass, MD5/`make help` verified. Lesson banked: version fragment filenames like scripts (§5); prefer heredoc-to-disk over download for tab-sensitive files.

## F. CARRY-FORWARD / resume pointer
- **Push not yet done** — `a3f0e10f` is durable LOCALLY on `feat/tier1-linters`, NOT on origin (§4/§15: no push without Master). `last_head_work_repo` tripwire will read UNPUSHED until cleared. **REQUEST: push clearance for `feat/tier1-linters` → origin.**
- Rev 3 (`6f82b26`) is also unpushed on sows-repo `main` (`⇡1`). Request push clearance for that too, or confirm Master reads local.
- A resuming Claude: worktree `quackverse-linters` @ `a3f0e10f`; run `make arch-check && make hygiene-secrets && make plugin-boundary` to reproduce the green baseline; the fire-proofs are in the checks above.

## G. Done-when — MET
Every hard-linter claim SHIPPED with real commit `a3f0e10f` + a check proving it FIRES; `success-data` correctly HELD (report-only, on Track A). APPLY≠COMMIT honored (proof earned the commit). No push without Master (pending clearance). Warts recorded (§E), none fixed outside linter scope.
