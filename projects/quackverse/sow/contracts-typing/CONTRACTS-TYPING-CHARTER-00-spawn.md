---
sow: contracts-typing
project: quackverse
rev: 0
n: 1
schema_rev: 15
created: 2026-07-22
updated: 2026-08-07
supersedes:
superseded_by: CONTRACTS-TYPING-CHARTER-01-held.md
status: DRAFT
lifecycle: DESIGN-MEMO
issue_first: true
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: quackverse
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/quackverse
branch: TBD-at-spawn
last_host: riverar
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: a717fac9
ledger: []
genre: charter
---

# CHARTER — contracts-typing (assigns; awaiting spawn)

**Created:** 2026-07-22 · **Status:** DRAFT (chartered, unspawned) · **Lifecycle:** DESIGN-MEMO ·
**Authority:** Master (quackverse). A CHARTER assigns work; it binds nothing (the four-genre table).
Companion to the mypy-cluster-dispositions ruling filed in the same drop.

## The problem (measured, not carried — repo-hygiene RH-RECON-68 at mypy=331)
29 `arg-type` errors in `contracts/` + `core/` are genuine contract-type construction defects, not
lint debt. The exemplar: `contracts/envelopes/result.py:218` splats a `dict[str,object]` into the
typed `CapabilityResult` dataclass, spraying 9 errors from one construction site. mypy-strict is
telling the truth: the construction paths are looser than the contracts they build.

**The stated CAUSE above is a hypothesis (charter-cause-is-an-instrument, CLAUDE.md §3):** the
executing stream falsifies it against live bytes before building. The 29-count and the exemplar are
byte-grounded; the "construction paths are the defect" framing is the lean to verify.

## Why this is its own stream (and explicitly NOT repo-hygiene's)
Fixing these means deciding how `CapabilityResult` (and siblings) are legitimately CONSTRUCTED —
typed factory? TypedDict source? narrowed splat? That is contract DESIGN with public-API surface,
inside repo-hygiene's hard exclusion. A greening stream silencing them would hide real defects; a
greening stream redesigning them would be unauthorized API change. Interim state (per the
companion ruling): the 29 sites carry scoped `# type: ignore[arg-type]` naming THIS charter; they
come out when this stream lands.

## Scope (one work_repo: quackverse)
1. RECON the 29 (enumerate by fresh `mypy -p quack_core` set, cluster by construction pattern).
2. DESIGN the typed construction path(s) — ruling-request to Master on any public-surface change.
3. LAND with behavioral proof per batch: mypy set-diff down + tests green (no AST-neutral escape —
   these ARE behavior-adjacent changes, the full gate applies).
4. REMOVE the 29 charter-pointing ignores in the same arc; zero remain at closeout.

## DoD
`mypy -p quack_core` clean over `contracts/`+`core/` construction sites with ZERO
charter-pointing ignores remaining; `make verify` no worse anywhere else; every landed change
tests-green.

## Sequencing
Not urgent-path. Spawns at Master's discretion AFTER repo-hygiene's green (one-stream-until-green
holds) unless the operator prioritizes otherwise. repo-hygiene's DoD does not wait on this — the
companion ruling's green-except-chartered-deferrals refinement exists precisely so it cannot.
