---
sow: zeonewsroom
n: 1
rev: b
supersedes: none
schema_rev: 17
genre: sow
project: zeonewsroom
created: 2026-10-08
updated: 2026-10-09
requested_by: "operator, 2026-10-08: new ZEONEWSROOM seat, recon only; boot check, zeocore pin vs latest release and impact, make verify on the current pin, history (what, by whom, unfinished, waiting on whom), the two 2026-09-18 worktrees, setup gaps (make verify, zeo entry R-35b); propose the zeocore upgrade as the first deliverable; no code changes, no merges, nothing destructive"
status: FINDING
lifecycle: RECON
issue_first: true
done_when: "the operator has read this recon and chosen the upgrade route (U-A or U-B), the worktree dispositions and the venv repair, so the zeocore upgrade can start as ZEONEWSROOM-SOW-02"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeonewsroom
work_repo: rodriveracom/zeonewsroom
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeonewsroom
branch: records/zeonewsroom
last_host: matormini
last_head_sow_repo: e66f5ea5
last_head_work_repo: 83861cd1
open_questions:
  - id: zeonewsroom#1#q1-zeocore-0120-released
    q: "zeocore 0.12.0 is already published on PyPI and GitHub (2026-10-08 04:07Z), while org #779 (an issue, not a PR) is still OPEN. Is 0.12.0 the upgrade target, or do I wait for #779 to close?"
    status: OPEN
  - id: zeonewsroom#1#q2-upgrade-route
    q: "zeocreator 0.5.4 pins zeocore==0.11.0 exactly, so zeocore 0.12.0 cannot resolve. Route U-A (ask the zeocreator seat for a 0.5.5 that admits zeocore 0.12.0, then upgrade) or U-B (a uv override in this repo, not recommended)?"
    status: OPEN
  - id: zeonewsroom#1#q3-worktrees
    q: "Both 2026-09-18 worktrees are clean, fully merged linked worktrees. Remove them and delete the three merged local codex/* branches (D1, D2)?"
    status: OPEN
  - id: zeonewsroom#1#q4-venv
    q: "The repo's .venv was built at the old path /Users/rodbot/code/zeroemployeeorg/zeonewsroom, so plain `make verify` fails at mypy. May I delete and rebuild .venv with `uv sync --frozen` (ignored files only)?"
    status: OPEN
  - id: zeonewsroom#1#q5-records-home
    q: "The earlier zeonewsroom SOW chain lives in rodriveracom/org-ducktyper-ai projects/zeonewsroom/. This chain starts in org-zeroemployeeorg as instructed. Should the old chain get a pointer to this one, or stay frozen as is?"
    status: OPEN
