---
sow: runtime-principal-definition
n: 28
schema_rev: 17
project: zero-employee
genre: sow
status: HELD
lifecycle: DESIGN-MEMO
created: '2026-09-10'
updated: '2026-09-10'
restaufwand: 1
binds: [operator-runtime-restoration]
resolved_by: "ruling: RULING-440"
supersedes: runtime-principal-definition-SOW-27-sow26-accepted-held-pending-upward-decision.md
requested_by: "Master zeoruntime-master-g5: SOW-26 s4 is invalid (Darwin Mach-O cannot execute in the Linux isolated executor) and Master's own prior credit for it is withdrawn; use root's real prepared original.plist/candidate.plist, not promissory comments; add before/after digest+process checks, service health AND source readback (not a launchctl PID alone), canonical lifecycle recovery verbs, and an explicit pre- vs post-journal-mutation rollback asymmetry; plus two still-open items from the prior round (stale RUN BYPASSED role prose is not permission evidence; native messaging tool availability per new seat is a live canary, never assumed from frontmatter); form requirement: concise and executable, not narrative; record-integrity requirement: SOW-27's 'accepted' must not be the chain's last word -- this revision's resting status is corrected, still held, not approved"
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: 44a2ab01c3a81f4e899b7fdb82d2d1b0655eea98
last_head_work_repo: 12d48b311f8cb4b9746b02349f39f1015864e201
issue_first: true
ledger:
  - claim: sow26-s4-withdrawn-architecture-incompatible
    state: FINDING
    commit: none
    check: "A Darwin arm64 Mach-O binary cannot execute inside the colima-zeoci executor's Linux containers -- SOW-26 s4's docker run ... zeo-candidate version could not have run. Withdrawn outright, not replaced with another unverified command. Root-cause of the error: verified the executor existed and that zeo version was a no-op, never checked binary/venue architecture compatibility. Not repeated here: no new command in this SOW is cited without independent verification it is actually invocable (s3, s4 below)."
    gate: "n/a -- correction record"
  - claim: prepared-plist-artifacts-independently-verified
    state: FINDING
    commit: none
    check: "shasum -a 256 on both files at /Users/rodbot/.local/share/zeo/runtime-principal-boot-20260910-v2/seat-daemon-transition-preparation-v1/: original.plist -> 8c40ba85ad025caad04ff821a8f9ac76acfc659bd9e4ec4e95f0f226f42016d5 (exact match), candidate.plist -> ab79e9b416fc035477ffbaea177c2195c29479b47a0e2e96ca32a35e185f58b9 (exact match). plutil -lint: both OK. diff of plutil -p on both: exactly one line differs, ProgramArguments[0], old35 path -> new-12d path -- no other field touched. manifest.json's protected_processes (89190/24803/93826) and fleet (31 entries) read and cross-checked against this stream's own SOW-26 s5 birth-time table -- consistent."
    gate: "n/a -- digest and plutil verification only"
  - claim: linux-fleet-rehearsal-evidence-independently-verified-and-correctly-scoped
    state: FINDING
    commit: none
    check: "output.log at .../validation-fleet-rehearsal-v5/local-ci/requests/8ea84935.../output.log independently re-hashed: shasum -a 256 -> 28b9581773ffc2baa328503e8224e34f9b3c661e32c3c6a23dd8da884ea7ceab, exact match; 14051 bytes, exact match. receipt.json: state PASSED, exit_code 0, executor woodpecker-local-colima-zeoci. Log tail confirms TestLiveFleetSurvivesOldToCandidateCoordinatorRestart PASS: FLEET_ALL_MEMBERS_RUNNING count=31 under=old, FLEET_ALL_MEMBERS_SURVIVED_COORDINATOR_DEATH count=31, FLEET_ALL_MEMBERS_SURVIVED_OLD_TO_CANDIDATE_RESTART count=31, FLEET_ENDPOINT_LIST_EMPTY before and after, FLEET_PRINCIPAL_PRESERVATION unchanged=true. This is Go-test behaviour of the coordinator-restart mechanism inside the Linux executor, using its own test binaries (distinct SHA256s from this packet's Darwin artifacts) -- cited as evidence the restart LOGIC preserves fleet custody, explicitly NOT as evidence the Darwin signing or execution has occurred, which it has not."
    gate: "n/a -- evidence re-verification"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD — corrected, still held, not approved

