---
sow: archaeology
project: zero-employee
n: 7
rev: g
schema_rev: 17
predecessor: ARCHAEOLOGY-SOW-6-batch-6-closeout-dark-cleared.md
created: 2026-08-16
updated: 2026-08-16
supersedes: f
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: matormini-01
last_head_sow_repo: 0fedcb3c27fe0ee14130691f2f39be9450931d84
last_head_work_repo: 0fedcb3c27fe0ee14130691f2f39be9450931d84
ledger:
  - claim: tier2-batches-7-through-11-recorded
    state: FINDING
    commit: self
    check: "git log --oneline ba195a4..0fedcb3 -- projects/*/sow/*/  | wc -l -> 33 archaeology commits since RULING-241's DARK-tier closeout, each independently verified per its own commit message"
    gate: "none — a program-progress observation, not a code gate"
---
# ARCHAEOLOGY SOW-7 — tier-2 expansion, batches 7-11 (34 streams beyond RULING-241's DARK tier)

## Why this SOW exists

The operator directed, after RULING-241's DARK backlog closed (SOW-6): *"we need that all
streams on the board are updated... we don't stop until all streams have been gone through our
current process."* RULING-241 §1.0 always scoped this to eventually cover every stream dir, DARK
first, then the rest — this SOW records the "then the rest" expansion, tier 2: every board-visible
stream not covered by the original DARK pass.

**Method variant for tier 2:** since these streams are already board-visible, the deliverable is
RECON-ONLY — no stub (nothing to make visible), no status change (a resting stream's status is not
this program's to alter; an active WORKING stream's is even more clearly not). Each fact-finder
reads the whole chain in birth order and files one new numbered rev in the stream's own chain,
`lifecycle: RECON`, `status: FINDING`.

**Structural finding surfaced immediately:** several board rows share a physical directory with
*other* board rows (`zero-employee/sow/docs-sort/` holds both `docs-sort` and `quackverse-cto-relay`;
`zero-employee/sow/master/` holds `GOV-MASTER` distinct from `gov-master`). Fact-finders scope to
their own stream's files by content, never read a shared dir as one chain.

## Batches 7-11 — 34 streams archaeologized

**Batch 7 (8):** acting, audience-eval, dep-lint, hud-recovery, ls-notation, music-sidecar,
profrod-site, doctrine-migration.
**Batch 8 (6):** char-assets, d2, d2-watcher-voice, props, animated-variants, ep01.
**Batch 9 (5):** voice-cast, doctrine-recon, font-infra, asset-additions, d1.
**Batch 10 (8):** contracts-typing, cli-legacy-retire, contracts-media-fix,
errors-http-registry-fix, fs-internals-fix, lint-ann-fs-core, lint-ann-integrations,
lint-ann-remainder.
**Batch 11 (6):** editorial-recon, fs-test-suite-fix, lint-e501-c901-n803, mock-path-drift-fix,
paths-resolver-fix, test-fix-integrations-http.
**Plus (1):** quackverse/track-c.

Every recon was independently spot-checked by Master against live bytes before its commit — grep
re-runs, `git merge-base --is-ancestor` ancestry checks, cross-repo verification against the
`ducktyper` and `quackverse` engine repos where a claim named live code, not taken from any
sub-agent's summary. Two diary-placement slips (writing to `projects/<project>/learnings/` instead
of the fleet-wide `learnings/` root) were caught and corrected before commit, matching the pattern
already seen in the DARK-tier batches.

## Highlights (selected; full detail in each stream's own recon)

- **ep01** (the org's flagship end-to-end proof issue) — `RULING-058` Amendment A5 ordered a
  "tail heal" rev on this exact chain, landing 5 minutes before ep01's own CLOSEOUT — and was
  never executed. A separate citation names `RULING-039` for content that actually lives in
  `RULING-043`.
- **hud-recovery** — confirmed as the origin chain for CLAUDE.md's own "charter-cause-is-an-
  instrument" doctrine line, and flagged a real `zeo --locate` "latest" picker bug (picks the
  alphabetically-first file among same-`n` revisions, not the chain-walk terminal file).
