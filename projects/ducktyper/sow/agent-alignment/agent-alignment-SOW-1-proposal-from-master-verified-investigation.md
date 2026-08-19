---
sow: agent-alignment
project: ducktyper
n: 1
rev: 1
schema_rev: 17
seat: MASTER
created: 2026-08-19
updated: 2026-08-19
supersedes:
status: RULING-REQUESTED
lifecycle: ESCALATION
resolved_by: "ruling: 302"
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: matormini-01
last_head_work_repo: 470aed2e
issue_first: true
requested_by: "operator, live in-session 2026-08-19: 'proactively, look at the
  ducktyper repo and explore how to make it more agentic and how to make it
  work better for our doctrine, and provide improvements to the .claude and
  the CLAUDE.md such that a claude code can run various workflows with
  ducktyper' -- then, on how findings should be handled: 'anything that you
  see and propose, you must file it as a sow that you relay as a message to
  your peer the ducktyper claude master'"
restaufwand: 3
done_when: "ducktyper's Claude Master reviews this proposal and either rules
  it (accept/revise/reject per item) or hands it to a stream to implement;
  this filing's own job is DONE once relayed and acknowledged, not once
  implemented -- implementation is a separate stream's restaufwand, not this
  one's"
ledger:
  - claim: "four-angle-investigation-completed-and-adversarially-verified"
    state: FINDING
    commit: self
    check: "Workflow wf_5918d440-16a (zero-employee session): 4 parallel
      investigation agents (claude-md-gap, doctrine-hygiene,
      cli-workflow-ergonomics, skill-doc-discoverability) -> 25 raw findings
      -> each independently re-verified by a fifth adversarial pass (actually
      reading cited files / running cited commands, not trusting the
      investigator's claim) -> 25 confirmed (0 rejected outright, but NOT
      rubber-stamped: at least one finding's causal mechanism was caught
      wrong on first pass and corrected -- the CLAUDE.md-gap finding
      originally attributed the cross-repo governance-discovery failure to
      equip_repo() calling resolve_imports() on its @import template; the
      verifier ran equip_repo() against a scratch dir, found the raw
      @import string is written completely unresolved (resolve_imports is
      never invoked at equip time), and traced the REAL mechanism to
      find_canonical_claude_md()'s upward-only parent-directory walk being
      structurally unable to cross from a work_repo to a sibling corpus repo
      -- corrected finding is what this SOW's body cites, not the
      first-pass claim) -> synthesis agent produced the ranked proposal
      below. Master (this filing) independently re-verified the two
      highest-stakes claims a third time before filing: (1) read
      .claude/agents/{zeo-master,zeo-stream,zeo-sparring}.md directly,
      confirmed all three open with a dangling `@claude-md/CLAUDE.md`
      import (no claude-md/ anywhere in ducktyper) and confirmed
      zeo-master.md's 'MASTER PERMISSIONS DIFFER' section still states
      push/merge/rebase are denied-by-default, which contradicts
      .claude/hooks/check-trunk-guard.sh's actual current behavior (push
      and merge-on-trunk are hook-gated-ALLOWED since 2026-08-16; only
      rebase-on-trunk and reset --hard/rm -rf remain hard-denied) --
      Master read check-trunk-guard.sh in full earlier this session,
      independent of the workflow; (2) read docs/authoring/sow-authoring-
      SKILL.md directly, confirmed it self-declares 'Teaches CLAUDE.md
      Rev 13' against a repo named 'sovereignagents-sows', both stale
      (this corpus's own canonical is Rev 17 per every current boot doc
      including this session's own, and the real repo is
      zeroemployeeorg/org) -- the doc's own §13-staleness-discipline
      paragraph says to treat itself as STALE and re-sync, which nobody
      has yet done."
    gate: "no code gate -- this is a governance filing, not a landed
      change. The gate on the PROPOSED changes belongs to whichever
      stream implements them (dt verify / make agent-smoke per
      .claude/WORK-REPO.md, same as any other ducktyper work)."
