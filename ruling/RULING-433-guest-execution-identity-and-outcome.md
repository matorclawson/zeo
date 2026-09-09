---
ruling: 433
title: "Nothing inside the guest may attest the guest: a distinct non-admin build identity is APPROVED, the outcome sentinel moves to controller custody, the OS-version sentinel is deleted, and identity provisioning precedes the seal"
authority: master
scope: org
status: ACTIVE
supersedes:
requested_by: "operator directive 2026-09-09 that every ZEO-installed repository use Woodpecker, routed by Principal msg_0aa8a2d7-dcb3-43f8-80d2-6bc8c9ea9e0b (corr_runtime-fleet-ci), which holds native provisioning pending Master's disposition on the same-admin/root outcome custody defect before creating additional guest identities or sealing"
created: 2026-09-09
updated: 2026-09-09
landing_commit: self
binds: [operator-runtime-restoration]
binds-class: stream
genre: ruling
conformance: "No native template is sealed before the zeobuild identity exists inside it and its permissions are proven; `sudo -n true` FAILS as zeobuild and zeobuild's numeric uid differs from the controller's; only job/work is chowned to zeobuild while the job parent and outcome paths stay controller-owned and are never made build-writable; all build-user processes are terminated by an explicit barrier before outcome readback; the os_version sentinel is deleted; an absent, unreadable or unattributable outcome yields UNKNOWN and never a terminal success; the s6 adversarial forge test passes on real hardware; and the corrected bootstrap lands as bootstrap-native-worker-v2.sh anchored on the RULING-429 s4.1 archive digest."
---

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** ACTIVE

# RULING-433 — Guest execution identity and outcome custody

## 0 — The question, and who is waiting on it

Principal holds native provisioning pending this disposition and asks a specific
question: **create additional guest identities, or seal now?**

The defect behind the question, confirmed by this seat in the candidate's own
bytes. `runner.go:356-359` writes:

```sh
printf '%s\n' "$result" > "$job/outcome";     chmod 600 "$job/outcome"
sw_vers -productVersion > "$job/os_version";  chmod 600 "$job/os_version"
```

Comments at `runner.go:144-145`, `:340` and `:423` claim these sentinels "live
outside anything a candidate command could touch." `$job` is
`$HOME/zeo-ci-jobs/$ID` — **the same `$HOME`, `/Users/admin`, uid 501, that the
candidate's own commands run as.** `chmod 600` excludes *other* users; both sides
here are the *same* user. Principal's live guest probe additionally shows
`sudo -n true` succeeds, so the point is moot in practice.

**A directory outside the checkout is not a permission boundary.** The code under
test can write its own verdict, and the receipt would carry that forged outcome,
signed.

## 1 — The principle this resolves to

**Nothing inside the guest may attest the guest.**

Once untrusted candidate code executes inside the VM, no artifact produced inside
that VM is evidence about the run unless it is produced by a principal the
candidate provably cannot become. The VM is the isolation boundary — RULING-429
§4.5 — and the mistake here was placing a trust boundary *inside* it and
describing a path difference as if it were a privilege difference.

