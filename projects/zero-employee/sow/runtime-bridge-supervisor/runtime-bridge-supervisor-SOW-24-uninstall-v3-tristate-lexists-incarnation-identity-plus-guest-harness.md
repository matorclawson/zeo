---
sow: runtime-bridge-supervisor
rev: x
n: 24
schema_rev: 17
project: zero-employee
genre: sow
seat: AGENT
incarnation: 92e53d00
resume_cost: 0
created: '2026-09-10'
updated: '2026-09-10'
supersedes: 23
status: HELD
lifecycle: SELF-CORRECTION
issue_first: true
requested_by: "Master (PID 93826), two messages. First, a static re-read of v2 retracting the prior in-shape acceptance for uninstall specifically: unknown still collapsed to absence, -f still used for both removal and DEST_GONE so a dangling symlink false-passed, and the compound failure where an unreadable initial status left PREV_PID/PREV_COMM empty so both secondaries defaulted clear. Second, root's own execution of both v2 counterexamples (request 670b0b1c, 6639-byte log SHA256 8d477329f8d12943136b5bb0c2e1845580b80bd259033ba95749ec422ab5a960) confirming both by running them: Operation not permitted returned exit 0 CONFIRMED ABSENT, and a dangling-symlink destination remained on disk while also reported CONFIRMED ABSENT. Required: real tri-state status parsing (present/absent/unknown, unknown never collapsing to absent), lstat/lexists rather than -f, and PID+birth identity for the specific captured incarnation with explicit handling of unrelated processes sharing the same executable -- plus adopting root's own guest-only substitution-testing technique for this stream's own proof"
binds: []
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: 9bde49b567b873114d54d3d988c3ab3a6b18bb94
last_head_work_repo: fed49cf655be4eb11769211a8264b78a4462e627
open_questions:
  - id: q14-ruling444-declaration-home
    status: OPEN
    text: "Carried unchanged since SOW-17. No new information this rev."
  - id: q20-scripts-not-yet-proven-by-real-launchd
    status: OPEN
    text: "v3's own control flow is now exercised by a guest-only harness (work_repo fed49cf) proving the branch logic against fabricated tri-state/lexists/incarnation scenarios, including two real throwaway processes -- but nothing in this rev touches a real launchd domain, a real HOME, or a real installed plist. Whether root's isolated CI runs the guest harness as-is, or whether final proof against real launchd is necessarily a separate, later, authorized-agent act, remains open and is not this stream's call alone."
  - id: q22-v7-v8-attribution-corrected
    status: RESOLVED
    text: "SOW-23 named this file as derived from phased-daemon-transition-v7.py. Master's own reply confirmed by reading (not asserted): the four defects root executed against v7 are entirely inside verify_signed_binary and the record-presence branch of Phase 0; the specific primitives this stream's scripts reuse (exclusive_copy, old_daemon_gone's dual-signal absence check, read_pid_fields's birth-normalization pattern) are byte-identical between v7 and v8, confirmed this rev via a direct function-body diff (see ledger). v8 now supersedes v7; this rev's own header on bridgewatch-uninstall-v3.sh names v8 as the live reference, per Master's own instruction that 'reused from v7' would be ambiguous to a later reader once v8 is the version actually live."
