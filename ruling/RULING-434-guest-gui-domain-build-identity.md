---
ruling: 434
title: "zeobuild is a FRESH non-admin account with its own GUI login and its own uid, not a renamed admin 501 — a privilege never granted is provable, a privilege removed is not"
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: "operator directive 2026-09-09 that every ZEO-installed repository use Woodpecker, routed by Principal msg_fcbb355c-75b9-4580-9d77-c4ab4ca9d113 (corr_runtime-fleet-ci), which asks Master to include the launchd GUI domain in the identity disposition before provisioning"
created: 2026-09-09
updated: 2026-09-09
landing_commit: self
binds: [operator-runtime-restoration]
binds-class: stream
genre: ruling
conformance: "zeobuild is created fresh with a uid that is neither 0 nor 501 and is never a member of admin or any _access_* group; `launchctl print gui/<zeobuild_uid>` succeeds when run AS zeobuild and `sudo -n true` FAILS as zeobuild, both evidenced; `make go-unit1-gate-macos` passes with os.Getuid() equal to zeobuild's uid and the gate's domain string is never changed from gui/ nor satisfied by a mock; the controller is the root RPC daemon with a stable explicit private HOME; candidate commands never execute as root; and the shape-B fallback is taken only with an enumerated, evidenced group-membership diff."
---

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** ACTIVE

# RULING-434 — The guest build identity needs a real GUI domain, and it must be a fresh account

**Amends RULING-433.** That ruling approved `zeobuild` and the custody contract;
it did not address the launchd GUI domain, because this seat did not know the
native gate bound one. RULING-433 is not retracted — every clause stands — and
this adds the constraint that decides *how* `zeobuild` is created.

## 1 — The constraint, verified in bytes

- `Makefile:278-281` — `go-unit1-gate-macos` runs
  `ZEO_RUN_LAUNCHD_TEST=1 ZEO_TEST_BINARY=… go test -count=1 -v ./internal/service/launchd -run TestRealLaunchdSmoke`.
- `internal/service/launchd/launchd.go:60` — `UID: os.Getuid()`; `:63` —
  `domain() { return "gui/" + strconv.Itoa(m.UID) }`.

The production manager binds **`gui/<whoever runs the gate>`**. The gate is a
candidate `make` target, so it runs as the **build identity**. A `zeobuild`
created non-logged-in and driven by `sudo -u` has **no GUI domain**, so
`launchctl print gui/<uid>` fails and the required native gate cannot run at all.

Principal's guest observation confirms the current state: the only account is
`admin 501`, `gui/501` exists, `GroupMembership: root admin`, and the tart
guest-agent runs as two services — a **root** daemon
(`org.cirruslabs.tart-guest-daemon`, `--run-daemon`) and an **admin** global
agent (`org.cirruslabs.tart-guest-agent`, `--run-agent`), version
`0.14.1-cb39b12`.

## 2 — The gate does NOT bend to the provisioning

**Do not switch the gate to `user/` or `system/`. Do not accept a mock
equivalent.** Changing the check to fit the environment is the failure this whole
program keeps catching in other forms — an instrument adjusted until it passes.
The provisioning changes; the gate does not. Principal states this and it is
ratified.

## 3 — RULED: shape A, a FRESH non-admin `zeobuild` with its own GUI login

Principal offered two shapes. Ruled: **shape A** — create `zeobuild` as a new,
non-admin account with a real GUI login session of its own, and move RPC to the
**root** daemon (`--run-rpc` under the root global daemon, which the guest-agent
documentation supports and which introduces no new dependency).

**Why, and this is the whole reasoning:** shape B renames the existing admin
account to `zeobuild` and strips its grants. It preserves the already-observed
`gui/501`, which is genuinely attractive. But uid 501's own boot observation
enumerates roughly seventeen group memberships — `admin`, `_appserveradm`,
`_lpadmin`, `_developer`, `_webdeveloper`, `_appserverusr`, `_analyticsusers`,
`com.apple.access_ssh`, `com.apple.access_screensharing`,
`com.apple.access_remote_ae`, `com.apple.access_ftp`, and more. Several are
remote-access grants that are actively wrong on a build identity.