# runtime-principal-definition SOW-28 — packet corrected (supersedes SOW-27; SOW-27's "accepted" is not this chain's last word)

Record-integrity note first, per Master's explicit instruction: SOW-27 recorded
acceptance-in-substance of SOW-26. That has since been returned twice more (the
Linux/Mach-O defect in s4, then the role-file/canary items). SOW-27 stays on the
record, dated, per append-don't-revert. **This revision's status is the current
truth: corrected, still held, not approved.** Nothing below has been executed.

## 1. Withdrawn: SOW-26 s4 (isolated-executor Docker check)

A Darwin arm64 binary cannot run in the Linux `colima-zeoci` containers. No
replacement pre-check is proposed — see s4 below, where binary-execution proof
is folded into the real adoption's own after-check, on the native host, where
architecture is not in question.

## 2. Root's prepared plist artifacts — used directly, digests re-verified this round

| File | SHA256 (independently re-computed) |
|---|---|
| `original.plist` | `8c40ba85ad025caad04ff821a8f9ac76acfc659bd9e4ec4e95f0f226f42016d5` |
| `candidate.plist` | `ab79e9b416fc035477ffbaea177c2195c29479b47a0e2e96ca32a35e185f58b9` |

Both `plutil -lint` OK. `diff` of `plutil -p` on both: **one line**,
`ProgramArguments[0]`: `.../bin/zeo-35b7d99` → `.../bin/zeo-12d48b31`. Nothing
else differs. `manifest.json` (same dir): `protected_processes` names `89190`,
`24803`, `93826`; `fleet` has all 31; `execution`: nothing performed; UUIDs
explicitly `unknown`, not inferred.

## 3. Atomic install — refuse-if-exists, evidence never deleted, not run

```sh
D=/Users/rodbot/.local/share/zeo/runtime-principal-boot-20260910-v2/seat-daemon-transition-preparation-v1
B=~/Library/LaunchAgents/org.zeroemployee.zeo.operating.plist
test -e "$B.pre-12d48b31-backup" && { echo REFUSE >&2; exit 1; }
cp -n "$D/original.plist" "$B.pre-12d48b31-backup"
shasum -a 256 "$B.pre-12d48b31-backup"          # must = 8c40ba85...
launchctl bootout gui/$(id -u)/org.zeroemployee.zeo.operating   # real downtime starts here
test -e "$B.new-12d48b31" && { echo REFUSE >&2; exit 1; }
cp -n "$D/candidate.plist" "$B.new-12d48b31"
shasum -a 256 "$B.new-12d48b31"                 # must = ab79e9b4...
mv "$B.new-12d48b31" "$B"                       # atomic rename, same filesystem
launchctl bootstrap gui/$(id -u) "$B"            # downtime ends here
```
**Recovery (before vs after this step's own mutation — see s6 for the harder
case):** `launchctl bootout ...; cp "$B.pre-12d48b31-backup" "$B"; launchctl
bootstrap ...`. Backup and candidate plist are never deleted — both stay on
disk as the record.

## 4. Service health and source readback — not a launchctl PID alone

- **Launchd-level (real, runnable):** `launchctl list | grep
  org.zeroemployee.zeo.operating` → new PID; `ps -p <pid> -o command` → argv[0]
  must equal `.../bin/zeo-12d48b31`.
- **Process-level source readback (identified, NOT yet CLI-wrapped — named
  honestly rather than invented as a shell command, the exact mistake s1
  corrects):** `internal/service/coordinator.go:294-296` — actor method
  `"status"` returns `{runtime_release_sha, build_identity_available,
  build_identity_modified}` computed once from the live process's own
  `servingBuildIdentity()` at daemon start, not re-derived from the file per
  call. No existing `cmd/zeo` verb maps to this method (`callActor`,
  `cmd/zeo/main.go:375`, takes an arbitrary method but no CLI flag passes
  `"status"` literally). **Gap named for root/Master, not routed around:** a
  one-line CLI wrapper (or a direct `service.Call` against
  `<root>/service/zeo.sock`) is needed before this specific check is runnable
  — the launchd-level check above is sufficient to confirm "started"; this one
  is what would confirm "serving the right commit."

## 5. Partial-launch recovery — canonical lifecycle, never raw kill-pane

