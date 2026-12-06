---
sow: zeo-maintainer
n: 4
rev: d
schema_rev: 17
project: zeo
status: PROGRESS
lifecycle: DESIGN-MEMO
created: "2026-11-19"
updated: "2026-11-19"
supersedes: c
genre: sow
issue_first: true
requested_by: "operator directive 2026-11-19"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-architect
work_repo: zeroemployeeorg/zeo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeo/main
branch: zeo-maintainer/start-20261117
last_host: matormini
last_head_sow_repo: 389e476953945580bc88d191bf04f37dd81996a1
last_head_work_repo: f1702dbfa332b1cfb2a2b877c2fef6a727ebd51f
next_three_acts:
  - "Send pinned target-bootstrap source patch to Architect for commit/push and existing route reviewer; no live command cleared."
  - "After returned exact commit, route make verify to admitted03/04 Linux gate; preserve full logs and fix failures without Mini execution."
  - "Resolve actual ARM64 artifact/build capacity and Messenger cohost budget; bind current broker/target enrollment and publish ordered routes by08:00Z."
restaufwand: 21
abweichung: DISCOVERED-WORK
done_when: "make verify && make verify-install && make doctor -> exit0 on admitted exact Linux release; install/doctor targets remain NOT_IMPLEMENTED, bootstrap fixture pass alone does not satisfy the distribution predicate."
scope_check:
  deliverable: "Reusable initial target enrollment and broker-install composition for the App/ProfRod route; exact one bootstrap act/access requirement then machine-only operations."
  supported_capability_gap: "No admitted SSH machine route reaches ProfRod; gold has contract models only, real transport absent; native App artifact and safe shared-host budget unqualified."
  smallest_change: "Implement target-bootstrap application/revocation in zeo, consume existing Connect registry/custody/transport contract and maintained deployment recipes; no parallel broker/runner or maintainer signing authority."
  maintainer: "zeo-maintainer bootstrap/install/route; Connect source/credential custody/grants/transport; Ops maintained adapter; Runtime release trust/dependency admission; Architect bootstrap decisions."
  delivery_effect: "Makes target enrollment a concrete install operation while keeping missing broker/ARM64/state/acceptance cells explicit; no operator per-read or per-deploy fallback."
ledger:
  - claim: initial-target-bootstrap-application-and-owned-key-revocation
    state: DRAFT
    commit: none
    check: "Pending exact committed-head make verify on Linux03/04;10unprivileged fixtures authored, not run. Native user/PAM/SSH/enrollment and broker acceptance still required."
  - claim: app-and-profrod-programmatic-go-live-routes
    state: DRAFT
    commit: none
    check: "Pending current target/broker/native artifact/state/guard/activation/readback/compatible undo receipts; no machine job or service installation claimed."
  - claim: complete-profile-doctor-and-seven-pilot-demonstrations
    state: DRAFT
    commit: none
    check: "Carried from SOW02/03; installer/doctor and all seven actual demonstrations remain pending."
---

# SOW-04: broker target bootstrap and the actual machine-route gap

## Binding sequence and append-only filing

SOW03/revc candidate SHA5781bb05c3557a8560aba2a8dab1d0ba4728277919a7e1cbea35107aa0173e7f was received by Architect ans_0b021d3a3751eabf for the next records batch. Append it before this n4/revd if not filed yet; never replace or silently skip it. Last returned canonical filing is SOW02/revb at389e476953945580bc88d191bf04f37dd81996a1. Integrator returns actual record refs and generated canonical metadata. This source work continues during filing; local Git metadata remains read-only, requiring the established Architect commit/push courier.

Architect ans_f6b086394170e2f0 rejects the operator/ENG read line: no operator ops/read steps, ENG-UK down. Original candidate8f2d56a0/50f4e2b7 is retained unchanged with DISPOSITION.json, never executed. Reviewer MEDIUM5bdf41d0 found checked known-host bytes were reopened at use; any successor transport must bind immutable captured bytes or actual broker host-key policy. The unchanged Linux reader522029b3 is a proposed metadata payload only, not consumer/rollback eligibility or current admission.

Architect ans_c8744279bd27ca2f explicitly rules broker install-v2 into this installer slice. Initial default broker02 was superseded by the authoritative operator host map msg-architect-arch-host-map-operator-20261119: internal01Connect-only,02App/Messenger,03/04build-test only. Reuse the existing Connect Broker unit/user on01; no new broker daemon crowding02. First targets are ProfRod-production-01 and actual App02. ONE initial target bootstrap act installs key/user; needs root Hetzner console while ENG is down, or the independently restored ENG route. Everything afterward is machinery. We prepare exact source/profile/public-key bindings and command; no placeholder or recurring operator command is cleared.

## Evidence that changes the implementation path

Connect correction ans_73b211bbad28f2f2: verified gold f90a7f86e4c651d2116cb68adf841ae3d14261ce includes PR358 models/registry/key check and PR359 read-only page, no wired SSH operations. Existing fork66474ca63da54684235d63c4510480803bf9b573 DOES have custody enrollment plus three no-argument operations against SshTransport Protocol; default UnavailableTransport refuses. Earlier broad absence statement applies to gold only, not that fork. Reuse the fork, do not reconstruct a second broker. Real bounded transport/asyncssh wheel and pin-order admission, exact-head gate, review/merge, real registry/device grant/key custody and deployment remain. Existing SOW20 continuation requested, not new source ownership for this seat.

