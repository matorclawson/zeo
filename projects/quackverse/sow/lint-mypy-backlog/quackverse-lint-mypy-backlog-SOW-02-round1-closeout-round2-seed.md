---
sow: quackverse-lint-mypy-backlog
project: quackverse
rev: 1
n: 2
schema_rev: 17
created: 2026-08-15
updated: 2026-08-15
supersedes: 1
status: HELD
lifecycle: HANDOVER
issue_first: true
requested_by: "RULING-228 (2026-08-15), Cluster F — same provenance as SOW-01, this rev is Master seeding the round-1-to-round-2 handoff after merging round 1 to main"
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse
branch: main
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: 5b7bc71e
standdown_cause: RELIEVED
standdown_ground: "round 1's own done_when (SOW-01) passed and was independently re-verified
  by Master before merging (quackverse-repo-hygiene-SOW-56, ledger claim
  all-six-ruling-228-clusters-merged-independently-gated): E741/N806/UP031/C416/E712
  zeroed, merged --no-ff into quackverse main at 2866a049, confirmed no collateral via
  full-repo ruff recount and a pre/post pre-existing-failure attribution check. Round 1's
  own charter (RULING-228 s4: 'one safe, mechanical increment... not chartered to fix all
  2252 at once') is fully discharged. This is RELIEVED, not GATE-CLOSED or
  CONTEXT-DEGRADED — round 1 finished clean; round 2 is a deliberate, planned next
  increment of an explicitly multi-round stream, not a stall."
next_three_acts:
  - "zeo --locate quackverse-lint-mypy-backlog . && zeo --inbox lint-mypy-backlog — confirm no ruling landed against this stream since round 1 (none expected, but check fresh, don't trust this seed's own date)"
  - "cut a fresh worktree off current origin/main (round 1's worktree was removed after merging — do not reuse a stale one), re-run ruff/mypy full-repo to get CURRENT counts (round 1's 2252/2247/2021 baselines are now stale — five other RULING-228 clusters landed after round 1 and changed the shape; re-measure before picking a round-2 target, do not trust the numbers in this file's own restaufwand-carryover section below)"
  - "pick ONE well-scoped round-2 increment from the carryover map below (the py.typed lead is the highest-value candidate — see s2 — but verify it's still accurate first) and repeat round 1's own method: read before fixing, verify before merging, name what you decline, file a SHIPPED SOW citing this one as predecessor"
done_when: |
  # This is a HANDOVER rev, not a build rev — nothing to verify behaviorally here beyond
  # the state already confirmed in quackverse-repo-hygiene-SOW-56 (round 1 merged, gated,
  # pushed). done_when for round 2 is whatever the picked-up increment's own SOW states.
restaufwand: |
  Carried forward from SOW-01, UNVERIFIED SINCE (re-measure before acting on any of this —
  five other RULING-228 clusters merged after round 1 and each one changed src/test files,
  so exact counts below are near-certainly stale even though the SHAPE is likely similar):

  - ANN-family (was 1531 combined across ANN201/ANN001/ANN401/ANN202/ANN204/ANN003/
    ANN002/ANN205 at round-1 measurement) — the dominant mass of the backlog. Zero
    autofixes exist; each site needs a correctly-inferred type, not a mechanical rule.
    STALE WORKTREE FLAGGED IN ROUND 1, STATUS AT THIS WRITING UNKNOWN:
    `.claude/worktrees/repo-hygiene-ann-plan` (branch `repo-hygiene/ann-family-plan`, was
    at c7afde26, well behind current main) looked like planning territory for exactly
    this cluster, filed under the OLD repo-hygiene namespace before RULING-228 existed.
    Per RULING-228 s3/s4, ANN-family work belongs to THIS stream now. CHECK WHETHER THAT
    WORKTREE STILL EXISTS AND WHAT IT CONTAINS before starting ANN-family work — do not
    duplicate or silently orphan it. If it's dead, name that and proceed; if it has real
    planning content, fold it in or route it explicitly.
  - E501 (was 551 at round-1 measurement, down from SOW-45's 596 — repo-hygiene's
    concurrent annotate-scrub work, not this stream). SOW-45 already did the hard
    classification (302 banner-generated/routed, 296 per-site split by risk). Re-run the
    classification fresh — the raw count has moved twice since (round 1's own merge, plus
    whatever the five other RULING-228 clusters touched).
  - N999 (was 95, unchanged across every measurement this session) — single
    `quack-core` hyphenated-directory structural cause, already routed to RULING-111's
    repo-restructure lane. Not this stream's to fix without that restructure landing first.
  - N803 (was 18, unchanged) — single `fileId`-family root cause at the Google Drive API
    boundary. Public API surface (parameter names, not local variables) — a rename here
    needs verification nothing calls these positionally/by kwarg externally. Declined
    every prior session that looked at it (SOW-36, SOW-45); re-confirm that's still the
    right call, don't just re-decline reflexively.
  - C901 (was 24, unchanged) — real cyclomatic-complexity refactors needing test coverage
    to lean on first. Declined every prior session. Same caution as N803.
  - A002 (was 12, unchanged minus the one safe site SOW-45 already fixed).
  - **HIGHEST-VALUE LEAD, per SOW-01's own s2: no `py.typed` marker exists anywhere in
    `quack_core`** (`find quack-core/src/quack_core -maxdepth 1 -name py.typed` returned
    nothing at round-1 measurement). Traced as the root of `import-untyped`, the single
    largest mypy code (893 of 2021 findings at round-1 measurement, 44%). NOT acted on in
    round 1 — SOW-01 judged it too structural/high-blast-radius for a round chartered as
    "safe mechanical increment only." This is the strongest round-2 candidate PRECISELY
    because it deserves a dedicated, carefully-verified round of its own (confirm what
    adding a py.typed marker actually changes — mypy's strictness posture toward the
    package, any packaging/build implication — before flipping it, and gate + verify
    like every other stream in this session has).
---

# SOW — Lint/Mypy Backlog — Rev 1 (n:2) — round 1 closed out, round 2 seeded for a fresh session

**Created:** 2026-08-15 — **Status:** HELD — **Lifecycle:** HANDOVER — **Supersedes:** Rev 0 (n:1, `quackverse-lint-mypy-backlog-SOW-01-recon-plus-first-increment.md`)

## Resume note for a fresh Claude with zero memory of this session

This is `quackverse-lint-mypy-backlog`, one of six streams RULING-228 (2026-08-15,
`/Users/rodbot/code/zeroemployeeorg/org/projects/quackverse/ruling/RULING-228-repo-hygiene-splits-into-six-scoped-streams.md`)
chartered when the operator objected to a single catch-all `repo-hygiene` stream carrying
55 unrelated SOWs. Read that ruling first — it's short and states why this stream exists
and what it is NOT chartered to do (touch any file the other five clusters own; see s1).

Round 1 (SOW-01) measured the full ruff/mypy backlog, shipped one safe 5-site mechanical
fix, and was merged to `quackverse` main by Master
(`quackverse-repo-hygiene-SOW-56-ruling-228-all-six-clusters-merged.md` records the merge
alongside the other five clusters — read that too, it's the single closeout for the whole
RULING-228 effort and tells you the other five streams are DONE, not yours to touch).

This rev exists only to make round 2 startable without re-deriving context: `next_three_acts`
above is your literal next three moves. The `restaufwand` carryover is SOW-01's own map of
what's left, explicitly flagged as needing fresh measurement before you trust any number
in it — five merges landed after round 1 and this repo's history this session is "numbers
drift merge to merge," not "numbers are stable." Re-measure, then pick ONE increment, same
discipline round 1 used (read before fixing, attribute every red mine/pre-existing/foreign,
verify behaviorally not by presence, name what you decline rather than silently skip it).

This stream is explicitly open-ended (RULING-228 s4) — there is no final round baked in.
Stop when the backlog is genuinely at a sane baseline, not when you run out of things to
list, and say so explicitly in whatever rev calls it done.

— MASTER (quackverse), 2026-08-15
