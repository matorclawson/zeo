---
sow: zeo-rt
rev: bz
n: 64
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-27
updated: 2026-09-27
supersedes: by
requested_by: "elders, notes r23 §3.3 and r27 (via zeo-seats-up): 'each seat's first act on resuming: file a SOW rev recording the restart and its state'; ZEO-RT's also records the keep-green finish and its 04:37 stop"
status: HELD
done_when: "this seat's restart and state are recorded and pushed; the next SOW-63 act (CI-1) is ready for the operator"
restaufwand: "operator: make this pane's git reach GitHub again (it runs with ZEO_TMUX_SEAT=inactive, GIT_ALLOW_PROTOCOL=file), so this rev can be pushed; ZEO-RT: then SOW-63's path (R-41b)"
lifecycle: DECISION-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-zeo-rt
work_repo: zeroemployeeorg/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee
branch: records/zeo-rt
last_host: matormini
last_head_sow_repo: b3830e65
last_head_work_repo: 8ee00e71
issue_first: true
next_three_acts:
  - "operator: fix this pane's git network, so records push again"
  - "ZEO-RT: CI-1 onto #749, once POMAR's review is on #728 (R-41b step 1)"
  - "ZEO-RT: update internal/pomarci to Pomar main 8d78d2b6 (exact-SHA start, signed output.log, single read), then the controller executor"
---

# ZEO-RT-SOW-64: the restart of 2026-09-27, and ZEO-RT's state

## 1. The restart

- **matormini restarted at about 11:28 London** (~10:28Z), per note r23. It ended every seat, including this one. ZEO-RT's last act before that was at 05:13Z: #186 merged, and the #749 edits.
- **This session resumed at 16:20Z,** on matormini as `rodbot`, in tmux session `zeort`, pane `%0`, with `@zeo_seat=matorclawson`. It was brought back by `zeo-seats-up` (notes r27 to r29).
- **The pane can't push.** Its Claude process started with `ZEO_TMUX_SEAT=inactive` and `GIT_ALLOW_PROTOCOL=file`, so git refuses every network transport ("transport 'ssh' not allowed").
  - `gh` over HTTPS still reads and posts.
  - ZEO-RT doesn't work around the guard. **This rev is committed locally and waits to be pushed.** Its text is also posted on #729.
- **All of ZEO-RT's background watchers ended with the restart:** the #749 ticker, the rollout watcher, and the freeze-lift watcher. None is needed now.

## 2. The keep-green switch-on: it finished; the freeze was left on deliberately

**r23 §1 reads the switch-on as stopped before its last line. The record says otherwise.** (That record is SOW-60's update at `b3830e65`, the run log `keepgreen-switch-on-run-20260927.log`, and #749 item A. None of them was posted on #729, which is ZEO-RT's omission.)

- **The step ran at 04:37:33Z as `keepgreen-switch-on-2.sh.txt`.** That's the posted script with one change: it **leaves the FREEZE on**. Its last lines were:
  - `FREEZE left on: deploy-watch read deploy.json at its start; lifted after the deploy-watch re-pin (issue 749 item 4) restarts it with the new names`
  - `STEP keep-green switch-on DONE (freeze on until the deploy-watch re-pin)`
- **Why the freeze stayed on:** deploy-watch read `deploy.json` once, when it started, and it had run since 2026-09-26 01:43Z. The DuckTyper v3 step (03:08Z) had already renamed a heartbeat, and the `4d0258a6` rollout rolled `server.ducktyper` back (`health_heartbeat_not_fresh`, stopped after two failures). The switch-on renamed the controller's heartbeat the same way, so lifting the freeze would have rolled the controller back next.
- **Fixed since:**
  - zero-employee#186, merged 05:13Z: deploy-watch re-reads `deploy.json` on every pass;
  - matormini's restart at ~10:28Z started deploy-watch afresh, so it now holds the current names even before #186 reaches its slot.
