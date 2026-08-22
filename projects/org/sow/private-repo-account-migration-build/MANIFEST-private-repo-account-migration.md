# MANIFEST — private-repo-account-migration

> **Purpose:** the single trackable record of all 36 real private repos across
> `zeroemployeeorg`, `ducktyper-ai`, `profrodai`, moving to the operator's
> personal GitHub account (`rodriveracom`), one at a time, operator-executed.
> **Owner:** `private-repo-account-migration-build` stream chain.
> **Update discipline:** this file is the machine-facing current-state surface
> for migration status (TOPOLOGY-02 s3's "machine surface... states CURRENT
> truth and updates to it") — edit the `status` column in place as each repo
> moves through the pipeline; do not create a new copy per session. Historical
> SOW prose bodies that reference this file's PAST state are never edited to
> match (TOPOLOGY-02 s3, second half).
> **Last live-reconciled:** 2026-08-22, via `gh api orgs/<org>/repos --paginate
> --jq '.[] | select(.private==true) | .full_name'` against all 3 orgs, this
> session — matches SOW-1's own enumeration exactly, no drift.

## Status enum

`not-started` → `prepared` (Part A step 3 run, commands generated) →
`operator-transferred` (operator confirms the real `gh api .../transfer`
call completed) → `local-paths-updated` (remote set-url + optional rename
done) → `verified` (post-move health check passed — `git fetch` for a plain
repo, `zeo --triage .` + persona resolution for a corpus root).

## Corpus roots (highest priority — Part B of the build charter)

| # | repo | source org | corpus root? | local path (current) | status | notes |
|---|---|---|---|---|---|---|
| 1 | `org` | zeroemployeeorg | **YES** | `/Users/rodbot/code/zeroemployeeorg/org` | prepared | Part B step 3 run this session — see PREPARE-TRANSFER commands below. Local checkout confirmed clean+pushed (HEAD==origin/main, 0 ahead/0 behind, no tracked diffs; 112 pre-existing untracked files, not blocking). |
| 2 | `org` | ducktyper-ai | **YES** | `/Users/rodbot/code/ducktyper-ai/org` | prepared | Local checkout confirmed clean+pushed (HEAD==origin/main, 0 ahead/0 behind, working tree clean). |
| 3 | `org` | profrodai | **YES** | `/Users/rodbot/code/profrodai/org` | prepared | Local checkout confirmed clean+pushed (HEAD==origin/main, 0 ahead/0 behind, working tree clean). |

## zeroemployeeorg — 14 real private repos (14 confirmed live, 2026-08-22)

| # | repo | corpus root? | status | notes |
|---|---|---|---|---|
| 4 | `quackverse` | no | not-started | |
| 5 | `ai-agency-os` | no | not-started | |
| 6 | `customer-data-ai-onboard-playbook` | no | not-started | |
| 7 | `ai-automation-guild` | no | not-started | |
| 8 | `ducktyper` | no | not-started | named "confirmed private" in the original recon charter |
| 9 | `sovereign-agents` | no | not-started | |
| 10 | `brand` | no | not-started | |
| 11 | `social-media-animations` | no | not-started | |
| 12 | `ai-engineering-essentials` | no | not-started | |
| 13 | `sa-course-exercises` | no | not-started | |
| 14 | `sovereign-agent-private` | no | not-started | |
| 15 | `sow-lint` | no | not-started | |
| 16 | `sa-site` | no | not-started | |

(`org` listed separately above under corpus roots — 14 total for zeroemployeeorg = 13 here + 1 corpus root.)

**Disposable, NOT a migration target:** `zeroemployeeorg/zeo-migration-transfer-probe-disposable` — SOW-1's live test fixture. Archived (confirmed live this session: `archived: true`). Could not be deleted by this identity — `gh api -X DELETE repos/zeroemployeeorg/zeo-migration-transfer-probe-disposable` returns live HTTP 403 (`delete_repo` scope missing from `matorclawson`'s token; scopes confirmed this session: `admin:public_key`, `gist`, `read:org`, `repo` — no `delete_repo`). **Open cleanup item for Master/operator**, not a 37th real target.

## ducktyper-ai — 9 real private repos (9 confirmed live, 2026-08-22)

| # | repo | corpus root? | status | notes |
|---|---|---|---|---|
| 17 | `quackvideo` | no | not-started | |
| 18 | `quackresearch` | no | not-started | |
| 19 | `quackdistro` | no | not-started | |
| 20 | `quacktutorial` | no | not-started | |
| 21 | `quackimage` | no | not-started | |
| 22 | `quackbuddy` | no | not-started | |
| 23 | `demo-repository` | no | not-started | |
| 24 | `quackslides` | no | not-started | |

(`org` listed separately above under corpus roots — 9 total for ducktyper-ai = 8 here + 1 corpus root.)

## profrodai — 13 real private repos (13 confirmed live, 2026-08-22)

| # | repo | corpus root? | status | notes |
|---|---|---|---|---|
| 25 | `taie_foundations_ai_engineering` | no | not-started | |
| 26 | `lp-langgraph` | no | not-started | |
| 27 | `lp-langchain` | no | not-started | |
| 28 | `lp-ai-agents` | no | not-started | |
| 29 | `lp-tokenization` | no | not-started | |
| 30 | `lp-gen-ai-model-selection-understanding` | no | not-started | |
| 31 | `lp-gen-ai-ecosystem` | no | not-started | |
| 32 | `lp-foundations` | no | not-started | |
| 33 | `profrodai-website` | no | not-started | |
| 34 | `profrod-site` | no | not-started | |
| 35 | `brand` | no | not-started | |
| 36 | `zeo` | no | not-started | name collision with the `zeo` CLI tool itself — a different, unrelated repo; do not confuse when scripting |

(`org` listed separately above under corpus roots — 13 total for profrodai = 12 here + 1 corpus root.)

## Totals

- 36 real private repos total (14 + 9 + 13, matching the build charter's own
  "14 real + 1 disposable; 9; 13" framing — the charter's headline "37" counts
  the disposable fixture as a 37th row; it is not a real migration target).
  Live spot-check this session (`gh api orgs/<org>/repos --paginate --jq
  '.[] | select(.private==true) | .full_name'` against all 3 orgs) returned
  exactly these 36 + the 1 disposable fixture (15 total rows for
  zeroemployeeorg) — **zero drift from SOW-1's enumeration**.
  (Note: SOW-1's own prose stated a "39" total by adding "36 non-org + 3 org
  repos" — that arithmetic double-counted the 3 org/ repos, which were already
  included in the 14/9/13 per-org figures. This manifest uses the correct,
  reconciled 36.)
- 3 of the 36 are corpus roots (`zeroemployeeorg/org`, `ducktyper-ai/org`,
  `profrodai/org`) — highest priority, this charter's own Part B execution
  scope.
- 33 are incidental private work repos — tracked here, explicitly **out of
  scope** for this charter's own execution (Part B), future work under the
  same mechanism.
