---
sow: zeo-rt
rev: v
n: 22
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-24
updated: 2026-09-24
supersedes: u
requested_by: "operator 2026-09-23 ~22:57Z: '149 approved, merged and branch deleted'; R-31 amendment 5 execution order 6: re-pin 2 built from #149's merge, held until the operator is at matormini's screen"
status: HELD
lifecycle: DECISION-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-zeo-rt
work_repo: zeroemployeeorg/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/self-deploy-20260923/build-checkout
branch: records/zeo-rt
last_host: matormini
last_head_sow_repo: 17f368e8
last_head_work_repo: 25967602
issue_first: true
next_three_acts:
  - "operator, at matormini's screen after the ITAM class on 2026-09-24, in Terminal: /Volumes/ZeoWork/zeo-evidence/zero-employee/zeo-rt/ZEO-RT-SOW-21/repin-2-v2.sh --preflight-only, then the same without the flag (about 45 min; Allow on each removable-volume dialog; nothing during the announced keychain proof)"
  - "ZEO-RT reads the run log and files the result: grants recorded, ci/zeo/org on #733, supervisor and deploy-watch passes. It tells ZEO-LEDGER that ci/zeo/org is live"
  - "after re-pin 2 only: a finding and a plan to retire ~/.local/bin/zeo-tmux-seats.py (Python, from the old four-panes-per-seat setup; it turned git off in ZEO-LEDGER's new pane with ZEO_TMUX_SEAT=inactive). Seat identity comes from zclaude alone, in Go. Then the org venue load and the PR after #148"
ledger:
  - claim: pr149-merged
    state: SHIPPED
    commit: zero-employee@25967602
    check: "#149 merged by the operator at 2026-09-23T22:56:15Z as 259676026202e032be12652eff79badb9d1ff7f7 (parents a53c7767, 48ca68e9); approved on 48ca68e9; ci/zeo/runtime green on 48ca68e9 at 21:52:28Z"
  - claim: repin-2-binary-built-and-log-bound
    state: SHIPPED
    commit: zero-employee@25967602
    check: "evidence/zeo-rt/ZEO-RT-SOW-22/build-and-package.txt: plan ci-deploy-build-20260923-v1 (7df20fae…), request fd9440a9… PASSED, ZEO_DEPLOY_BUILD a53c7767 25967602, make verify GREEN; log 68afcb99… records 'aa15dd6e…  bin/zeo-darwin-arm64', vcs.revision=25967602, vcs.modified=false; extracted over the pinned colima: aa15dd6e…, thin arm64; retired (receipt 30a986f0…); read-only ci local list over both live server stores parses 37 and 5 requests"
  - claim: repin-2-package-ready-and-preflighted
    state: SHIPPED
    commit: zero-employee@25967602
    check: "package /Volumes/ZeoWork/zeo-evidence/zero-employee/zeo-rt/ZEO-RT-SOW-21/ (21 files, SHA256SUMS in evidence/zeo-rt/ZEO-RT-SOW-22/package-SHA256SUMS); the packaged script differs from SOW-21's draft only in the four constants and one comment; six simulations with this exact build: pass exit 0 (7 PASS), fail-controller 1, block-worker 1, fail-supervisor 1, hold-server 3, preflight-mismatch 2, BIND OK 3 bytes each; live --preflight-only at 23:05:39Z PASSED, with the note that this session is not the desktop session (the trial signature runs only there)"
  - claim: operator-review-of-repin-2-recorded
    state: FINDING
    commit: 17f368e8
    check: "operator 2026-09-23 evening: package reviewed; six first grants accepted, at the screen after the ITAM class on 09-24; the org-repo server's internal-disk root is fine; he authorizes the new org-repo server slot to use the zeo-delivery App key (Always Allow if a dialog appears); a second signed build in the same slot must be proven to read the key with no new dialog, or that is a finding before self-deploy is switched on; exit 3 must print exactly what he does next, in one line"
  - claim: app-key-reader-is-usr-bin-security
    state: FINDING
    commit: zero-employee@25967602
    check: "evidence/zeo-rt/ZEO-RT-SOW-22/v2/keychain-reader.txt: the only keychain read is /usr/bin/security find-generic-password -w (secret_source.go:33), with a 5 s timeout; every non-held server tick reads it in discovery (server_lifecycle.go:401). The keychain's check therefore sees security, never a zeo build; a clean cycle proves a dialog-free read"
  - claim: repin-2-v2-keychain-proof-and-next-line
    state: SHIPPED
    commit: zero-employee@25967602
    check: "package /Volumes/ZeoWork/zeo-evidence/zero-employee/zeo-rt/ZEO-RT-SOW-21/ (23 files; v1 moved to superseded/); repin-2-v2.sh step 6a: the log-proven a53c7767 build (c3f689b2…, request 4d311d93…, log 6e6f068f…), signed and bound, is swapped into the org-repo slot, restarted, and must complete a clean cycle within 300 s; then this build is restored and checked; a failed proof leaves deploy-watch NOT-RUN. The last line is always NEXT: …; exit 3 names the exact ci server retry command (binary, root, policy) after recording the hold. Eight simulations with the real build: pass 0 (proof PASSED, deploy-watch PASS), keychain-fail 1, keychain-held 1 (both: deploy-watch NOT-RUN), fail-controller 1, hold-server 3, fail-supervisor 1, block-worker 1, preflight-mismatch 2. Live v2 --preflight-only 23:21:44Z PASSED"
---

