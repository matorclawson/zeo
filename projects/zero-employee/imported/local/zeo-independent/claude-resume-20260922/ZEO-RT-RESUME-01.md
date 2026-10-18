# ZEO-RT resume block 01 — runtime state on 2026-09-22

**Created:** 2026-09-22 · **Last-updated:** 2026-09-22T14:55Z · **Status:** `ACTIVE` · **Block:** `ZEO-RT-RESUME-01` · **Evidence dir:** `~/.local/share/zeo-independent/claude-resume-20260922/`

Read-only. No mutation of runtime, repo, GitHub or Woodpecker. Every line cites a retained file in this directory or a repo/GitHub object.

## 0. Where the boot prompt and the record disagree (repo and #717 win)

1. **No `AGENTS.md` and no root `CLAUDE.md` exist in `rodriveracom/zero-employee`** at local HEAD `df65a6c7` or `origin/main` `9ed71c3e`. Only fixture/template copies exist (`testdata/…`, `internal/authoring/templates/…`). `CONTEXT.md` and `README.md` were read instead.
2. **Codex did not stop on 2026-09-21.** It continued under Rod's 2026-09-21 instruction "implement 717 and 719 unsupervised" (#717 comment 5755145361) until **2026-09-22T12:42Z** (last comment 5776702263; last evidence write `overnight-717-719-20260921/qualification-e6781b6e/` 12:43Z; handoff `issue-717/RESTART-HANDOFF.md` 5,699 lines). In that window it ran **at least 15 full isolated qualifications on the `zeoci` profile** (v58–v72) and opened **PR #138** (`principal/ci-review-reliability-20260921`, draft, head `e6781b6e`). The boot prompt does not mention PR #138 or those zeoci runs. The prompt's "awaiting ratification" list is therefore incomplete: zeoci use continued well past the one `5e0ba6fb` qualification it names.
3. **PR #131 is MERGED** (`2026-09-21T03:03:13Z`, merge `9ed71c3e`, `resume-07-pr131.json`). The prompt's "both #131 and #132 REVIEW_REQUIRED" is stale. Its origin branch `principal/sow43-delivery-20260916` was pruned by `git fetch --prune` (`resume-00-context.txt`).
4. **A `codex app-server` process (pid 16432, up 2d16h) and a second `claude` session (pid 46708, cwd `~/code/zeroemployeeorg/ducktyper`, up ~2h) are still alive** (`resume-00-context.txt`, `resume-01-sessions-labels.txt`). The DuckTyper session is R-9 territory and was not touched. Whether the Codex app-server is idle or will resume writing is UNKNOWN; Rod should decide whether it is retired before this stream mutates anything.

## 1. Worker (`resume-02-launchctl.txt`, `resume-03-controller-args-hashes.txt`)

| item | value |
|---|---|
| label | `org.zeroemployee.zeo.ci.worker.org.20260920.v3` |
| state / pid / runs / last exit | `running` / 77931 / 1 / never exited |
| plist path | `…/zeo-independent/pr131-reconcile-20260921/worker-priority-fix/worker.plist` |
| plist SHA-256 | `7ff73bfe7370777a13e8d7557c6bc00138b0eaec6e28eddef64e1ca04f5b2a13` (matches prompt) |
| binary | `…/standing-main-6f26535b-20260920/qualified/zeo-darwin-arm64` SHA `54800dd4576da6ba…` (matches) |
| plan | `org-runtime-worker-20260920-v3`, runtime root `~/.local/share/zeo/org-runtime-worker-20260920` |
| v2 label | **not loaded**: neither `…worker.org.20260920` nor `…worker.org.20260920.v2` exists in `gui/501`; the full `launchctl print gui/501` label list shows only the `.v3` org worker |

Policy SHA `5253385d…` not re-read this block (file location not yet located); UNKNOWN until read.

## 2. Controller (`resume-02-launchctl.txt`, `resume-04-controller-state.txt`, `resume-05-policies.txt`)

| item | value |
|---|---|
| label | `org.zeroemployee.zeo.ci.controller.org.20260920` |
| state / runs / last exit | **`not running`** / 2 / 0 |
| plist | `…/r16a-transfer-20260920/standing-activation-review-v3/controller.plist` SHA `123bac255a…` |
| command | `ci server serve --runtime-root ~/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime --policy org-runtime-production-20260920-v1 --interval 60` |
| held file | **EXISTS**: `server-ci/held/org-runtime-production-20260920-v1.json`, mtime 2026-09-21 04:03 local, body `{"reason":"ci.github_source_observation_changed","state":"BLOCKED"}` |
| latest report | `server-ci/reports/org-runtime-production-20260920-v1.json` at `2026-09-21T03:02:29Z`: PR 132 `58d06c7a` PASSED (pipeline 49), PR 131 `5e0ba6fb` PASSED (pipeline 53), main `6f26535b` PASSED (pipeline 47) |
| controller stdout | last line is the BLOCKED record; stderr empty |

