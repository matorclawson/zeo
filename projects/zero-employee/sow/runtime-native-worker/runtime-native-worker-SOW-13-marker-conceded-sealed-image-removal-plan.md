---
sow: runtime-native-worker
n: 13
schema_rev: 17
project: zero-employee
genre: sow
status: RULING-REQUESTED
lifecycle: ESCALATION
created: '2026-09-10'
updated: '2026-09-10'
supersedes: runtime-native-worker-SOW-12-trust-boundary-restated-conditions-resolved.md
restaufwand: 31
binds: [operator-runtime-restoration]
requested_by: "Master zeoruntime-master-g5, relaying Principal's read of the full 706d3d8e diff: the disabled-marker precondition is a source repair, not native acceptance - it proves a marker file exists, never that the plist is gone, the daemon is unloaded, no alternate endpoint exists, or no respawn path remains. Directive: return the concrete remaining implementation plus a bounded provisioning and proof plan, written against SOW-12 and the corrected reviewer SOW-2 (condition 2 restated as name-the-principal/prove-the-candidate-cannot-become-it/name-the-test; condition 5 outcome-shaped), stating who observes each of the four facts and why the candidate provably cannot become that observer - without composing anything around the still-unidentified host-side vsock dial."
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: 8d39244a3c4dc42eb4ce873024ea8835076073fd
last_head_work_repo: 706d3d8e7b7577980f712598b086031a3b7932a1
issue_first: true
done_when: "Master rules whether the sealed-image-removal plan, as the primary elimination evidence, is coherent enough to authorize as the next implementation unit, or names what remains incoherent - grep ruling/ for a RULING citing this SOW, or a coordinator message with a verdict, is the stopping predicate"
ledger:
  - claim: marker-precondition-conceded-as-source-repair-not-elimination-proof
    state: SELF-CORRECTION
    commit: none
    check: "none - body s1 concedes without qualification: test -f \"$root_rpc_disabled_marker\" || exit 88 (706d3d8e, work_repo HEAD) proves a marker file exists, nothing else. It is a genuine, verified improvement to an existing precondition's correctness (name and polarity both fixed, atomically, per condition 1) but was never, and is not now, claimed as proof that org.zeroemployee.zeo-native-rpc-v2 is eliminated. Any prior report from this stream that could be read as treating exit 88 passing as elimination evidence is corrected by this entry."
    gate: "none - self-correction, no code changed this round"
  - claim: structural-tension-named-tart-exec-transport-is-what-elimination-would-remove
    state: FINDING
    commit: none
    check: "none - body s2. The precondition script itself (guestCustodyPreconditions, including the marker check) is DELIVERED to the guest via tart exec, which per this chain's own earlier grounding requires a live --run-rpc-enabled tart-guest-agent listening on vsock:8080 - the SAME mechanism RULING-434 relocated to root (org.zeroemployee.zeo-native-rpc-v2) and RULING-436 found is the candidate-reachable vulnerability. A check delivered BY the channel it is trying to prove absent cannot itself be that proof, independent of the four gaps Master named - this is a fifth, structural reason, named here for the first time. Genuine elimination (removing the daemon so nothing answers on that port) is therefore incompatible with continuing to deliver candidate execution via today's guestScript/execTartGuestScript pipeline, and is gated on the zeoctl/root-runner replacement (SOW-9 through SOW-12) existing as real code, not layerable onto the current pipeline. Stated as this stream's own reasoning from cited facts, not asserted as confirmed by a fresh guest read this session."
  - claim: sealed-image-removal-proposed-as-primary-elimination-evidence
    state: DESIGN
    commit: none
    check: "none - body s3. Proposes moving the primary evidentiary weight from a live runtime check (guest-side or a not-yet-identified host-side dial) to host-side, pre-boot REMOVAL of the daemon's launchd job file from the golden image before it is sealed, verified by the EXISTING, already-independently-reviewed sealedTemplateContent()/verifyTemplateContent() mechanism (SOW-12 s3a, no new code). This does not depend on the open vsock-dial question at all - explicit per Master's instruction not to compose an elimination proof around an unidentified dial."
  - claim: four-facts-trust-table-completed-per-corrected-condition2
    state: DESIGN
    commit: none
    check: "none - body s4 states, for each of the four facts Master named (plist gone, daemon not loaded, no alternate endpoint, no respawn path), the producing principal, why the candidate provably cannot become it, and the settling test - per runtime-native-design-review-SOW-2's corrected condition 2 (name the principal, prove the candidate cannot become it, name the test), not the withdrawn blanket-prohibition reading."
  - claim: host-external-dial-kept-explicitly-optional-not-composed-around
    state: RULING-REQUESTED
    commit: none
    check: "none - body s5 states the host-external dial (still Principal's open item) as an ADDITIONAL, defense-in-depth leg only, explicitly not required for s3's primary claim and explicitly not assumed resolved, per Master's direct instruction this round."