ledger:
  - claim: boot-clean-fast-forwarded
    state: FINDING
    commit: zeonewsroom@83861cd1
    check: "seat=master (ZEO_TMUX_SEAT), account=matorclawson (gh auth status, ZEO_TMUX_ACCOUNT); git fetch origin; main e7ff404d was 0 ahead / 2 behind origin/main with a clean tree; git merge --ff-only -> 83861cd1 (PR #9)"
  - claim: zeocore-pin-0110-pypi
    state: FINDING
    commit: zeonewsroom@83861cd1
    check: "pyproject.toml:21 zeocore[http]==0.11.0, :22 zeocreator==0.5.4; uv.lock:1213 zeocore 0.11.0 from https://pypi.org/simple; no path or git dependency"
  - claim: latest-released-zeocore-is-0120
    state: FINDING
    commit: zeocore@ddbd9e0d
    check: "curl https://pypi.org/pypi/zeocore/json: info.version 0.12.0, wheel uploaded 2026-10-08T04:07:13Z, sha256 0b128183...; gh release list -R zeroemployeeorg/zeocore: v0.12.0 Latest 2026-10-08T04:08:07Z; v0.12.0 tag commit ddbd9e0; gh issue view 779: OPEN"
  - claim: zeocreator-054-blocks-zeocore-0120
    state: FINDING
    commit: zeocreator@5f17e2fb
    check: "PyPI zeocreator latest 0.5.4, requires_dist contains zeocore[runtime-host]==0.11.0; uv pip compile zeocore[http]==0.12.0 + zeocreator==0.5.4 --python-version 3.14: No solution found"
  - claim: newsroom-zeocore-api-unchanged-0110-to-0120
    state: FINDING
    commit: zeocore@ddbd9e0d
    check: "every zeo_core symbol imported by zeonewsroom src/tests/scripts (24 symbols, table in section 2) is defined at the same file:line at v0.11.0 and v0.12.0; git diff v0.11.0 v0.12.0 -- src changes 2 existing lines (hosted/profile.py:57 regex relaxed, hosted/resolution.py registry default), the rest are new files"
  - claim: make-verify-green-on-fresh-env-red-on-stale-venv
    state: FINDING
    commit: zeonewsroom@83861cd1
    check: "make verify with the repo .venv: exit 2 at typecheck, 199 import-not-found errors (.venv/bin/mypy shebang names the missing /Users/rodbot/code/zeroemployeeorg/zeonewsroom/.venv/bin/python3, so a pyenv mypy runs); UV_PROJECT_ENVIRONMENT=<scratch>/venv-verify uv sync --frozen && make verify: exit 0, ruff clean, mypy clean (35 files), 56 passed 8 skipped (PostgreSQL tests, no disposable DB), dist-check ok, doctor ok:true"
  - claim: sept18-worktrees-merged-and-clean
    state: FINDING
    commit: zeonewsroom@83861cd1
    check: "both .git files are gitdir: pointers into zeonewsroom/.git/worktrees/; status --porcelain --untracked-files=all empty (ignored caches, .venv, dist only); git log origin/main..HEAD empty for a06861b and 1df1769; gh pr list --head: #8 MERGED 2026-09-18T22:28:58Z, #6 MERGED 2026-09-18T19:20:26Z; remote branches deleted"
---

# ZEONEWSROOM-SOW-01: seat recon, history, and the zeocore upgrade plan