Reading: the hold was written ~60 min after PR #131 merged to main (03:03Z), exactly the R-21d "next merge re-holds under the current binary" case. PR 132's later push (`6a67eaf6`) refreshed its `base.sha` to `9ed71c3e` (`resume-07-pr132.json`), so the R-21d precondition now holds again, but the held file is still present and the controller is not running. Clearing it (`ci server retry`) and starting the controller are Rod's acts.

## 3. Woodpecker — NOT re-read live; retained readback only

The live read was **refused by this session's permission classifier** ("Credential Exploration") when I tried to run a bounded Go reader equivalent to Codex's `pr131-reconcile-20260921/provider-readback.go` (token read into memory only, no redirects, no retries). Source of my reader was not written. Rod decides whether to allow that command class; I did not work around it.

Latest retained readback (Codex, `overnight-717-719-20260921/qualification-e6781b6e/`, 12:40–12:41Z, summarized in `resume-08-woodpecker-retained-from-codex.txt`):

- pipeline 94 `refs/pull/138/merge` `e6781b6e` RUNNING at 12:40:20Z, workflow 215, **agent 4**, `git` success, `runtime-full-go-gate` running.
- last 10 of repo 2 at that time: 94 running; 93, 92, 91, 90, 89, 88, 87, 86, 85 all `success`, all PR 138 heads. Nothing else has run on repo 2 today except PR 138.
- GitHub now shows `ci/woodpecker/pr/runtime-go-v1` SUCCESS for PR 138 head `e6781b6e` pointing at pipeline 94 (`resume-07-pr138.json`), so 94 has since finished.
- Agent 4 `no_schedule` / `last_contact`: **UNKNOWN** (not in the retained files I read).

## 4. GitHub (`resume-07-pr131.json`, `-pr132.json`, `-pr138.json`, read 2026-09-22T14:5xZ)

| PR | state | head | base.sha | mergeable / mergeState | review | `ci/zeo/runtime` |
|---|---|---|---|---|---|---|
| 131 | **MERGED** 2026-09-21T03:03:13Z | `5e0ba6fb` | `6f26535b` | — | APPROVED | SUCCESS (App check on `5e0ba6fb`) |
| 132 | OPEN | `principal/ducktyper-ci-bounds-20260919` @ `6a67eaf6` | `9ed71c3e` (= origin/main, current) | MERGEABLE / BLOCKED | APPROVED | **absent** on `6a67eaf6` (only `ci/woodpecker/pr/runtime-go-v1` SUCCESS, pipeline 56) |
| 138 | OPEN, **draft** | `principal/ci-review-reliability-20260921` @ `e6781b6e` | `9ed71c3e` | MERGEABLE / BLOCKED | REVIEW_REQUIRED | **absent** (only woodpecker SUCCESS, pipeline 94) |

`origin/main` = `9ed71c3e` (merge of #131). Local `main` checkout is at `df65a6c7`, 34 behind, clean; left as is.

Both open PRs are `BLOCKED` because the required `ci/zeo/runtime` check is missing on their current heads, and the controller that would post it is held. Two admitted PRs are open, below `max_candidates`.

## 5. Policies (`resume-05-policies.txt`, `resume-06-publisher-policy.txt`)

Publisher `org-runtime-publisher-20260920-v1` (SHA `645e7bca…`, equals lifecycle `publisher_digest`): `branch_prefixes` = `["principal/", "codex/"]`; `author_logins` = `["profrod-principal", "matorclawson"]`; `reviewer_logins` = `["rodriveracom"]`; `expires_at` = `2026-10-20T16:18:36Z`; `required_checks` = `["ci/zeo/runtime"]`; ruleset `21196807`; App `4796237`. No key material is in the file (Keychain service `zeo-delivery`).

Lifecycle `org-runtime-production-20260920-v1`: `max_candidates` = **8**, `max_requests` 64, `fetch_timeout_seconds` 300.

## 6. Act 9 clock

Deadline `2026-10-03T00:00:00Z`; 10 days 9 h remain at the time of this block. Codex's Go act-9 helper rehearsal against the A-3 fixture PASSED on 2026-09-21 (comment 5755145361: source SHA `f295681d…`, helper SHA `a8a17e55…`); live `--check` stopped at the absent `standing-attestation-verified.json`. Not re-verified by me yet.

## 7. Rulings and decisions requested from Rod before anything else happens

1. Is the Codex app-server (pid 16432) retired, and is this stream now the only writer on #717 and PR #138? (I will not post to #717 or touch PR #138's branch until answered.)
2. Ratify or reverse, one line each: (a) the `5e0ba6fb` zeoci qualification; (b) the act-7 controller start; (c) the worker plist replacement; and now (d) the 2026-09-21/22 zeoci qualification series for PR #138 (v58–v72).
3. Whether to allow this session a bounded read-only Woodpecker read (the classifier denial above), or accept retained readbacks as the Woodpecker evidence.
4. Whether the branch-inventory Go tool for §4 goes in `tools/branch-inventory/` in the repo or under this evidence dir.