Ops install-v2ca2506e2a5c36a9870f0c42da866a36620bf8a1edd3fa8bbdd3668e1e082b6dc was read in full, source only. Its per-step operator and ENG qualification instructions are superseded by the current bootstrap/machinery direction. T1–T3 remain the target boundary: unprivileged login, root-owned registered-command dispatcher, pinned scripts and exact sudo, forced restricted/source-bound key. No broad shell or new target registry authority. Ops cannot author a broker adapter without readable actual contract; shared exact source export is requested. No broker job id exists.

App target choice is now RESOLVED: production02/cax11/ARM64/77.42.13.230. Actual libc/unit/principal/state/config and broker authority are still unknown. Existing x64 source PASS cannot become ARM64 output. Connect/App explicitly corrected successful20261118T184054 stamp/runtime payload NOT_RETAINED. Existing older ARM64 Do730/753 stage-only retention and admitted ARM64 gate-profile metadata requested once; no blind rebuild, native relabel, live02build or new runner. All builds/tests remain on admitted03/04 paths; no Mini execution.

Shared-host capacity is an actual blocker to old-budget inference: Messenger cap3000MiB plus old App1536MiB totals4536MiB against3796MiB RAM, deficit740MiB BEFORE backup/kernel. This is a cap-sum conflict, not measured current usage. App06826ba4/7320d4d8 and reviewer corroborate. Need measured ARM64 peaks, AppMemoryHigh/Max, backup cap and enforced concurrency/transition overlap, kernel reserve and App-only abort floor. No lowering Messenger cap, disabling backup, touching/restarting zmsgd or assuming safe current MemAvailable. zeomessenger review requested, existing inquiry coalesced.

ProfRod candidatec4cc/treef566/base07e6 now has PairO whole-source/premerge qualification H0M0L7, final916c913f73319afc354e23e4d441d77af57386f1acc3ef238b1933405d7856ed. Signature/authorized merge/actual main remain pending; no output relabel. Seven LOWs,67untriaged advisories and6registration config-error stacks remain unadjudicated/live acceptance gaps. Exact28-file export20df1d85 independently matched. Source findings govern composition: producer-only hetzner-ci; release-production is effectful controller. Controller v1, rollback v2 and unconditional whole-zone purge are not interchangeable; bind coherent actual tuple and cache authority.

## Product implementation in this work repo

scripts/ssh-target-bootstrap.py is new candidate application code, not another manifest-only validator. It applies a reviewed public enrollment packet on an exact Linux target under initial root access. It creates a dedicated locked account, root-owned forced-command scope, one fixed no-argument sudo runner and public key. Packet SHA proves integrity only; Runtime release authentication and actual Connect custody/admission remain external prerequisites. Root-owned home is readable for SSH public authorization; /bin/sh is required for forced commands, not a human interactive credential. Existing SSH/admin configuration is untouched.

The dispatcher accepts only the exact registered token. Runner hashes custodially captured script bytes and executes a sealed Linux memory snapshot, closes input and clears actor environment; no pin-then-reopen source execution. Key install is last, after checked script/dispatcher/sudoers. Durable intent precedes configuration mutation; create-only paths, complete packet-derived postimages and actual account binding prevent blind adoption or a second user on rerun. Partial outcomes retain evidence and refuse replay. Revocation checks the original packet-derived postimage, retains revoked public authorization and explicitly does not claim in-flight drain. It does not delete account/artifact evidence.

This initial candidate enrolls one command; it is NOT a complete write-capable release path. Additional target-side deployment admission must follow the settled Connect/Runtime contract, not a general uploader or unauthenticated root loader. Actual new broker login, PAM/SSH policy, native account creation and crash recovery are not proven by source or fixtures. Tests model account tools/root identity but use temporary files for state transitions; none invokes actual useradd/sudo/SSH.10testfunctions cover packet/injection refusal, fixed dispatcher argv, idempotent complete readback, partial hold and postimage-preserving revoke. Root/system integration remains an admitted acceptance obligation.

Makefile now includes test-bootstrap in verify; README identifies new source as unqualified and distinguishes prior Go-only gate. No candidate was imported, run, tested or built on Mini. Static AST/whitespace/public-path checks only. Source patch and file manifest are release-routes-20261119/target-bootstrap-v1.patch and TARGET-BOOTSTRAP-SOURCE-v1.json; basef1702dbfa332b1cfb2a2b877c2fef6a727ebd51f. Gate and commit fields remain pending until courier results, not locally fabricated.

## Remaining execution and exact deadline

Before08:00Z: immutable ordered App/ProfRod host+command+readback+rollback route, current obstacles named and exact initial bootstrap act/access requirement. Native build artifact, admitted command transport, target consumer compatibility and state preservation are real implementation prerequisites, not extra policy votes. No operator-per-read fallback or ENG replay. Read-only02inventory automatic permission rejection was reported plainly; resolve admitted owner scope, never bypass sampler-only permissions.

Source work units21 includes two newly discovered bootstrap/install units; estimates are not hours. Existing full-profile/newsletter/doctor and seven pilot obligations carry forward. Inventory deadline18:00Z remains behind urgent routes. No full installation, live cutover, key import, network change, new runner or model task completion is asserted.

Channel audit: all current decisions/ruling-requests are recorded here, pending canonical append through Architect. Resume at source manifest/patch, read latest mail and route revisions, obtain exact committed gate result and component source/custody/ARM64/budget bindings. This is active implementation, not a stand-down or release completion.
