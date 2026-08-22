---
sow: session-handover-2026-08-21
project: quackverse
n: 1
rev: 1
schema_rev: 17
seat: MASTER
created: 2026-08-21
updated: 2026-08-21
supersedes:
status: HANDOVER
lifecycle: DECISION-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: multiple — zeocore, quackverse, org (see body, one section per repo touched)
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
requested_by: "operator, live in-session 2026-08-21: 'we will start a new
  session, provide a handover sow and everything needed'"
resolved_by: null
done_when: "N/A — this filing's own job is to exist as the successor's entry
  point, not to close a work item."
restaufwand: 3
next_three_acts:
  - "Ask the operator directly whether they've completed quackverse-dogfooding's
     one remaining item (a real Google OAuth Desktop client + Drive file, run
     through apps/data_cleaning/run_demo_drive.py) — do not re-derive this from
     the repo, the repo won't show it until it's actually run, and do not
     re-explain the full walkthrough unprompted if they already did it."
  - "Re-run zeo --triage . fresh from org root, whole board, not just
     project:quackverse's slice — this session's own sweep only closed what
     was PAUSED under quackverse at write time; other projects and other
     sessions move independently and fast (org moved four times over the
     course of this session alone, none of them this seat's own commits)."
  - "If the operator wants to act on either named-not-chartered item (the
     6-of-9 consumer-repo Python-floor break, or the Anthropic tool-use
     response-parsing gap, both carried forward unchanged from RULING-330),
     spawn a zeo-stream seat with worktree isolation — don't execute directly.
     Same for the CI smoke-test version-assertion gap named in RULING-340 §1
     if that gets picked up."
ledger:
  - claim: zeocore-v0.3.0-shipped-live-on-pypi-independently-reverified
    state: SHIPPED
    commit: "zeocore@dd31102f (calendar integration merge), zeocore@b1dd93df
      (release merge + tag v0.3.0)"
    check: "real pip install \"zeocore[mcp,notion,jupytext,ffmpeg,calendar]==0.3.0\"
      from the live PyPI index in a fresh Python 3.13 venv: resolved clean,
      zeo_core.__version__ == '0.3.0', GoogleCalendarService/create_integration
      import and instantiate, NotionIntegration still imports (no regression
      from the shared google/config.py touch two releases carried)"
    gate: "make verify-full, run fresh by Master on the branch AND again
      post-merge on main, both times: 2431 passed, 4 skipped, coverage
      90.05%, zero FAILED lines grep-verified; real GitHub Actions CI
      independently re-checked green at every stage (PR #1, PR #2, both
      push-to-main runs, and the tag-triggered publish workflow)"
  - claim: quackverse-mypy-strict-backlog-closed-repo-wide-two-stale-filings-corrected
    state: SHIPPED
    commit: "quackverse@aba5f78b (toolkit-usage-rewrite, already merged by a
      prior session before this one's own boot), quackverse@b464396d (lint-
      mypy-backlog round29, likewise already merged pre-boot)"
    check: "make typecheck on live quackverse origin/main: 'Success: no
      issues found in 442 source files'. Two SOW chains
      (quackverse-lint-mypy-backlog, toolkit-usage-rewrite) were filed
      HANDOVER describing unmerged branches when the work had actually
      already landed in a prior session — found during this session's own
      board sweep, corrected via new closeout revs (SOW-68, SOW-02) citing
      RULING-337, not by editing the stale filings in place"
    gate: "make typecheck && make lint && make test-fast, all fresh, this
      session, against live origin/main — not trusted from either stale
      filing's own text"
  - claim: one-real-ci-gate-gap-found-named-not-fixed
    state: FINDING
    commit: "none — a finding about zeocore's own .github/workflows/publish.yml,
      out of scope for the release chain that found it"
    check: "publish.yml's smoke-test job installed and validated
      zeocore==0.1.0 (not 0.3.0, the version it had just published) after a
      flat sleep 30 undershot real PyPI index-propagation lag this run, and
      still reported completed/success — the job asserts nothing about the
      installed version matching what was published. The actual release was
      independently confirmed fine by other means (Sigstore attestation log,
      the version-specific PyPI JSON endpoint, and this seat's own later real
      pip install once the index caught up)"
    gate: "none — recorded in zeocore-release-v0.3.0 SOW-02 and RULING-337 §3,
      a real follow-up for whoever next touches publish.yml"
---

# SOW — session-handover-2026-08-21 — successor briefing, quackverse/zeocore

**Created:** 2026-08-21 · **Status:** `HANDOVER` · **Seat:** MASTER (quackverse)

## 0 — read this, then RULING-340, then RULING-337, in that order

This filing is the entry point. **RULING-340**
(`projects/quackverse/ruling/RULING-340-session-handover-...-read-this-first.md`) is the
detailed orientation ruling — read it in full before touching zeocore or assuming any ticket's
status. **RULING-337**
(`projects/quackverse/ruling/RULING-337-quackverse-board-sweep-...md`) is the evidence trail
behind this session's board-sweep closures. Neither is restated here beyond the summary below —
this SOW exists so the operator's own request ("provide a handover SOW") has a direct answer in
the shape this corpus already uses (see `org`'s and `ducktyper`'s own
`sow/session-handover-<date>/` precedent), alongside the ruling, not instead of it.

