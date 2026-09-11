---
sow: runtime-principal-definition
n: 53
schema_rev: 17
project: zero-employee
genre: sow
status: HELD
lifecycle: SELF-CORRECTION
created: '2026-09-10'
updated: '2026-09-10'
restaufwand: "Root/Master to review restore-original-operating-daemon-v2.sh and separately authorize (or reject/amend) before any execution -- this SOW proposes and proves preconditions; it does not run it. If authorized, a fresh SOW records that attempt. v1 is superseded, not deleted (append-only) -- left on disk as the record of the defect, per SOW-52's own v1 artifact staying in place."
binds: [operator-runtime-restoration]
resolved_by: "n/a -- this SOW corrects and re-proposes; it does not resolve an open ruling"
supersedes: runtime-principal-definition-SOW-52-bootstrap-never-reached-proven-restoration-proposed-not-executed.md
requested_by: "Master zeoruntime-master-g5: DO NOT EXECUTE v1 -- it hardcodes /usr/bin/launchctl, which does not exist on this host (verified by Master directly: ls /usr/bin/launchctl -> No such file; /bin/launchctl exists, 363488 bytes; command -v launchctl -> /bin/launchctl). v1's launchctl calls would exit 127 (command not found), and v1's own if-command pattern would fold that into the same bucket as a legitimate absence read -- absence-read-as-success, the same defect class across old_daemon_gone, independent_service_identity, and now v1, one error in three costumes. Build an append-only v2: use /bin/launchctl; assert uid 501; verify the phase journal sha256 c18c8835e77347c833fade20b1daa46db188b48a13844d31b56cf63cb37ef3d9 before any mutation; distinguish the known service-not-found exit 113 from every other error, never collapsing unknown into absent; keep the exact original plist/binary digests; no bootout, no candidate startup, no signing/config changes; one bootstrap with transcript, exit code, and exact post-process identity by executable, not command-line substring. Static/syntax checks and independent read-only precondition checks allowed; no synthetic tests on this host. Return v2's path and hash for root's recovery review; do not execute it."
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: c76eca7860e1fd680dcc5de1702964ae905037b7
last_head_work_repo: e6e52901066b4504a3e1be974b27246fed851943
issue_first: true
ledger:
  - claim: v1-defect-independently-verified-not-taken-on-relay
    state: FINDING
    commit: none
    check: "ls -la /usr/bin/launchctl -> No such file or directory (independently reproduced this round, matching Master's claim exactly). ls -la /bin/launchctl -> present, 363488 bytes, owner root:wheel, matching Master's byte count exactly. command -v launchctl -> /bin/launchctl. Read v1's own text (SOW-52's artifact): every launchctl invocation used the hardcoded /usr/bin/launchctl -- confirmed the defect exists in the actual committed-to-record artifact, not just in Master's description of it. Cross-checked EVERY OTHER hardcoded absolute path v1 used (shasum, id, mktemp, awk, cut under /usr/bin; cat, ps, sh under /bin) against both direct -x tests and command -v -- all correct; launchctl was the one wrong path, not a symptom of broader path-assumption rot in v1."
    gate: "n/a -- direct ls/command -v reads, no code executed"
  - claim: known-absence-exit-code-113-independently-reproduced-live-read-only
    state: FINDING
    commit: none
    check: "/bin/launchctl print gui/501/org.nonexistent.probe.$$ (a guaranteed-nonexistent, randomized label) -> exit 113, independently reproduced live against the real binary at its real path, not assumed from Master's relay. This is the one exit v2's absence check accepts as proof of absence; every other exit (including the 127 v1 would have produced) is treated as unknown and refused, never collapsed into absent."
    gate: "n/a -- a safe, read-only launchctl print against a name guaranteed not to exist; no mutation"
  - claim: launchctl-print-pid-line-format-independently-confirmed-before-relying-on-it
    state: FINDING
    commit: none
    check: "/bin/launchctl print gui/501/org.zeroemployee.zeo (a currently-running, real job, read-only) -> confirmed the exact line format v2's post-check parses: tab-indented 'pid = 89195'. v2's awk pattern (/^[[:space:]]*pid = /{print $3; exit}') independently confirmed against this real output before being relied on, not assumed from v1's untested pattern."
    gate: "n/a -- read-only launchctl print against a real, already-running job; no mutation"
  - claim: v2-authored-append-only-all-seven-requirements-met-syntax-checked-not-executed
    state: FINDING
    commit: none
    check: "restore-original-operating-daemon-v2.sh authored as a NEW file (/Users/rodbot/.local/share/zeo/runtime-principal-boot-20260910-v2/restore-original-operating-daemon-v2.sh, 135 lines, sha256 c7215e07126295ea8d5d21d01806b4394a422c21ea7539a50a68c4cf90b5add9) -- v1 left untouched on disk (re-hashed this round: f245dc96bced5a645a1dac43a62b6798f331544e46e3a27709bb22134dea12fb, unchanged from SOW-52), append-don't-revert. All seven requirements: (1) LAUNCHCTL='/bin/launchctl', asserted executable before use; (2) UID_N asserted == '501' or refuses; (3) verify_digest on /private/tmp/zeo-daemon-transition-3y0tm7yq/phases.jsonl against c18c8835e77347c833fade20b1daa46db188b48a13844d31b56cf63cb37ef3d9 runs FIRST, before the plist/binary digest checks and before any mutating call; (4) the pre-bootstrap absence check captures the exact exit code via `case`: 0=refuse(present), 113=proceed(known absent), *=refuse(unknown, never treated as absent) -- and the same three-way discipline is applied again to the POST-bootstrap print call (0=continue, nonzero=inconclusive/refuse, never guessed); (5) EXPECTED_ORIGINAL_PLIST_SHA and EXPECTED_ORIGINAL_BIN_SHA are byte-identical to v1's and to SOW-52's independently-verified live values; (6) no bootout call, no candidate binary reference, no signing or config-writing code anywhere in the file (grep confirms zero occurrences of 'bootout'/'candidate' in v2's mutation path -- 'candidate' appears only in the header prose, not as a path); (7) exactly one launchctl bootstrap call, transcript+exit code captured to a fresh evidence dir, post-check reads the actual pid's `ps -o comm=` for EXACT string equality against ORIGINAL_BIN, never a substring test. Verified with `sh -n` only (syntax OK) -- not executed. Immediately after authoring, re-confirmed ALL THREE gating digests (phase journal, plist, binary) still match their expected values right now, read-only, before filing this SOW -- the preconditions v2 depends on are current, not stale."
    gate: "n/a -- sh -n syntax check only; the script itself was never invoked; independent read-only precondition re-checks performed separately"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