`cmd/zeo/terminal_console.go`: `console-status` (L51), `stop`/`recover` (L46),
`cancel-pending` (L41), each takes an exact `--id`. Recovery from a failed
Principal-g1 or Sparring-g6 launch (s7) is: `terminal console-status --id
zeoruntime-principal-g1` (read identity first) → `terminal cancel-pending --id
zeoruntime-principal-g1` or `stop`/`recover` as the readback dictates — never a
guessed tmux pane kill.

## 6. Rollback asymmetry — named, not assumed symmetric

- **Before any new-seat or journal write (s3 alone, s4, s5 read-only):**
  trivially reversible — restore `original.plist` (untouched bytes), bootout/
  bootstrap. No state exists yet that `35` wouldn't already understand.
- **After a new seat launches (s7) and the candidate binary writes anything
  new** (Principal journal, relay/lifecycle state): **rolling back to `35` is
  NOT asserted safe.** No reviewed evidence was found this round of a
  legacy-reader compatibility test proving `zeo-35b7d99` tolerates state a
  `12d48b31`-era write may have introduced. This is the named blind spot, not
  papered over: past that point, "restore the old plist" is a description, not
  a proof of safety, until such evidence exists or is produced.
- **Evidence that DOES exist, correctly scoped:** the Linux fleet rehearsal
  (`output.log`, SHA256 `28b9581773ffc2baa328503e8224e34f9b3c661e32c3c6a23dd8da884ea7ceab`,
  independently re-verified, 14051 bytes, receipt `PASSED` exit 0) proves the
  coordinator-restart *mechanism* preserves all 31 fleet members and an empty
  endpoint list across an old→candidate restart, inside the Linux executor's
  own test binaries. This is evidence for the restart logic, cited as Linux
  test-executor behaviour — **not** evidence of Darwin signing or execution,
  neither of which has occurred.

## 7. New-seat launch — unchanged from SOW-26 s6, sequenced after s3

```
/Users/rodbot/.local/share/zeo/runtime-operating-20260909/bin/zeo-12d48b31 terminal launch \
  --runtime-root /Users/rodbot/.local/share/zeo/runtime-operating-20260909 \
  --spec /Users/rodbot/.local/share/zeo/runtime-operating-20260909/terminal-activation/zeoruntime-principal-g1.spec
/Users/rodbot/.local/share/zeo/runtime-operating-20260909/bin/zeo-12d48b31 terminal launch \
  --runtime-root /Users/rodbot/.local/share/zeo/runtime-operating-20260909 \
  --spec /Users/rodbot/.local/share/zeo/runtime-operating-20260909/terminal-activation/zeoruntime-sparring-g6.spec
```
Sparring line: harness auto-mode classifier refusal (SOW-20) still HELD, named
not attempted.

## 8. Role-file stale prose is documentation, not permission evidence

`roles/BOOT-SPARRING.md:188` instructs `claude --agent <seat>
--permission-mode bypassPermissions`. The actual launch spec
(`zeoruntime-sparring-g6.spec`, `"arguments":["--agent","zeo-sparring"]`)
passes **no permission-mode flag at all** — confirmed by direct read. A freshly
launched Sparring reading its own role file has no way to know its real mode
differs from what the file describes. **Packet requirement, not left to the
seat:** the boot packet for g6 must state this discrepancy explicitly and mark
`roles/BOOT-SPARRING.md:188` stale pending correction. No permission-mode
setting is added anywhere to close the gap — the prose is corrected or flagged,
never made true by adding a flag.

## 9. Native messaging tool — live canary per new seat, not assumed

For each of Principal-g1 and Sparring-g6: immediately after launch, before
either is treated as reachable by a courier, the seat must attempt one real
native-messaging call to a known-good target (its own Master) and the packet
records the concrete result — success, or the exact refusal/error. Presence in
a frontmatter tools list is not this proof; only a call that actually returns
is. **Failure means that seat has no receiver for the native courier
composition**, escalated immediately, not discovered at first real delivery.

## Holds, unchanged

Codesign and Sparring-classifier denials HELD. Nothing in s3-s9 executed. No
permission-mode setting anywhere. 31 consoles + `93826` + `24803` +
`dryrun-principal` untouched. No authority to standby Principal. The signing
and launch decision remains neither this stream's nor Master's.

## Location and commit record

Record + correction only. Local commit, nothing pushed, per RULING-437.
