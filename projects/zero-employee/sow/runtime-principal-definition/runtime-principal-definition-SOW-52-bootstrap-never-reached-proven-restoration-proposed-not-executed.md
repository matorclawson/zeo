---
sow: runtime-principal-definition
n: 52
schema_rev: 17
project: zero-employee
genre: sow
status: HELD
lifecycle: DESIGN-MEMO
created: '2026-09-10'
updated: '2026-09-10'
restaufwand: "Root/Master to review and, separately, authorize (or reject/amend) restore-original-operating-daemon-v1.sh before any execution -- this SOW proposes it and proves its preconditions true; it does not run it. If authorized, a fresh SOW records that attempt the same way SOW-51 recorded the v8 attempt. Separately unresolved: the leftover staged candidate binary at bin/zeo-12d48b31 (inert -- the reverted plist does not reference it) is left in place pending root's disposition, not cleaned up unilaterally. The old_daemon_gone() substring-match defect Master flagged is recorded as a known cause, not fixed here -- fixing v8 itself was not asked for and is out of this SOW's scope."
binds: [operator-runtime-restoration]
resolved_by: "n/a -- this SOW proves and proposes; it does not resolve an open ruling"
supersedes: runtime-principal-definition-SOW-51-transition-attempted-fail-closed-abort-daemon-currently-down.md
requested_by: "Master zeoruntime-master-g5, relaying root's independent postfailure observation (transition-root-postfailure-observation-v1.json) and root's own root-cause read of old_daemon_gone()'s substring-match false positive against the live tmux console server's argv. Four requirements: (1) prepare, do not execute, an exact reviewed restoration of the accepted original daemon; (2) prove 4-bootstrap-attempting was never reached, via the durable phases.jsonl; (3) prove current plist and binary identities by digest, not presence; (4) return the recovery proposal and current state promptly. Explicit: do not repeat deployment, do not broaden permission, preserve the phases journal and the original tool event, root determines recovery scope."
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: e8c74798e5d0faa147b32e91484eb367223aad37
last_head_work_repo: e6e52901066b4504a3e1be974b27246fed851943
issue_first: true
ledger:
  - claim: bootstrap-never-reached-proven-from-the-durable-journal-not-source-reading-alone
    state: FINDING
    commit: none
    check: "Located the v8 script's own run_dir independently (tempfile.mkdtemp(prefix='zeo-daemon-transition-'), not the launcher's separate evidence dir) at /private/tmp/zeo-daemon-transition-3y0tm7yq (matched by timestamp and file-count to this round's single attempt, cross-checked against phases.jsonl's own recorded bootout_exit/old_daemon_gone values, which match SOW-51's transcript exactly). Read phases.jsonl directly: shasum -a 256 -> c18c8835e77347c833fade20b1daa46db188b48a13844d31b56cf63cb37ef3d9, 1384 bytes -- exact match, independently reproduced, against root's own transition-v8-actual-phases-v1.jsonl copy and digest as relayed by Master. Full phase sequence present: 0-signing-provenance, 0-preflight(PASSED), 1-backup, 2-stage-executable, 3-plist-swap, 4-bootout-attempting, 4-bootout-failed(bootout_exit=0, old_daemon_gone=false, revert_ok=true). NO 4-bootstrap-attempting entry and nothing after 4-bootout-failed. Cross-checked against the script's own source (candidate-435adc9/scripts/phased-daemon-transition-v8.py:646-668): note('4-bootstrap-attempting', ...) sits at line 674, strictly after the abort() call at line 657/663 inside the bootout-failed branch that fires whenever old_daemon_gone() returns False -- structurally unreachable once that branch is taken, and the durable, fsync'd-before-the-call journal (not the source code alone) is the authoritative proof this abort path is exactly the one that ran."
    gate: "n/a -- direct read of the durable phases.jsonl and the launcher source; no code executed by this stream beyond the one already-recorded SOW-51 attempt"
  - claim: current-plist-and-binary-identities-proven-by-digest
    state: FINDING
    commit: none
    check: "shasum -a 256 /Users/rodbot/Library/LaunchAgents/org.zeroemployee.zeo.operating.plist -> 8c40ba85ad025caad04ff821a8f9ac76acfc659bd9e4ec4e95f0f226f42016d5, exact match to v8's own pinned expected_original_plist_sha (read from Config, line 417). shasum -a 256 .../bin/zeo-35b7d99 -> c26a4b58fd4cd609c355f64199dc9916fee1abfaa72dcd9515b6f3091c558c48, exact match to expected_old_executable_sha (Config line 421) -- the original binary was never touched; v8 aborted before any binary swap. Staged leftover from phase 2, .../bin/zeo-12d48b31, IS present (22161360 bytes), digest 0c904dfc7cd68a12b8316faf1fa9e1e8ebd07d8342544a1444837a4ae59772f7, exact match to expected_signed_output_sha256 (Config line 437, the pinned signed candidate) -- inert, since the current, reverted plist's ProgramArguments reference zeo-35b7d99, not this file. Backup .pre-12d48b31-backup present, matches expected_original_plist_sha. launchctl print gui/501/org.zeroemployee.zeo.operating: 'Could not find service ... in domain for user gui: 501' -- confirmed absent, not merely stopped, independently re-checked this round after Master's relay. ps aux (full, unfiltered) shows no daemon-run process for runtime-operating-20260909's operating daemon; only a tmux terminal child process (pid 93825) carries the string zeo-35b7d99 in its own argv -- this is independently confirmed to be the exact false-positive source Master named: its own executable is tmux-d2c8cff1aeba41d4, not zeo-35b7d99, and old_daemon_gone()'s substring match over the whole command line (not the executable alone) is what read this as the old daemon still present."
    gate: "n/a -- direct shasum/launchctl/ps reads against live state"
  - claim: restoration-proposal-authored-syntax-checked-not-executed
    state: FINDING
    commit: none
    check: "Authored restore-original-operating-daemon-v1.sh (/Users/rodbot/.local/share/zeo/runtime-principal-boot-20260910-v2/restore-original-operating-daemon-v1.sh, 88 lines, sha256 f245dc96bced5a645a1dac43a62b6798f331544e46e3a27709bb22134dea12fb). Deliberately narrow: does NOT stage a binary, does NOT swap the plist, does NOT call bootout -- it re-pins and re-verifies the plist and binary digests proven above, refuses if the service is unexpectedly already registered (refuses to act on a changed situation blind), calls only `launchctl bootstrap` against the already-original, already-verified plist, then does an independent post-check reading the actual serving PID's executable via `ps -p <pid> -o comm=` for EXACT equality against the pinned original binary path -- never a substring match over the full command line, deliberately avoiding the exact false-positive class Master named in old_daemon_gone(). Captures a transcript and exit code to a fresh evidence directory, same pattern as the v8 launcher. Verified with `sh -n` (syntax OK) only -- NOT executed, per explicit instruction to prepare and not execute. Root/Master review and separate authorization required before any run."
    gate: "n/a -- authored and syntax-checked only; sh -n, never invoked"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

