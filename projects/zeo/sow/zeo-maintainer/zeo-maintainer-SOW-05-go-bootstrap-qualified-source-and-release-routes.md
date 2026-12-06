---
sow: zeo-maintainer
n: 5
rev: e
schema_rev: 17
project: zeo
status: PROGRESS
lifecycle: DESIGN-MEMO
created: "2026-11-19"
updated: "2026-11-19"
supersedes: d
genre: sow
issue_first: true
requested_by: "operator release-route direction 2026-11-19"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-architect
work_repo: zeroemployeeorg/zeo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeo/main
branch: zeo-maintainer/start-20261117
last_host: matormini
last_head_sow_repo: 389e476953945580bc88d191bf04f37dd81996a1
last_head_work_repo: 61c93d04e74371e8ca1714d0344b23c9207f8184
next_three_acts:
  - "Publish ordered App and ProfRod route by 08:00Z, binding known commands and explicitly refusing missing target admission; no attended per-command fallback."
  - "Compose one retained production-04 neutral App build, new-profile controls and packaged runtime smoke from maintained App/Ops source, then dispatch only exact admitted inputs."
  - "Complete existing Connect custody/transport and native target-bootstrap acceptance; implement safe App state switch and coherent ProfRod consumer/undo against observed targets."
restaufwand: 21
abweichung: DISCOVERED-WORK
done_when: "make verify && make verify-install && make doctor -> exit 0 on admitted exact Linux release; install/doctor remain NOT_IMPLEMENTED and source gates alone cannot satisfy this predicate."
scope_check:
  deliverable: "Go-only bootstrap source, independently preserved exact Linux gates, and concrete machine-operated App/ProfRod installation routes."
  supported_capability_gap: "No functioning target machine route, retained neutral App artifact, safe shared-host budget or qualified state switch exists yet."
  smallest_change: "Reuse existing Connect Broker and maintained component producer/consumer contracts; implement missing enrollment, transport and target composition without a second broker."
  maintainer: "zeo-maintainer install/route; Connect custody and transport; Ops maintained release verifier; App source runtime; Runtime signing/trust; Architect initial bootstrap and operator capacity."
  delivery_effect: "Closes executable source-validation gap while keeping live bootstrap, service acceptance and complete distribution explicitly pending."
ledger:
  - claim: go-bootstrap-source-and-closed-json-repair
    state: VERIFIED
    commit: 61c93d04e74371e8ca1714d0344b23c9207f8184
    check: "production-04 zeobuild make verify exit 0 at 07:02:03Z; original log SHA256 2cf9014f08f0c951ad64d76c4964161dcc92bdefa72472391ed93c54d7071530. Source scope only, no native account/PAM/SSH/bootstrap execution."
  - claim: machine-operated-app-and-profrod-go-live
    state: DRAFT
    commit: none
    check: "Pending exact target admission, functioning Broker transport/custody, retained artifact and state-preserving stage/switch/readback/undo receipts."
  - claim: complete-profile-doctor-and-seven-pilot-demonstrations
    state: DRAFT
    commit: none
    check: "All seven end-to-end demonstrations remain not demonstrated; full installer and doctor not implemented."
---

# SOW-05: actual Go source qualification and remaining release work

## Append-only self-correction

Append after SOW03/revc and SOW04/revd; do not rewrite either historical candidate. Last returned canonical record remains SOW02/revb at org-zeroemployeeorg@389e476953945580bc88d191bf04f37dd81996a1. Architect has received 03/04 for filing; no canonical successor receipt has been returned to this seat. Integrator must return real record references and normalize generated metadata.

SOW04 describes a Python bootstrap candidate that violated the repository's Go-only rule. Architect rejected it in ans_29b8c73470e26da5. I acknowledged that implementation error, preserved the rejected bytes and disposition under release-routes-20261119/python-bootstrap-rejected-v1, and removed Python from the product checkout. No exception was sought. The product implementation is now Go. External component-owned Python release tools remain component inputs, not a new language added to zeo. No candidate was built, tested or executed on the Mac mini.

## Product delivered and tested

Architect courier committed and pushed d727cb5bccf57a260de9f0e76a805e54e088a79a/tree f4fc4fe10cc5589f30abc9381b37beee895d986a, then exact-schema repair 61c93d04e74371e8ca1714d0344b23c9207f8184/tree 43591ed93a77e57449e629fdb53ef49d62e98172 to the existing branch and PR https://github.com/zeroemployeeorg/zeo/pull/1. Independent Git-object reads matched every couriered file to submitted source pins. This checkout's Git metadata remains read-only and its local HEAD stale; no bypass was attempted. Product source history after the initial a235 snapshot contains twelve commits, independently counted from the courier worktree. These are product commits, not recovery archive commits.