**Created:** 2026-10-08 · **Last-updated:** 2026-10-09 (rev b: §9, the earlier chain is superseded) · **Status:** `FINDING` (recon; every disposition is the operator's)

> **Stream:** `zeonewsroom` · **SOW:** `ZEONEWSROOM-SOW-01 rev a` · **DoD:** the operator picks the upgrade route and the worktree and venv dispositions, so the zeocore upgrade can start.

## 0. Method and what I did not do

- **I read and changed almost nothing.** Everything was read in place.
- **The one change in zeonewsroom** is the fast-forward of `main` that the operator asked for.
- **I ran `make verify` twice.** The first run used the repo's own `.venv`. The second used a fresh environment in my scratchpad (`UV_PROJECT_ENVIRONMENT`), so the repo's `.venv` was not touched. `dist/` was rebuilt by `dist-check`; it is an ignored build output.
- **zeocore was read only through refs.** I used `git show` and `git diff` on tags, PyPI JSON and `gh api`. I downloaded the 0.12.0 wheel into the scratchpad and inspected it without running it.
- **The 0.12.0 release packet** (`zeocore-release-0.12.0`) was read only.
- **No other repo was edited.** No credential was read; for the Gmail branch I name only the setup it expects.
- **This SOW is the only file I wrote.** The org clone `org-zeonewsroom` is new and is this seat's own; I touched no other seat's checkout.
- **Where the brief and the repos disagree, the repos win.** The two disagreements are flagged in §2.1 and §4.

## 1. Boot check

| Item | Value |
|---|---|
| Seat / account | `master` (ZEO_TMUX_SEAT) / `matorclawson` (gh active account, ZEO_TMUX_ACCOUNT) — confirmed |
| Branch / HEAD before | `main` @ `e7ff404d` (PR #8 merge) |
| vs origin/main after `git fetch origin` | 0 ahead, 2 behind (`d4bc0dc`, `83861cd`: PR #9, "Remove the GitHub Actions workflows", by ZEO-RT) |
| Dirty files | none, and no untracked files |
| Action | `git merge --ff-only` → `main` @ **`83861cd1`**, even with origin |

The fetch also pruned four stale remote-tracking branches, all already deleted on the remote: `codex/reconcile-worktrees-20260918`, `principal/executable-zeocore-service-20260906`, `principal/matormini-deployment-20260906` and `principal/zeoconnect-supabase-boundary-20260906`.

## 2. zeocore

### 2.1 Pin and latest release

- **(a) The pin is a PyPI registry dependency.** `pyproject.toml:21` has `zeocore[http]==0.11.0` and `uv.lock:1213` locks 0.11.0 from PyPI. It is not a path or git dependency. zeocreator is pinned beside it at `==0.5.4` (`pyproject.toml:22`).
- **The 0.11.0 pin is hard-coded in five more places.** Each must change with the pin:
  - `src/zeo_newsroom/cli.py:319-320`, where the `doctor` check requires `zeocore_0_11_0` and `zeo_creator_0_5_4`;
  - `README.md:39-40`;
  - `docs/runbooks/gmail-newsletter.md:5`;
  - `docs/reviews/connected-editorial-backend-20260918.md:661`;
  - `docs/ainews-gap-analysis-20260918.md:27,118-120`.
- **(b) The latest released zeocore is 0.12.0.**
  - **Tag:** `v0.12.0` points at commit `ddbd9e0`, tagged 2026-10-08 05:00 +0100.
  - **GitHub release:** marked Latest, 2026-10-08T04:08:07Z.
  - **PyPI:** wheel uploaded 2026-10-08T04:07:13Z, sha256 `0b128183…fce7`, identical to the release packet's `reference-artifacts/SHA256SUMS`.
  - For comparison, 0.11.0 was published 2026-09-10.
- **This differs from the brief.** The brief calls 0.12.0 an unreleased candidate in "PR #779". In fact **#779 is an issue**, still OPEN ("[ZeoCore] Review returned 0.12.0 candidate from RT/Pomar"), and 0.12.0 was published before that review closed. Open zeocore PRs #82–#88 are unreleased post-release work, including lockfile fixes, a YouTube relay fix and the Revolut "0.13.0 expansion".
- **(c, the blocker) zeocreator 0.5.4 cannot sit beside zeocore 0.12.0.**
  - zeocreator 0.5.4 is still the latest on PyPI, and its `requires_dist` contains `zeocore[runtime-host]==0.11.0`.
  - `uv pip compile` of `zeocore[http]==0.12.0` with `zeocreator==0.5.4` reports **No solution found**.
  - zeonewsroom imports Creator contracts directly (`zeo_creator.contracts.*`, `zeo_creator.registry`), so Creator cannot be dropped.

### 2.2 What changed between 0.11.0 and 0.12.0 that touches zeonewsroom

- **The diff:** `git diff v0.11.0 v0.12.0` is 30 commits, 71 files, +10387/−169.
- **Only two existing lines under `src/` change:**
  - `integrations/hosted/profile.py:57`: the `ServiceRequirement.service` regex is relaxed, so single-segment names are now allowed. Anything valid before is still valid.
  - `integrations/hosted/resolution.py`: `ServiceResolver` takes a `hosted_registry` that defaults to `REVIEWED_HOSTED_SERVICES`. Default behaviour is unchanged, and zeonewsroom does not use `ServiceResolver`.
- **Packaging is unchanged where it matters.** `requires_python` is still `>=3.14`, the `http` and `runtime-host` extras are unchanged, and so are the base dependencies.

**Every zeocore symbol zeonewsroom uses is unchanged.** Each is defined at the same file:line at both tags. Only `hosted/__init__.py` changes among these files, and it only adds exports.

| Symbol (`zeo_core.…`) | Used at |
|---|---|
| `adapters.http.config.HttpAdapterConfig`, `adapters.http.dependencies.require_auth`, `adapters.http.routes.operations.router` | `api.py:11-13,61-105` |
| `tools.ToolContext`, `bound_capability_of`, `invoke_sync`, `capability`, `CapabilityRegistry` | `api.py`, `worker.py`, `capabilities.py`, `newsletter_capability.py`, `creator_bridge.py`, `service_registry.py`, `cli.py` |
| `tools.operations.register_capability_operation`, `core.registry.OperationRegistry` | `service_registry.py:5-24` |
| `contracts.EffectKind`, `CapabilityStatus`, `CapabilityExample`, `CapabilityResult` | capabilities, `boundary.py:302`, `worker.py`, `creator_bridge.py:81` |
| `integrations.hosted.HostedOperationRequest`, `HostedConnectionClient`, `HostedOperationStatus`, `HostedOperationResponse`, `HostedArtifactDescriptor` | `adapters/gmail.py`, `adapters/hosted_worker.py`, `kit_handoff.py:82`, `newsletter_delivery.py:103`, `scripts/prepare_provider_draft_test.py`, tests |
| `integrations.kit.models.BroadcastDraft`, `integrations.hubspot.models.EmailDraft` | `kit_handoff.py`, `newsletter_delivery.py`, `scripts/export_editing_fixture.py`, tests |
| `integrations.llms.models.ChatMessage`, `LLMOptions`, `RoleType`; `integrations.llms.protocols.OneAttemptLLMProviderProtocol` | `adapters/newsletter_author.py:53,169-189` |
| `integrations.core.results.IntegrationResult` | `tests/test_newsletter_author.py:26` |

**Removed or renamed:** none. The CHANGELOG says YouTube "Replaces 0.11's `upload_video`", but `upload_video` did not exist in 0.11.0's `src/`.

**New capabilities zeonewsroom could use later.** None of these is needed for the upgrade itself.

- **Setup and availability contracts** in `zeo_core.integrations.hosted.setup`. They are not re-exported from `hosted/__init__`.
  - `AvailabilitySnapshot` / `AvailabilityView` / `AvailabilityBlocker` give a seven-dimension availability view that keeps every blocker, expiry and revocation without granting authority. This is a good fit for the per-source partial-coverage rule in AGENTS.md: Gmail, HubSpot and Kit sources could report *why* they are unavailable, not just *that* they are.
  - `HostedResourceSelection` with `ResourceSelectionSemantics` (exact object, fixed collection, dynamic membership) fits the Gmail "Newsletters" label binding.
  - `setup_catalog.setup_manifest(id)` holds inert manifests, hubspot.marketing and kit.marketing among them.
- **`HostedServiceRegistry`:** explicit, immutable hosted-service registrations.
- **Not relevant to editorial work:** YouTube publishing and Revolut Business. Both are offline-contract-only with "no live request made", and they sit behind new extras (`youtube`, `revolut`).
- **Untouched since 0.11.0:** contracts, tools, ledger, evidence and collection/resume.

### 2.3 Does `make verify` pass today on the current pin?

**Yes on a fresh environment; no with the repo's own `.venv`.** The failure is environmental, not code.

- **With the repo's `.venv` it fails.** `make verify` exits 2 at `typecheck` with 199 `import-not-found` errors.
  - `.venv/bin/mypy`'s shebang is `#!/Users/rodbot/code/zeroemployeeorg/zeonewsroom/.venv/bin/python3`, the repo's old path, which no longer exists.
  - So a pyenv mypy (`~/.pyenv/versions/3.14.3`) runs, and it cannot see the venv's packages.
  - `uv run mypy --python-executable .venv/bin/python …` passes, which confirms the diagnosis.
- **With a fresh environment it passes.** `UV_PROJECT_ENVIRONMENT=<scratchpad>/venv-verify uv sync --frozen && make verify` exits 0:
  - ruff: all checks passed;
  - mypy strict: no issues in 35 files;
  - pytest: **56 passed, 8 skipped**, 2 warnings;
  - `alembic --sql`, `dist-check` and `doctor` all pass, with `ok: true`.
- **The 8 skips** are all in `tests/test_editorial_postgres.py`: "explicit disposable PostgreSQL test database not configured". The PostgreSQL concurrency qualification from PR #8 therefore does not run in the default gate.

## 3. History

### 3.1 What was built, and by which seat

| Date | Ref | Seat | What |
|---|---|---|---|
| 09-05 | `04b1161` | operator | initial commit |
| 09-05 | PR #1 `principal/newsroom-foundation-20260905` | zeonewsroom Principal | Python 3.14 package: immutable captures, resumable runs with partial coverage, story revisions and dossiers through Creator, agendas and editions, human editorial events, six producer handoffs, newsletter canary |
| 09-06 | PR #2 | Principal | ZEOconnect boundary on Supabase (RULING-202) |
| 09-06 | PR #3 | Principal | executable zeocore 0.9.0 service: api, worker, migrate and doctor roles, durable queue, outbox, OCI image |
| 09-06/07 | PR #4 | Principal | local matormini deployment with scoped Postgres roles; API on the tailnet at :18080. The Principal's SOW-06 is a HANDOVER: the operator relieved that seat |
| 09-10 | org-ducktyper-ai `master/zeonewsroom-repo3` (unmerged) and org `ruling/SPARRING-RECOVERY-ZEONEWSROOM-2026-09-10.md` | zeonewsroom-master, zeonewsroom-sparring | recovery recon only. Master found "certified live deployment is not running"; Sparring is "Awaiting Master's prepared execution queue" |
| 09-18 | PR #5 `codex/reconcile-worktrees-20260918` | Codex (no seat claimed) | worktree reconciliation, CI made manual-only, `docs/ainews-gap-analysis-20260918.md` |
| 09-18 | PR #6 `codex/gmail-newsroom-20260918` | Codex | upgrade to Creator 0.5.4 and Core 0.11.0; Gmail "Newsletters" label → evidence corpus → reviewed newsletter → unsent HubSpot/Kit draft handoffs. Paired with zeoconnect PR #6 |
| 09-18 | PR #7 `codex/connected-editorial-v1-20260918` | Codex | editorial exchange v1 contracts (OpenAPI, revisions, change feed, proposed Runtime seam) and a lease-fenced worker. Paired with zeoconnect PR #7 |
| 09-18 | PR #8 `codex/editorial-review-packet-20260918` | Codex | fixes for org review #715 and 8 PostgreSQL concurrency tests |
| 09-25 | PR #9 | ZEO-RT, as matorclawson | removed GitHub Actions (R-36, ZEO-RT-SOW-37) |
| 09-26 | org `projects/zeoapp/briefs/elders-ruling-R37-amendment-1-mbp-zeodev-2026-09-26.md:33` | elders/operator | zeonewsroom development is assigned to the MacBook Pro (`eng-uk-0006`) |

**Who did the work.** The Codex sessions say they hold no seat: the brief is by an "independent developer under the operator commission; no organizational seat or delegated Runtime authority is asserted" (`docs/handoffs/connected-editorial-brief.md:3-5`). The brief's "mostly the zeocore seat" does not match git. The zeocore repo has no zeonewsroom commits, and the only newsroom mention in zeocore is `docs/how-to/runtime-host.md:11,140,202`.

**What the repo says it is for.** The brief says zeonewsroom collects new developments as story material for profrod.ai's animations, the content and lead-generation flywheel. The repo partly agrees:

- **It says something broader:** "Private, continuously deployed editorial intelligence, memory, and operations for multiple publications" (`README.md:3-4`).
- **profrod.ai is one fixture publication of several** (`src/zeo_newsroom/fixtures.py:17-31`). The others are zeroemployee.org, a family-business paper and Cosmovitral (`fixtures.py:33-103`).
- **Animations are among its outputs.** Tests produce `video.animated-episode`, `video.hud` and `comic.slide-set` handoffs with the objective "Teach from verified developments" (`tests/test_editorial_and_creator.py:264-319`).
- **But the only slice built end to end is Gmail → newsletter → unsent drafts**, not an animation feed.
- **No file says "lead generation" or "flywheel".** The profrod.ai call to action is "Invite a useful experiment" (`fixtures.py:30`).

### 3.2 Unfinished, and waiting on whom

| # | Unfinished | Evidence | Waiting on |
|---|---|---|---|
| 1 | Runtime seam (`ActionRequest` / `VerifiedDecision` / `ExecutionReceipt`) is proposed, not an accepted Runtime API | `contracts/editorial-v1/README.md:8-11`, `docs/handoffs/runtime-editorial-v1.md:64-69,97-103` | Runtime owner (ZEO-RT) |
| 2 | Production startup is refused: no production Runtime verifier, no hosted gateway | `docs/runbooks/deployment.md:10`, `gmail-newsletter.md:75-77` | Runtime owner |
| 3 | Broker approval → Runtime decision mapping not qualified; Gmail enrollment and custody | `runtime-editorial-v1.md:79-81` | ZEOconnect owner |
| 4 | Connected acceptance with the native app | `README.md:105`; org #718 | zeoapp and Runtime qualification |
| 5 | Live Gmail/HubSpot/Kit qualification inputs; external Kit draft test "not yet authorized or executed" | `gmail-newsletter.md:119-133`, `docs/runbooks/provider-draft-acceptance.md:3-6` | operator |
| 6 | No Supabase Storage adapter; deployment boundary (TLS, backups, monitoring, VPS vs hosted Supabase) not ruled | `gmail-newsletter.md:50-51`; org-ducktyper-ai `projects/zeonewsroom/sow/zeoconnect-integration/…SOW-06…:140-162` | operator ruling, then this seat |
| 7 | AI-News-parity roadmap steps 3–6 (scheduling, RSS/Reddit/X, entity clustering, multi-format reuse, UI) not started; story planner is still the reference strategy | `docs/ainews-gap-analysis-20260918.md:196-217`, `gmail-newsletter.md:52-55` | this seat, after the upgrade |
| 8 | `docs/handoffs/org-brief.patch` targets `projects/zero-employee/briefs/connected-editorial-v1-20260918.md`, which does not exist on org main | org main e66f5ea5 | org integrator (ZEO-LEDGER) |
| 9 | DuckTyper `app-newsroom-creator-production-control` SOW-01 is `HELD` and needs a queued Newsroom production capability | org `STATE.md:27` | ducktyper seat and this seat |
| 10 | Org #715 (backend review) is still OPEN; the Runtime part of the review "stays queued" | `docs/reviews/connected-editorial-backend-20260918.md:49-50` | Runtime reviewer and operator |
| 11 | Five SOW-01 design memos in org-ducktyper-ai are still `PROGRESS`; seat-recovery SOW-01 is unmerged on `master/zeonewsroom-repo3` | org-ducktyper-ai | operator (see q5) |
| 12 | zeocore 0.11.0 → 0.12.0 | §2 | zeocreator seat, then this seat |

Other open org issues that mention Newsroom: **#668** (Newsroom is slice 2 of connecting every ZEO tool to Runtime) and **#608** (HubSpot newsletter).

## 4. Records home

- **The operator's choice:** this SOW is filed in `rodriveracom/org-zeroemployeeorg` on branch `records/zeonewsroom`, at `projects/zeonewsroom/sow/zeonewsroom/`. That follows the sibling seats' pattern (`records/zeocreator`, `records/zbs`, `records/zeoapp`).
- **zeonewsroom's own files agree.** Org contributions go to `rodriveracom/org-zeroemployeeorg` (`docs/handoffs/connected-editorial-brief.md:76`, `docs/reviews/connected-editorial-backend-20260918.md:32`).
- **Two things point elsewhere:**
  - **The earlier seat chain lives in `rodriveracom/org-ducktyper-ai`.** It is at `projects/zeonewsroom/` (a `CLAUDE.md` plus `sow/{newsroom-foundation, continuous-aggregation, editorial-operations, story-graph, publication-rollout, zeoconnect-integration}`). This SOW starts a new chain in org-zeroemployeeorg rather than continuing that one (q5).
  - **The org's `TOPOLOGY.md` names the sows home `zeroemployeeorg/org`.** That is a pre-transfer name: `gh repo view zeroemployeeorg/org` resolves to `rodriveracom/org-zeroemployeeorg`, so it is the same repo. TOPOLOGY has no zeonewsroom row.

## 5. The 2026-09-18 worktrees

| | `zeonewsroom-connected-20260918` | `zeonewsroom-reconcile-20260918` |
|---|---|---|
| Kind | **linked worktree** of `zeonewsroom/.git` (`.git` is a `gitdir:` file) | **linked worktree**, same |
| Branch @ HEAD | `codex/editorial-review-packet-20260918` @ `a06861b` | `codex/gmail-newsroom-20260918` @ `1df1769` |
| Dirty or untracked | none (ignored only: `.venv`, `dist`, caches) | none (same) |
| Commits not on origin/main | **none** (`a06861b` is an ancestor of main) | **none** (`1df1769` is an ancestor of main) |
| PR | **#8 MERGED** 2026-09-18T22:28:58Z; remote branch deleted | **#6 MERGED** 2026-09-18T19:20:26Z; remote branch deleted |

The local branch `codex/connected-editorial-v1-20260918` (`f87b017`, PR #7 MERGED) has no worktree and is also fully merged.

**What the Gmail branch expects for credentials and OAuth** (setup named only; nothing was read):

- **zeonewsroom has no Gmail client and no OAuth flow of its own.** It reads Gmail only through **ZEOconnect** hosted operations (`google.gmail.labels.list`, `google.gmail.messages.read_page`, in `src/zeo_newsroom/adapters/gmail.py:57,170`), using zeocore's `HostedConnectionClient` with "a properly paired authorized transport" whose session custody stays outside domain models.
- **For live use it needs** (`docs/runbooks/gmail-newsletter.md:119-133`):
  - a ZEOconnect-enrolled Gmail connection with **`gmail.readonly`** consent and the selected `Newsletters` label;
  - separately enrolled HubSpot and Kit connections;
  - qualified writer and reviewer model bindings, injected by Runtime (there is "no ambient model credential lookup");
  - Runtime production authority.
- **For the local stack only,** it needs the `NEWSROOM_LOCAL_*` database passwords and `NEWSROOM_LOCAL_API_AUTH_TOKEN`, from the ignored `deploy/local/.env`, which I did not open.

**Proposed dispositions (the operator's call):**

- **D1 — `zeonewsroom-connected-20260918`: remove.** Run `git -C zeonewsroom worktree remove ../zeonewsroom-connected-20260918` (no `--force` needed, since the tree is clean), then `git branch -d codex/editorial-review-packet-20260918`. Nothing unique is lost.
- **D2 — `zeonewsroom-reconcile-20260918`: remove.** The same commands for it and `codex/gmail-newsroom-20260918`. Also `git branch -d codex/connected-editorial-v1-20260918`. The name "reconcile" is historical; the worktree holds the Gmail branch.

## 6. Setup gaps

- **Gate: present, but fragile.** `make verify` = lint, typecheck, test, migration-check, dist-check, doctor. It is green on a fresh environment.
  - The repo's `.venv` is stale after the move to `/Volumes/AIPEMedia1`, so the gate is red for anyone using it (q4).
  - **No CI runs it any more.** PR #9 removed GitHub Actions.
  - The PostgreSQL tests are skipped unless a disposable DB is configured.
  - `make verify` does not run `uv sync --frozen` first, so a drifted venv is not caught.
- **zeo entry (R-35b): absent.**
  - `AGENTS.md` has seven rules but no "Run under zeo" section. It does not say who operates and merges, where doctrine and records live, how instructions arrive, or how conflicts go to the operator.
  - The repo has no `CLAUDE.md`. The only zeonewsroom `CLAUDE.md` is in org-ducktyper-ai `projects/zeonewsroom/CLAUDE.md`.
  - The ZBS seat's PR #18 (studio) is a worked example of an R-35b entry.
- **Stale pointer:** `README.md:8` links ZEO Creator at `github.com/profrodai/zeocreator`. That URL works only through the transfer redirect; the canonical repo is `zeroemployeeorg/zeocreator`.

## 7. Proposals to other seats (nothing edited there)

- **To the zeocreator seat: P1 (needed for U-A).** Release **zeocreator 0.5.5** with its zeocore requirement set to `zeocore[runtime-host]==0.12.0`, or a range that admits it, and with no contract change.
  - zeocreator's use of zeocore's `runtime-host` surface is outside what I checked. The zeocreator seat should run its own gate against 0.12.0.
  - Its `ZEOCREATOR-SOW-01` already plans a 0.5.5 for the URL fixes, and the PyPI trusted-publisher owner change (its d6) is a prerequisite for that release.
- **To ZEO-LEDGER / the org integrator: P2.** Add a TOPOLOGY row for zeonewsroom (repo `rodriveracom/zeonewsroom` · `/Volumes/AIPEMedia1/code/zeroemployeeorg/zeonewsroom` · records on `records/zeonewsroom`). Also decide whether `docs/handoffs/org-brief.patch` should still be applied.
- **To zeocore: none.** Nothing in 0.12.0 needs to change for zeonewsroom.

## 8. Proposed first deliverable: the zeocore upgrade (ZEONEWSROOM-SOW-02)

**Goal:** zeonewsroom on `zeocore[http]==0.12.0` with a green `make verify`, behaviour unchanged, on one PR the operator merges.

**Route U-A (recommended).** Wait for zeocreator 0.5.5 (P1), then do the steps below.

1. **Prepare.** From a clean `main`, rebuild the environment (q4) and confirm a green baseline on `83861cd1`. Branch `zeonewsroom/zeocore-0.12.0-<date>` in a linked worktree.
2. **Bump.** Set `pyproject.toml` to `zeocore[http]==0.12.0` and `zeocreator==0.5.5`, then run `uv lock` and check the `uv.lock` diff: only zeocore, zeocreator and their transitive changes, with no new extras pulled in.
3. **Doctor.** Change `src/zeo_newsroom/cli.py:319-320` to the new versions, renaming the check keys (`zeocore_0_12_0`, `zeo_creator_0_5_5`). Also check whether `twenty_nine_creator_capabilities` still holds, since 0.5.5 may add capabilities.
4. **Docs.** Update the version strings in `README.md:39-40` and `docs/runbooks/gmail-newsletter.md:5`, and fix the `README.md:8` URL. Dated review and analysis docs keep their historical versions.
5. **Gate.** Run `make verify`. Run the 8 PostgreSQL tests against a disposable local Postgres, a container on localhost (no provider effects), and record the result. Run `make local-acceptance` against the fake stack if the operator wants a runtime proof.
6. **Evidence and handoff.** File the gate log and lock diff under this chain's evidence, then open a PR for the operator to merge.

**Route U-B (not recommended).** Upgrade now with `[tool.uv] override-dependencies = ["zeocore[http,runtime-host]==0.12.0"]`, keeping zeocreator 0.5.4.

- It forces an install that zeocreator's own metadata forbids.
- It hides the conflict from anyone installing the wheel; `dist-check` would also need checking.
- It contradicts AGENTS.md's "ZEO Creator is a public dependency; do not copy or fork its contracts".
- Use it only if the operator rules it as an explicit, temporary exception.

**Risks:**

- **R1 — blocked on another seat.** U-A cannot start until zeocreator 0.5.5 ships. That release in turn depends on the PyPI trusted-publisher change.
- **R2 — unknown Creator change.** 0.5.5 might change contracts zeonewsroom imports (`contracts.evidence`, `contracts.newsroom`, `contracts.common`, `registry`). That is checked in step 3, and step 5 would catch it.
- **R3 — review status.** #779 is still OPEN. Pinning a release whose review has not closed may contradict the operator's intent (q1).
- **R4 — low API risk.** zeocore itself carries little risk here: every symbol used is byte-unchanged, and the two changed lines are on paths zeonewsroom does not call.
- **R5 — the gate has gaps.** There is no CI, and Postgres tests are skipped by default. A green local `make verify` is the only gate unless step 5's Postgres run is made routine.
- **R6 — no live effects.** No step makes a live provider effect. Gmail, HubSpot and Kit stay on fakes and mock transports.

**Not in scope for SOW-02:** adopting the availability contracts (§2.2), the R-35b zeo entry (a separate small PR, which can follow right after), and any roadmap item in §3.2.

## 9. Rev b (2026-10-09): the earlier chain is superseded

This addendum is written by this record's author, under elders' note r17 Q4 on #734 ([734#6073629179](https://github.com/rodriveracom/org-zeroemployeeorg/issues/734#issuecomment-6073629179)). That note accepts option (c) as the chain's final state if the new chain's first record names the old chain and says it is superseded. Nothing above this section is changed.

- **The earlier chain is superseded:** `rodriveracom/org-ducktyper-ai`, path `projects/zeonewsroom/` (a `CLAUDE.md` and 11 SOW files), last commit `4cd0f243a51ac1bf5cf78011495d7a74f650e06b` on `main` (2026-09-07, "Hand over deployed Newsroom integration").
- **It continues here:** this chain, `rodriveracom/org-zeroemployeeorg` branch `records/zeonewsroom`, `projects/zeonewsroom/`, from this SOW onward.
- **It is history, not live.** Nobody should take work or authority from it. Its frozen records are not rewritten.
- **Its unfinished obligations moved here first** (R-42e.4). ZEONEWSROOM-SOW-02 rev f §R7 maps each unfinished `done_when` to this chain or records that the 2026-10-09 ruling superseded it.
- **A pointer in the old repo** needs DuckTyper's steward under R-9. It was asked on #768 ([768#6073691208](https://github.com/rodriveracom/org-zeroemployeeorg/issues/768#issuecomment-6073691208)). If they don't agree, (c) stands.