## 1 — what happened this session, in order

1. Booted per a prior handover (RULING-330), re-verified its pending PyPI approval gate — found
   it had since been approved by the operator, and independently confirmed `zeocore` `v0.2.0`
   genuinely live (real `pip install` from the live index, not just the CI job's own report).
2. Ran a full board triage (`zeo --triage .`), found one `project:ducktyper` `NEEDS MASTER` item
   surfaced alongside others — correctly relayed it to the `ducktyper-51` peer session rather
   than ruling on it myself (outside `project:quackverse` scope, per RULING-004 S5
   circle-of-control), then independently verified their fix and a related ruling-number
   collision (RULING-330/331, and a pre-existing RULING-324 collision) rather than trust either
   report.
3. Confirmed the Notion integration (asked about directly) is real, shipped, and importable from
   the live `0.2.0` package.
4. Scoped and chartered a real Google Calendar integration (operator picked it after a ranked
   options question) — spawned a worktree-isolated `zeo-stream`, independently re-verified every
   claim in its SOW against the actual diff/CI/PyPI rather than trust the report, then ran the
   full merge ritual myself (rebase, gate on branch, merge `--no-ff`, gate again on main, push).
   Found and fixed a real, unrelated defect along the way: `zeocore`'s own `.venv` was stale
   Python 3.10 despite the `>=3.13` floor bump — fixed with `uv venv --python 3.13 --clear`, not
   a code change.
5. Chartered and landed the `v0.3.0` release the same way — worktree-isolated stream prepared
   the version bump/CHANGELOG/RELEASE_NOTES, I gated and merged it, cut and pushed the tag,
   watched the publish workflow through the operator's approval to a genuinely live PyPI release,
   independently reverified with a real install. Found the smoke-test gate gap (§1's ledger,
   above) along the way.
6. Operator asked for a full board sweep confirming everything quackverse/zeocore is shipped and
   closed out. Found three `PAUSED` chains were stale filings describing already-landed work
   (two from a prior session, one from this one), corrected all three via new closeout revs,
   filed RULING-337 as the evidence record. Left the one genuinely-open chain
   (`quackverse-dogfooding`) alone rather than manufacture a closure.
7. This filing + RULING-340: the handover itself.

## 2 — state of each repo this session touched

**`zeocore`** — `origin/main` at `b1dd93df`, tag `v0.3.0` pushed at the same commit, live on
PyPI (`https://pypi.org/project/zeocore/0.3.0/`). Clean except a standing, pre-existing
untracked `uv.lock` (leave it). `.venv` now correctly built against Python 3.13.

**`quackverse`** — `origin/main` at `aba5f78b`. mypy-strict: 0/442 files, confirmed live.
`.venv` now correctly built against Python 3.13 (was stale 3.11 at session start — hit the exact
same drift pattern as `zeocore`'s own stale-3.10 venv, same fix).

**`org`** — `origin/main` was at `e5741a3` at last fetch before this filing. Moves fast and
concurrently — re-fetch before trusting that number. One thing worth knowing, not this project's
concern: an **org-scope** `.master-scratch/` disposition question is apparently being actively
worked by another session as this handover is written (uncommitted `RULING-339`-named files
visible in `git status` on `org` at write time) — see RULING-340 §5 for the full context. Not
`project:quackverse` scope; named only so it isn't confusing to see in `git status`.

## 3 — the one open item that is genuinely open, not stale

`quackverse-dogfooding` (SOW-5, `HELD`) — waiting on the operator to personally run through a
real Google OAuth consent flow (`apps/data_cleaning/run_demo_drive.py` against
`zeroemployeeorg/zeocore-examples`, `SETUP.md` §2.2–2.7 is the walkthrough). Confirmed via a
fresh check of `zeocore-examples`' own `origin/main` (unchanged since 2026-08-17) that this
has not happened yet. **Ask, don't assume, don't re-explain unprompted** — see `next_three_acts`
above.

## 4 — named-not-chartered, carried forward unchanged since RULING-330

- 6 of 9 surveyed consumer repos/apps declare a Python floor below zeocore's `>=3.13`.
- The Anthropic client's tool-use support is request-only (`LLMResult.tool_calls` never
  populated from a real response).
- `quackdistro`/`quackslides` migrations remain explicitly the operator's own separate streams.

## 5 — channel audit

All decisions and findings this session are filed in RULING-337, RULING-340, and this SOW, not
left in chat alone. The one real-time conversational decision this session surfaced (the
operator picking Google Calendar over Sheets/Docs/wait, via the AskUserQuestion tool) is recorded
in RULING-340's own §1 narrative and in the calendar-integration SOW's own `requested_by` field —
not left only in transcript.

— MASTER (quackverse), 2026-08-21
