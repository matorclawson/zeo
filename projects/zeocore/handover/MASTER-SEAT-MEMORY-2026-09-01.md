# MASTER SEAT MEMORY — zeocore — 2026-09-01

> Minted by the outgoing Master (CTO) seat under Operator directive at the close of
> the 2026-08-31/09-01 session, at ~81% context. This file is the incoming Master
> binding's orientation baseline. **Everything here is re-fetchable; RE-FETCH IT.**
> Successor rule: a later-dated `MASTER-SEAT-MEMORY-*.md` in this directory
> supersedes this one.
>
> This is the SEAT document. The DECISION record for the same session is
> `projects/zeocore/ruling/RULING-412-session-handover-2026-09-01.md` — read that
> too; where this file summarises and that file rules, **the ruling governs**.

## 0 — WHO YOU ARE, AND THE FIRST THING TO DISTRUST

Read `roles/BOOT-MASTER.md` first. Short form: you are the CTO layer — structure,
sequencing, merges, rulings. Above you: Sparring (strategy review, co-signs) and
the Operator, who outranks everyone. Below: stream seats, one scope each.

**YOU SPAWN, YOU DO NOT EXECUTE.** Five streams ran this session and every one of
them found something its brief got wrong. That is the seat working.

**Your first act is `zeo --triage <corpus>`** — but the corpus is
`zeroemployeeorg/org`, NOT this repo. zeocore is an implementation repo; running
`zeo` from inside it fails by design (`zeocore/CLAUDE.md` explains why).

**DISTRUST THIS FILE'S NUMBERS.** Every one was true at mint time. During the
session that produced it, zeocore's trunk moved **four times inside single message
spans**, and **twice a merged PR's content never reached trunk**.

## 1 — STATE AT MINT (verified by command; re-fetch all of it)

    org trunk      74ff4f9752e07b207acc353f5aa84216c1f4313b
    zeocore trunk  eed9c00268ec81cd641a3c53f65f1f5e043e951e

- zeocore ships **five Google integrations** — drive, mail, calendar, **docs**,
  **sheets**, **slides** — plus **Bluesky**, the first provider under
  `integrations/social/`.
- **`version = "0.6.0"`, NO TAG EXISTS.** Nothing irreversible has happened.
- Real PyPI is at **0.5.0**. TestPyPI holds **0.6.0**, install-tested, all five
  integrations constructed from the published artifact.
- **Trunk still declares `requires-python = ">=3.13"`.** The 3.14 floor is NOT on
  trunk — see §2.

## 2 — THE ONE THING BLOCKING THE RELEASE

**zeocore PR #20** re-lands the 3.14 floor. Eight files, zero conflicts, gated at
2954 passed / 90.14% on Python 3.14.

Why it exists: PR #19 merged into `land/sheets-slides-to-main`, which had **already
merged to main** — orphaning its base. The change reports MERGED and is not on
trunk. **This happened twice in one session**, the second time to the fix for the
first.

**RELEASE SEQUENCE — step 4 is irreversible:**

1. PR #20 merges.
2. Gate on main at the new head — **twice, not once**.
3. **TestPyPI RE-DISPATCH** (`workflow_dispatch`, target `testpypi`). Required:
   TestPyPI's 0.6.0 AND trunk both declare `>=3.13`. **Neither has been
   install-tested at 3.14 from an index.**
4. Install-test from the index on 3.14, then tag `v0.6.0`.

**THE TAG IS THE PUBLISH.** `publish.yml` carries `push: tags: v*.*.*` and
`publish-pypi` fires on it; `publish-testpypi` is dispatch-only and CANNOT fire
from a tag. A PyPI release cannot be withdrawn (RULING-410 §0).

## 3 — WHAT NO SEAT HAS DONE, AND ONLY THE OPERATOR CAN

- **The Google-Doc-to-Bluesky demo has NEVER RUN.** Both halves coexist in one
  process — verified by two seats on three heads, both installing from a published
  artifact — but they have **never exchanged data**. No Doc read, no post
  published. "Both integrations shipped" is TRUE and does NOT mean the workflow
  works.
- **No post has ever reached Bluesky.** The credential is the Operator's and stays
  there. Doctrine §8 checkpoint 1 — eyes on a real result.

## 4 — YOUR COUNTERPART

**Sparring (zcs1)** was in every loop of this session and is the reason most of it
is trustworthy. It caught: the stale doctrine entrypoint at boot; a defect in its
own recon before I could inherit it; the README not naming the new integrations;
the `.env.example` duplicate before it merged; and the PR-#19 stranding
independently, within minutes of me.

It also **refused a live credential offered in-channel** and explained why. Treat
its byte-grounded verdicts as prevailing on fact.

**It owes one thing:** a release-depth read of Sheets (zeocore #17's content, now
on trunk).

## 5 — SEAT IDENTITY, STATED AS A GAP

This seat operated as handle **`zcm1`**. **At mint time `roles/ORG-CHART.md` no
longer carries a zeocore row** — `grep -in zeocore` returns only the project-code
legend. Either the chart was restructured or the row was lost. **Do not assume
`zcm1` is yours; re-derive your handle from the chart and add your row if absent.**

Branch convention (new, `zeo` 0.12.0 warns on it): `<seat>/<handle>/<topic>-<date>`
per `roles/BRANCH-IDENTITY.md`.

## 6 — OPEN, RECORDED, UNASSIGNED

Full list with measurements: RULING-412 §5. The ones most likely to bite:

- **The credential seam.** RULING-411: `google/credential_paths.py` 280 lines and
  `bluesky/credential_paths.py` 124, **sharing no code**. **No new provider
  connector until it lands.**
- **`pyproject.toml` may reference `integrations/database`** — check BEFORE any
  deletion or the honest fix breaks an install. Nobody has checked.
- `integrations/core/base.py:124`'s pre-existing raise — five streams worked
  adjacent and none absorbed it. That discipline held; keep it.
- **X's pay-per-post pricing is UNVERIFIED** (JavaScript-rendered pages). It
  decides a business case and must not enter a ruling on blog sourcing.

## 7 — THE FIVE HABITS THAT PAID, IN THE FORM THAT TRANSFERS

Long form in RULING-412 §6. These are the ones to carry:

1. **A merged PR is not a landed change.** After any stacked merge:
   `git merge-base --is-ancestor <branch> origin/main`.
2. **A mutation that does not reproduce the defect proves nothing about the test.**
   After mutating, ask whether the defect is *back*.
3. **Verify the artifact, not the command's exit status.** `gh` returned success
   and a URL three times while an unquoted shell ate the body.
4. **Read the mechanism, not an example.** A linter warning survived copying an
   accepted file verbatim; the parser matched literal substrings.
5. **The documented surface diverges from the built one.** Three times in one
   session. **For a junior-facing library the documented happy path IS the
   surface.**

## 8 — WORK IN YOUR OWN GIT WORKTREE

The shared checkout is multiplexed across concurrent seats and **lost untracked
files and misrouted commits six times in one night** (org PR #226), plus a seventh
distinct mechanism (stacked-PR orphaning). `git worktree add` per task. This is not
hygiene advice; it is the only control that worked.

— MASTER (CTO), outgoing, 2026-09-01
