---
sow: runtime-native-worker
n: 2
schema_rev: 17
project: zero-employee
genre: sow
status: HELD
lifecycle: HANDOVER
created: '2026-09-09'
updated: '2026-09-09'
supersedes: runtime-native-worker-SOW-01-native-macos-tart-ci-adapter.md
restaufwand: 8
binds: [operator-runtime-restoration]
requested_by: "Master zeoruntime-master-g5 directive, applying RULING-433 and RULING-434 to this stream's own work at commit 1eb7f11"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: 15c58f41713001f7c99080eb26f4626807d9525a
last_head_work_repo: 2b9e2a706418b5a37a46e010967de9db9a1b7063
issue_first: true
ledger:
  - claim: root-controller-custody-and-gui-domain-drop-designed-and-partially-proven
    state: FINDING
    commit: 2b9e2a7
    check: "go test -run 'TestGuestIsolationCheck|TestGuestPrivilegeGuardRefusesUnsafeBuildUsers|TestGuestProcessBarrierIsValidPOSIXShell' -v ./internal/nativeci/... → PASS for every branch reachable without a real second, GUI-enabled, sudo-less guest account (admin/root refused exit 96, nonexistent account refused exit 95 via the real `id` binary, the mount fail-closed and SSH_AUTH_SOCK sanitization proofs from SOW-01 still pass, and the process barrier's shell text is syntactically valid POSIX). NOT exercised: the uid-collision check, the escalation-refused check, the launchctl-asuser+su landing check, the tool-accessibility check and a REAL kill of a backgrounded process under a real distinct uid — all need the zeobuild account RULING-434 mandates, which does not exist in this seat and must not be fabricated here"
    gate: "scoped go test ./internal/nativeci/... (not full make verify in this seat; not a live guest)"
  - claim: os-version-sentinel-deleted-guestosversion-sourced-from-seal
    state: SHIPPED
    commit: 2b9e2a7
    check: "grep -n 'os_version' internal/nativeci/*.go → zero hits outside historical comments explaining the deletion; grep -n 'SealedGuestOSVersion' internal/nativeci/model.go → required, osVersionPattern-validated Plan field; go test -run TestNativeCIGuestOSVersionSourcedFromSealNotExecution -v ./internal/nativeci/... → written, blocked only by the pre-existing git fixture fence (SOW-01 s5), not a new defect"
    gate: "grep-verified structural removal + go build"
  - claim: force-retire-and-unresolved-vm-bound-r3
    state: SHIPPED
    commit: 2b9e2a7
    check: "go build ./internal/nativeci/... ./cmd/zeo/... clean; grep -n 'func (s Store) ForceRetire' internal/nativeci/retirement.go and 'case \"force-retire\"' cmd/zeo/ci_native.go → both present, additive, never touching Retire's own terminal-receipt-gated path; grep -n 'maxUnresolvedNativeVMs' internal/nativeci/*.go → Store.run refuses new admission at the bound. No behavioral test of the admission gate itself was written this round (restaufwand) - the check above is presence-plus-structure, not a running proof of the bound firing under load"
    gate: "go build (structural; behavioral proof is restaufwand)"
  - claim: base-ref-derived-not-hardcoded-r4
    state: SHIPPED
    commit: 2b9e2a7
    check: "grep -n 'refs/remotes/origin/\" + r.BaseRef' internal/nativeci/runner.go → present, no hardcoded \"main\" remains in workflow(); Request.BaseRef is part of Request.Key() (part of the request's own identity, not display metadata); cmd/zeo/ci_native.go's prepare case takes --base-ref (default \"main\", overridable for profrod-site-shaped repos on master)"
    gate: "grep-verified + go build"
  - claim: v2-bootstrap-anchors-tart-on-the-ruled-archive-digest-blocker-3
    state: SHIPPED
    commit: 2b9e2a7
    check: "sh scripts/bootstrap-native-worker-v2.sh <root> <tart> <woodpecker-darwin> <go-archive>, run TWICE against the real pinned artifacts on this host, both exit 0, byte-identical JSON both times; grep -n 'c72a8ab8d78a6498a1e42688b1a1ec6c512ce46ca35a3a3be130c3de1440c7e8' scripts/bootstrap-native-worker-v2.sh → present as the archive-stage pin (RULING-429 s4.1's own approved value, absent from v1 entirely); v1 left untouched on disk (append-don't-revert, RULING-433 s8's own instruction)"
    gate: "direct script run against real pinned host artifacts, twice (not make verify)"
  - claim: false-comments-corrected-ruling433-s5.5
    state: SHIPPED
    commit: 2b9e2a7
    check: "grep -n 'outside anything a candidate could touch\\|outside the job.s own' internal/nativeci/*.go → zero hits; the surviving comments state the ACTUAL mechanism (controller identity writes after the barrier confirms build-user processes are dead), not a path-convention claim"
    gate: "grep-verified"
---

# SOW-02 — Applying RULING-433 and RULING-434 to the native adapter: root-controller custody, GUI-domain build identity

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** HELD (lifecycle: HANDOVER)

