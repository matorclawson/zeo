---
sow: zeo-rt
rev: u
n: 21
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-23
updated: 2026-09-23
supersedes: t
requested_by: "R-31 amendment 5 (#729 comment 5803300862, sha256 2ae9950d…) and the operator 2026-09-23: add the replacement org-repo server to re-pin 2 as the sixth slot, with the publisher policy he authorized (authors matorclawson and rodriveracom; required reviewer rodriveracom; prefixes master/, codex/, zeo-rt/, zeo-ledger/, records/; all paths); build it from #149's merge; hold it until he is at matormini's screen; tell ZEO-LEDGER that org merges wait for re-pin 2"
status: HELD
lifecycle: DECISION-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-zeo-rt
work_repo: zeroemployeeorg/zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee-r31-binding-20260923
branch: records/zeo-rt
last_host: matormini
last_head_sow_repo: 61df0d68
last_head_work_repo: 48ca68e9
issue_first: true
next_three_acts:
  - "operator approves zero-employee #149 on 48ca68e9 (ci/zeo/runtime green since 21:52:28Z); ZEO-RT merges it"
  - "ZEO-RT builds the merge with ci-deploy-build-20260923-v1, extracts and verifies the binary, and fills the script's four constants. It assembles the package at /Volumes/ZeoWork/zeo-evidence/zero-employee/zeo-rt/ZEO-RT-SOW-21/, reruns the six simulations and the live --preflight-only, then tells the operator the package is ready"
  - "operator, at matormini's screen: repin-2-v1.sh --preflight-only, then repin-2-v1.sh (about 45 min; up to six Allow clicks). ZEO-RT then tells ZEO-LEDGER that ci/zeo/org is live"
ledger:
  - claim: r31-amendment-5-saved
    state: FINDING
    commit: 61df0d68
    check: "evidence/zeo-rt/ZEO-RT-SOW-21/R-31-amendment-5-as-received.txt sha256 2ae9950d612f92ec9868f79ba22041b8117784613b6f03ca9dfe8d907a2703b5 (#729 comment 5803300862 body, byte for byte)"
  - claim: zeo-ledger-told-org-merges-wait-for-repin-2
    state: SHIPPED
    commit: 61df0d68
    check: "SendMessage to session org-ledger-d0, 2026-09-23. ZEO-LEDGER acknowledged: queue list filed as ZEO-LEDGER-SOW-02; it merges #733 once ci/zeo/org is on 798cddb9 and the approval still reads on that head"
  - claim: sixth-slot-policies-built-and-sandbox-installed
    state: SHIPPED
    commit: 61df0d68
    check: "package/org-server: template plan = 20260914's except id, agent_id 4, configuration_sha256 735e9d29… (digest 46964e16…); publisher policy = 20260914's except id, the authorized authors, reviewer, prefixes and paths, evidence_url #729#issuecomment-5803300862, issued 21:33:17Z, expires 2026-10-23 (digest 458f543d…); server policy org-repo-production-20260923-v1 pins both (installed sha256 63ee767b…). Installed into a sandbox root by re-pin 1's binary and by main a53c7767's code; the digest helper reproduces the four live pinned digests (c1335ebb, 645e7bca, 0659451f, d967688e)"
  - claim: deploy-build-plan-proven-on-main
    state: SHIPPED
    commit: zero-employee@a53c7767
    check: "evidence/zeo-rt/ZEO-RT-SOW-21/deploy-build-proof.txt: plan ci-deploy-build-20260923-v1 (7df20fae…) installed in the zeoci root; request 4d311d93… PASSED; log records ZEO_DEPLOY_BUILD fd56359e a53c7767 (base = HEAD^1), make verify GREEN, 'c3f689b2…  bin/zeo-darwin-arm64', vcs.revision=a53c7767, vcs.modified=false. Extracted over the pinned colima: c3f689b2… (matches the log); retired (receipt 04e25e3f…)"
  - claim: repin-2-script-simulated
    state: SHIPPED
    commit: 61df0d68
    check: "evidence/zeo-rt/ZEO-RT-SOW-21/sim: pass (7 PASS, both stale labels archived, marker written); fail-controller (ROLLED-BACK, restored, rest NOT-RUN, exit 1); block-worker (ROLLED-BACK, exit 1); fail-supervisor (REMOVED, the four switched jobs and the org-repo server keep running, exit 1); hold-server (ROLLBACK-FAILED: the hold path is shared by both versions, exit 3); preflight-mismatch (nothing changed, exit 2). Real installs, real ad-hoc signature, real binding check (BIND OK, 3 bytes, all in __LINKEDIT vmsize)"
---

# ZEO-RT-SOW-21: re-pin 2, prepared and held: six signed slots plus deploy-watch, including the org-repo server that posts `ci/zeo/org`

