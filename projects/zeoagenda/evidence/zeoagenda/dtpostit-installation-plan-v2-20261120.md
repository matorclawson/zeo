sow: zeoagenda-SOW-29 rev46, with RC execution under SOW30 rev47. DRAFT FOR OWNER INPUTS, NOT AN EXECUTABLE OR APPROVED INSTALLER.

# Agenda installation plan under dtpostit — version 2

The source is integrated, but no installed Agenda service is established. The next deliverable is one reviewed operator packet combining the existing Rescue installer with Runtime binding and the Agenda contract. No step below is authority to execute a privileged command or fire a timer.

## Established evidence

PR16 merged at72b6e71797a67298201eebed1f3607adbf7143ed. Official API shows the reviewed8763979 parent and exactly its qualified tree27f957e731c58d7c5afebaae3b751b63c9cd4bb6. Paired final191300 approves source with no blocking findings; original ag9 passed full Linux make verify in400seconds,51mutants. These are source facts. Prior cross-compilation was for predecessor8346, not a current native runtime receipt or installed executable.

Read-only account checks confirm dtpostit UID506/GID20, home/Users/dtpostit, shell/usr/bin/false. A system-domain service running as this dedicated user is the design candidate; do not assume a GUI login domain. Runtime/Rescue must supply their actual chosen domain and unit definitions. An assigned home is not evidence that any private state root or callback is provisioned.

## Owner inputs still required

| Input | Required binding | Receiving owner | Current state |
|---|---|---|---|
| Native executable | Darwin arm64 digest, source tree, build receipt, installed version/release or approved staging class | Runtime/Rescue; build through Connect | NOT_HELD for current source |
| Private storage | Canonical root on a retained volume, UID506, mode0700, free space and backup/restore contract | Runtime/Rescue | NOT_HELD |
| Service configuration | Exact immutable config path/hash; separate create, dispatch and callback credentials with issuer/custody/revocation | Runtime/operator | Profile not adopted |
| Callback consumer | Canonical private parent0700, socket0600, actual peer UID506; durable full-event dedupe and current approval/revision/cancel checks | dt-postit/Runtime | Source contract only |
| Supervisor | Existing Rescue service plist/package hash; UserName dtpostit, system domain, explicit argv/environment/log ownership | Rescue/Runtime | Existing artifact requested |
| Timer | Disabled definition and digest, one worker,15second interval/limit1, no seat actor or shell, explicit bootstrap policy | Runtime with Scheduler | Design receiving only |
| Acceptance/rollback | Non-publishing real consumer receipt and restart/readback; guarded stop/preserve path | Operator/Runtime/consumer | Not executed |

## Fixed Agenda contract

Daemon argv is [ABS_ZEOAGENDA,--jobs-database,ABS_ROOT/jobs.db,--jobs-config,ABS_CONFIG]. Worker argv is [ABS_AGENDA,--socket,ABS_ROOT/jobs.sock,--token-file,ABS_TIMER_TOKEN,jobs-dispatch-once,--limit,1]. The operator packet substitutes only owner-accepted absolute paths and artifact pins. No URL, shell, owner or time is supplied by the worker.

Jobs mode opens one SQLite database, under a daemon-lifetime exclusive lock. Do not open legacy JSON state or run a parallel legacy daemon as a workaround. Private root and callback parent must exist, canonical, owned by UID506 and mode0700 before configuration loads. DB/config/credentials are owned0600 single-link regular files; service and consumer sockets are0600. Three credential audiences stay distinct. UID/socket/file possession alone is not a role grant.

The callback connection authenticates the kernel peer UID before HTTP writes credentials, then rechecks directory/socket identities. Both services must run under the accepted dedicated UID506. This does not isolate against malicious code already running as that UID. Missing callback is not delivery success. Durable queued/duplicate/ignored receipt means consumer intake, not publication.

Admission is300-second windows with nonoverlapping OPEN windows. At most one callback is selected per invocation. A15second nominal interval does not promise recovery from arbitrarily skipped ticks. Durable claims, ten-second leases and four bounded attempts preserve unknown outcomes; no new key, manual retry or second dispatcher may erase ambiguity. No cancellation, rescheduling or recurrence API is invented by this plan.

## Shape of the one operator packet

