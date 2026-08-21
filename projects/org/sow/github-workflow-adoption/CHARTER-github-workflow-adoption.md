# CHARTER - github-workflow-adoption

> Created: 2026-08-21 · Status: PROPOSED · Authority when cut: Master
> Requested by: intake/2026-08-21-github-native-workflow-adoption.md
> Governs: a future `design/` filing under this same chain, then whatever
> ruling/charter that design resolves into. This charter does NOT itself decide
> branch protection, Issues, or Wiki adoption — it assigns the investigation.

## THE JOB

Investigate how this org can use GitHub's own native mechanisms — not just the
SOW/ruling corpus and local git hooks — to close three real, named gaps, and
produce a `design/` filing (RULING-286's fifth genre; read
`authoring/design-authoring-SKILL.md` before authoring one) comparing real
approaches for each, with evidence gathered, not asserted.

**Do the recon and comparison. Do not pick a direction — that is a Master's
ruling on the design filing, once filed, not this stream's call.**

### 1. Branch protection a local bypass can't route around

**Ground already gathered this session (2026-08-21), verify it still holds
before relying on it:**
- `gh api repos/zeroemployeeorg/<repo>/branches/main/protection` returned
  `404 Not Found` for all four repos (`org`, `zero-employee`, `ducktyper`,
  `quackverse`) — **zero GitHub-side branch protection exists anywhere in this
  org right now.**
- What exists instead: `branch-gates` (`projects/org/sow/branch-gates/`,
  charter shipped, SOW-3 claims all three deliverables SHIPPED) — a LOCAL
  pre-commit hook (`check_trunk_only` in `zero-employee/src/zero_employee/hooks.py`)
  refusing a non-trunk corpus commit, and a `check_base_fresh` verb/Makefile
  target. Confirmed present in current `zero-employee` source
  (`core.py`: `check_base_fresh`, `classify_all_branches`,
  `LIVE_BEHIND_THRESHOLD`, `ORPHANED_AGE_DAYS`; `hooks.py`: `check_trunk_only`).
  **Caveat for whoever reads SOW-3 next: every ledger entry says
  `commit: "UNCOMMITTED"` despite `state: SHIPPED` — the code IS present on
  disk now, so it did land at some point, but the SOW's own ledger was never
  back-filled with the real commit SHAs. Worth a citation fix in passing if
  convenient, not the point of this charter.**
