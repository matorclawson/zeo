---
sow: production-daemon-effect-qa
n: 1
schema_rev: 17
project: zero-employee
incarnation: 971e6c1f
status: FINDING
lifecycle: RECON
created: '2026-09-06'
updated: '2026-09-06'
genre: sow
supersedes: none
predecessor: none
requested_by: "operator directive relayed by Principal zep5 2026-09-06"
restaufwand: 0
issue_first: true
corpus: zeroemployeeorg
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /private/tmp/org-production-daemon-effect-qa
work_repo: rodriveracom/zero-employee
work_worktree: /private/tmp/runtime-production-daemon-provision-build-496206d8
branch: stream/production-daemon-effect-qa/sow-01
last_host: matormini-01.local
last_head_sow_repo: aa678064e7422b421037727afdafa16b8a902ad7
last_head_work_repo: 496206d8fd4ff905584f83754084ecbbd4609519
ledger:
  - claim: exact-production-daemon-effect-passes-independent-live-qa
    state: FINDING
    commit: zero-employee@496206d8fd4ff905584f83754084ecbbd4609519
    check: "fresh stat, shasum, go version -m, plutil, launchctl, daemon status, exact-path lsof, ps, and framed status RPC -> exact label/root/binary, UID and modes, PID 22705 listener, ready=true, debug=false, exact clean build identity"
    gate: "exact reviewed production binary and live provider-free coordinator"
  - claim: restart-recovery-and-effect-fence-evidence-is-truthful
    state: FINDING
    commit: f01f30239ce8dfa3ed872bcc4b9a8c986abfae40
    check: "PR 560 exact remote head equals f01f30239ce8dfa3ed872bcc4b9a8c986abfae40; provisioner records PID 21948 -> 22705; launchctl independently reports runs=2 and last exit=0; two coordinator-ready log entries corroborate restart; post-restart framed status and listener probes pass"
    gate: "restart recovery only, never uninterrupted availability"
  - claim: forbidden-effects-absent-and-canary-unchanged
    state: FINDING
    commit: zero-employee@496206d8fd4ff905584f83754084ecbbd4609519
    check: "recursive production-root enumeration and immutable read-only SQLite query -> every authority-bearing store empty and executions=0; no named seat/provider/registry/admission/supervision/control artifact; canary remains PID 11318 at original start/command/root/socket and SHA256 107ab33d02e0462521e30abc22112d87e45d74a317defb7870633dce48a3b4c9"
    gate: "no seat, provider, registry, admission, supervision, control, merge, or canary effect"
---

# Production daemon effect QA — SOW-01 PASS

> **Created:** 2026-09-06 · **Last-updated:** 2026-09-06 · **Status:** `FINDING`

## 1. Verdict and bounded claim

The provider-free production daemon effect recorded by
`production-daemon-provision#1` at org commit
`f01f30239ce8dfa3ed872bcc4b9a8c986abfae40` receives an independent
**PASS** at runtime SHA `496206d8fd4ff905584f83754084ecbbd4609519`.
No P0 or P1 defect was found in the authorized stage.

The accepted implementation fixes the default label in `cmd/zeo/main.go:519`,
constructs the socket at `internal/service/api.go:49`, forces its parent to
`0700` and socket to `0600` at `api.go:55-71`, and serves clean build identity
through status at `internal/service/coordinator.go:237-239`. The live ground
matches those bytes.

This verdict grants no authority for a seat worktree, capsule, reservation,
provider allocation, endpoint, binding, registry act, admission apply,
supervision action, control turn, merge, or canary mutation. It verifies only
the installed provider-free substrate and restart recovery.

## 2. Exact executable, plist, root, and modes

Fresh `stat -f '%Su uid=%u gid=%g mode=%Sp perm=%OLp type=%HT path=%N'`
reported:

- installed binary: UID 501, regular file, mode `0555`;
- production root, `bindings`, and `service`: UID 501 directories, mode `0700`;
- `service/zeo.sock`: UID 501 socket, mode `0600`;
- `~/Library/LaunchAgents/org.zeroemployee.zeo.plist`: UID 501 regular file,
  mode `0600`.

Every exact path resolves to itself under `realpath`; the checked production
root ancestors are directories owned by UID 501 from the user home down, with
the application-support chain and org roots at mode `0700`.