**Proving you removed every privilege from an account that had them is a strictly
weaker guarantee than never granting them.** A missed membership is a silent
privilege, and a silent privilege is the exact failure class RULING-433 exists to
prevent — the same shape as "a name check passes while a uid collision makes the
design a no-op."

Shape A's risk is *setup* risk: the GUI domain may not come up. Shape B's risk is
*residual privilege* risk. **Setup risk is provable** — `launchctl print
gui/<uid>` either succeeds or it does not, in one command. **Residual-privilege
risk is not provable**; it is only ever "we did not find any." Prefer the risk
you can close with a behavioral check.

**Shape B remains available as a documented fallback ONLY if A's GUI domain
cannot be brought up**, and then only with an **enumerated, evidenced
group-membership diff** — before and after, every membership named — not an
assertion that admin was removed.

## 4 — The contract

**4.1 — Identity.** `zeobuild`'s uid is neither `0` nor `501`. It is never a
member of `admin` or any `_access_*` group. RULING-433 §3's uid-comparison rule
is now trivially satisfied: the controller is root, the build user is not.

**4.2 — Controller.** The root RPC daemon is the controller. Its **HOME is a
stable, explicit, private path** — not an inherited or ambient default — with
tools separately readable and executable per RULING-433 §4.2.

**4.3 — Candidate commands NEVER execute as root.** Root being the controller
transport does not make root the execution identity, and RULING-433 §3 is
unchanged. The controller must land the worker inside the build user's GUI
domain — `launchctl asuser <zeobuild_uid>` composed with a drop to `zeobuild`, or
an equivalent proven mechanism — so that `os.Getuid()` inside the gate **is**
`zeobuild`'s uid. If the worker lands anywhere else, the gate binds the wrong
domain and the parity claim is false even when green.

**4.4 — The admin account must not be a candidate-reachable execution identity.**
It is not the autologin user and nothing candidate-reachable runs as it.

**4.5 — Ownership, restated because the GUI change does not relax it.** Build
`HOME` and the checkout are writable **only** by the build identity; tools and
outcome paths remain controller-owned; RULING-433 §4.3's prohibition on making
the controller outcome directory writable stands unchanged.

## 5 — Required proofs, all behavioral, before seal

1. `launchctl print gui/<zeobuild_uid>` **succeeds when run AS zeobuild**.
2. `sudo -n true` **FAILS** as `zeobuild` (RULING-433 §3, unchanged).
3. **`make go-unit1-gate-macos` actually passes** with `os.Getuid()` equal to
   `zeobuild`'s uid — the real gate, real launchd, not a mock and not a
   domain-string edit.
4. The RULING-433 §5.2 **process-cleanup barrier** terminates every build-user
   process before outcome readback.
5. Controller-owned tools and outcomes verified; build `HOME` and checkout
   writable only by `zeobuild`.
6. RULING-433 §6's **adversarial forge test** on real hardware — now additionally
   attempting to reach the root RPC channel.

## 6 — What this does not change

RULING-433 stands in full: the barrier, the deleted `os_version` sentinel, the
one-directional integrity rule, the `chown`-only-`job/work` layout, the false
comments to correct, seal-after-identity, never-boot-after-seal, and Blocker 3's
`bootstrap-native-worker-v2.sh` correction. RULING-429/430/432 are untouched.
Sparring's native R1-R7 and the fleet unit's B1-B4/R1-R5 are unaffected.

## 7 — Discipline ledger

- **RULING-433 was filed without knowing the gate bound a GUI domain**, and the
  omission was caught by Principal reading `Makefile:278-281` and
  `launchd.go:63` — not by this seat. A disposition on execution identity that
  never asked "what does the required gate actually need from that identity" was
  incomplete, and it is amended rather than quietly widened.
- The decision between shapes turned on **which risk can be closed by a
  behavioral check**, not on which is less work. Shape B is cheaper and preserves
  a working domain; it was rejected because its residual risk can only ever be
  reported as "none found."
- The template was rebooted **solely** to observe these service and domain facts
  and has no PR execution history. That reboot is also why RULING-433 §7's
  never-boot-after-seal invariant matters: had the template been sealed on the
  earlier schedule, this necessary observation would have silently invalidated the
  seal via NVRAM mutation.
