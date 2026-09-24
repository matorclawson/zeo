# ZEO-RT steps report 01 — under R-22, 2026-09-22

**Created:** 2026-09-22 · **Last-updated:** 2026-09-22T15:40Z · **Status:** `ACTIVE` · **Block:** `ZEO-RT-STEPS-01` · **Evidence dir:** `~/.local/share/zeo-independent/claude-resume-20260922/` · **Rules on:** R-22 (comment 5778789072), adopted by the operator (comment 5778793054). Continues `ZEO-RT-RESUME-01.md` (SHA `2fd30056…`).

## 0. Session permission classifier: three refusals, none worked around (R-22 §2.8)

This Claude Code session runs under an automatic permission classifier that is separate from R-22. It refused three operations R-22 §2 delegates to the stream. Each refusal is retained verbatim in this dir. I did not retry or route around any of them.

| # | refused command (exact) | classifier reason | R-22 clause |
|---|---|---|---|
| 1 | `kill -TERM 16432` (idle Codex app-server, `S` state, 0.0 % CPU, cwd `zero-employee-architect-reliability-20260916`) | Interfere With Workloads | §2.1 |
| 2 | `/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/qualified/zeo-darwin-arm64 ci server retry --runtime-root /Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime --policy org-runtime-production-20260920-v1` | Production Deploy | §2.4 |
| 3 | `git branch -d/-D <name>` for MERGED/APPLIED branches without a worktree, after `archive/<name>` tags | Irreversible Local Destruction | §2.7 |

Not attempted because they depend on #2: `launchctl kickstart gui/501/org.zeroemployee.zeo.ci.controller.org.20260920` (the controller plist has `RunAtLoad` and a conditional `KeepAlive`; after a clean exit 0 on the hold it needs a kickstart, `step1-03-plist-keys.txt`).

**Ask to Rod (one-time, settings, not authority):** either run #1, #2 and the kickstart yourself in your shell, or allow-list them for this session in `.claude/settings.local.json` per R-22 §2.8. Suggested readback after #2 and the kickstart: `server-ci/held/` empty, `launchctl print … controller …` shows `state = running`, a new `server-ci/reports/org-runtime-production-20260920-v1.json` with rows for PR 132 `6a67eaf6` and PR 138 `e6781b6e`.

## 1. Step 1 (unblock): NOT DONE, blocked on §0

State unchanged from RESUME-01: controller `not running`, held file present since 2026-09-21 04:03 local (`ci.github_source_observation_changed`), both open PRs `BLOCKED` on the missing `ci/zeo/runtime` check. PR 132's base snapshot is current (`9ed71c3e`), so after the retry the current binary will not re-hold until the next merge to main.

## 2. Step 2 (act 9): READY, gated on step 1

- Helper `overnight-717-719-20260921/act9` SHA `a8a17e55a1f8969acb23f4aa9b74094649d2daefab22342e9701bb2315790894`, source `act9.go` SHA `f295681d…` (both match the 2026-09-21 rehearsal comment 5755145361). Read in full (`step2-01-act9-check.txt`).
- Pinned inventory `r16a-transfer-20260920/bootstrap-root-inventory.json` SHA `434154d4…` matches the helper's pin; it lists exactly five live targets in `go-only-migration-20260911`: `ci-woodpecker-gate-bootstrap-20260919-v1`, `ci-pr133-bootstrap-20260919-v1`, `ci-worker-v2-bootstrap-20260919-v1`, `ci-worker-v2-migration-bootstrap-20260920-v1`, `ci-fresh-venue-bootstrap-20260920-v1`. Earliest `expires_at` is `2026-10-03T00:00:00Z` (two of them), so the revocation must land before that.
- Live `revocations/` holds only `ducktyper-ci-20260919-v1.json` (R-9, untouched); none of the five is revoked.
- `act9 --check` run read-only: `STOP: independent attestation marker unavailable` at `r16a-transfer-20260920/standing-attestation-verified.json` (exit 1, expected). The helper requires that marker to assert `standing_controller_live: true`, agent 4, App 4796237, `success` on `58d06c7a`. The GitHub side is verified now: check run `106192438470`, `ci/zeo/runtime`, App `4796237` (`zeo-delivery`), `success`, completed `2026-09-21T03:02:35Z`, summary `sha256:cb402f0c…` (`step2-01-act9-check.txt`). The `standing_controller_live` half is false today (controller held). I will write the marker only after the controller is running again, then run `--check`, then `--revoke`, and post the ten readbacks.