`shasum -a 256` returned
`5544abe8447f46fff17eaeeda06b32868288549b1cf3e61159f0c3ea345a4b2d`
for both the clean worktree's `bin/zeo` and the installed SHA-qualified binary.
`go version -m` returned Go 1.27.0,
`vcs.revision=496206d8fd4ff905584f83754084ecbbd4609519`, and
`vcs.modified=false`.

`plutil -p` showed label `org.zeroemployee.zeo`, the exact SHA-qualified
program, `daemon run`, the exact production root, `bypassPermissions`,
`KeepAlive=true`, and `RunAtLoad=true`. No debug argument is present.

## 3. Running process, listener, and direct status

`launchctl print gui/501/org.zeroemployee.zeo` reported the exact plist,
program, argument vector, root, permission mode, state `running`, PID 22705,
`runs=2`, and `last exit code=0`. The exact binary's read-only
`daemon status --runtime-root <exact-root> --label org.zeroemployee.zeo
--plist <exact-plist>` returned:

```json
{"installed":true,"loaded":true,"running":true}
```

An exact-path `lsof -n -P -- <production-socket>` showed PID 22705 holding the
Unix listener. `ps -p 22705` showed PPID 1, user `rodbot`, and the exact
SHA-qualified executable, root, and permission-mode arguments.

A fresh length-prefixed API-v1 request with method `status` returned:

```json
{"api_version":1,"request_id":"pdeqa-status-18","result":{"build_identity_available":true,"build_identity_modified":false,"debug":false,"ready":true,"runtime_release_sha":"496206d8fd4ff905584f83754084ecbbd4609519"}}
```

The provisioner's before/after evidence records the one authorized kickstart
changing PID 21948 to 22705. Independent current ground shows `runs=2`, prior
exit zero, and two `coordinator ready` log entries at 17:43:52 and 17:44:55.
That triangulates restart recovery without performing a second QA restart.

## 4. Forbidden-effect and canary audit

Recursive production-root enumeration found only the initialized empty
coordinator directories plus `index.db`, `coordinator.lock`, two daemon logs,
and the socket. `bindings`, `lifecycle`, `autonomy`, `capabilities`,
`context-ledger`, `meetings`, and `memory` each contain zero entries. An
immutable read-only SQLite query showed one `executions` table with zero rows.
No path below the root matched a seat, provider, registry, admission,
supervision, or control artifact.

The canary remains PID 11318, PPID 1, with its original
2026-09-05 03:14:19 start time and exact command:

```text
/Users/rodbot/.local/lib/zeo/zeo-operational-4c159106 daemon run --runtime-root /Users/rodbot/Library/Application Support/Zero Employee Canary 2 --claude-permission-mode bypassPermissions
```

Its exact socket is still held by PID 11318 and its binary SHA-256 remains
`107ab33d02e0462521e30abc22112d87e45d74a317defb7870633dce48a3b4c9`,
matching the provisioner's before and final evidence.

## 5. Instrument corrections and blind spots

- `lsof -U <path>` enumerated every Unix socket on the host and was rejected as
  listener proof. The replacement `lsof -n -P -- <exact-path>` isolated PID
  22705 and the production socket.
- `sqlite3 -readonly <path>` initially failed to open the live database and was
  rejected as evidence. The corrected immutable URI
  `sqlite3 -readonly 'file:<path>?immutable=1'` succeeded and returned zero
  execution rows.
- This QA was intentionally read-only: it did not perform another restart,
  rebuild the binary, rerun the full runtime gate, or mutate production. It
  independently matched the installed digest to the clean build artifact and
  reviewed the provisioner's full-gate record.
- Neither stream proves uninterrupted socket availability during kickstart;
  the provisioner observed the replacement window and claims only recovery.
  Neither stream proves login-session or host-reboot recovery. Those are not
  claims of this bounded stage.
- The plist captures the installer process's full `PATH`, including ephemeral
  Codex paths. Stable executable-resolution entries precede those paths and no
  provider is allocated in this stage, so this does not falsify the accepted
  effect; provider admission should revalidate command resolution rather than
  infer it from this daemon-only PASS.

## 6. Resume pointer and channel audit

Principal may accept or reject PR #560 at exact head
`f01f30239ce8dfa3ed872bcc4b9a8c986abfae40`. Any changed runtime binary,
plist, root identity, daemon PID after an unexplained restart, or SOW head needs
fresh review before relying on this finding.

All decisions, ruling requests, and findings from this review session are
filed in this SOW chain: yes. There is no ruling request.