**Supersedes** `runtime-native-worker-SOW-01-native-macos-tart-ci-adapter.md` in this
same chain (append-only: SOW-01 is not edited, its own final state stands as the
record of what this rev builds on). Binds `operator-runtime-restoration` per §0.

## 0 — What arrived and what this rev answers

Two rulings landed while SOW-01 was in flight, both read in full from the object
store at Master's instruction (never from the routing message alone):

- **RULING-433** (`org@0b5bead4`) — approves `zeobuild` as a distinct, non-admin,
  no-sudo guest identity; requires the outcome sentinel move to CONTROLLER
  custody, not a same-uid path convention; requires a process-termination
  BARRIER before any outcome readback; deletes the `os_version` sentinel
  entirely (the OS is sourced from the seal, observed once before any candidate
  code ever ran); and finds Blocker 3 — this stream's own
  `bootstrap-native-worker-v1.sh` pinned Tart against a value that appears in NO
  ruling, while RULING-429 §4.1's actual approved archive digest appears nowhere
  in the commit.
- **RULING-434** (`org@6741cd05`) — amends RULING-433 with a fact neither this
  stream nor Master's first pass knew: the required native gate
  (`make go-unit1-gate-macos`) binds a **launchd GUI domain** keyed on
  `os.Getuid()` of whoever runs it (`internal/service/launchd/launchd.go:60,63`).
  A `zeobuild` created non-logged-in has no GUI domain and the gate cannot run at
  all. Ruled: `zeobuild` is a FRESH account with its own real GUI login, the
  controller is the guest's ROOT RPC daemon, and candidate commands land inside
  `zeobuild`'s domain via `launchctl asuser <uid>` composed with a drop to
  `zeobuild` — never `sudo -u` from an admin identity alone.

## 1 — What this stream built in response (commit `2b9e2a7`)