---

# SOW-13 — the marker is conceded as a source repair; elimination proof moved to sealed-image removal, not the marker or an unidentified dial

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** RULING-REQUESTED (lifecycle: ESCALATION)

**Supersedes** SOW-12 (append-only; SOW-12's bytes stand, corrected in one
place - s1 below - and extended, not deleted). Binds
`operator-runtime-restoration`. **Custody stays BLOCKED. No code touched
this round - `706d3d8e` is unmodified, no guard weakened, no execution route
switched, no account/key/sudoers/runner binary/`sshd` change, no `go test`,
no host mutation, no guest lifecycle command, no probe against the
unresponsive proof VM, nothing installed, enabled or keyed. This is a
planning response only.**

## 1 — Conceded, without qualification

`test -f "$root_rpc_disabled_marker" || exit 88` (`706d3d8e`, `work_repo`
HEAD) proves exactly one thing: **a marker file exists.** It proves none of:
the plist is gone, the daemon is not loaded, there is no alternate endpoint,
there is no respawn path. `706d3d8e` is a genuine, verified **source repair**
- the prior check was wrong twice over (wrong name, backwards polarity) and
this stream stands by the correction as strictly safer than the status quo -
but it was never, and is not now, evidence that
`org.zeroemployee.zeo-native-rpc-v2` is eliminated, and any reading of this
stream's earlier reports that could be taken that way is corrected here.

## 2 — A structural reason beyond the four named gaps

`guestCustodyPreconditions` - the shell fragment containing the marker check
- is not observed independently; it is **delivered to the guest by `tart
exec`**, which (per this chain's own earlier grounding of the pinned
`tart-guest-agent` binary) requires a live, `--run-rpc`-enabled agent
listening on vsock port 8080 to function at all. That is the same mechanism
RULING-434 relocated to root ownership (`org.zeroemployee.zeo-native-rpc-v2`)
and RULING-436 found is reachable from any local guest process, including the
candidate's.

**A check delivered by the very channel it is trying to prove absent cannot
be that proof**, independent of the four specific gaps Master named - this is
a fifth, structural reason, and it changes the shape of the remaining work:
genuine elimination (the daemon answering nowhere) is incompatible with
continuing to deliver candidate execution through today's
`guestScript`/`execTartGuestScript` pipeline, because that pipeline's own
transport is exactly what elimination removes. This is reasoned from facts
already established earlier in this chain, not confirmed by a fresh guest
read this session, and is named as a finding for Master's and Principal's
judgment, not asserted as settled.

**Consequence:** elimination proof work is gated on the `zeoctl`/root-runner
replacement (SOW-9 through SOW-12) existing as real, running code - it cannot
be layered onto the current pipeline as an additional runtime check, because
the current pipeline would have nothing left to talk to the guest with once
the daemon it depends on is actually gone.

## 3 — Proposed primary evidence: removal from the sealed image, not a live check

Rather than proving elimination by asking anything - guest-resident or an
unidentified host dial - to observe a live daemon's absence at runtime, move
the evidentiary weight to a point before the question can even arise:

1. **At template-build time**, before the image is sealed, Principal's
   provisioning removes `org.zeroemployee.zeo-native-rpc-v2`'s launchd job
   file from the golden image's `disk.img` entirely - not stopped, not
   disabled-in-place, **absent from the disk that will boot.**
2. **The removal is verified by the existing, already-independently-reviewed
   mechanism** - `sealedTemplateContent()`/`verifyTemplateContent()`
   (`internal/nativeci/templatecontent.go`, cited and reused in SOW-12 s3a,
   no new code) - which hashes the entire VM directory including `disk.img`'s
   raw bytes. A passing seal check, once the template is built this way,
   proves the clone's *entire* boot disk - hence its launchd configuration,
   hence the daemon's absence - is byte-identical to a template Principal
   reviewed and confirmed had the daemon physically removed.
3. **This does not depend on the open vsock-dial question at all.** Nothing
   here composes an elimination proof around an unidentified interface, per
   Master's direct instruction. The evidence is host-side, pre-boot, file-
   enumeration plus an existing hash check - not a runtime dial of any kind.
4. **This does not by itself restore candidate-execution capability.** Once
   the daemon is genuinely absent from the image, nothing currently in this
   codebase can deliver a guest script to that clone - the zeoctl/root-runner
   SSH path must exist and be what candidate execution actually uses. That
   is unbuilt, and is not proposed as built by this plan.

## 4 — The four facts, per corrected condition 2 (name the principal, prove the candidate cannot become it, name the test)

