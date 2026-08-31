---
sow: social-connectors
n: 3
schema_rev: 17
project: zeocore
status: DRAFT
lifecycle: CHARTER
created: '2026-08-31'
updated: '2026-08-31'
genre: sow
restaufwand: 5
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/zeocore
requested_by: "RULING-409 s6d, reviving RULING-280's undischarged dummies-guide requirement on a fresh operator directive extending it to all social platforms"
branch: master/social-connectors-scope-20260831
last_head_sow_repo: 8c22358c92946f86b2daaeb9beb3bb08a8d06aed
last_head_work_repo: 8f609c3bddd66b3af3003fe5c5a4ce6c52dd1f65
last_host: matormini-01.local
issue_first: true
resume_cost: 2
done_when: "a reader with NO terminal and NO prior developer-portal experience can obtain a working credential for Bluesky and for LinkedIn by following the guide alone, verified by Sparring against the Lucy standard; AND .env.example carries an entry for every platform the guide covers; AND make verify exits 0"
next_three_acts: ["write Bluesky and LinkedIn first, matching phase one", "add .env.example entries for every covered platform", "Sparring reviews against the Lucy standard end to end"]
supersedes:
ledger:
  - claim: token-acquisition-docs-exist-for-google-only
    state: FINDING
    commit: zeocore@8f609c3bddd66b3af3003fe5c5a4ce6c52dd1f65
    check: "grep -inE 'developer portal|app password|register.*app|client secret' GET-STARTED.md returns hits at :1027-1032 for Google only, six terse lines. grep -icE 'bluesky|linkedin|instagram|tiktok|threads' .env.example returns 0. Executed by Master."
    gate: "RULING-409 s6d"
  - claim: ruling-280s-guide-requirement-was-never-delivered
    state: FINDING
    commit: zeocore@8f609c3bddd66b3af3003fe5c5a4ce6c52dd1f65
    check: "RULING-280 line 154 reads: the operator's own word was dummies, taken literally: assume nothing. Its chain quackverse-dogfooding has tail SOW-05 status HELD, so round 2 never delivered it. Read at the bytes by Master."
    gate: "RULING-280"
---

# SOW-03 — the token-acquisition guide, owed since RULING-280

**Status:** DRAFT · **Lifecycle:** CHARTER

RULING-409 s6d. **Ships WITH phase one, not after** — a connector nobody can
authenticate is not shipped.

## Why this is security work, not documentation polish

RULING-356 s6: **for a junior-facing library the documented happy path IS the security
surface.** RULING-407 fixed where credentials LAND. Nothing has fixed how a user
OBTAINS them, and a user who cannot follow the acquisition path does something worse —
pastes a token into a YAML file, commits a client secret, or borrows someone else's app
credentials. **The gitignore rule and the platformdirs move both exist to catch
mistakes the docs currently invite.**

It is the Lucy test one layer earlier: we proved she will not have a credential written
to her cwd; we have not proved she can obtain one at all.

## Per-platform content, binding

- **Whether a developer app is needed at all.** Bluesky: NO — an app password from
  ordinary account settings. Every other target: yes.
- **Exactly which portal and which product.** LinkedIn is the **self-serve Share on
  LinkedIn product with `w_member_social`** — **NOT** the Community Management API.
  That distinction is same-day versus a months-long partner application; a guide that
  gets it wrong sends the reader down a three-month path.
- **Which scopes to request.**
- **Where the value goes: `.env`, NOT a YAML file** (RULING-407 item 4).
- **The approval barrier, stated honestly** — including that TikTok and YouTube posts
  from unaudited apps are **forced private while the API returns 200 OK**. A guide that
  omits this teaches a user to read a silent failure as success.

## Order

Bluesky and LinkedIn **first**, matching phase one. The remaining platforms follow as
they are chartered. Google, Notion and GitHub gaps are in scope — Google's existing six
lines are a list, not a guide a non-technical reader can follow.

## What this SOW does NOT do

- Does not implement any connector.
- Does not assert any unverified platform fact. RULING-409 s6 lists what remains
  unverified — X's pricing among it — and **no unverified portal flow may be written as
  instruction**. Where a flow has not been confirmed, the guide says so rather than
  guessing, because a confident wrong instruction is worse than an absent one.

## Acceptance

The `done_when` predicate, judged by **Sparring against the Lucy standard**: could a
non-technical reader follow it end to end without a terminal? That is a perceptual
verdict, so it is a review, not a test.