1. Read-only preflight verifies the existing user506/home/shell, platform, retained volume, exact artifacts and definitions, actual legacy/live service inventory, root permissions and distinct credential-profile acceptance. Refuse any mismatch; preserve existing work. Establish release versus staging authority before selecting a binary. No private value is logged.
2. The accepted Rescue installer applies only the pinned files as one guarded operation. Every write and rollback target is explicit in its manifest. Start only the jobs API daemon after verification; keep the due timer disabled. No automatic bootstrap dispatch during installer inspection. This is a requirement for the existing owner package, not a new script from Agenda.
3. Read back actual executable digest/source/version/architecture, UID/domain/argv/root/socket/config hash and singleton health. A Linux source pass is not native runtime acceptance. Keep the process restart and SQLite recovery observations with exact original logs; never infer success from a PID or timestamp.
4. Only after reviewed receiving, perform one expressly authorized non-publishing consumer-intake check, with exactly one known original and no unrelated due work. The real consumer must durably dedupe the full event and preserve current revision/approval/cancellation semantics. A fake listener or mock response is not this evidence. No provider post is authorized by the check.
5. Timer enablement/bootstrap and any later supervised publication are explicit effectful operator boundaries in the same reviewed package. Bind the admitted original and consumer state, exclude unrelated due work, and forbid a duplicate manual dispatch or replacement identity. If these bindings cannot be established, leave the timer disabled and report the exact missing input.

Rollback before effects stops only the named units and restores only manifest-owned prior definitions/binaries when compatible. Preserve SQLite data and receipts; do not reset or downgrade an unknown schema. After any ambiguous consumer outcome, preserve original identity and reconcile; rollback never authorizes a resend. Backup must use a separately accepted SQLite online backup/restore method, not copying a live DB file alone.

The packet is READY only when all placeholders have actual pins, both required readers clear the installation plan and the operator approves execution. No account, credentials, root directory, unit, timer, binary or callback was installed or exercised by Agenda while preparing this draft. Current next action is receipt of existing owner artifacts and the narrow release/staging decision; source work is not waiting on a new source review.


## Bound owner evidence and the candidate order

This version adds owner evidence; it does not change the pinned version1 file.

- Runtime matrix: /Volumes/ZeoWorkCS/zeo-evidence/zeo-rt/agenda-binding-20261120/RUNTIME-INSTALLER-BINDING-RECEIVING-v3.json, SHA25645a25cbad1393d2e423ce9faf1405f355be19e559ee97e330eb4caa2c7d11683. Full file read and rehashed. It confirms the account and source, preserves the actual missing fields, and replaces a mutable profile locator with an immutable snapshot. Its earlier publisher wording is superseded by the later direct Architect agreement on the merger route below.
- Scheduler snapshot: /Volumes/ZeoWorkCS/zeo-evidence/zeo-rt-sched/dtpostit-existing-binding-20261120/EXISTING-PROFILE-RECEIVING-SNAPSHOT-8763979.json, SHA2565d69f101bc9f9994afae17e89001dec5f31921d6bea534f0491a9a5805629c85. Full file read and rehashed. This is a logical receiving profile, NOT a rendered launchd unit or installer. The mutable original receiving log must not inherit this digest.
- Architect RC order: msg-architect-arch-agenda-rc1-for-dtpostit-20261120 and final agreement ans_bdc8b19d32846a33 approve v0.1.0-rc.1 at exact merged72b6. Agenda prepares bytes; the merger tags and publishes, routed through Architect until that executor is available. The changelog is a separate PR and must not mutate the candidate source or artifact.

The native-artifact cell now has an authorized next operation: ONE Linux-host cross-build for Darwin/arm64 from72b6/tree27f957. Request msg-zeoagenda-maintainer-agenda-rc1-build-72b6-darwin-arm64-20261120 was delivered to Connect. Intended assets are zeoagenda-v0.1.0-rc.1-darwin-arm64.tar.gz, BUILD-RECORD.json and SHA256SUMS. Their actual bytes, digests, published URLs and build receipt remain NOT_HELD. A selected version or submitted request is not an observed release.

The bundle will bind bin/agenda and bin/zeoagenda, source/tree, actual Go version/target and trimmed build flags. The release README is public-safe and describes staging and migration limits. No caches, credential files, host paths or organization records enter the release payload. Rescue must pin the actual published bundle and executable hashes after receiving them; no guessed path or dev checkout can fill the cell.

Staging uses exactly that pinned candidate under UID506, with timer disabled. Only after the accepted rehearsal does the merger promote the SAME bytes without a rebuild; host manifest and installer pin remain the same artifact identity. This supplies the release-versus-staging order, not native runtime acceptance. The actual root/volume/domain/plist paths and digests, immutable config/credential issuer and exposure/revocation, real consumer endpoint and storage/restart/backup/callback receipts remain missing. Rescue's existing packet is still the integration target; no duplicate installer or placeholder XML is generated by Agenda.

The current separate changelog draft is PR17. It explicitly marks artifact publication pending and will be updated from actual publication before its final gate/review. That documentation branch is not the candidate source. No tag, prerelease, install, unit or callback has been created by Agenda.
