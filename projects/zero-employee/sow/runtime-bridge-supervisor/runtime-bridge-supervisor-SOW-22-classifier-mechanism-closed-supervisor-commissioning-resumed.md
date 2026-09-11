---
sow: runtime-bridge-supervisor
rev: v
n: 22
schema_rev: 17
project: zero-employee
genre: sow
seat: AGENT
incarnation: b51edebb
resume_cost: 0
created: '2026-09-10'
updated: '2026-09-10'
supersedes: 21
status: HELD
lifecycle: DESIGN-MEMO
issue_first: true
requested_by: "Master (PID 93826): two messages. First, root's pristine isolated review v3 at work_repo a2a3fb58faba6f7580dabea8653abec3db9fc62f (request 85fdd59d, completed 18:34:25.381472Z, 34803-byte log SHA256 34e7c58447c86387a9eb1a2e90a3b28d2f2282ab5d56e53ea3f5640a4d303696) passed all fifteen courier cases with the race detector, declaring the classifier mechanism layer CLOSED and instructing PROCEED without waiting for another repetition. Second, in the same message: continue supervisor commissioning work through owned review, do everything except pin ProgramArguments, which still binds to the wired CLI's gate-passed shape -- a commit that does not yet exist"
binds: []
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: 340adc9fa725dd9ca26fa1eb018e55efe95c928b
last_head_work_repo: e58b368119b09e3165002227c77bfd7f9ade6110
open_questions:
  - id: q14-ruling444-declaration-home
    status: OPEN
    text: "Carried unchanged since SOW-17. No new information this rev."
  - id: q20-install-uninstall-scripts-not-yet-proven
    status: OPEN
    text: "bridgewatch-install-v1.sh and bridgewatch-uninstall-v1.sh (work_repo e58b368) are authored and bash -n clean, but neither has been run anywhere, by anyone, this rev -- not by this stream (standing prohibition on candidate-behaviour host execution, and the charter's own never-self-installed rule), not yet by root's CI (these are host-launchd-mutating scripts, not obviously isolable the way the pin/provision scripts' own synthetic self-tests were), not by the operator. Whether root's CI can exercise these at all (e.g. against a disposable throwaway label in an isolated guest) or whether proof is necessarily an operator dry-run is itself undecided and not this stream's call alone."
  - id: q21-programarguments-and-environmentvariables-still-blocked
    status: OPEN
    text: "Two separate blockers, both still open, neither touched this rev. (a) ProgramArguments: work_repo 0acff54 (RULING-442 Amendment 1, wiring Courier/NativeTargets into bridgeWatchCommand) is the newest CLI-shape candidate but is NOT confirmed gate-passed -- runtime-unattended-bridge SOW-27's own done_when states root's isolated CI has not yet run green against that exact head, and SOW-28 in the same stream is status RULING-REQUESTED, open. Per Master's own explicit line, ProgramArguments is pinned only once a gate-passed commit exists; it does not yet. (b) EnvironmentVariables: the v5 plist's own header still carries the ZEO_RELAY_ROOT/--relay-root precedence tension as HELD, not fixed, pending a single explicit root contract from Master to the bridge owner. SOW-14 (this stream's own chain) states that contract was later settled (--relay-root plus --managed-relay-root, proven on work_repo 746f8fe) -- but this rev does not act on that unilaterally: whether SOW-14's settlement is the SAME resolution v5's header was waiting for, and whether it is now safe to drop the ZEO_RELAY_ROOT env var and add --managed-relay-root, is a design question for a future rev's proposal, not applied here without Master's explicit confirmation that both blockers point at the same closed question."
ledger:
  - claim: nativecourier-classifier-mechanism-layer-closed
    state: FINDING
    commit: "none -- a verified observation of root's own review, not a code landing by this stream this rev; the code itself landed across work_repo 017baec, 61c86ee, 294a13a, a2a3fb5 (SOW-18 through SOW-21)"
    check: "none -- root's pristine isolated review v3, request 85fdd59d, completed 18:34:25.381472Z, 34803-byte log SHA256 34e7c58447c86387a9eb1a2e90a3b28d2f2282ab5d56e53ea3f5640a4d303696, run against work_repo a2a3fb58faba6f7580dabea8653abec3db9fc62f with the race detector, reported passing on: the actual capture replay, every unchanged v1 counterexample, negative metadata and both projections, explicit tool is_error, conflicting msg_id, malformed receipt content, and contradictory duplicate hook/tool records in both arrival orders. This stream did not run that review; it is recorded here as relayed and read by Master, not independently re-verified by this stream against the raw log."
  - claim: supervisor-install-uninstall-scripts-authored
    state: SHIPPED
    commit: work_repo e58b368
    check: "bash -n against both scripts (parse-only static check, no execution) exits 0; chmod +x set, matching every other script in ops/bridge-watch-supervisor/. Neither script was executed -- not against a real plist, not against a disposable/throwaway label, nowhere. bridgewatch-install-v1.sh refuses outright (exit 1, no launchd call attempted) if the named plist still carries its own CANDIDATE, NOT INSTALLED header, or if the target label is already loaded in gui/<uid>; on a real run it would read back launchctl print after bootstrap rather than trusting bootstrap's own exit code alone (unverified by execution this rev -- open_questions#q20). bridgewatch-uninstall-v1.sh boots out the specific label (never a pattern-based kill) and removes the installed plist, then reads back both the launchd registration's absence and the file's own absence before declaring success (also unverified by execution this rev)."
    gate: "none -- static parse-check only, matching the standing no-live-execution instruction; behavioral proof is either root's isolated CI (if these can be isolated at all -- open_questions#q20) or an operator dry-run, neither of which is this stream"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