## 3. Step 3 (R-21 fix): PR #138 already carries it. Ruling request to the elder.

`internal/delivery/server_lifecycle.go` on PR 138 head `e6781b6e` (`step3-01-r21-in-pr138.txt`): per-candidate rows with `BaseSnapshot` (`:77`, `:296`), integrity-only global abort `!validSHA(head) || !validSHA(base)` (`:290`), `RequireCurrentBase` policy field gating `BLOCKED/ci.server_stale_base` per row (`:297-298`), `DEFERRED/ci.server_candidate_limit` instead of a pass abort (`:300`), `serverSourceChangedError` for the end-of-pass target re-read (`:105`), `base_snapshot` carried into the receipt (`model.go:136`, `runner.go:126`). New `server_discovery_test.go` (132 lines). Commits `7fcb7b71`, `86842eca`, `9398950b` are the R-21 ones; `1d69e635`/`8c0e4d46` are F-23. On `origin/main` the old predicate is still at `:230-234`.

**The problem:** PR 138 is 278 commits, 423 files, +47,778/−380, and mixes R-21/F-21/F-23 with the whole 719 ledger/socket/ownership program. As a single review unit it will not get a meaningful `rodriveracom` review, and it is a draft with no `ci/zeo/runtime` check.

**Ruling request R-23 (to the elder; I continue meanwhile):** may I carve the R-21 + F-21 + F-23 commits (delivery package only, ~46 files) onto a fresh `codex/r21-discovery-predicate-20260922` branch from `origin/main`, qualify on `zeoci`, open it as the first engineering PR, and rebase-free re-merge PR 138 on top of it afterwards? Default if no ruling within a day: I do the carve-out, because R-21c said "the change lands as a PR", singular, and the runbook put it first in SOW-02.

## 4. Step 4 (branch reconciliation, R-22 §2.7): Phase A done, tags done, deletion blocked

Tool: `~/.local/share/zeo-independent/tools/branch-inventory/main.go` (Go, read-only, SHA `1c35b2dc…`; binary `e24a1fc1…`). Output `branch-inventory-20260922.json` (93 rows). Table: `phaseA-table.md`. Unique-commit logs per UNIQUE branch: `phaseB-unique-logs.txt`. DIRTY file lists: `phaseB-dirty-files.txt`.

**Counts:** 93 local branches: MERGED 48 · APPLIED 21 · UNIQUE 18 (16 after the correction below) · DIRTY 5 · OPEN-PR 1 (+2 corrected). 64 have worktrees.

**Correction to the tool's output:** `codex/ci-review-reliability-20260921` and `codex/review-execution-20260922` both sit at `e6781b6e` = `origin/principal/ci-review-reliability-20260921` = PR 138's head. The tool matches PRs by local branch name, so it labelled them UNIQUE; they are OPEN-PR.

**Done:** 68 local tags `archive/<branch>` on the tips of every MERGED and APPLIED branch except `main`, each verified `rev-parse` = tip (`step4-01-archive-tags.txt`). Nothing deleted.