# runtime-principal-definition SOW-52 — bootstrap proven never reached from the durable journal; current plist/binary identities proven by digest; a narrowly-scoped restoration proposed, not executed (supersedes SOW-51)

## 1. Requirement 2: bootstrap was never reached

`/private/tmp/zeo-daemon-transition-3y0tm7yq/phases.jsonl` (the v8 script's
own `run_dir`, distinct from the launcher's separate evidence directory)
read directly this round: digest and byte count match root's own copy
exactly. The recorded phase sequence ends at `4-bootout-failed`
(`bootout_exit=0, old_daemon_gone=false, revert_ok=true`); there is no
`4-bootstrap-attempting` entry. Per RULING-440 Amendment 2's own
design -- persist intent before effect, fsync'd immediately, not buffered to
success -- this durable record is the thing that actually answers the
question, not source-code reasoning alone (though the source at
`phased-daemon-transition-v8.py:646-674` independently corroborates: the
`note("4-bootstrap-attempting", ...)` call sits strictly after the
`abort()` inside the exact branch this run's journal shows was taken).

## 2. Requirement 3: current identities proven by digest

Live plist digest, original binary digest, staged-leftover-binary digest,
and backup-file digest all independently re-hashed this round and matched
against the values pinned in v8's own `Config` (read from source, not
assumed) -- see the ledger above for exact values. `launchctl print` and a
full, unfiltered `ps aux` both independently confirm the operating job is
absent from launchd and no process is serving it. The one live process that
carries `zeo-35b7d99` in its command line is the tmux console server (pid
93825, executable `tmux-d2c8cff1aeba41d4`) -- independently confirmed this
round as exactly the false-positive source Master named: its argv mentions
the old daemon, but its executable does not match it.

## 3. Requirement 1: the restoration proposal, prepared, not executed

`restore-original-operating-daemon-v1.sh` is authored and syntax-checked
only (`sh -n`, not invoked). It is deliberately the minimal remaining step,
not a redeployment: the plist is already the verified original, the
original binary was never touched, so this script re-pins both digests,
refuses if the service is unexpectedly already present, and calls only
`launchctl bootstrap` against the already-correct plist -- no bootout, no
plist swap, no binary staging. Its post-check reads the actual PID's
executable via `ps -p <pid> -o comm=` for exact equality, never a substring
match, specifically to not repeat the class of defect Master flagged in
`old_daemon_gone()`.

## 4. Left open, named rather than acted on

The leftover staged binary at `bin/zeo-12d48b31` (phase 2's artifact) is
inert against the current, reverted plist and is left in place pending
root's disposition -- not cleaned up unilaterally. `old_daemon_gone()`'s
own substring-match defect is recorded as a known, now-grounded root cause;
fixing v8 itself was not asked for and is not attempted here. No execution
of the restoration script has happened or will happen without separate,
explicit authorization -- this SOW proposes and proves preconditions; it
does not act.