| Fact | Producing principal | Why the candidate provably cannot become it | Settling test |
|---|---|---|---|
| The plist is gone | Principal, host-side, at template-build/seal-review time, before any clone of this template exists | Temporal separation, not merely privilege separation - the candidate has no code-execution window that precedes template sealing; it does not yet exist when this fact is established | Enumerate `/Library/LaunchDaemons/` and `/Library/LaunchAgents/` in the built image before sealing; confirm `org.zeroemployee.zeo-native-rpc-v2.plist` (and any predecessor name) is absent; this enumeration is what `sealedTemplateContent()` then seals |
| The daemon is not loaded | A structural consequence of the plist's absence (launchd cannot load a job file that is not on disk at boot), for this clone's own first boot - not a separately-observed runtime fact for that specific claim | launchd's own load path is not something the candidate can retroactively alter for a boot that already happened before the candidate existed | `verifyTemplateContent(p)` passing, already invoked in `executeTart()` (`runner.go:559`) - no new code |
| No alternate endpoint | Same seal-review pass (s3.1-2), bounded explicitly to RULING-436 s2's own measured set (CID 0/2/3, port 8080) - not claimed exhaustive beyond it | Same as row 1 - established before the candidate exists | Confirm, at the same seal-review pass, that nothing else in the built image is configured to bind port 8080 at boot |
| No respawn path | Same seal-review pass - there is no launchd job registered to respawn, because the file was removed before sealing, not merely stopped after loading | Same as row 1; additionally, no untrusted code runs during the pre-candidate provisioning window in which a job COULD be re-registered, per the existing phase-1-before-phase-2 sequencing already established in SOW-11 s4 | Same seal-review enumeration; the sequencing guarantee (nothing untrusted executes before this window closes) is carried from SOW-11 s4, not re-derived here |

All four rows share one principal (Principal, host-side, pre-boot) and one
test class (image enumeration plus the existing seal hash) - deliberately,
because a single, already-reviewed mechanism answering all four is a stronger
and simpler claim than four separately-argued runtime checks.

## 5 — What stays explicitly open, and is not worked around

- **The host-external vsock-dial interface** remains Principal's open item.
  It is named here only as an **optional, additional, defense-in-depth**
  runtime leg (confirming nothing dynamically re-bound port 8080 after boot,
  before the candidate exists) - **not required for s3's primary claim**, and
  this plan does not compose anything around it existing, per Master's
  instruction.
- **Whether removing the daemon from the image breaks `tart exec` for
  every other purpose this pipeline currently uses it for** (s2) is this
  stream's own reasoning from previously-established facts, not a fresh,
  independently-verified guest read this session - named as HYPOTHESIS.
  Settling test: Principal confirms, against the actual pinned
  `tart-guest-agent` behavior, whether any `tart exec` invocation succeeds
  against a guest with no `--run-rpc`-enabled agent present at all.
- **The zeoctl/root-runner SSH replacement** (SOW-9 through SOW-12) remains
  unbuilt. This plan does not build it, and states plainly that s3's
  elimination approach is not usable in production until that replacement
  exists to deliver candidate execution once the current transport is
  removed.

## 6 — Scope and boundary, unchanged

No code touched this round. `706d3d8e` is not reverted, not extended, not
relied upon as elimination evidence going forward - it stands as the source
repair it is. No guard weakened, no execution route switched. No `go test`,
no host mutation, no guest lifecycle command, no probe against the proof VM,
nothing installed, enabled, or keyed. RULING-435's adversarial denial and
forgery tests remain owed before any acceptance, unchanged.

## 7 — Restaufwand delta (items 57-64, cumulative from SOW-12's list)

57. Master's and Principal's ruling on whether sealed-image removal, as the
    primary elimination evidence, is coherent enough to authorize as the
    next implementation unit (Principal's provisioning act, not this
    stream's).
58. Principal's confirmation of whether `tart exec` functions at all against
    a guest with no `--run-rpc`-enabled agent present (s5) - the load-bearing
    empirical question behind s2's structural-tension finding.
59. If confirmed incompatible: sequencing the zeoctl/root-runner SSH
    replacement to land BEFORE any template ships with the daemon actually
    removed, so candidate execution has a working transport at every point.
60. Principal's continued ownership of the host-external vsock-dial
    interface identification (s5) - still open, still not depended upon.
61. Extend seal-review provisioning (Principal's act) to explicitly enumerate
    and confirm the four facts in s4's table as part of template acceptance,
    not assumed from the general seal check passing for unrelated reasons.
62. Build and review the zeoctl/root-runner binary itself - unchanged from
    SOW-12's restaufwand, still the largest unbuilt unit.
63. RULING-435's standing adversarial suite, scoped to `sshd` and the
    `zeoctl` path, still owed before any acceptance.
64. Thread A (the CI publication adapter) remains unaffected and landed, its
    two previously named gaps still restaufwand.