R-31 amendment 5 was saved (sha256 `2ae9950d…`, matching the elders' value; in the evidence). It
rules option A of SOW-20, and the operator authorized the publisher policy by name. ZEO-LEDGER
has been told that org merges wait for re-pin 2, and it acknowledged.

**The package is ready except the binary.** The binary is built from #149's merge, and #149 is
green and awaits the operator's approval.

## What re-pin 2 installs

| Job (label) | Change | First privacy grant? |
|---|---|---|
| org worker (`…worker.org.20260920.v3`) | slot, same arguments | **yes**: its colima homes are on `ZeoOrg20260920` and `ZeoCI20260914` |
| org controller (`…controller.org.20260920`) | slot; **policy v2** (`self_deploy: true`, else v1) | no: all internal |
| DuckTyper worker (`…worker.ducktyper.20260919`) | slot, same arguments | **yes**: `ZeoCI20260914` |
| DuckTyper server (`…server.ducktyper.20260919`) | slot, same arguments | **yes**: `ZeoWork` |
| **org-repo server** (`…server.orgrepo.20260923`, new) | new root on the internal disk; plan, publisher policy and server policy above | **maybe**: `repository_path` is 20260914's, a symlink to `AIPEMedia1` |
| supervisor (`…supervise.20260923`, new) | watches the five serving jobs: servers 60 s + 900 s, workers 60 s + 300 s | **yes**: reads the DuckTyper heartbeat on `ZeoWork` |
| deploy-watch (`…deploy.watch.20260923`, new) | every 300 s; the build plan above | **yes**: reads DuckTyper's hold and heartbeat |

**Why six prompts, not one.** Re-pin 1 ran all four jobs from one binary path, so one grant
covered them all. Re-pin 2 gives each job its own fixed slot (R-31b), and a grant is keyed by path
and signing requirement (SOW-13). So each slot that touches an external volume asks once. After
that, a new build at the same path, with the same identity, does not ask again.

Also retired, plists archived and not deleted:
- `org.zeroemployee.zeo.ci.server.org.20260914`;
- `org.zeroemployee.zeo.ci.worker.canary.20260914` (agent 1).

## Choices ZEO-RT made (for review)

- **The org-repo server's root is on the internal disk** (`~/.local/share/zeo/org-repo-server-20260923`).
  Amendment 5 allows either place, and a new root on the internal disk needs no grant for it. Its
  plan keeps 20260914's `repository_path` exactly, as ruled ("20260914's template, except…").
  That path is a symlink to `AIPEMedia1`, so the slot may still ask once.
- **The org-repo server starts before the supervisor,** so every job the supervisor watches already
  beats when it starts. deploy-watch starts last.
- **The deployed marker is written before deploy-watch starts.** Otherwise controller v2 could
  record #149's merge as deployable, and the first watch pass would rebuild and redeploy what
  re-pin 2 just installed.
- **The deploy build plan is standing and commit-independent.** It runs
  `make verify RELEASE_BASE=$(git rev-parse HEAD^1)`, builds `bin/zeo-darwin-arm64`, and logs its
  `sha256sum`. Its checkout is a dedicated clean clone on the internal disk. It was proven on main.
  Re-pin 2's own binary is built with this same plan, so the first build and every later one take
  the same path.
- **Re-pin 2's first signature is bound to the log in shell** (`bind-check.sh`, no Python).
  `zeo` has no standalone bind command: the check lives inside deploy-watch's builder. The
  script does what the builder does:
  1. strips both copies;
  2. requires thin arm64 with no `LC_CODE_SIGNATURE`;
  3. locates `__LINKEDIT` by walking the `otool -l` cmdsizes;
  4. refuses any difference outside its `vmsize`.

  On a real re-signature, 3 bytes differ, all in `vmsize`. A one-byte change elsewhere is refused.
  It also stages the build in the builder's layout (`state/builds/<commit>/…`).

## What the operator should expect at the screen

1. **Commands.** The package is at `/Volumes/ZeoWork/zeo-evidence/zero-employee/zeo-rt/ZEO-RT-SOW-21/`,
   and ZEO-RT gives the exact commands when it is built. Run the script in Terminal in the desktop
   session: signing needs it. Run `--preflight-only` first. It makes a trial signature of a
   scratch copy, so any keychain dialog shows up before anything changes.
2. **Up to six "access files on a removable volume" dialogs.** The script rings the bell and prints
   `SCREEN` before each job that may ask. Click Allow. Each job's 20-minute health window includes
   the wait.
3. **About 45 minutes.** Each worker must hold its SSH tunnels for 15 minutes (the engine's rule).
4. **A possible keychain question.** The org-repo server reads the App key from the `zeo-delivery`
   keychain item, as the controller does today. If macOS asks whether the new slot may use it,
   that answer is the operator's (R-31e item 2). ZEO-RT did not read the item's access list: it is
   credential-adjacent.

## Risks

- **A hold on the DuckTyper server during its switch rolls back to a held server.** The hold file
  is shared by both versions (hold-server scenario, exit 3). Clearing it is a recorded
  `ci server retry` with its reason and class, as on 09-23.
- **Controller v2 is a new policy id.** It re-reads open PRs under the new id. Existing requests
  are content-addressed and reused.
- **Added load on the org venue.** It comes from the org repo's PRs now running on agent 4.
  ZEO-RT measures it after re-pin 2 (amendment 5, item 5).
- **The org-repo publisher policy expires 2026-10-23,** and the zero-employee controller's on
  2026-10-20. The R-31d expiry notifications are the PR after #148; until then, ZEO-RT tracks
  both dates.

## Evidence

`projects/zero-employee/evidence/zeo-rt/ZEO-RT-SOW-21/`:
- the amendment 5 copy;
- `package/`: the script, `bind-check.sh`, the three org-server files, controller policy v2,
  `supervisor.json`, `deploy.json`, the build plan, and the seven plists;
- `deploy-build-proof.txt`;
- `sim/`: the harness and all six outputs.

The four derived plists differ from the live ones only in the program path (and the controller's
policy id), checked element by element. `deploy.json`, `supervisor.json` and the build plan pass
the merged `Validate()`, and the build plan's digest equals the `deploy.json` pin.