# runtime-bridge-supervisor SOW-22 — classifier mechanism layer closed, supervisor commissioning resumed

## 0 — Identity handshake

**Stream:** `runtime-bridge-supervisor` · **SOW:** this file, `n: 22`, supersedes `n: 21`.
Two scopes this rev: recording the close of the `internal/nativecourier` classifier work
(`SOW-17` through `SOW-21`), and resuming this stream's original, older scope — the
`zeo bridge watch` launchd supervisor commissioning, dormant since roughly `SOW-14` behind
the CLI's own version-skew.

## 1 — The classifier is closed at the mechanism layer

Root's pristine isolated review v3 (request `85fdd59d…`, `34e7c58447c86387a9eb1a2e90a3b28d2f2282ab5d56e53ea3f5640a4d303696`)
ran the full plus expanded harness — fifteen cases, **with the race detector** — against
work_repo `a2a3fb58faba6f7580dabea8653abec3db9fc62f` (`SOW-21`'s own commit) and reported all
fifteen passing: the actual capture replay, every original v1 counterexample, the last
remaining v1 failure (negative metadata, both projections), explicit `is_error`, conflicting
`msg_id`, malformed receipt content, and the contradictory-duplicate cases in **both arrival
orders**. Master's own words: *"Both arrival orders passing is the proof that matters... `AMBIGUOUS`
on conflict is now a property of the code, not an intention in a comment."* Recorded as a
`FINDING` rather than re-claimed as `SHIPPED` this rev, since the landing commits are
`SOW-18` through `SOW-21`'s own, not new work this rev — this rev's contribution is the
record that root's own review closed the question those revs opened.

## 2 — Resuming supervisor commissioning, scoped around the one line that hasn't moved

Master's instruction: *"Do everything else — and pin the flag set only when that commit
exists."* Research this rev confirmed the shape of what "everything else" actually is. Five
plist revisions and a proven pin/provision toolchain already exist in
`ops/bridge-watch-supervisor/` from `SOW-1` through `SOW-14`; what did **not** exist yet was
any installation or removal tooling at all — the original charter's own DoD ("installed only
after byte-review clearance, never self-installed") implies a real install act eventually
happens, by the operator, and nothing in this stream's prior work built the script that act
would run.

`bridgewatch-install-v1.sh` and `bridgewatch-uninstall-v1.sh` (work_repo `e58b368`) fill
exactly that gap, and touch **neither** `ProgramArguments` nor `EnvironmentVariables` in the
v5 plist — both remain byte-identical, still explicitly held per that file's own header.
Install refuses outright if the named plist still carries its own `CANDIDATE, NOT INSTALLED`
marker, or if the label is already loaded (competing-watcher refusal extended to the
supervisor layer itself, alongside the bridge's own dispatch-fence lock one layer down), and
reads back the real `launchctl print` state after `bootstrap` rather than trusting a zero
exit code alone. Uninstall performs a real `bootout` of the specific label — never a
pattern-matched `pkill`, never a bare `kill -9` against a guessed PID — then removes the
installed plist so `RunAtLoad` cannot resurrect it across a reboot or logout/login cycle, and
reads back both the launchd state and the file's own absence before declaring success. This
is the install-side half of the original charter's sixth acceptance truth, precise
logout/reboot capability.

## 3 — What is still blocked, and why, precisely

Two separate blockers, not one, both still open (`open_questions#q21`):

- **`ProgramArguments`** waits on a **gate-passed** CLI commit. `work_repo 0acff54`
  (`RULING-442` Amendment 1, wiring `Courier`/`NativeTargets` into `bridgeWatchCommand`) is
  the newest candidate shape, but `runtime-unattended-bridge` `SOW-27`'s own `done_when`
  states root's isolated CI has not run green against that exact head yet, and `SOW-28` in
  that same stream is `status: RULING-REQUESTED`, still open. Per Master's own explicit line,
  this stream pins nothing until that gate result exists — it does not exist yet.
- **`EnvironmentVariables`** waits on confirmation that this stream's own `SOW-14`
  settlement (`--relay-root` plus `--managed-relay-root`, proven on `work_repo 746f8fe`) is
  the SAME resolution the v5 plist's header names as still-held (the `ZEO_RELAY_ROOT` /
  `--relay-root` precedence tension). This rev does not assume the two are the same question
  and act on it unilaterally — that determination, and the resulting v6 plist edit, are held
  for a future rev's explicit proposal and Master's confirmation.

## 4 — Neither script executed, anywhere, by anyone, this rev

Both new scripts are unexercised. `bash -n` (parse-only) is clean on both; nothing was run —
no `launchctl bootstrap`, no `launchctl bootout`, no real or disposable plist was installed
or removed. Whether these can be proven by root's isolated CI at all (a real launchd mutation
is a different class of "isolated" than a synthetic self-test touching only dummy files, the
shape the pin/provision scripts' own proofs used) or whether proof here is necessarily an
operator dry-run is itself an open design question, not decided unilaterally by this stream
(`open_questions#q20`).

## 5 — Resume pointer

Holding. Next candidates for "everything else" not yet started: a status/health-check script
(observability for acceptance truth #1, unattended receive — is the watcher alive, when did
it last poll) and the v6 plist proposal for `open_questions#q21`(b) once this stream can state
plainly that `SOW-14`'s settlement and v5's held question are the same one. `ProgramArguments`
is pinned the moment, and only the moment, a gate-passed CLI commit exists — watched for, not
guessed at. The work_repo commit this rev (`e58b368`) touched exactly the two intended paths
and nothing else, verified by `git diff --cached --name-only` before the commit and
`git status --short` after; `git commit -F <file> -- <path>` used throughout.