# ZEO-RT-SOW-22: re-pin 2 is built from #149's merge and ready: held for the operator at matormini's screen

#149 merged at 22:56:15Z as `25967602`. Re-pin 2's binary was built from it with the standing
deploy build plan, the same one deploy-watch will use:
- the request PASSED, with `make verify GREEN`;
- its signed log records `aa15dd6e…  bin/zeo-darwin-arm64`, `vcs.revision=25967602`,
  `vcs.modified=false`;
- the binary extracted over the pinned colima matches the log byte for byte, and is thin arm64;
- the guest job was retired.

The package from SOW-21 now carries this binary and its four constants. Its script is SOW-21's,
unchanged otherwise.

**Proven before handing over:**
- **Package integrity:** 21 files, all verified.
- **Simulations:** all six scenarios were rerun with this exact build, and behave as SOW-21
  recorded. The binding check passes on a real re-signature (3 bytes, all in `__LINKEDIT` vmsize).
- **Live preflight:** `--preflight-only` against the live system PASSED at 23:05:39Z:
  - the four jobs run re-pin 1's binary from re-pin 1's plists;
  - there are no holds;
  - the three new labels are absent;
  - both stale labels are loaded and not running.

  From this Background session it notes that signing needs the desktop session. The trial
  signature therefore runs only in the operator's Terminal.

## For the operator, at matormini's screen

In Terminal, in the desktop session:

```
/Volumes/ZeoWork/zeo-evidence/zero-employee/zeo-rt/ZEO-RT-SOW-21/repin-2-v1.sh --preflight-only
/Volumes/ZeoWork/zeo-evidence/zero-employee/zeo-rt/ZEO-RT-SOW-21/repin-2-v1.sh
```

Run the second command only if the first ends with `PREFLIGHT PASSED`. What to expect:
- **Time:** about 45 minutes.
- **Dialogs:** up to six "access files on a removable volume" dialogs, each announced by the bell
  and a `SCREEN` line. Click Allow.
- **Result:** the last lines are `RESULT …` for each job, then the retirements, the deployed
  marker, and the grants. Exit 0 means all passed.

If a keychain question about `zeo-delivery` appears, that answer is the operator's (R-31e item 2).

## Evidence

`projects/zero-employee/evidence/zeo-rt/ZEO-RT-SOW-22/`:
- `build-and-package.txt`;
- `build-metadata.txt`;
- `package-SHA256SUMS`;
- the packaged `repin-2-v1.sh`;
- `live-preflight-only.log`;
- `sim/`: six outputs with this build.

The binary itself (32 MB) is in the large-evidence root at
`/Volumes/ZeoWork/zeo-evidence/zero-employee/zeo-rt/ZEO-RT-SOW-21/unsigned/zeo-darwin-arm64`,
sha256 `aa15dd6e…`.

## Operator review, and v2 (appended 2026-09-24)

The operator reviewed the package and ruled:
- **Grants and timing.** The six first grants are accepted. He gives them at the screen after
  his ITAM class on 09-24, not tonight.
- **Root.** The org-repo server's internal-disk root is fine.
- **Keychain.** He authorizes the new org-repo server slot to use the `zeo-delivery` App key
  (Always Allow if a dialog appears). A second signed build in the same slot must be proven to
  read the key with no new dialog. If it cannot be, that is a finding before self-deploy is
  switched on.
- **Exit 3** must print exactly what he does next, in one line.

**The key is read by `/usr/bin/security`, not by `zeo`** (`v2/keychain-reader.txt`). The only
keychain read is `security find-generic-password -w`, with a 5-second timeout, and every server
cycle does it during discovery. So:
- the keychain's access check never sees a `zeo` build;
- a dialog, if any, would name `security`;
- a blocked read makes the cycle fail.

That is why no dialog is expected, and why a clean cycle is proof of a dialog-free read.

**`repin-2-v2.sh` adds the proof as step 6a, before self-deploy is switched on.**
1. The org-repo server has just passed on this build. The log-proven `a53c7767` build (another
   build, another cdhash, same identity), signed and bound, is swapped into the same slot and the
   job is restarted.
2. It must complete a clean cycle within 300 seconds.
3. This build is then restored and checked again.
4. If the proof fails, deploy-watch is not started, so self-deploy stays off, and the failure is
   a finding.

The operator answers no dialog during the announced proof. A dialog there fails the proof on
its own, and the last line says what to answer.

**Every run now ends with one `NEXT:` line.** For exit 3 after a hold, the script first records
the hold's reason and class. It then names the exact
`… ci server retry --runtime-root … --policy …` command for the held job's own binary, then
"send ZEO-RT the log".

**Commands for 09-24** (v1 is superseded, moved to `superseded/`):

```
/Volumes/ZeoWork/zeo-evidence/zero-employee/zeo-rt/ZEO-RT-SOW-21/repin-2-v2.sh --preflight-only
/Volumes/ZeoWork/zeo-evidence/zero-employee/zeo-rt/ZEO-RT-SOW-21/repin-2-v2.sh
```

**After re-pin 2, not before:** a finding and a plan to retire `~/.local/bin/zeo-tmux-seats.py`.
It is Python, from the old four-panes-per-seat setup, and it turned git off in ZEO-LEDGER's new
pane (fail-closed, `ZEO_TMUX_SEAT=inactive`). Seat identity comes from `zclaude` alone, in Go.

Evidence: `v2/`:
- the packaged script;
- `package-SHA256SUMS`;
- the live preflight log;
- `keychain-reader.txt`;
- the harness and eight simulation outputs.