- **guide-sweep**-class findings recurred at scale in quackverse: **font-infra** found a second,
  wholly unrelated charter reusing the closed stream's id, invisible on three independent axes at
  once (board `n`-ordering, `--inbox`'s ruling-tracking, and no ruling ever addressing it).
- **quackverse-lint-ann-remainder** — a "whole repo, full stop, no carve-out" claim was checked
  only against `make lint`'s own hardcoded scope; 147 live ANN findings sit outside it, independently
  re-verified by Master this session.
- **A recurring rebase-orphan pattern** (errors-http-registry-fix, fs-internals-fix,
  paths-resolver-fix, mock-path-drift-fix, contracts-media-fix, track-c) — ledger `commit:` SHAs
  that are not ancestors of `origin/main` because Master's merge rebased them; the identical content
  landed under a different hash. Six independent instances of the same §SHARED-MAIN failure mode
  RULING-241's own doctrine names, now measured, not merely warned about.
- **A misattributed citation propagating across three sibling quackverse chains** ("per RULING-117's
  redirects-are-not-guarantees standard" — the phrase's real origin is a `master-SOW-2` kanban line;
  RULING-117 never mentions redirects at all).
- **A linter charter (`fs-result-linter-coordination`) named by four independent quackverse streams
  over a month and spawned by none of them** (track-c).
- **editorial-recon** (24 revisions, 26 files) — confirmed a real, three-times-independently-hit
  `zeo --locate`/`--board` staleness defect (routed to `MASTER-SOW-07`/`doctrine-recon`, still
  unfixed), and found `RULING-067` is "answered-by-ruling" per the inbox tool while no rev in the
  chain ever engages with the ruling's actual substance.

## Cross-batch pattern update (extending the DARK-tier SOW-6 list)

The **rebase-orphaned-commit-SHA** pattern (six instances this batch alone, all in quackverse) and
the **stream-id-reused-for-unrelated-work** pattern (font-infra, doctrine-recon) are now both past
the learnings-authoring-SKILL's 3-entry/2-stream recurrence-door threshold, in addition to the two
named in SOW-6. Four candidate doctrine patterns now stand ready for the distiller's attention;
none folded here, per the two-doors rule.

## Discipline ledger

- Two diary-placement slips, caught and fixed before commit (same shape as DARK-tier batches).
- Every commit continued to use explicit pathspec; the concurrent quackverse session (lint-mypy-
  backlog rounds 13-17+, multiple new RULING-24x landings, a separate branch-lifecycle governance
  thread) stayed visible in `git diff --cached --name-only` on nearly every commit this session and
  was never swept in.
- No content-accuracy failures found across 34 recons and roughly 150+ independently re-verified
  citations this session.

## Remaining worklist (tracked live at WORKLIST-tier2-all-remaining-streams.md in this dir)

Small: `quackverse/test-fix-paths-plugins` (1 file), `quackverse/track-b` (in flight as this
files).

Large, deferred for dedicated batches given size and/or concurrency risk: GOV-MASTER/gov-master
(shared dir), speechbubble (66 files in dir), sfx-vault (24), ds-6 (27), quackverse/track-a (22),
quackverse/lint-mypy-backlog (33+, very active concurrent session — likely last or skipped),
archive-arch (35), llmals (59 in dir), ducktyper/master (49 in dir), arch-sep (54),
quackverse/repo-hygiene (67, very recent/active), docs-sort + quackverse-cto-relay (87 combined,
shared dir), spoken-bubble (13, still WORKING/DESIGN), quackverse/coverage-90 (9, check concurrency).

## Channel audit

All decisions/ruling-requests this session are filed in the SOW/ruling chain: yes.

## Durability

All 34 streams' commits are pushed to `origin/main` through `0fedcb3`. This SOW remains to be
pushed at the next checkpoint.