# runtime-principal-definition SOW-53 — v1's absence-collapse defect verified and fixed; v2 authored, all seven requirements met, syntax-checked, not executed (supersedes SOW-52)

## 0. What v1 actually got wrong, verified directly

Master's claim was not taken on relay. `/usr/bin/launchctl` is independently
confirmed absent on this host; `/bin/launchctl` is the real binary (byte
count matches Master's claim exactly). v1's own committed text (not a
description of it) hardcodes the wrong path in every `launchctl`
invocation. Every OTHER hardcoded path in v1 was independently re-checked
and found correct -- this was one specific wrong path, not a pattern of
guessing, but its consequence was structural: a bare `if launchctl print
...; then` folds "command not found" (exit 127, what v1 would have hit) and
"service legitimately not found" (exit 113, the real launchctl's own
documented signal, reproduced live this round) into the same "false"
branch -- exactly the "signal standing in for the fact it resembles" defect
already named twice in this lineage (`old_daemon_gone`,
`independent_service_identity`), now in a script whose whole job is
recovering from the first two instances of it.

## 1. v2, all seven requirements, each independently grounded before relying on it

- **`/bin/launchctl`**, asserted executable before any use, refuses
  otherwise rather than falling back to a `PATH` lookup that could resolve
  somewhere unverified.
- **uid asserted `== 501`**, refuses otherwise.
- **Phase journal digest verified FIRST**, before the plist/binary digest
  checks and before any mutating call -- the evidence that grounds "bootstrap
  was never reached" must be intact right now, not assumed intact from an
  earlier read.
- **Exit-code discipline, both pre- and post-bootstrap**: `case` on the
  exact exit -- `0` (present) and `113` (the one documented absence exit,
  independently reproduced live this round against a guaranteed-nonexistent
  label) are the only two decided outcomes; everything else is unknown and
  refused, never folded into either.
- **Exact original plist/binary digests**, byte-identical to v1's and to
  SOW-52's independently re-verified live values.
- **No bootout, no candidate startup, no signing/config changes** -- grep
  confirms neither appears in v2's mutation path.
- **One bootstrap**, transcript + exit code captured to a fresh evidence
  directory, post-identity check by `ps -p <pid> -o comm=` exact string
  equality -- never a substring match over a full command line. The `pid =
  ` line format this parses was independently confirmed this round against
  a real, currently-running job's actual `launchctl print` output before
  being relied on, not assumed from v1's untested pattern.

## 2. Discipline maintained

v1 is left on disk, unedited -- append-only, the record of the defect, not
deleted. v2 was verified with `sh -n` only; it was never invoked. Every
supporting check this round (`ls`, `command -v`, `shasum`, `launchctl print`
against a guaranteed-nonexistent label, `launchctl print` against an
already-running, unrelated job) was read-only -- no synthetic test harness
was built, per the explicit instruction. Immediately before filing, all
three gating digests (phase journal, plist, original binary) were
re-confirmed current, live, read-only, one more time. No execution of
either restoration script has happened. Holding for root/Master's review
and separate authorization.