ledger:
  - claim: v7-v8-separation-confirmed-by-reading-not-asserted
    state: FINDING
    commit: "none -- a recon finding, not a code landing (the code landing is the next two claims)"
    check: "diff scripts/phased-daemon-transition-v7.py scripts/phased-daemon-transition-v8.py, and a separate per-function body diff isolating exactly exclusive_copy, old_daemon_gone, and independent_service_identity from each file (extracted via an awk range between each function's own def line and the next top-level def), both run live this session. The full-file diff (268 lines) is entirely scoped to the v7-vs-v8 header prose and verify_signed_binary's own body (subprocess exit codes now checked explicitly before output is examined, every parsed field required non-empty, the record-presence branch now runs independent verification unconditionally). The three per-function diffs each report IDENTICAL, live this session -- none of the three primitives this stream's scripts reuse were touched by the v7->v8 fix, confirmed by reading the bytes, not by trusting Master's own relayed claim about them without checking (open_questions#q22)."
    gate: "none -- a read-only diff against two already-committed files; no code executed"
  - claim: uninstall-v3-tristate-lexists-incarnation-identity
    state: SHIPPED
    commit: work_repo fed49cf
    check: "bash -n (parse-only) exits 0. Absence-vs-unknown: check_registration() now returns exactly one of present/absent/unknown, classifying only launchctl print's own documented not-found stderr text (Could not find service) as absent; anything else, including Operation not permitted, is unknown, and an unknown status aborts the script immediately (exit 1), both before bootout and after -- verified by direct read of the control flow, not by the function's own name. Compound failure closed structurally: PREV_PID is only ever set inside the INITIAL_STATUS==present branch, which is only reached once INITIAL_STATUS==unknown has already aborted the script, so an unreadable initial status can no longer silently leave the incarnation-capture variables empty and default every later check clear. lexists over -f: destination removal is now unconditional (rm -f, which removes a symlink without following it and is a safe no-op on a genuinely absent path), and DEST_GONE is computed via [[ -L \"$p\" || -e \"$p\" ]] -- true for a real file/dir or ANY symlink including a dangling one, never silently reading a dangling link as nothing. Incarnation identity: PREV_PID and PREV_BIRTH (ps -p PID -o lstart=, whitespace-normalized) are captured together before bootout; the after-check requires the SAME pid to be either not running at all, or running with a DIFFERENT birth (pid reuse by an unrelated process, correctly read as the captured incarnation being gone) -- never a name or executable-path match, which root named directly as neither birth identity nor incarnation-specific and which the prior ps|grep design used."
    gate: "none -- static parse-only check; behavioral proof is the guest harness below, and ultimately root's own isolated CI"
  - claim: guest-only-harness-adopts-roots-own-substitution-technique
    state: SHIPPED
    commit: work_repo fed49cf
    check: "bash -n exits 0 on the harness itself and on the embedded launchctl stub extracted and checked standalone. The harness builds a guest copy of v3.sh with sed, substituting ONLY the LAUNCHCTL and PLIST_DEST assignment lines, then asserts via diff -- checked live this session against the real committed files, not assumed -- that exactly those two lines differ and nothing else, so the branch conditions under test are proven byte-identical to production rather than approximated. Four scenarios exercise v3's real control flow against a fake launchctl stub plus, for two of them, a REAL throwaway `sleep` process as the captured incarnation (not a mock): (A) Operation not permitted must classify unknown and fail closed, reproducing root's own first executed counterexample directly; (B) a dangling symlink destination with the label never loaded must be actually removed from disk (checked by this harness's own lexists read after the run, not assumed) and only then reported CONFIRMED ABSENT, reproducing root's second executed counterexample directly; (C) a real fixture process, captured by pid+birth before bootout and genuinely terminated by the stub itself synchronously before its own absent response returns, must be CONFIRMED ABSENT; (D) the same real fixture process, left genuinely alive with the same birth while registration alone reports absent, must fail closed rather than trust registration alone -- the direct proof of the incarnation-identity requirement, independent of the registration signal. Two real bugs were caught and fixed in this harness's own first draft before commit: an assertion checking for 2 changed lines when diff's own default format actually produces 4 lines (2 changed-line pairs) for 2 real changes, caught by running the actual diff command and counting live this session; and a stub call-count transition point that assumed v3.sh reads launchctl print once before bootout, when tracing v3.sh's own actual source shows it reads twice (once inside check_registration, once more to extract PREV_PID) before ever calling bootout -- both caught by reading the real command sequence and the real diff output directly, not by assumption, before this commit."
    gate: "none -- static checks and read-only diff/behavior tracing of the harness's own construction; the harness ITSELF was not executed by this stream -- authored for root's isolated CI, matching the standing no-live-execution instruction"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

# runtime-bridge-supervisor SOW-24 — uninstall v3: tri-state, lexists, incarnation identity, plus a guest-only harness

## 0 — Identity handshake

**Stream:** `runtime-bridge-supervisor` · **SOW:** this file, `n: 24`, supersedes `n: 23`.
Same scope: supervisor commissioning. `SOW-23`'s uninstall v2 is superseded a second time;
`v1` and `v2` both retained unedited per the append-only convention.

## 1 — The retraction, and why it landed correctly

Master's own message named the exact mechanism: *"I accepted your report instead of reading
the bytes... I have spent this session telling three seats not to accept a claim because it
is well-argued, and I did exactly that."* Root then executed both v2 counterexamples and
confirmed them directly — `Operation not permitted` returning `exit 0 CONFIRMED ABSENT`, and
a dangling symlink destination staying on disk while also reported `CONFIRMED ABSENT`. Both
were real, live in the committed v2 control flow, regardless of what that file's own header
comments claimed. This rev is graded against the control flow of `v3` below, not against this
document.

## 2 — The `v7`/`v8` attribution, confirmed by reading rather than trusted from a relay