- `.claude/settings.json` deny-lists `git push --force`/`merge`/`rebase`/
  `reset --hard` for a stream seat, and this session confirmed (RULING per
  GM-BYPASS-PROBE-363, cited in this org's own BOOT-MASTER) that the deny
  list holds even under `--permission-mode bypassPermissions`. **All of this
  is prompt-layer or local-tool-layer. None of it is enforced by GitHub
  itself** — a session with a differently configured harness, a human with
  local git and no hook installed (hooks are not cloned/enforced by git
  itself unless explicitly set up per-clone), or `git push --no-verify` from
  any of them routes around every one of these gates. GitHub-side required
  status checks / required reviewers / block-force-pushes are enforced
  SERVER-SIDE — no local bypass reaches them.
- Recon: for each of the four repos, what would a real GitHub branch
  protection rule need to require (status checks naming which CI job —
  `zero-employee` has `ci.yml`+`publish.yml`, `ducktyper` has
  `content-lint.yml`, `org` and `quackverse` have **no CI workflow at all**
  right now) to actually catch what a lint-bypassing push would otherwise get
  away with? Does turning this on for real require CI to exist first in `org`
  and `quackverse` (it does, if "required status check" is the mechanism) —
  name that as a real dependency, not a footnote.
- Also recon: `zero-employee`'s own `pypi` GitHub Environment already has a
  REAL required-reviewer rule (`prevent_self_review: false`, flagged this
  session, operator's decision still pending) — that's an existing example of
  GitHub-side protection already in use for releases specifically. Is that
  the right model to extend to `main` itself, or a different mechanism
  (branch protection proper) needed there?

### 2. Issues for little-Claude discussion

- Recon: `has_issues: true` on all four repos (confirmed this session), but
  zero open or closed issues found anywhere. Issues are enabled and unused.
- What would a stream actually DO with a GitHub Issue that it cannot already
  do with a `RULING-REQUESTED` SOW or a design filing? Name the real
  difference (visibility to a human who only checks GitHub notifications and
  never opens this corpus? threaded discussion with the operator inline, vs
  a SOW's own async rev-based discussion? something else?) — don't assume
  Issues are strictly additive; the corpus already has genres for
  escalation and comparison, and a second, un-synced channel for the same
  thing is a known failure shape in this org (see `roles/agents/zeo-*.md`
  drift found and fixed 2026-08-21 — two parallel copies of the same thing
  going out of sync is the concrete, just-measured cost of not having one
  source of truth).
- If Issues are worth adopting: for what, specifically? A candidate worth
  weighing seriously — operator-facing questions/asks that currently arrive
  only in chat (the exact failure `intake/` itself was built to fix,
  2026-08-07) might be a better fit for Issues than SOW/ruling machinery,
  since GitHub Issues are where a human not fluent in this corpus's own
  genre system can still participate. Weigh this as a real approach, evidence
  it, don't just assert it.

### 3. Wiki / institutional memory structure

- Recon: `has_wiki: false` on all four repos right now (confirmed this
  session) — would need enabling per-repo before anything could go there.
- The org already has a real, working institutional-memory mechanism: the
  SOW/ruling/charter/learnings/design corpus itself, machine-checkable via
  `zeo`/`sow-lint`, gated, cited, cross-linked. A Wiki is NOT
  machine-checkable the same way (no linter, no `resolved_by:`, no
  `zeo --triage`). Weigh honestly: does Wiki adoption compete with or
  complement the existing corpus? A plausible shape worth evidencing: Wiki
  for HUMAN-facing reference docs a stream doesn't need to boot from
  (architecture overviews, onboarding, "how this product works" for an
  outside reader) vs. the corpus staying the operational/doctrine memory a
  Claude actually boots from — but don't assume this split is right without
  checking what's already being asked for in docs form and where it
  currently lives (any `docs/` dirs in the four work repos? are they
  current? do they duplicate corpus content already?).

## WRITE-SET (declared)

`org` only, for the design filing itself
(`projects/org/sow/github-workflow-adoption/`). Recon may READ any of the
four repos' GitHub settings/workflows/docs via `gh api`/`gh repo view`/
`ls`, but this charter authorizes **no GitHub settings changes, no new CI
workflow, no repo creation** — recon and comparison only. Enabling anything
(branch protection, Issues-for-real, Wiki) is a later charter's job, cut
once a design is DECIDED.

## DoD

A `design/` filing exists under this chain (or cites this charter via
`requested_by:` if filed as its own genre elsewhere — check
`design-authoring-SKILL.md`'s placement convention before assuming
same-directory is right) with:
- `status: OPEN`, `QUESTION:`, 2+ `APPROACHES:` per each of the three named
  gaps (branch protection, Issues, Wiki/docs) — six-plus approaches total,
  each with real `evidence:` (a command actually run, a file actually read,
  not a guess) and a stated `tradeoff:`.
- `NOT DECIDING HERE:` naming plainly that this design does not enable
  anything — only a subsequent ruling/charter does.
- Every claim about current state (what's enabled, what's not, what exists)
  independently re-verified against real `gh api`/`gh repo view`/`ls` output
  by the authoring stream itself, not carried over from this charter's own
  recon unchecked — this charter's ground is a starting point, current as of
  2026-08-21, not a substitute for the stream's own verification.

## NOT THIS

Not enabling GitHub branch protection, Issues workflow, or Wiki for real —
recon and comparison only, per WRITE-SET. Not migrating any existing SOW,
ruling, or charter content into Issues or Wiki. Not touching CLAUDE.md or
any doctrine file. Not re-investigating `branch-gates`' own local-hook
mechanism (already shipped, cited above as existing ground) — this charter
is about GitHub-SIDE mechanisms specifically, the gap `branch-gates`
explicitly did not close.
