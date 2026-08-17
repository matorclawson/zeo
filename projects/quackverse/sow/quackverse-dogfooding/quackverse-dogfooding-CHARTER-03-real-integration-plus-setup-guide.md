---
sow: quackverse-dogfooding
project: quackverse
rev: 2
n: 3
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
supersedes: 2
status: ACTIVE
lifecycle: DESIGN-MEMO
issue_first: true
requested_by: "ruling: 280"
landing_commit: self
done_when: |
  zeroemployeeorg/zeocore-examples has: (1) at least one real BaseZeoTool exercising a
  real zeo_core.integrations.* surface (Google Drive is the best-evidenced candidate per
  RULING-280 s1 -- GoogleDriveService.download_file/upload_file/list_files are real,
  callable, confirmed against live zeocore source -- but the executing stream may choose
  a different integration if better justified), demonstrated actually working against a
  REAL Google Drive file in a test/dummy account (not mocked -- the whole point is
  proving the integration works end to end), (2) a genuine dummy-data-only path that
  still works with ZERO real credentials for anyone who clones the repo without their
  own Google Cloud project, clearly distinguished from the real-integration path, (3) a
  SETUP.md/GETTING-STARTED.md walking a first-time reader with zero prior context
  through: install, where credentials go, how to get real Google OAuth credentials
  (Cloud Console project creation, enabling the Drive API, generating an OAuth client --
  a real walkthrough, not a one-line gloss), and how to run each app's demo end to end,
  (4) DESIGN-01 and DESIGN-02 re-read and explicitly re-confirmed-or-revised given the
  real OAuth-credential surface this round introduces -- ALL independently re-verified
  true by Master (fresh clone, fresh venv, the actual setup guide's own steps followed
  literally) before this charter's scope is considered shipped, not merely reported by
  the executing stream.