**Blocked (§0 #3):** deletion of the 20 MERGED/APPLIED branches that have no worktree.

**Deferred on purpose, ruling request R-24:** 48 of the MERGED/APPLIED branches are checked out in worktrees, and 26 of those worktrees live under runtime roots with live daemons: `~/.local/share/zeo/runtime-operating-20260909/workspaces/*` (daemon pid 50354 runs from that root), `~/.local/share/zeo/staffing-execution-20260911/workspaces/*`, `~/.local/share/zeo/woodpecker-retirement-20260914-v1/*`, `~/.local/share/zeo-console-repairs/*` (daemon pid 20012). Removing a worktree a daemon still references is an "interfere with workloads" act I don't want to do on inference. Proposal: remove only worktrees under `~/code/zeroemployeeorg/` and `/Volumes/AIPEMedia1/zeo-independent/` (evidence-only) now; leave every worktree under `~/.local/share/zeo*/` until each owning runtime root is confirmed retired.

**UNIQUE, per branch (recommendation; nothing acted on):**

| branch | uniq | last | recommendation |
|---|---|---|---|
| `ci/pr132-reconcile-20260920` @58d06c7a | 7 | 09-20 | Archive as superseded: its tip is PR 132's previous head; PR 132 now carries `6a67eaf6` which contains it (PR 132 branch is 9 ahead incl. these). |
| `codex/pr132-native-source-bound` @4b9e0f84 | 4 | 09-19 | Check diff against PR 132 head; likely superseded by `6a67eaf6`. Archive if diff-empty. |
| `codex/architect-operator-reliability-20260916` @eab2b32b | 198 | 09-18 | Unpushed Codex architect program (PR 133 shipped a subset at `c76c985e`). Needs content review before a PR; candidate for a `codex/` PR after R-21 lands. |
| `codex/architect-observation-20260917` @8f78e1a3 | 144 | 09-18 | Same family, on `/Volumes/AIPEMedia1`. Review together with the above; likely one PR or archive as superseded by #133. |
| `codex/architect-acquisition-review-20260918` @87f51772 | 103 | 09-18 | Same family. |
| `codex/architect-retirement-isolation-20260917` @cec6881b | 103 | 09-18 | Same family. |
| `codex/zeoapp-native-ref-fix-20260919` @21d4087d | 199 | 09-19 | zeo-app (PLANNED project) work; large. Archive-tag now, PR later only if zeo-app integration opens. |
| `codex/zeoapp-extraction-editorial-20260918` @d8757eeb | 1 | 09-18 | One editorial commit; cherry-pick onto a `codex/` branch and PR, or archive. |
| `master/runtime-go-only-20260911` @a0e303ee | 23 | 09-12 | 196 behind; go-only migration completed on main. Archive as superseded. |
| `stream/go-only-watchdog-workflow-20260912` @fb3eadba | 15 | 09-12 | Same era. Archive as superseded. |
| `stream/hosted-native-kernel-20260913` @a086997f | 13 | 09-12 | Same. Archive as superseded. |
| `stream/go-only-authoring-20260911` @83d84b26 | 2 (56 applied) | 09-12 | Archive as superseded. |
| `stream/go-only-distribution-20260911` @41d0b9a5 | 3 (15 applied) | 09-12 | Archive as superseded. |
| `stream/go-only-doctrine-check-20260912` @1c2e7988 | 3 | 09-12 | Archive as superseded. |
| `stream/ci-caller-envelope-signing-20260913` @4bd251e4 | 3 | 09-12 | Archive as superseded. |
| `stream/installer-layout-sdk-20260912` @f3d4c781 | 1 | 09-12 | Archive as superseded. |

For the 2026-09-12 `stream/`/`master/` rows the "superseded" claim rests on age and distance (196–700 behind) and on the fact that main's go-only migration shipped through PRs 104–125; a `git log -S` per commit has not been run. I will run it before any of them is deleted.

**DIRTY (never touched; files in `phaseB-dirty-files.txt`):** `master/zeoapp-staffing-i1-operator-view-20260911` (1 M, 1 ??), `master/zeoapp-staffing-i1-work-view-20260911` (4 ??), `master/zeoruntime-repo2` (1 staged M in `relay.py`, 1 ?? `zeo`), `stream/zeoapp-team-api-20260911` (16 M, 4 ??), `stream/zeoapp-team-config-20260911` (4 ??). All zeo-app/staffing work from 2026-09-11. Rod decides whether that work is wanted; I will not commit or discard it.

## 5. Next, in order

1. Rod runs or allow-lists §0 #1, #2 and the kickstart → controller attests PR 132 `6a67eaf6` and PR 138 `e6781b6e`.
2. Marker → `act9 --check` → `act9 --revoke` → ten readbacks posted.
3. R-23 answer (or default carve-out) → `codex/r21-discovery-predicate-20260922` qualified on `zeoci`, pushed, PR, attested → "PR N is green, please approve".
4. R-24 answer → worktree removals and branch deletions, tags already in place.