Master's own reply to this stream's carried-forward open question named the exact separation:
the four defects root executed against `v7` are entirely inside `verify_signed_binary` and the
record-presence branch of Phase 0 — never the primitives this stream's own scripts reuse. This
stream did not simply accept that as relayed; it diffed both files directly this session, and
separately isolated `exclusive_copy`, `old_daemon_gone`, and `independent_service_identity` as
standalone function-body diffs. All three report **IDENTICAL**. `bridgewatch-uninstall-v3.sh`'s
own header now names `v8`, not `v7`, as the live reference, since `v8` supersedes `v7` and a
future reader should not have to resolve which version "reused from v7" meant
(`open_questions#q22`, now `RESOLVED`).

## 3 — The three fixes, each graded by control flow, not by comment

- **Tri-state, never binary.** `check_registration()` returns exactly one of
  `present`/`absent`/`unknown`. Only `launchctl print`'s own documented not-found stderr text
  (`Could not find service`) is classified `absent`; anything else — `Operation not permitted`,
  a permission error, an RPC failure, a version-skewed message this script does not recognize
  — is `unknown`, and `unknown` aborts the script immediately, both before `bootout` and after.
- **`lexists`, never `-f`.** Destination removal is now unconditional (`rm -f`, which never
  follows a symlink and is a safe no-op on a genuinely absent path), and `DEST_GONE` is computed
  via `[[ -L "$p" || -e "$p" ]]` — true for a real file/dir or any symlink, dangling or not.
- **Pid + birth identity, never a name match.** The captured incarnation's own pid and birth
  timestamp (`ps -p PID -o lstart=`, normalized, reusing `phased-daemon-transition-v8.py`'s own
  pattern directly) are what the after-check compares — never an executable-name `ps | grep`,
  which root named directly as counting every unrelated process running the same binary.

**The compound failure is closed structurally, not by a second check bolted on.** `PREV_PID` can
now only ever be set inside the branch reached after `INITIAL_STATUS` has already been confirmed
`present` — and an `unknown` initial status aborts the script three lines earlier, before that
branch is ever reached. The secondaries can no longer default-clear on an unreadable primary
read, because the script no longer proceeds past an unreadable primary read at all.

## 4 — The guest-only harness, root's own technique adopted directly

*"That is how you test production control flow without running production... Your own tests
for this repair should be built the same way."* `bridgewatch-uninstall-v3-guest-harness-test.sh`
builds a guest copy of `v3.sh` via `sed`, substituting **only** the `LAUNCHCTL` and `PLIST_DEST`
assignment lines, then asserts — via a `diff` checked live this session against the real
committed files — that exactly those two lines differ and nothing else. Four scenarios exercise
the real control flow this proves untouched: `Operation not permitted` (root's counterexample 1,
reproduced directly), a dangling-symlink destination that must be actually removed and only then
reported absent (root's counterexample 2, reproduced directly), a real throwaway `sleep` process
genuinely terminated and confirmed gone, and the same real process left genuinely alive while
registration alone claims absence — the direct, isolated proof of the incarnation-identity
requirement.

**Two real bugs were caught in this harness's own first draft, before either was committed.** An
assertion expected `diff`'s changed-line count to equal `2` for two real changes; `diff`'s
default format prints one `<` and one `>` line per changed line, so the true count is `4` —
caught by running the actual command and counting, not by assuming the arithmetic. A stub
call-count transition assumed `v3.sh` reads `launchctl print` once before `bootout`; tracing the
real source shows it reads **twice** (once inside `check_registration`, once more to extract
`PREV_PID`) before `bootout` is ever called — caught by reading the actual command sequence, not
by assumption. Both are named here rather than smoothed over, matching this session's own
standing discipline.

## 5 — What is authored, and what remains for root

`bash -n` is clean on `v3.sh`, on the harness, and on the harness's own embedded stub extracted
standalone. The harness's own construction (its `sed` substitution, its `diff`-based assertion)
was verified this session via direct, read-only command execution against the real files — never
against candidate launchd behavior. **The harness itself was not executed by this stream.**
Whether root's isolated CI can run it as-is, given it spawns two real, throwaway, harmless
`sleep` processes as pid+birth fixtures but touches no real launchd domain and no real `HOME`, is
noted but not decided here (`open_questions#q20`, carried and sharpened from `SOW-23`).

## 6 — Resume pointer

Holding. `ProgramArguments`/`EnvironmentVariables` remain untouched (`SOW-22`'s `open_questions#q21`,
unaffected by this rev). The work_repo commit this rev (`fed49cf`) touched exactly the two
intended new paths and nothing else, verified by `git diff --cached --name-only` before the
commit and `git status --short` after. `git commit -F <file> -- <path>` used throughout.
