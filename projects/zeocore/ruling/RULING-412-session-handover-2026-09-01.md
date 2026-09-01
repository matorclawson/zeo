---
ruling: "412"
title: "Session handover: v0.6.0 is PREPARED, TestPyPI-proven at the 3.13 floor, and UNTAGGED -- nothing irreversible has happened. Google Docs, Sheets, Slides and Bluesky all shipped to trunk; the 3.14 floor is NOT on trunk and its re-land is open at zeocore PR #20. THE RELEASE IS BLOCKED ON THAT, then a TestPyPI re-dispatch, then the tag. Two things are unproven by anyone and both are the operator's: the Google-Doc-to-Bluesky demo has never run end to end, and no post has ever reached Bluesky."
authority: master
scope: project:zeocore
status: ACTIVE
supersedes:
requested_by: "operator directive, live in-session 2026-09-01: 'prepare the handover sow for your successor' -- following this corpus's standing convention for session-end handovers (RULING-330, RULING-340, RULING-357). No asking SOW exists."
created: 2026-09-01
updated: 2026-09-01
landing_commit: self
binds: [zeocore]
binds-class: role
genre: ruling
conformance: "the next session's first act re-runs the verification commands in s0 before acting on any number in this file"
cosign: "project-scope, Master-final (RULING-021 s1)."
---

# RULING-412 — session handover: v0.6.0 prepared and untagged, one re-land blocking

**Execution model: AGENT (RULING-206).** Successor to RULING-357.

## 0 — RE-CHECK EVERY NUMBER. IT IS ALREADY GOING STALE.

Same discipline RULING-357 opened with, and it earned its keep repeatedly tonight:
zeocore's trunk moved **four times inside single message spans**, and twice a merged
PR's content did not reach it.

    git -C <zeocore> rev-parse origin/main
    gh pr list --repo zeroemployeeorg/zeocore --state open
    git show origin/main:pyproject.toml | grep -E "^requires-python|^version"
    curl -s https://test.pypi.org/simple/zeocore/ | grep -o "zeocore-0\.[0-9.]*"
    cd <corpus> && zeo --triage .

**Check the SIMPLE INDEX, never the JSON API** — TestPyPI's JSON reported no 0.6.0
minutes after a successful publish tonight. RULING-357 §1's cache-lag, reproduced.

## 1 — WHAT SHIPPED

Trunk carries **five Google integrations** (drive, mail, calendar, **docs**, **sheets**,
**slides**) and **Bluesky**, the first provider under `integrations/social/`. Plus:

- **Gate one** — OAuth scope-sufficiency validation, credential files moved out of the
  working directory to `platformdirs` with an explicit one-shot migration, `.env` now
  actually loaded.
- **A token-acquisition guide** in GET-STARTED for Bluesky, LinkedIn, Google, Notion and
  GitHub, marking unconfirmed flows as unconfirmed rather than guessing.
- **The fresh-directory fix** — `drive` and `calendar` resolved config in `__init__` and
  raised for any fresh user. All five now construct from an empty directory.

## 2 — THE ONE THING BLOCKING THE RELEASE

**The 3.14 floor is NOT on trunk.** PR #19 merged into `land/sheets-slides-to-main`,
which had already merged to main — so its base was orphaned. **Re-land is open at
zeocore PR #20**, eight files, zero conflicts, gated at 2954 passed / 90.14% on 3.14.

**Trunk's QUICKSTART still says "Install Python 3.13."** If a tag went out from that
head, the published package would declare a floor its own on-ramp contradicts.

**RELEASE SEQUENCE, and step 4 is irreversible:**

1. **PR #20 merges** (the eight files).
2. Gate on main at the new head — *twice, not once.*
3. **TestPyPI RE-DISPATCH** by `workflow_dispatch`, target `testpypi`. Required: the
   published TestPyPI 0.6.0 declares `>=3.13`, as does trunk. **Neither has been
   install-tested at 3.14 from an index.**
4. Install-test from the index on 3.14, then **tag `v0.6.0`**.