restaufwand: |
  UNDECLARED until the executing stream's first recon (read zeo_core.integrations.google.drive
  in full plus at least 2-3 other real integration modules before committing to Drive
  specifically, per RULING-280 s3's own instruction not to treat Drive as mandated) turns
  "add a real integration plus a setup guide" into a concrete implementation plan. A
  number stated before that recon is a guess, forbidden by this project's own standing
  restaufwand discipline (quackverse-coverage-90-CHARTER-00's own precedent, RULING-202 s4).
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zeocore-examples
work_worktree: /Users/rodbot/code/zeroemployeeorg/zeocore-examples
branch: main
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: 7a7bd97b2c0c3f984c56d82f87c7dbcf3daa5058
ledger: []
genre: charter
---

# CHARTER — quackverse-dogfooding round 2 — real integration + setup guide (assigns; awaiting spawn)

**Created:** 2026-08-17 · **Status:** ACTIVE (chartered, unspawned) · **Lifecycle:** DESIGN-MEMO ·
**Authority:** Master (quackverse), via RULING-280. A CHARTER assigns work; it binds nothing.

## READ FIRST, IN THIS ORDER — this is a continuation, not a fresh start

A successor session is picking this up cold. Do not re-derive context that already
exists; read it:

1. **`RULING-280`** (this charter's own `requested_by:`) — the full record of why round 1
   was judged insufficient, what was independently verified about zeocore's real
   integration surface (Drive: real API, real OAuth flow, not a simple key; Sheets: no
   dedicated zeocore API exists today — a real finding, not an oversight to silently
   route around), and exactly what round 2 owes.
2. **`RULING-279`** — round 1's own chartering ruling, contains real research on both
   source repos being rebuilt.
3. **`quackverse-dogfooding-SOW-02`** — round 1's own closeout, independently
   re-verified by Master (fresh clone, fresh venv, real bug reproduced against live
   original source then confirmed genuinely closed). Read this to understand what
   already exists and works in `zeroemployeeorg/zeocore-examples` before touching it.
4. **`quackverse-dogfooding-DESIGN-01`** (repo structure) and **`-DESIGN-02`**
   (secrets/config pattern) — both still `OPEN`. Round 1 made provisional, documented
   choices for both; RULING-280 §2.3 instructs this round to re-read and explicitly
   re-confirm-or-revise both given real OAuth credentials now being genuinely in play,
   not silently inherit them unchecked.
5. **The real, current `zeocore` source** — `zeo_core.integrations.google.drive.service.
   GoogleDriveService` (read the whole file, not just the method list RULING-280 §1
   already extracted) plus at least 2-3 sibling integration modules
   (`zeo_core.integrations.google.mail`, `.github`, `.notion`, `.pandoc`, `.llms` — pick
   what's actually installed/available) before committing to Drive specifically. RULING-280
   names Drive as best-evidenced, not mandated.
6. **The existing repo itself**, `zeroemployeeorg/zeocore-examples` — clone it fresh,
   read `apps/data_cleaning/` and `apps/metrics_tracker/` as they actually are today
   (both real, working, independently verified in round 1), not as a summary describes
   them.

## The problem, restated plainly

Round 1 proved zeocore's core tool-authoring pattern (typed request → `run()` →
`CapabilityResult`) works and genuinely prevents a real bug class. It did NOT prove
zeocore's actual integration layer — the thing that differentiates it from "just use
pydantic directly in a plain function" — works or is pleasant to use, because neither
app touched `zeo_core.integrations.*` at all. Round 2 closes that gap, plus ships the
beginner setup guide round 1 correctly didn't need yet (nothing in round 1 required real
credentials) but round 2 genuinely does.

## Scope

1. **Pick a real integration to exercise**, informed by actually reading its source
   first (scope item 5 above) — Drive is the best-evidenced default per RULING-280, but
   don't skip the comparison read just because a default is named.

2. **Build at least one real `BaseZeoTool`** using that integration, wired into either an
   existing app (e.g. `apps/data_cleaning` downloading its input CSV from a real Drive
   file instead of reading a local one, then running the existing cleaning tools
   unchanged on the downloaded content — a natural, minimal-new-surface-area
   integration point) or a new third app, executing stream's own call once real
   implementation experience exists.

3. **Prove it works against a REAL Drive file in a real (test/dummy) Google account** —
   not mocked. This is the entire point: mocking the integration would prove nothing
   about whether zeocore's own integration code actually works. The operator will need
   to be looped in for a real test-account credential at execution time if the executing
   stream doesn't already have one available — do not fabricate a "looks real" credential
   under any framing, ask/wait instead.

4. **Preserve a zero-credential dummy-data path.** Anyone cloning the repo without their
   own Google Cloud project must still be able to run SOMETHING and see zeocore work —
   round 1's own two apps already provide this; round 2 must not remove or gate that
   path behind credentials. The new integration-backed capability is additive, clearly
   marked "needs your own Google credentials, see SETUP.md," not a replacement for the
   instant-demo path.

5. **Write the setup guide.** `SETUP.md` or `GETTING-STARTED.md` (executing stream's
   naming call), for a reader with ZERO prior context — not on this repo, not on this
   project, not necessarily on zeocore itself. Must cover, concretely, with real
   screenshots-equivalent step descriptions (text is fine, this doesn't need actual
   images, but must be step-by-step, not "configure OAuth as usual"):
   - Installing the repo/apps (`pip install`, matching round 1's own real-dependency
     discipline — never a local path dependency).
   - Where any real credential file goes, and exactly what it must contain (without ever
     containing a real value itself in this guide).
   - The full Google Cloud Console walkthrough: create a project, enable the Drive API,
     configure the OAuth consent screen, create OAuth client credentials, download the
     client secrets JSON — every real step, since RULING-280 §1 confirmed this is a real
     multi-step flow, not a single key paste.
   - How to run each app's dummy-data demo (zero credentials) AND the new
     integration-backed capability (real credentials), clearly distinguished.

6. **Re-read `DESIGN-01`/`DESIGN-02` and record whether round 1's provisional choices
   still hold.** Per RULING-280 §2.3: `DESIGN-02` in particular was reasoned against
   round 1's own placeholder-only secrets surface; that premise changes with a real
   OAuth credential genuinely in play. Do not silently inherit — re-check and state the
   reasoning either way in this round's own SOW filing.

7. **Same absolute secret discipline as round 1, held to a higher bar.** OAuth client
   secrets/credentials files are never committed, gitignored explicitly, and the setup
   guide documents their SHAPE without ever containing a real value. Sweep before every
   commit, same as round 1's own verified discipline.

## DoD

A fresh reader with zero prior context can follow `SETUP.md` end to end and get the
real-integration-backed tool working against their own Google Drive test file — proven
by Master (or a designated verifier) actually following the guide literally, not by the
executing stream's own report that it "should work." The zero-credential dummy-data path
from round 1 remains fully functional and unregressed. Both design forks are re-examined
with round 2's own real implementation experience recorded, whether or not either
resolves to `DECIDED`.

## What this charter does NOT do

- Does not mandate Google Drive over another integration — names it as best-evidenced,
  requires the executing stream to actually compare before committing.
- Does not authorize fabricating, mocking-and-calling-it-real, or otherwise faking the
  real-integration proof — it must be a genuine call against a real Drive file.
- Does not authorize committing any real OAuth credential, client secret, or token under
  any framing.
- Does not decide whether zeocore itself needs a new Google Sheets API — if the
  executing stream judges this genuinely necessary to satisfy the operator's own
  spreadsheet-manipulation example, that is its own decision point (likely its own
  `design/` filing, or explicitly out of scope and raised as a separate ruling-request
  against the `zeocore` repo itself, not silently built inside this dogfooding
  initiative without flagging it).
- Does not remove, replace, or regress round 1's own two apps' existing dummy-data-only
  functionality.

## Sequencing

Spawn-ready immediately in the next session — this session is ending per the operator's
own explicit instruction. The next session's Master should read RULING-280 and this
charter in full as its own first act, verify the current state of
`zeroemployeeorg/zeocore-examples` fresh (do not trust this charter's own snapshot,
already hours old by the time a successor reads it), then spawn the executing stream.

## First act on spawn

`zeo --locate quackverse-dogfooding <sows>` (this charter's own filing is `n:3`; the
executing stream's first real SOW is `n:4`, `supersedes: 3`). Confirm
`zeroemployeeorg/zeocore-examples`'s current state fresh via `gh api`/a real clone before
assuming round 1's own state is unchanged. Read RULING-280 in full, then the real
`zeo_core.integrations.google.drive` source (and 2-3 siblings) before writing any code.