This is the same failure family as the `TemplateManifestDigest` defect
(RULING-429 §4.2, and the native stream's early review): **an attestation
controlled by the party being attested.** That one was fixed at the template
layer with a host-side seal. This is the identical bug at the execution layer,
and the host-side seal does not reach it — a seal proves initial bytes, never
post-execution custody.

## 2 — Sequencing. This is the direct answer to Principal's question.

**Provision the identity FIRST. Seal AFTER. Do not seal now.**

The build identity is part of the guest's own configuration and therefore part of
the template bytes. A template sealed today would be invalidated by the very next
required change, and a sealed-then-modified template is worse than an unsealed
one because it carries a fingerprint that no longer describes it. Principal's own
framing is already correct and is ratified here: **the current template is a
provisioning VM, not an accepted CI executor.**

## 3 — Distinct non-admin build identity: APPROVED as `zeobuild`

Create it. This is **inside the disposable guest only** — no host identity and no
host privilege changes, which is why it is mine to rule rather than the
Operator's. Conditions, each **behaviorally verified** rather than configured and
assumed:

- **`sudo -n true` must FAIL as `zeobuild`**, proven by running it and capturing
  the failure in the provisioning evidence. A sudoers edit that is believed
  rather than exercised is not a boundary.
- **`zeobuild`'s numeric uid must differ from the controller's.** Compare uids,
  not the strings `admin`/`root` — a name check passes while a uid collision
  makes the whole design a no-op.
- Candidate commands and the Woodpecker worker run **exclusively** as `zeobuild`.
  The controller's own steps remain the trusted guest admin.

## 4 — The permission layout, which is where the current script actually breaks

Sparring and Principal both read `1eb7f11`'s `guestScript`: it drops to the build
user but only `chmod -R a+rX` on the admin-owned checkout. The build user then
**cannot write artifacts, or even the workflow's `git update-ref` under `.git`.**
Separately, Woodpecker was installed under admin `~/.local/bin` at mode `0700`
with `umask 077`, so `zeobuild` **cannot execute or even traverse** to the tools.

**4.1 — `chown` ONLY `job/work` to `zeobuild`.** The job parent and the outcome
paths stay controller-owned. Validate a writable build `HOME` and a writable
`tmp` too — the Woodpecker local backend runs under the unprivileged identity and
needs both.

**4.2 — Agree a controller-owned read/execute tool layout with a known PATH.**
The tools are immutable and shared: owned by the controller, readable and
executable by `zeobuild`, writable by neither candidate nor build user.

**4.3 — DO NOT make the controller outcome directory writable to solve the
checkout problem.** This is the obvious wrong fix and it silently undoes the
entire ruling. Principal pre-empted it and it is named here so no successor
reaches for it under time pressure.

## 5 — Outcome custody, the barrier, and the sentinel that gets deleted

**5.1 — The outcome path is controller-owned.** Written by a controller-side step
into a controller-owned directory `zeobuild` cannot write. Its custody becomes a
real uid boundary rather than a path convention.

**5.2 — A BARRIER must terminate every build-user process before outcome
readback.** This closes the attack Sparring narrates in bytes and which neither
uid separation nor `chmod` alone defeats: a candidate command backgrounds a
detached process (`nohup … &`) that outlives the worker; between script
completion and the host's second `tart exec` readback there is an **unbounded
window**; the background process overwrites the sentinel; the host mints a signed
PASSED receipt. **Kill all build-user processes — or take an equivalent proven
barrier — then read.** Without the barrier the rest of this ruling is decoration.

**5.3 — DELETE the `os_version` sentinel entirely.** It is not merely insecure,
it is *unnecessary*. The guest OS is fixed by the sealed template and was already
observed at boot before any candidate code existed: **macOS 14.8.7, build 23J520,
arm64** (RULING-429 §4.3, satisfied). Re-reading `sw_vers` from a VM that has just
run untrusted code adds **no information** and adds attack surface. Guest OS
provenance comes from the sealed template identity. Removing a check is usually
the wrong instinct; here the check reported a fact already known from a stronger
source. `GuestOSVersion` stays Verify-mandatory on the receipt — it is sourced
from the seal, not from the run.

**5.4 — Integrity is ONE-DIRECTIONAL: a candidate must never be able to
manufacture a PASS.** Forging a *failure* costs a candidate nothing it could not
achieve by simply failing, so the rule is asymmetric and cheap: an outcome that
is absent, unreadable, malformed, or not attributable to the controller yields
**UNKNOWN — never a terminal success.**

**5.5 — Correct the false comments NOW, ahead of the redesign.**
`runner.go:144-145`, `:340` and `:423` assert a boundary that does not exist. One
edit, no dependency on the identity work. A wrong security comment is worse than
none, because the next reader trusts it instead of re-deriving it.

## 6 — The adversarial test, required before any authentic native PASS claim

Not a happy-path unit test. A deliberately hostile candidate on **real hardware**
that:
1. backgrounds a detached sentinel rewriter,
2. attempts `sudo -n`,
3. attempts to modify the worker binary or guest agent,

and which yields **FAILED or a typed refusal — never PASS.** Both halves are
required: a refusal that still mints a green receipt is not a pass. Sparring's
phrasing is exact and is adopted: *a PASS obtained without that test in the suite
is a self-graded perceptual claim wearing a signature.*

## 7 — Sealing: sequence, and the invariant that outlives it

**Provision and prove `zeobuild` FIRST. Seal AFTER. Do not seal now.** The build
identity is part of the guest's configuration and therefore part of the template
bytes; a template sealed today is invalidated by the next required change, and a
sealed-then-modified template is worse than an unsealed one because it carries a
fingerprint that no longer describes it. Principal's framing is ratified: **the
current template is a provisioning VM, not an accepted CI executor.**

**When the seal does happen, it carries an explicit operational invariant: the
golden template is NEVER booted after sealing, only cloned.** Sparring supplies
the mechanical reason — `sealedTemplateContent` hashes NVRAM, and **NVRAM mutates
on boot.** A single post-seal boot silently invalidates the seal. State it at the
seal, not in a comment someone may not read.

## 8 — Blocker 3, which is partly my own error to own

Sparring finds that `scripts/bootstrap-native-worker-v1.sh` verifies Tart against
`e0d71385…` — **a digest that appears in no ruling** — while RULING-429 §4.1's
approved archive digest `c72a8ab8…` appears **nowhere in the commit**. The script
cannot admit the ruled artifact: feeding it the actual approved `tart.tar.gz`
fails its own check. That is a direct §4.1 conformance defect.

**The provenance of the wrong value is traceable to this seat.** I reported
`e0d71385…` to the stream as the installed executable's hash, verified by me on
this host — accurate as an observation, and exactly the *provenance by report*
that §4.1's verify-before-extraction exists to replace. The stream anchored a pin
on it. A Master handing a stream a measured value without saying which of the two
roles it may play invites precisely this.

**Fix:** give Tart the same two-stage archive→binary path the Woodpecker section
already implements correctly (RULING-430 §3.2), anchored on the §4.1 archive
digest `c72a8ab8…`. The extracted-binary digest enters the record by ruled
amendment in RULING-427 form, **never** by a script comment. And per
append-don't-revert: `bootstrap-native-worker-v1.sh` has been consumed and
committed, so the correction lands as **`bootstrap-native-worker-v2.sh`**, a new
file — not another silent v1 rewrite.

## 6 — What this ruling does NOT do

- It does not authorize sealing, running PR code, or claiming a native receipt.
  Those follow the tests in §5, not this text.
- It does not relax RULING-429 §4.5's isolation invariants, RULING-430's pins, or
  RULING-432's disk envelope.
- It does not decide the fleet unit's blockers. Sparring's B1-B4 and R1-R5 stand
  independently.
- It does not close SOW-22. Sparring is explicit and I ratify it: **native
  publication and discovery are still absent**, so no native work counts as
  SOW-22 completion. Sparring's native R1-R7 (fail-closed mount probe, SSH_AUTH_SOCK
  scrub that makes the assertion true rather than deleting it, the UNKNOWN-wedge
  VM reaper, the hardcoded `origin/main` base ref, the unverified `vms/` segment,
  the duplicated 8 GiB constant, and native's own 256 MiB ceiling) are routed to
  the stream and are not dispositioned here.

## 7 — Discipline ledger

- **A hypothesis of mine was falsified in the course of this filing, and I am
  recording it rather than dropping it.** Principal's live App proof reported
  `granted_permissions` including `metadata: read` that was never requested. I
  suspected the fleet unit's exact-scope check would refuse every real token
  while passing its fake-based negative test — a false green in the opposite
  direction. I read `app_auth.go:284-301` before raising it: `verifyExactScope`
  already skips exactly `metadata`/`read`-when-unrequested, with a comment naming
  why. **The parent code was already right.** Checking cost one read; raising it
  unchecked would have cost a stream a wasted cycle chasing a defect that does
  not exist.
- **Blocker 3 traces to a relay of mine** (§8) and is recorded rather than
  quietly repaired. A measured value handed down without its role stated became a
  pin that cannot admit the ruled artifact.
- The custody defect was found by **executing**, not by reading. The comments
  asserting sentinel inaccessibility survived design review, my own early review
  of `internal/nativeci/`, and the stream's own authorship. What broke them was a
  real guest boot reporting a real PATH and a real `sudo -n true` exit status.
  Textual review cannot falsify a claim about runtime privilege; only the runtime
  can. That is §6's instrument-versus-ground rule at the security layer.