cmd/zeo-target-bootstrap is an actual initial enrollment/revocation implementation: strict public packet, exact host/user/source address, create-only root-owned scope, forced no-argument command, authorization installed last, durable intent, complete postimage validation on rerun, retained partial refusal, verified sealed memfd script execution, bounded output/deadline and owned process-group cleanup. Read enrollment grants no sudo. Root enrollment stages sudoers on the destination filesystem and publishes one exact command only. Revoke checks owned postimages and explicitly reports NOT_DRAINED. This first version supports one registered command, not a general release uploader or complete deployment path.

Real production-04 source gates through zeoconnect:

| Head | Start | Duration / result | Original log SHA256 |
|---|---|---|---|
| d727cb5bccf57a260de9f0e76a805e54e088a79a | 06:48:56Z | 38 seconds; exit 0 | 26df5f58bf05e586118845990c0d5c9a4a30c77e6397958eb897ccf39bf7b565 |
| 61c93d04e74371e8ca1714d0344b23c9207f8184 | 07:02:03Z | 6 seconds, warm build cache; exit 0 | 2cf9014f08f0c951ad64d76c4964161dcc92bdefa72472391ed93c54d7071530 |

Both ran as zeobuild UID999, Go1.27.0 linux/amd64, gcc15.2, GOPROXY=off/GOTOOLCHAIN=local, go vet ./... and go test -race -count=1 ./..., six packages passing, clean tracked tree before and after. Complete original logs are independently hashed and preserved in this seat's evidence. There are 44 named Go test functions in current source, sixteen in bootstrap; package-level logs do not print individual test results. Neither gate invoked real useradd/sudo/SSH, packet apply, Broker, production target state or secrets.

Reviewer found MEDIUM TARGET-BOOTSTRAP-JSON-FOLDED-PRIVILEGE-01: encoding/json accepts case-insensitive struct keys even with DisallowUnknownFields. The repair checks exact canonical required tags before typed decoding, including embedded allocation and nested file pins, and adds both-order/uppercase controls. Reviewer ans_23d0474a615c0b65 found no remaining scoped source findings. The exact successor gate above was sent for final closure in the existing review case; no broad production clearance is inferred.

## Unqualified security and machine-route boundaries

Connect's further static challenges remain open: locked-password/PAM/SSHD interaction, setsid/double-fork escape beyond a process group, no qualified cgroup/resource containment, no CPU/address-space/process/file limits, alignment with Broker output/timeout caps and optional key rotation. The current source gate does not prove those properties. Generic ROOT packet deployment is HELD. First proposed target read is an unprivileged metadata-only subset; inaccessible protected facts stay UNKNOWN. No claim that revocation kills already-running descendants.

Broker gold f90a7f86e4c651d2116cb68adf841ae3d14261ce has contract/registry/read-only UI. Existing custody branch 66474ca63da54684235d63c4510480803bf9b573 has enrollment and operation services against a Protocol, with default UnavailableTransport; real bounded transport is absent. Reuse that source. Connect ans_aa6fb11c4f0b20ab confirms no in-process generated-key enrollment path exists; a small source addition using existing cryptography and vault was requested, no live key generation authorized. Private key material must never pass through this seat or plaintext files. Python immutable-byte zeroization cannot be guaranteed and must not be advertised as a proven property.

Operator host map is binding: Connect Broker on internal production01 only; App and Messenger on production02 cax11 ARM64, 77.42.13.230; production03/04 build/test only. One initial target bootstrap act is allowed through root Hetzner console while ENG is down; every later operation is machinery. No operator per-read/per-deploy fallback. Existing 02 inventory permission layer rejected root inventory (only a fixed memory sampler admitted); no bypass. Missing machine admission is engineering work, not another policy vote.

## App route changes and capacity

Architect ans_e97cc395a33221ab adopts x64 build to neutral application artifact, mechanically refusing native files/platform packages; preserve original x64 stamp, install separately pinned official ARM64 Node24.22.1. No relabel/emulation/new runner/build on02. App source e24013c61b1eb2fc3a5f6a8a62d13e29d1faf8bc/tree a727ecebcd556e3c827c2ed00d936391074137d0 remains frozen; raw lock SHA930f77aa8653d42d2f5601bf595a6888a8ec1bf0a74a6bf431670297b168077b. Correct successful 18Nov184054 payload/stamp was not retained, so a fresh retained job is required.