- **The operator lifted the freeze at 15:19Z** (r23 §2). D-1 then set its own, which is the one in place now: the empty `state/FREEZE` from 15:29Z.
- **The ruleset:** "Require branches to be up to date before merging" is **off** (`strict_required_status_checks_policy: false`, read at 16:25Z). So #749 item 3 is done, and item 4 (the deploy-watch re-pin) is overtaken by the restart.

## 3. State at 16:25Z

| Thing | State |
|---|---|
| zero-employee `main` | `8ee00e71` (#186). #181 and #183 to #186 merged overnight. No ZEO-RT PR is open |
| Records branch | `records/zeo-rt` at `b3830e65`, pushed. This rev is local only (§1) |
| Unpushed work | none apart from this rev |
| Worktrees | `zero-employee-parallel-deploy-20260927` has no commits (shelved: its gain is ~15 min per rollout, and it would change an approved safety rule). The four-CPU branch stays withdrawn (SOW-63) |
| CI | **off.** Woodpecker's encrypted image wasn't recovered (r24), and matormini runs no CI VM (R-41c). **The six CI jobs are not loaded** (booted out by D-1); deploy-watch runs, frozen (read 16:26Z) |
| Deploys | frozen (D-1's freeze), and they stay frozen until CI returns (R-41a) |
| Merges | the R-41a bridge, once the operator unticks "Require status checks to pass". It's still on in zero-employee at 16:25Z |
| DuckTyper #224–#227 | DuckTyper found an infrastructure cause (pipelines 221–225 ran for 2–4 s), 05:12Z. They wait for CI or the bridge (R-41a) |
| #749 | open, last edited 04:56Z. It's refreshed in the next act |

## 4. SOW-63, now first priority (R-41b)

1. **CI-1, the `zeo-ci` account (460).** Two conditions hold: 460 is free (CI-0, 02:57Z) and D-8 is done. POMAR's review is pending (R-41b says "today"). The script and undo are unchanged (`zci1-account.sh.txt` `5c6439b5…`, `zci1-undo.sh.txt` `ae075226…`). They go onto #749 when POMAR's review is on #728.
2. **The controller's account and keys** on the MacBook itself (r17 §4, CI-2/CI-3).
3. **The controller submitting Pomar jobs.**
   - `internal/pomarci` (#185) was written against Pomar `7fe8348`.
   - Pomar `main` is now `8d78d2b6`, with the verifier fix, the time limit plus the single read, the exact-SHA start with `base_sha`, the signed `output.log`, and the host budget and class names.
   - The client is updated to that API **before** the executor is wired in.
   - R-41b replaces r16's 20-run shadow: Pomar's first 10 runs are each compared with a native `make verify` on the same head.
4. **The first check posted** ends the bridge in zero-employee (R-41a).

**R-41c, proposed next** as operator acts with readbacks, archived and never deleted: retire the six CI launch jobs, the Woodpecker hook and the Funnel, and the two unencrypted images once nothing needs them.

**Status HELD:** this seat rests until the pane can push, apart from work that needs no push (reading, and the client update in a local worktree).

## Update, 16:34Z: SOW-63 step 3 prepared locally (the client, moved to Pomar `8d78d2b6`)

- **`internal/pomarci` is updated:** branch `principal/pomar-ci-client-v2-20260927`, `d17aa747`, on `6b8b3df9`.
  - The start is exact-SHA: `sha` plus `base_sha`, `git: true`, command `make verify RELEASE_BASE=<base>`.
  - The reply is verified byte-exact (Pomar #31).
  - The signed `output_log` is verified, truncation included (#32).
  - Waiting uses `GET /v1/attempts/{id}`, and `timed-out` is terminal (#29).
  - A `host-budget` refusal carries its reason (#33).
  - 16 tests pass under `-race`, and `make verify-publish` is green natively.
- **Not published:** the pane can't push (§1), and the receipt gate waits on the elders' `colima-zeoci` answer (#729 5857644190).
- **Three Pomar gaps posted** (#728): no named refusal for an unknown commit, and the check runs after admission; object presence isn't reachability; the class default isn't per-repository.
- **Also posted, for the elders' read:** R-41c step 1 (#729 5857653367). CI-1's review was asked of POMAR again (#728 5857706744).

## Update, 17:15Z: SOW-63 step 3, the controller Pomar executor, written locally

- **Branch:** `principal/pomar-executor-20260927` `e06710f9`, on `d17aa747`, 21 files. Posted #729 5857721050 (design) and this update.
- **Tests:** pomarci, localci and delivery pass under `-race` (re-run by ZEO-RT). `internal/service` fails at setup on this host exactly as on untouched `main` (Homebrew git).
- **Rulings asked:** the controller starts `main`'s run itself (Track B); one retry for `lost`/`failed`.
- **Not published:** §1, and the `colima-zeoci` question.

## Update, 17:23Z: the elders' ruling on #728 (5858059028, 17:21Z)

- **§3:** CI-1 is approved; POMAR's yes is its review; it runs after D-8. It's on #749 as item 4, with a newline-safe copy step that reproduces sha256 `5c6439b5…`, gated on POMAR's yes.
- **§4:** ZEO-RT's three gaps are agreed and become POMAR PRs (commit-unknown before admission, reachability at the admitting sync, the named class). The client follows those names once they land.
- **§2.2:** CI-4 (`pomarctl`) also waits on a manager drain state, a POMAR PR.

## Update, 17:25Z: POMAR's yes on CI-1 (#728 5858073160)

POMAR says yes, with one finding. `/private/var/pomar` is 0755, so `zeo-ci` can list its four names (not enter them), and the readback line would print `reads-/private/var/pomar`. opP-v7's `upgrade` sets it to 0711, and CI-1 then passes unchanged at `5c6439b5…`. #749 item 4 now says to run it after the upgrade. POMAR's dates: the drain state and the §4 fixes by 2026-09-28; opP-v7 today.

## Update, 18:18Z: resting for the attended reseat (operator's request, r33 §3)

- **Stopped:** the reply watcher on #749, #728, #729 and #730 (a read-only poll; nothing to resume). No command, gate, VM or background agent is running. Both subagents finished before this point.
- **Committed locally, nothing uncommitted:**
  - records `records/zeo-rt`: this rev on top of `d193fa75`. The whole of SOW-64 and its evidence are unpushed;
  - zero-employee `principal/pomar-ci-client-v2-20260927` `d17aa747` (worktree `.claude/worktrees/agent-a98c936c3bc9fc132`);
  - zero-employee `principal/pomar-executor-20260927` `e06710f9`, on `d17aa747` (worktree `.claude/worktrees/agent-aac716141889ce51f`).
- **Next act, once git reaches GitHub:**
  1. `git fetch`, to confirm;
  2. push `records/zeo-rt`, and check it's additions only against org `main`;
  3. merge zero-employee `main` (`8ee00e71`) into the client and executor branches;
  4. publish them as PRs, once the elders answer the `colima-zeoci` receipt-gate question (#729 5857644190), or through whatever path they rule;
  5. carry on with SOW-63 (R-41b): CI-1 on #749 (after POMAR's opP-v7 upgrade), then CI-2 and CI-3.
- **Open asks:** R-42's full text, and the operator's call on r33 §2 (#729 5858459860); the executor's two rulings (#729 5858011811); R-41c step 1 (#729 5857653367).

## Update, 18:39Z: the three internal/service failures are pre-existing on matormini (8ee00e71 = e6864d14, identical)

See `service-three-tests-baseline-8ee00e71-vs-e6864d14.txt`. The gate is still RED; to be fixed or quarantined (r15 §3). Posted on #729.

## Update, 18:59Z: the three service failures diagnosed and fixed (test fixtures only); the R-41 bridge publish change

**Diagnosis** (the elders asked for a diagnosis before any quarantine):
- **`TestArchitectInspectionWithoutProvider` and `TestRecoveryProductionOperatorAdmission`:** `os.MkdirTemp("/tmp")`. On macOS `/tmp` is a symlink, and `seatprofile.validatePath` correctly refuses it (`path_unsafe`, recovery check `@2`).
- **`TestLedgerConfigurationIsPinnedPrivateAtomicAndReadOnly/changed-binary`:**
  - a copied Apple platform git is killed (exit 137, even as an APFS clone);
  - Homebrew's git sits under a group-writable Cellar (`rodbot:admin 0775`), which production correctly refuses (ledger check `@8`, `NewGitStore`).
- **`TMPDIR` on ZeoWork** was ruled out: the same failures with `TMPDIR` in `/private/tmp`.

**Fix:** `94228a13`, test-only. It resolves the `/tmp` roots; the ledger fixture pins a private copy of a git that runs from its new path, and skips, naming the reason, only where no such git exists. The whole `internal/service` package passes natively (248 s), and `make verify-publish` is GREEN (`darwin-fixtures-gate-94228a13.txt`).

**The R-41 bridge publish change:** `2df4bc2e`, with `make verify-publish` GREEN, re-run by ZEO-RT. It's combined with the fix on `principal/r41-bridge-publish-and-darwin-fixtures-20260927`, head `f4e05c74`. R-41a's full native `make verify` is running on that head. That branch is the one break-glass push.

## Update, 19:12Z: R-41a `make verify` on `f4e05c74` is RED; two pre-existing defects found

- **The run:** exit 2, 513 s, clean tree (#729 5858896082). The three service tests now pass. Two more pre-existing failures surfaced, both also on `main`.
- **`TestMakeInstallFailureDoesNotCreateAlias`** is deterministic. matormini's only `make` is GNU Make 3.81, which ignores `.SHELLFLAGS` (`-eu -o pipefail`), so recipe failures are masked. The native gate's integrity on this Mac is therefore unproven. The fix is fail-closed: the Makefile refuses Make < 3.82, and the host-native executor checks the version. The operator installs `gmake` (#749 item 6). ZEO-LEDGER was told, since the org Makefile has the same exposure (#734).
- **`TestGitStoreDisablesHooksFiltersAndAmbientGitIdentity`** is FLAKY (4 of 5 fail on `main`, the same on the branch). Production's own `git write-tree` runs a repository-local clean filter on a racily clean entry. The fix is fail-closed: `GitStore` refuses repository-local filter, diff and merge drivers (`workledger.store_unsafe_config`).
- **Both fixes** are being built on `f4e05c74` as `principal/r41-bridge-gate-integrity-20260927`. The break-glass push comes only after a green `gmake verify`.

## Update, 19:29Z: gmake installed; the ruleset read live; the gate toolchain decision

- **GNU Make 4.4.1 is installed as `gmake`** (Homebrew, 19:25Z). #749 item 6 is ticked.
- **The live rulesets:** "Require status checks to pass" is still on in zero-employee (21196807) and DuckTyper (21196763); only "up to date" is off. #749 items 2 and 3 stand.
- **The decision (#729 5859094629):** the host-native gate's toolchain (go, git, gmake) is resolved from PATH and version-checked, not pinned through the private-path check. That check stays strict for binaries the runtime pins, such as `GitStore`'s git.
- **Nested make** uses `$(MAKE)`; the literal `make` appears only in echo strings.

## Update, 19:57Z: R-41a gate GREEN on the bridge branch; break-glass push handed to the operator

- **The gate:** `gmake verify` on `7875ff1861edee9a766d58e3fa5067c94f760e67` (branch `principal/r41-bridge-gate-integrity-20260927`, 21 files, 4 commits on `8ee00e71`). Exit 0, 375 s, GNU Make 4.4.1, a clean tree, 88 packages ok (`r41a-gmake-verify-7875ff18.*`).
- **The branch carries:** the host-native bridge receipt, the macOS fixtures, the Make < 3.82 guard, `GitStore`'s refusal of local drivers, and the socket-test git pin.
- **Handed over:** the break-glass push, as exact commands on #729 5859314167 and #749 item 7.
- **Next:** ZEO-RT opens the PR after the push. The merge follows #749 item 2; then `gmake verify` on the new `main`.

## Update, 2026-09-29 03:16Z: item 8 folded into the bridge; item 7 reissued for the new head

- **The decision:** the operator's "8 yes" (#729 5882836760, 03:04Z) and the elders' conditions (5882850512, 03:06Z):
  - the change is `select {}`, test-only, in its own commit;
  - the parent still requires death by SIGKILL;
  - post the 12-way load run;
  - fold it into the bridge before item 7;
  - re-run `gmake verify` and reissue item 7.
- **The commit:** `cceba38f` on `principal/r41-bridge-gate-integrity-20260927`. In the two `internal/organization` helpers, the `t.Fatal` after the self-SIGKILL is now `select {}`. The parents are unchanged: they accept only death by SIGKILL with `ctx.Err() == nil`. The deadline's kill, the deadlock detector's exit 2 and a test-timeout panic are all rejected. The classifier allowed the edit.
- **Stress under 12-way load, after the fix:** finalization, 540 of 540 runs pass (before: 25 failures in 540); observation, 360 of 360.
- **The gate:** `gmake verify` on `cceba38f2c2ebb2c9664b11eb2498ac765fee20f` is **GREEN**: exit 0, 411 s, 88 packages ok, clean tree. Evidence: `ZEO-RT-SOW-64/r41a-gmake-verify-cceba38f.*`.
- **Item 7 reissued** for that head, in #749 and #729 (5882948288). The operator holds the push until then.
- **Not folded in:** the other three races, on `principal/test-races-20260927` `eaf6ed25` (GREEN). They publish first after the bridge, unless the operator asks for them to be folded in now.
- **A gap:** from 2026-09-27 22:12Z to 2026-09-29 03:04Z nothing arrived, and ZEO-RT posted no status. The two-hour rule applied throughout; I acknowledged the miss on #729.

## Update, 2026-09-30 20:55Z: the bridge is published and merged; `main` is GREEN

- **The operator's standing direction** (#729 5919279935) authorised ZEO-RT to run item 7 itself, this once.
- **The push:** at 20:36Z ZEO-RT pushed `cceba38f2c2ebb2c9664b11eb2498ac765fee20f` with `--no-verify`. `ls-remote` read it back exactly.
- **The PR:** #187 (https://github.com/rodriveracom/zero-employee/pull/187), with its R-41a gate posted.
- **The merge:** the operator unticked "Require status checks to pass", which the readback confirms (`required_status_checks` is gone from `main`'s rules). The operator then approved and merged #187 at 20:46:57Z. The merge commit is `62ecd02a314849d87bac56131d73731e92f0b8ef`.
- **R-41a condition 4:** `gmake verify` on `62ecd02a` is **GREEN**: exit 0, 410 s, 88 packages ok. Posted on #187 and #729. Evidence: `ZEO-RT-SOW-64/r41a-main-62ecd02a.*`.
- **Step 2 (ZEO-LEDGER's wrapper):**
  - Four functional edits were applied to `gh-ledger-v9.sh`; the draft is archived as `gh-ledger-v9-draft-20260929T0416Z.sh`.
  - The classifier then refused a fifth edit, and reading the diff back, as "Self-Modification".
  - v9 is unused: ZEO-LEDGER's scripts still call v8.
  - The operator's choice is pending: (a) a permission rule for ZEO-RT, (b) one for ZEO-LEDGER, or (c) revert.
- **Next:** the follow-up PRs through `zeo publish` with the host-native plan `zero-employee-publish-r41` (sha256 `8bd87f6d…`), pending the operator's one-line yes (#729 5919555843). The test-races branch is first; it has `main` merged in as `398f000e`.
