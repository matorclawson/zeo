---
sow: quackverse-repo-hygiene
project: quackverse
corpus: org
rev: 12
n: 23
predecessor: quackverse-repo-hygiene-SOW-22-repohygiene-baseline.md
legacy_name: SOW-RepoHygiene-baseline-Rev12.md
schema_rev: 12
created: 2026-07-14
updated: 2026-07-14
supersedes: 11
status: FINDING
lifecycle: RECON
issue_first: true
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: quackverse
work_worktree: /Users/riverar/repos/profrodai/ducktyper-ai/quackverse
branch: chore/repo-hygiene
last_host: riverar
last_head_sow_repo: eefb52b
last_head_work_repo: fbdce125
ledger:
  - claim: work-repo-origin-31-commits-behind-local-main
    state: FINDING
    commit: d60cafbe
    check: "cd work_worktree && git merge-base --is-ancestor cc0485df d60cafbe -> exit 0 (origin/main IS an ancestor of local main = origin is BEHIND, not diverged); git rev-list --count cc0485df..d60cafbe -> 31; git log --oneline cc0485df..d60cafbe -> includes d60cafbe the feat/7 merge (Tracks A/B/C, 30 commits, each certified twice, dated 2026-07-13) back to 7c51d8d4 (2026-01-03). Blocks RH3-BOOT-03/04."
  - claim: chore-repo-hygiene-branch-never-pushed
    state: FINDING
    commit: fbdce125
    check: "cd work_worktree && git fetch origin && git branch -r --contains fbdce125 -> EMPTY (no remote branch contains it). All 9 branch commits (f1c0f9ea mypy config, 29b34eea f-string fix, 494f93ed/0fe99365/fbdce125 contracts E501) exist only on host riverar. Block RH3-BOOT-02."
  - claim: sows-record-is-durable
    state: FINDING
    commit: 0d6dd63
    check: "cd sow_worktree && git merge-base --is-ancestor 0d6dd63 origin/main -> exit 0. Rev 11 reached origin; the record layer is safe. Block RH3-BOOT-05."
  - claim: sow-authoring-skill-is-stale-by-its-own-header
    state: FINDING
    commit: eefb52b
    check: "none — doc-read verdict: the skill header declares 'Teaches CLAUDE.md Rev 11 - synced 2026-07-11' while canonical CLAUDE.md is Rev 12 (2026-07-11). Per the skill's own staleness line this is STALE. Read of Rev 12 changelog: the three folds are process rules (13 governance-docs-first, 5 self-lint-before-you-file, 9 CHANNEL-DISCIPLINE), no section-14 schema change, so authoring proceeds against skill schema + Rev 12 process rules. Re-sync is the skill owner's."
---
# SOW — Repo Hygiene Baseline (Rev 12 — FINDING/RECON: work-repo durability, 40 commits unpushed)

**Created:** 2026-07-14 · **Last-updated:** 2026-07-14 · **Status:** FINDING · **Lifecycle:** RECON · **Supersedes:** Rev 11

> Session 3 boot. No code touched. Local work-repo state is EXACTLY as Rev 11 chartered — fbdce125, clean tree, main d60cafbe, 9 ahead — but the durability tripwires that section 15 mandates fired on the WORK repo in two places. Filing before opening E501 integrations, because stacking 137 fresh fixes onto an unpushed pile deepens the exposure this SOW exists to name.

## The finding, stated plainly

**Forty commits of certified, merged work exist on host riverar and nowhere else.**

1. **origin/main is 31 commits BEHIND local main.** Not diverged — `--is-ancestor cc0485df d60cafbe` passes, so origin is a clean ancestor and a push is a fast-forward, not a rewrite. What origin lacks includes **d60cafbe, the feat/7 merge itself**: Track A core/fs completion (R-1 transitional contract, R-2 sandbox, type-debt mypy-clean, SERVICE-CONTRACT), Track B forward-fixes (gmail config.loader, quack-runner as real dist), Track C tier-1 linters (import-linter directional contracts, grep-ban gates) — 30 commits, three streams, each rebased and certified twice, landed 2026-07-13. Behind that, history back to 2026-01-03.
2. **chore/repo-hygiene has never pushed at all.** No remote branch contains fbdce125. Sessions 1-2 entire: the mypy package-mode config, the py3.10 f-string fix, the whole contracts E501 clean (23->0).

The sows record is fine (Rev 11 is on origin). So the pattern is precisely SOW-13 inverted: last time the content reached its recipient and the record was lost; here the record is durable and **the work** is the thing one disk failure from gone.

## Why I did not fix it

`git push` is Master's clearance (section 4: never push without Master), and `main` doubly so. This is a RULING-REQUEST, not a stall — I am blocked on nothing else and the fix is two commands.

## REQUEST to Master (two clearances, both fast-forward, no rewrite)

- **R-3a: clear `git push origin main`** (fast-forward cc0485df -> d60cafbe, 31 commits, ancestor-proven above). This is not repo-hygiene's work — it is three other streams' certified merges sitting undurable — so it may be someone else's call to make; naming it is mine.
- **R-3b: clear `git push -u origin chore/repo-hygiene`** (9 commits, my chain's work, main untouched).

Recommendation: **durability before integrations.** I hold E501 integrations (cleared, independent, loop proven) until these land or Master rules to proceed regardless.

## Also open (unchanged, do NOT re-escalate)
- **mypy scope fork (Rev 9).** A-vs-D; B chesterton-failed, C dead. 335 mypy errors HELD. Master reads it from origin — confirmed present at 98cb904.
- **F-c finding:** QV-LLM banner stamper should emit <=88 or own its noqa. Route to tooling charter.

## Findings banked this boot (for the next Claude)
- **Chain path is `quackverse/repo-hygiene/` at the sows REPO ROOT — not `sow/quackverse/...`.** This repo runs two conventions: `sow/<stream>/` for sovereignagents streams (doctrine-recon, docs-sort, worldprops) and top-level `<project>/<stream>/` for QuackVerse. I guessed the `sow/` prefix from the skill's convention and read nothing — a target-has-no-bytes catch. Derive the path by find, never by convention.
- **Filename-schema fork (small, for a ruling when convenient):** this chain uses `SOW-RepoHygiene-baseline-RevN.md`, which the Rev-11 linter rule (`<sow>-SOW-<n>-<slug>.md`, no `-RevN` suffix) would reject; every rev including Rev 11 is legacy-named. I continued the chain's name for walkability rather than fork it unilaterally. Master rules whether/when this chain renames.
- **Probe-wording trap:** `merge-base --is-ancestor OLD NEW` failing does NOT mean diverged — it can mean the arguments are the wrong way round and origin is behind. My first probe printed NO-DIVERGED and an EMPTY range log; the empty range was the real signal. Label ancestor probes with the direction they test.

## Resume pointer (ONE LINE)
chore/repo-hygiene at fbdce125 clean, main d60cafbe, 9 ahead, boot verified; TWO push clearances requested (R-3a main 31 ff-commits incl feat/7, R-3b branch 9) — 40 commits unpushed on host riverar; mypy fork still OPEN (Rev 9 A-vs-D); NEXT on clearance-or-ruling = E501 integrations 137 (proven loop, F-a pre-ruled); chain lives at quackverse/repo-hygiene/ (no sow/ prefix); last_head_work_repo fbdce125 last_head_sow_repo eefb52b.