App dd89a447 packet's seven files were independently size/hash matched. Exact candidate runtime launch is node node_modules/next/dist/bin/next start --experimental-next-config-strip-types --hostname 127.0.0.1 --port 4173, plus API node server/main.ts on127.0.0.1:4380. Plain next start would load native SWC for next.config.ts. Sharp is a real image cold path; any required behavior loading it stops and names it. No config rewrite, hidden500 or skipped behavior. Actual build traces, closed native inventory, finite new-profile controls, maintained canonical artifact verification and smoke of the unpacked artifact remain required. Ops r8/r10 neutral amendment is source-only, not qualified by old native-profile tests. Maintainer is composing one admitted04 job; no App candidate job has yet run.

Official Node24.22.1 ARM64 tar SHA dbabf7a1cbf947e6059ffad2c27b80041db97dea1e553b62afdee7f13fca336e, 30,978,868 bytes; x64 build tar SHA6c172a9ab6718f7b801fb5a7bd486af2ee5e32758086a04b84fcce2aa77095e6. This seat fetched only official checksum text; Runtime's earlier signed checksum/archive receipt is independently readable and binds the ARM archive. New target installation/startup is not proven.

Messenger reports3796MiB RAM, no swap, MemoryMax3000MiB. Old App caps1536MiB plus Messenger exceed RAM by740MiB before kernel reserve or backup. Backup timers are not enabled: one manual backup reached its1536MiB cap. No backup during App switch; do not claim a timer was disabled. No lowering/restarting Messenger or borrowing its reserve. Architect has already put ONE capacity decision (02upgrade and/or dedicated host) to operator; engineering continues while that decision is pending. Actual App peak, joint stable/transition cap budget, backup concurrency and App-first abort behavior still require proof.

Seven-table SQLite WAL/personal/thread/outbox/idempotency state, publication state, old Python same-cookie consumer retirement, persistent startup fence and compatible restore remain unimplemented/unqualified as an integrated switch. Runtime SQL core/config helpers are source inputs, not an installed migration/fence. Anonymous401 or public200 is not real auth/save/health acceptance.

## ProfRod actual source and next action

PR445 actually merged 05:57:47Z: main5e8e3d8bcbc8263dcd398c53c457bbc649bb5b67/tree f5665c13ae6615211bab09e07b86eca551aa4d4c; source fingerprint a68ff2f92048c11ef4271eff7333e97031ffa3fe2d96ee11150a9575e09f434c. Owner and reviewer independently observed official APIs. Tree equals c4cc but candidate receipts/output/signature cannot be relabeled actual main. Delta bundle1319B/70e280eada5e729c78a9c796720532817ea6b8e2bd5b0c6a4027e39fdd98f16b requires the complete c4cc base first. Source/merge blocker is closed; target consumer/trust/readback/undo is not.

Next guarded target action is Ops unprivileged adapter966a4c1e2d58dbb7e1ae454be1ee62afdeb88b88503603c838a0e1b3962b950f through the existing Broker after custody/transport/bootstrap. The old root reader522029b3 cannot be a READ-class command and is withdrawn from this registration. Unit names remain source clues until owner confirms; actual installed values need the admitted read. No job ID exists. No root snapshot timer or state-writing read adapter is introduced.

Fresh main/day producer must use make --no-print-directory hetzner-ci with actual source-bound inputs, not effectful release-production. Maintained v1 activation and v2 rollback/purge contracts are not interchangeable; actual consumer protocol/hash/generation and cache authority must be observed and bound before switch. No historical expired ENG/operator packet, old source/day/window or namespace replay. Reviewed tree gate2059tests/3skips, PairO H0M0L7 and67advisories/six registration config-error stacks remain narrowly attributed; no live acceptance inferred.

## Continuing delivery

Current requirements register has368 permanent IDs; full distribution and all seven integrated pilot scenarios remain not demonstrated. Source progress is real but does not make an installable release. Next ordered route records actual host, maintained command, readback and rollback boundaries, with missing executable bindings explicitly refusing rather than invented placeholders. Inventory is still due18:00Z. Work continues after08:00; the route deadline is not release completion or permission to stop.