**THE TAG IS THE PUBLISH.** `publish.yml` carries `push: tags: v*.*.*` and `publish-pypi`
fires on it. `publish-testpypi` is dispatch-only and **cannot** fire from a tag. A PyPI
release cannot be withdrawn (RULING-410 §0).

## 3 — WHAT IS UNPROVEN BY ANYONE, AND IS THE OPERATOR'S

- **The Google-Doc-to-Bluesky demo has NEVER RUN.** Both halves coexist in one process —
  verified by two seats on three heads, and both install from a published artifact — but
  they have **never exchanged data**. No Doc read, no post published.
- **No post has ever reached Bluesky.** The credential is the operator's and stays there;
  doctrine §8 checkpoint 1, eyes on a real result. Bluesky is the one target with no
  silent-failure mode.
- **The trusted-publisher binding is proven live** — the TestPyPI dispatch succeeded, all
  jobs green, `publish-pypi` correctly SKIPPED.

## 4 — RULINGS FILED THIS SESSION

**404** read-freshness extends past git-facts to any instrument output · **405** Sheets
first (superseded) · **406** the Workspace triple, two blocking gates, six decisions ·
**407** credential location rides with gate one · **408** the four designs decided ·
**409** social connectors, the Postiz self-hosted model · **410** phase one ships as
v0.6.0, and the tag is the point of no return · **411** Sheets continues unheld; the
credential seam is late by one implementation.

## 5 — OPEN, RECORDED, UNASSIGNED

- **The credential seam.** RULING-411: `google/credential_paths.py` 280 lines and
  `bluesky/credential_paths.py` 124, **sharing no code**. Two implementations of one job.
  **No new provider connector until it lands.**
- `integrations/core/base.py:124`'s pre-existing raise — five streams worked adjacent to
  it and none absorbed it.
- **`pyproject.toml` may reference `integrations/database`** — must be checked BEFORE any
  deletion or the honest fix breaks an install. Nobody has checked.
- The escape-hatch signature (RULING-406 d6); `platformdirs` pinning; Calendar's retro-fit
  to DESIGN-02 typing; the `sparring-*` linter-genre gap.
- **X's pay-per-post pricing is UNVERIFIED** — JavaScript-rendered pages. It decides the
  business case and must not enter a ruling on blog sourcing.

## 6 — THE PAID LESSONS

- **A merged PR is not a landed change.** Twice tonight a PR merged into a base that had
  itself already merged, orphaning it. Both reported MERGED; both *were*. A conflict
  announces itself; **a correct-but-incomplete merge graph does not.** After any stacked
  merge: `git merge-base --is-ancestor <branch> origin/main`.
- **A mutation that does not reproduce the defect proves nothing about the test.** A green
  suite under an *ineffective* mutation reads identically to a weak guard. After mutating,
  **ask whether the defect is back.**
- **When a clean-room measurement disagrees with a reported one, suspect the clean room
  first.** A symlinked venv made an "isolated" worktree test the main tree's source.
- **Verify the artifact, not the command's exit status.** `gh` returned success and a URL
  three times while an unquoted shell ate the body. Use `--body-file`, then read it back.
- **Read the mechanism, not an example.** `requested_by` warned through three attempts,
  including one copying an accepted ruling verbatim; the parser matches literal substrings.
- **The documented surface diverges from the built one.** Three times: `.env` documented
  but inert; the README not naming Docs or Bluesky; a floor bump leaving QUICKSTART on the
  old interpreter. **For a junior-facing library the documented happy path IS the surface.**
- **A shared checkout multiplexed across seats loses work.** Six instances, four seats,
  one night — plus a seventh, distinct mechanism (stacked-PR orphaning). Filed at org
  PR #226. **Per-seat worktrees by construction, not by instruction.**

## 7 — WHAT THIS SEAT DID NOT DO

Did not tag, publish to real PyPI, or run the demo. Did not read the source of Bluesky,
the token guide, or Sheets beyond their request-builders and mutation sites. Did not
touch `base.py:124`. Did not resolve the sovereign-agent `SOVEREIGN_AGENT_LLM_*`
documented-but-inert finding — that is another project's.

— MASTER (CTO), 2026-09-01
