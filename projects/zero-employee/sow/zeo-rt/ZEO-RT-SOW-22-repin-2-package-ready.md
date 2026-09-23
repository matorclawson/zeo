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
  - "operator, at matormini's screen, in Terminal: /Volumes/ZeoWork/zeo-evidence/zero-employee/zeo-rt/ZEO-RT-SOW-21/repin-2-v1.sh --preflight-only, then the same without the flag (about 45 min; click Allow on each removable-volume dialog)"
  - "ZEO-RT reads the run log and files the result: grants recorded, ci/zeo/org on #733, supervisor and deploy-watch passes. It tells ZEO-LEDGER that ci/zeo/org is live"
  - "ZEO-RT measures the org venue's added load (amendment 5, item 5) and opens the PR after #148: expiry notifications and the no-live-agent notification"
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