**Identity contract, redesigned:**
- `Plan.ControllerHome` (explicit, pinned, verified against the live guest — no
  ambient `$HOME`) and `Plan.GuestBuildHome` (zeobuild's own real home, distinct
  from the controller's).
- `guestPrivilegeGuard` now checks, live, inside the guest, in this order: the
  name is never `admin`/`root`; the account exists (real `id -u`); the uid
  collides with neither `0` nor the controller's own uid; `zeobuild` cannot
  escalate (`sudo -n -u zeobuild sudo -n true` must fail); the
  `launchctl asuser <uid> su zeobuild` composition actually lands at
  `zeobuild`'s own uid AND home (two separate live checks, not one); and
  `zeobuild` can actually execute the controller-owned worker tool. Seven
  distinct, documented exit codes, each a refusal, never a silent proceed.
- `guestScript`'s permission layout corrected per RULING-433 §4: `chown`
  **only** `job/work` to `zeobuild`; `$job` itself stays controller-owned at
  `chmod 711` (traversable so `zeobuild` can reach `job/work` and a launcher
  script, never writable, never listable). The candidate's actual commands run
  through a CONTROLLER-written, world-readable, never-writable launcher script
  invoked via `launchctl asuser + su` — never an inline `-c` string built by
  nested quoting, which is a real, avoidable injection-shaped risk this
  redesign also closes.
- **The barrier** (`guestProcessBarrierTemplate`, extracted into its own
  fragment): `pkill`/`pgrep` by NUMERIC uid, SIGTERM then SIGKILL, a bounded
  wait, and a hard refusal (`exit 89`) if the guest cannot confirm zero
  remaining build-user processes. The outcome sentinel is written only after
  this confirms clear.
- `os_version` deleted entirely. `Plan.SealedGuestOSVersion` is now a required,
  pattern-validated field; `Receipt.Verify` checks it against the Plan by
  EQUALITY (not merely a shape pattern), for every state including UNKNOWN,
  since it is now a static property of the Plan, not something an execution
  produces.

**R3 (Sparring):** `Store.ForceRetire` (operator-explicit, evidence-retaining,
does not require a terminal receipt, refuses to duplicate `Retire`'s own path)
plus `unresolvedVMCount`/`maxUnresolvedNativeVMs` (3): `Store.run` now refuses
to admit a new request once three are already stuck unresolved, rather than
piling on indefinitely. `zeo ci-native force-retire --id --reason` is the new
CLI surface.

**R4 (Sparring):** `Request.BaseRef` is now part of the request's own identity
(`Request.Key()`), populated by `Store.Prepare`'s new `baseRef` parameter and
`zeo ci-native prepare --base-ref`, and `workflow()` derives
`refs/remotes/origin/<ref>` from it instead of a hardcoded `main`.

**Blocker 3:** `scripts/bootstrap-native-worker-v2.sh` — a NEW file (v1 is left
untouched on disk, per RULING-433 §8's own instruction and this corpus's
append-don't-revert discipline). Tart now gets the same two-stage
archive-then-binary pattern the Woodpecker section already implemented
correctly: the archive stage is anchored on RULING-429 §4.1's actual approved
digest `c72a8ab8…` (absent from v1 entirely); the binary stage keeps the
independently-`shasum`'d extracted-binary value, explicitly flagged in the new
file's own comments as pending the RULING-427-form amendment Master named, never
asserted as canonical on this script's own authority. Verified twice against the
real pinned artifacts on this host, byte-identical output both runs (see
ledger).

**§5.5 false comments:** corrected. The surviving prose states the actual
mechanism (controller writes after the barrier, not "a path a candidate cannot
reach").

## 2 — What is honestly NOT proven this round, and why

Every branch of `guestPrivilegeGuard` and the barrier that requires a REAL
second, unprivileged, GUI-session-capable guest account is **not exercised** in
this seat. This is not an oversight: this environment has no such account, no
launchd GUI multi-user session, and no root RPC channel, and fabricating a
"pretend" second identity to force a green test would be exactly the kind of
mock RULING-434 §2 explicitly forbids for the real gate ("Do not accept a mock
equivalent... An instrument adjusted until it passes is the failure this whole
program keeps catching in other forms"). One dangerous near-miss is recorded
here plainly rather than hidden: an early draft of a barrier test substituted
this TEST PROCESS's own uid for `build_uid` and ran `pkill -u <uid>` for real —
which matched the `go test` runner's own process and every other process
sharing this seat's uid, and the run had to be force-killed (`exit 143`). That
failure is itself the argument for RULING-434's fresh, distinct uid: a uid-scoped
kill is only safe when the uid is genuinely scoped to the candidate, which
nothing in this sandbox is. The test was deleted, not patched, and replaced with
a syntax-only proof (`TestGuestProcessBarrierIsValidPOSIXShell`) plus this
written record — CLAUDE.md §7's falsification discipline applied to this
stream's own tooling, not only to the design under review.

## 3 — restaufwand (what is LEFT, honestly, superseding SOW-01 §8)

1. **Everything in SOW-01 §8 item 1** (Sparring review) still stands, now
   narrowed: the design is deeper and partially proven, but the adversarial
   forge test (RULING-433 §6, "now additionally attempting to reach the root
   RPC channel" per RULING-434 §5.6) has not run on real hardware.
2. **Provision and prove `zeobuild` FIRST, seal AFTER** (Principal-owned):
   `launchctl print gui/<zeobuild_uid>` succeeding AS zeobuild; `sudo -n true`
   failing as zeobuild; `make go-unit1-gate-macos` actually passing with
   `os.Getuid()` equal to zeobuild's uid; the barrier proven against a REAL
   backgrounded process under that real uid (not this stream's simulated,
   same-uid, aborted attempt).
3. **A behavioral test of the `maxUnresolvedNativeVMs` admission gate actually
   firing** — this round only proved the code exists and compiles.
4. **Publication interface generalization** in `internal/delivery/local_ci.go`
   (SOW-01 §4, unchanged, peer/Master-owned file).
5. **A first real signed native receipt** from an actual isolated run — still
   not claimed.
6. **Re-run the full `internal/nativeci` suite once the git-verb seat fence is
   lifted** (SOW-01 §5) — 8 of 17 tests remain blocked by that pre-existing,
   evidenced, cross-package environmental condition, not by anything this rev
   touched.
7. R5 (verify `templateDir`'s `vms/` segment against a real completed clone),
   R6 (the `fleetSourceBudgetGiB` duplicate constant — recorded, not resolved,
   no safe shared-home exists without touching peer-owned `internal/delivery`
   files) and R7 (native's `maxSourceBytes` should adopt the peer's future
   streaming writer rather than relax alone) remain open, exactly as SOW-01 left
   them.
8. RULING-433's own numbering has a duplicated "## 6" heading (once for the
   adversarial-test section, once for "what this does not do") — a cosmetic
   defect in the ruling text itself, noted here rather than silently worked
   around, not this stream's document to edit.

## 4 — Commit and push record

- `2b9e2a7` — `Apply RULING-433 and RULING-434: root-controller custody,
  GUI-domain zeobuild drop, deleted os_version, force-retire, base-ref, and v2
  bootstrap anchored on the ruled archive digest` (10 files, 617 insertions,
  163 deletions; adds `scripts/bootstrap-native-worker-v2.sh`).
- Pushed to `origin/master/zeoruntime-repo2`. `git diff --cached --name-only`
  was read before the commit; every path staged was one this stream owns under
  RULING-431 §2. No peer file was touched.

## 5 — Resume pointer

Report this SOW's head to Master (already done in the accompanying message) so
Principal can begin `zeobuild` provisioning against the corrected contract.
Once a real `zeobuild` account with a proven GUI domain exists, the very next
act is re-running `TestGuestPrivilegeGuardRefusesUnsafeBuildUsers`'s currently-
unexercised branches and RULING-433 §6's adversarial forge test against it —
not sealing, which RULING-433 §7 / RULING-434 §3 both hold until after identity
proof, and not touching `internal/delivery/local_ci.go`, which is Master's
sequencing call, not this stream's.