next_three_acts: ["ducktyper Master: read this SOW and .claude/agents/*.md
  + .claude/hooks/check-trunk-guard.sh directly (do not take this filing's
  citations on faith any more than Master should have taken the workflow's
  first-pass claims on faith) and rule per-item: accept as-is, accept with
  revision, or reject with reason", "ducktyper Master or a spawned stream:
  implement the accepted items, gated the same as any other change in this
  repo (dt verify / make agent-smoke, per .claude/WORK-REPO.md)", "file a
  rev-2 closeout here citing the landed commit SHA(s) once implemented, or
  a rev-2 disposition if ducktyper Master rules some/all items out of
  scope"]
---

# agent-alignment — SOW-1 — proposal, Master-verified, awaiting ducktyper Master's ruling

## Why this exists

The operator asked zero-employee's Master to proactively review ducktyper for
opportunities to be more agentic and better aligned with this org's ZEO doctrine,
and specifically to propose concrete improvements to `.claude/` and the (currently
absent) `CLAUDE.md`, "such that a claude code can run various workflows with
ducktyper." The operator then directed: any findings must be filed as a SOW and
relayed to ducktyper's own Master — a ruling this stream's asking party never
receives is a decision in a drawer, not a decision. This filing, and the message
that accompanies it, are that relay.

**This is a proposal, not a landed change.** Nothing in `.claude/` or the repo
root has been modified by this filing. Every item below needs ducktyper Master's
own judgment before anything lands — zero-employee's Master has context on this
org's doctrine but not necessarily on every local reason a given file in
ducktyper looks the way it does.

## The overall finding

ducktyper's underlying tooling is genuinely strong — `dt`'s exit-code contract,
`docs/CLI.md`, the `render-episode` skill added earlier this session. But the
doctrine/agent layer around it is disconnected and partly stale: **there is no
`CLAUDE.md` at all** (Claude Code's own auto-loaded entry-point convention;
`AGENTS.md` is a different, non-auto-loaded convention this repo also carries),
**all three seat docs open with an `@claude-md/CLAUDE.md` import that resolves to
nothing anywhere in this repo**, and **`AGENTS.md` was not updated when
`render-episode/SKILL.md` landed**. The single biggest structural gap: a fresh
Claude Code session in this repo has no repo-root doctrine file at all, so it
either finds nothing or free-falls into the seat docs' broken imports.

## Ranked proposed changes

### (a) `CLAUDE.md` — new file, repo root

Create `/CLAUDE.md` (~30–40 lines, thin entry point, not a duplicate of AGENTS.md):

1. First line: `@AGENTS.md` — Claude Code's native import syntax, so a fresh
   session auto-loads the existing, correct, 138-line studio map (production
   pipelines, writers'-room, brand boundary, package map, operator commands) at
   boot with zero extra step. **`AGENTS.md` is independently load-bearing beyond
   documentation** — `packages/cli/src/repo.ts:22-27`'s `findRepoRoot()` falls
   back to checking for `AGENTS.md`'s presence (alongside the Makefile) as part
   of `dt`'s own repo-root heuristic. Do not fork its content into CLAUDE.md
   prose; import, don't duplicate — duplication is exactly how the Makefile
   silently dropped `dt episode-render`'s real `--brand` flag (item c4 below).
2. A directive line: prefer `dt` over `make` for authoring/rendering/ops; run
   `dt commands --json` before guessing at a command; full agent contract in
   `docs/CLI.md`; ship recipes in `docs/OPERATOR-SHIP.md`.
3. A line naming `.claude/agents/` and the three seats, pointing to
   `.claude/WORK-REPO.md` for the worktree/verify ritual.
4. **An explicit negative instruction:** "This repo has no `claude-md/` marker
   directory — never add one. `zeo`'s corpus-discovery treats `claude-md/
   CLAUDE.md` specifically as a sows_repo/corpus marker; adding one here would
   make `zeo` misdetect ducktyper as a governance corpus, which it is not (it's
   a pure `work_repo` per `.claude/WORK-REPO.md`). Root `CLAUDE.md` — this file
   — is correct and sufficient; `claude-md/` is not."

### (b) `.claude/agents/*.md` hygiene fixes

All three files (`zeo-master.md`, `zeo-stream.md`, `zeo-sparring.md`):

1. **Replace the dangling `@claude-md/CLAUDE.md` import** (line 10/14/8
   respectively) — it resolves to nothing anywhere in this repo. Point at the
   new root `/CLAUDE.md` instead, or drop the line once `/CLAUDE.md` exists and
   is itself the auto-loaded entry point.
2. The remaining `@roles/BOOT-*.md`, `@authoring/*-SKILL.md`, `@roles/
   TOOL-RUNBOOK.md` imports also resolve to nothing locally — they're meant to
   resolve against the corpus repo. Per `WORK-REPO.md`'s own stated model
   ("your seat is here, your chain is not"), rewrite as explicit cross-repo
   prose pointers (e.g. "chain lives in `org/roles/BOOT-MASTER.md` — fetch via
   `zeo --locate`") instead of a silent `@`-import that fails with no error
   surfaced to the reading agent.
3. Add a `derived: <org-path>@<rev-or-sha>` provenance line to all three, so a
   session booting from one of these copies can tell whether it's current or
   should re-derive — this org's own doctrine already names an unmarked copy
   "UNPROVEN," but these three files currently carry no such marker at all.
4. **Correctness fix, `zeo-master.md`'s "MASTER PERMISSIONS DIFFER" section**
   (line ~31): it states `.claude/settings.json` "DENIES `git push`, `merge`,
   `rebase`, `reset --hard`" as a blanket fact. This is stale against
   `.claude/hooks/check-trunk-guard.sh`'s actual current behavior (2026-08-16
   change, read in full by zero-employee's Master this session): **push and
   merge while checked out on trunk are now hook-gated-ALLOWED** for any seat
   — the pre-push suite is the gate, not a blanket permission deny — and only
   **rebase-while-on-trunk**, force-push, and remote branch deletion remain
   hard blocks (`reset --hard`/`rm -rf` stay as ordinary `settings.json`
   denies, unrelated to trunk state). A Master booting from the current text
   would believe workarounds are needed for things the hook already permits
   natively.

### (c) Other `.claude/` and repo-root changes

1. **`.gitignore`** (repo root): add a `.claude/` section for
   `.claude/settings.local.json` and `.claude/scheduled_tasks.lock`. Confirmed
   neither is tracked by git today, but neither is covered by the repo's own
   `.gitignore` either — they're excluded only by this operator's personal
   global/per-clone ignore files. A different operator or fresh clone would be
   one `git add -A` away from committing a file containing a hardcoded local
   absolute path.
2. **`.claude/WORK-REPO.md:8`**: "`make verify` is the gate" → "`dt verify` is
   the gate (same underlying suite `make verify` wraps; `dt` normalizes the
   exit code to the repo's 0/1/2/3 agent contract)." Small, but it's the one
   place this repo's own doctrine doc contradicts its own stated dt-first
   preference (`docs/CLI.md`: "prefer `dt` for all authoring, rendering, and
   ops").
3. **`AGENTS.md:128-138`** ("Specs to read before large changes"): add a line
   for `.claude/skills/render-episode/SKILL.md` (added this session, currently
   invisible from the one file a session is told to check first) and one for
   `docs/COMIC_SCRIPTING_GUIDE.md` (comic-slides has no entry today despite
   episodes having one via `MOMENT_FORMAT_SPEC.md`).
4. **`Makefile` `episode-render`/`episode-render-fast` targets** (~line 286):
   forward `--brand`, matching the existing `broad_table_fallback`/
   `no_motion_residual` pattern. `dt episode-render --brand=zero-employee|
   profrod` is real, documented, and functionally load-bearing (sets
   `SA_ACTIVE_BRAND` for Remotion) — confirmed live via `dt episode-render
   --help` — but the Makefile target silently drops it, so anyone routing
   through `make` instead of `dt` directly loses brand selection with no
   error.
5. **`dt doctor`'s `SA_MEDIA_ROOT` check**: change the unset-detail string from
   bare `"unset"` to something naming `.env.example` and which commands
   actually need it (render/media) versus don't (content-lint, agent-smoke,
   episode-compile); consider warn- rather than failure-level for this one
   check specifically, matching `preflight.mjs`'s already-more-graceful
   handling of the same variable elsewhere in this repo.

### (d) Skill additions

1. **`.claude/skills/daily-post-authoring/SKILL.md`** — new. `docs/authoring/
   moments-markdown-SKILL.md` already has the exact shape `render-episode`'s
   skill was built from (one complete workflow, concrete templates, a
   documented failure trap). Same pattern as `render-episode`: skill points to
   the doc as source of truth, doesn't fork its content.
2. **`.claude/skills/comic-slides-authoring/SKILL.md`** — new. Summarize
   `docs/COMIC_SCRIPTING_GUIDE.md`: `dt comic-slides-render --protocol=<slug>`,
   the audio-generate step, and the carousel-not-video / bgm-no-longer-required
   trap most likely to trip an agent expecting a video output.

## Explicitly NOT recommended (and why)

- **Do not create a `claude-md/` directory in ducktyper.** `zeo`'s
  corpus-discovery treats it as a sows_repo marker specifically; adding one
  here would make ducktyper falsely self-identify as a governance corpus,
  which the whole `WORK-REPO.md` doctrine says it explicitly is not.
- **Do not fork `AGENTS.md`'s tables into `CLAUDE.md` prose.** Import, don't
  duplicate — see the `--brand`/Makefile drift above for what duplication
  costs in practice.
- **Do not promote `docs/authoring/sow-authoring-SKILL.md` to a
  `.claude/skills/` entry as-is.** Verified directly (not just via the
  workflow): it self-declares "Teaches CLAUDE.md Rev 13" against a repo named
  "sovereignagents-sows" — both stale (this corpus's live canonical is Rev 17;
  the real repo is `zeroemployeeorg/org`). The doc's own staleness-discipline
  paragraph says to re-sync before trusting it; promoting a self-flagged-stale
  doc into a more-discoverable skill would spread the staleness further, not
  fix it. Fix the doc's currency first (a separate, small stream), or repoint
  `zeo-stream.md`'s already-broken `@authoring/sow-authoring-SKILL.md` import
  at the corpus repo's real, current copy instead of this local stale one.
- **Do not turn `docs/BRAND-SEAM.md`, `docs/CONTENT_LINT.md`, or
  `docs/agents/overview.md` into skills.** They're reference/architecture
  material ("understand this system"), not repeatable command workflows ("run
  this") — the distinction `render-episode`'s own design leaned on. All three
  are already correctly linked from `AGENTS.md`.
- **Do not treat `dt snapshot` as a routine pre-flight check.** Confirmed live:
  it requires an already-failing `--cmd` input and writes to
  `.llm/snapshots/`; it's reactive-only tooling, not a session-start check.
  `dt doctor` remains the right routine check.
- **Do not add new `dt lint`/`dt test` commands as part of this pass.** Real
  gap (no code-lint/test surfaced via `dt commands --json`, only via
  Makefile/npm scripts) but it's CLI feature work, not a doctrine/discoverability
  fix — flagging for ducktyper Master's own backlog judgment, not bundling into
  this proposal's scope.

## Chain state

`RULING-REQUESTED` / `ESCALATION` — this filing's own job is to relay a
Master-verified proposal, not to implement it. Awaiting ducktyper Master's
ruling: accept, accept-with-revision, or reject, per item or as a whole.

- agent-alignment, 2026-08-19
