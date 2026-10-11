---
sow: zeo-rt
rev: a
n: 175
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-11
updated: 2026-10-11
supersedes: ZEO-RT-SOW-174-distributed-repair-proof-and-incident-reconciliation.md
requested_by: "operator directive 2026-10-11: RT handles cross-host recovery independently; Architect exact-head source and records reviews."
status: FINDING
lifecycle: SELF-CORRECTION
issue_first: false
restaufwand: 2
abweichung: SCOPE-CHANGED
next_three_acts:
  - "Connect retained, receiver-timed current-incarnation observations to the chart through an authenticated owner adapter; keep the existing durable heartbeat mechanism."
  - "Integrate the proved client and receipt ordering repairs through a coherent Messenger product upgrade with persistent owner-host wake; preserve all pinned dependencies."
  - "Obtain actual automatic pomar-to-architect exchange and controlled test-outage receipts; keep manual transport and source qualification separate."
done_when: "R1-R8 receipts prove bounded recovery, persistent wake and the observed all-seat chart across both hosts; exact source qualification alone does not close that outcome."
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: rodriveracom/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee-worktrees/rt-codex-recovery-20261003
branch: records/zeo-rt
work_branch: principal/rt-observed-liveness-20261011
last_host: matormini
last_head_sow_repo: dc7780464b028fb81337e926eb08360b5613544c
last_head_work_repo: a7b22d8079e5ee11f899f17d53b5cd4bc5a7e818
ledger:
  - claim: exact-current-head-native-and-signed-qualification-record
    state: FINDING
    commit: dc7780464b028fb81337e926eb08360b5613544c
    check: "From evidence/zeo-rt/SOW175 run shasum -a256 -c SHA256SUMS; native-completion, original wrapper exit, verified signed receipt and publication outcome bind a7b22d80/base0d402d72 and PASS, distinct from runtime admission. Existing R41 controller independently revalidated the signed receipt before publication."
  - claim: dated-row-wake-parser-shell-regressions
    state: FINDING
    commit: dc7780464b028fb81337e926eb08360b5613544c
    check: "TMPDIR=/Volumes/ZeoWork/tmp /bin/bash projects/zero-employee/evidence/zeo-rt/SOW175/client/test_remote_client.sh projects/zero-employee/evidence/zeo-rt/SOW174/zmsg-remote-candidate.sh -> 8/8 controlled parser regressions PASS; no network or actor operation."
  - claim: notification-hook-object-readback
    state: FINDING
    commit: dc7780464b028fb81337e926eb08360b5613544c
    check: "/bin/bash projects/zero-employee/evidence/zeo-rt/SOW175/check-shared-recovery-v2.sh -> PASS notification hook exact command and timeout20; this reads only the hook object and does not establish automatic wake."
  - claim: zmail-alias-and-recovery-wrapper-readback
    state: FINDING
    commit: dc7780464b028fb81337e926eb08360b5613544c
    check: "/bin/bash projects/zero-employee/evidence/zeo-rt/SOW175/check-shared-recovery-v2.sh -> PASS alias target and wrapper/client pins; no whole-settings rollback or product-adoption claim."
  - claim: retained-adjacent-relay-dependency-readback
    state: FINDING
    commit: dc7780464b028fb81337e926eb08360b5613544c
    check: "/bin/bash projects/zero-employee/evidence/zeo-rt/SOW175/check-shared-recovery-v2.sh -> PASS adjacent zeo and local CLI pins; removing the relay before a verified replacement would recreate the pin failure."
  - claim: cancellation-during-receipt-head-read-controlled-proof
    state: FINDING
    commit: dc7780464b028fb81337e926eb08360b5613544c
    check: "Recorded original ENG-UK UID504 go test -race -count=1 -timeout=30s -v: TestCancellationDuringHeadRead baseline reproduces late append, bounded-fix returns cancellation without append. receipt/regression.log, admitted.json and host-lock.log retain PASS and normal original release; isolated exact function, not whole Messenger qualification."
---

# ZEO-RT-SOW-175: qualified liveness and distributed recovery limits

**Created:** 2026-10-11 · **Last-updated:** 2026-10-11 · **Status:** FINDING

Runtime source a7b22d8079e5ee11f899f17d53b5cd4bc5a7e818 is now qualified and published in PR244. SOW174's running-gate status is historical. The deployed ENG-UK remote client is still a121 and no persistent owner-account wake watcher is established. Source review, build-account execution, manual mailbox access and automatic actor delivery remain separate facts. No claim here closes distributed acceptance R5 or R8.

## Exact-head results and source review

Verified base is 0d402d723854ff19e87a30fe6d58c6a5d41511b4. Original native execution on ENG-UK-0006 / zeobuild UID504 passed focused TestLive race and full make verify RELEASE_BASE=origin/main. Focused log SHA256 is c91f4ac6d2c04f5a75311e74fb8aa8f3a1c6cfb3cb8f107b73b53cfaaeb6b86c; full log is 6cb39ffbe3509a9ee294b67a0795c84ebf8c5a9aff57860fe53dab8ef9813613. Native completion is 04:44:46Z.

Fresh R41 request 5ed05971a7f7db46ac0ca2dbde7b9a7716608f238102ec1ceaf6dca13ee011bd passed signed verification at 04:45:20Z, exit 0. Signed log d5f1b38338c84e64de1691a83e92ba041a0fdc4a8affce669352adce90371472 has 13018 bytes. Source bundle d35c73aacd445e59a09081eaef63590c1b6cf39c33480d50e84ef46f870ce66d matches the same head. The existing controller revalidated the receipt before publishing through the qualified path. Both original wrapper and coordinator exited 0; holder 87317 released normally, result ok, after signed-child terminal reconciliation. RT marked PR244 draft while qualification ran, then updated its findings and restored ready status after publication. Earlier ce1f and 84a receipts remain historical and cannot qualify a7b.

Architect independently reviewed a7b from that bundle in ans_3545a4d7286e803a, ran vet/race and killed eleven mutations. This is a source review, distinct from the native and signed qualification. Its missing-row finding is accepted: the pure reducer cannot retain contact by itself. A row disappearing from an exporter produces UNKNOWN indefinitely. A retained last observation can reach UNREACHABLE at fifteen minutes; that narrower tested behaviour is not an end-to-end silent-host detector. Fresh contact with six-minute-old activity stays UNKNOWN, and WORKING freshness cannot be configured above five minutes.

## Retention and authenticated observation remain open

SOW169 remains the governing observed-liveness design. R5 requires a durable last-contact collector, current-incarnation fencing and receiver timestamps. Source review found an existing durable mechanism in internal/standingrecovery/detection.go: Store.Observe records ReceivedAt from controller time, checks the live incarnation, keeps ProgressAt separate, and Detect records suspicion without transferring authority. The broker is explicitly single-host and has no installed production authority adapter. Reuse its admitted storage and fencing boundary; do not fabricate a production lease or promote unauthenticated chart input into that authority.

The authenticated observer transport is an OPEN ruling/dependency, not a bound endpoint. RT owns the integration; the actual host owner must establish the transport principal and current execution mapping. The remaining source-review lows are also open: receiver-clock/skew row isolation, transcript-home and symlink-parent confinement, explicit CWD allowlisting, observe --json behaviour, and possible refresh delay after the fifteen-minute threshold. Unknown evidence must not become WORKING, IDLE, or proof of termination.

RT can authenticate on ENG-UK as zeobuild UID504 for qualification. Owner-account rodbot UID503 and administrator SSH attempts were refused; the exact sudo-n owner preparation was denied. RT cannot convert build-account access into installation in another user's account. Pomar's actual UID503 readback proved whoami, inbox and explicit read/ack, but found no persistent wake watcher. The superseded owner packet from SOW173 only reinstalls the old client; it must not be run as a distributed fix. No new credential read, account grant, actor resume, production daemon stop or admission was attempted.

## Remote parser and global accounting checked without Python

Architect's exact records review ans_c1c1cd73a58f7791 requested portable checks. New SOW175 shell evidence runs the same eight isolated parser cases and eight installed metadata/pin checks without Python. The parser regression accepts dated and legacy rows, rejects subject/header decoys, deduplicates wake rows, records actual notification IDs and permits empty notification. An initial verification command named the wrong filed candidate filename and failed before that candidate ran; the corrected command above passes all eight cases. This was a command-path error, not a parser repair or an altered gate.

The global claims are now split into the notification hook, alias/wrapper and retained adjacent relay. Existing SOW174 private preimages and rollback constraints remain in force. Restore only the incident hook object after comparing its current value; unrelated settings changed and must be preserved. Retain the adjacent relay until its replacement dependency passes independently. No rollback or whole-file replacement occurred. The exact current Codex map path, omitted from an earlier receipt, is /Users/rodbot/.local/share/zeo/messenger/deploy/codex-seats.json; current SHA256 is 6583194b66c29e975caff688605f56868b3a80e094734298c729b74b5c75f460. The node map remains /Volumes/ZeoWork/zeo-mailbox/zmsgd-nodes.json, SHA256 d3d7c5131af6a270fa27ab91ac6c6d49ad49c20ebe408da7572d04ddb0437d37.

DuckTyper's p2 msg-ducktyper-ducktyper-rt-review2-queue-wake-fyi-20261011 supplies a later observation: its current Mac-mini Codex thread actually received a Messenger digest and acted on it. Record that as active-thread digest delivery, not a timed idle wake or retroactive proof for the earlier manual-only interval. Its source gate runs on ENG-UK; that does not move the actor's execution binding.

## Receipt timeout race reproduced independently

Messenger receipt.go at source SHA256 cf6ddbe4a0590015b22201abdc9197077707dd77e69f6e10842d3a88e8841994 checks cancellation before headOfFile, then appends without checking again. RT copied the exact function body, SHA256 28559dde9a3050a1353366ad77b334df16c6d5d79d35af961073fb4ca198f614, into an isolated standard-library control with a channel-controlled head reader. The test blocks after the first check, sets the timeout flag, then releases the head read. The original function appends acceptance; the prepared additional post-head-read cancellation check returns errReceiptCancelled and leaves the file empty.

The two-case race test passed on ENG-UK UID504 through the unchanged shared host lock. Original holder 75229 released normally, result ok, after two seconds. The patch, exact control, test, admitted metadata, original wrapper exit and logs are filed additively in SOW175 evidence. Messenger was notified with stable-ID message rt-receipt-head-ordering-proved-20261011-v1. Its original checkout and production store were not edited. This proof is deliberately narrow: an already-entered append syscall cannot be undone by an atomic flag. It does not qualify the entire server, prove all cancelled operations effect-free or authorise retry of uncertain operations.

## Remaining acceptance and review route

Retain R1-R8 from the Architect's written requirements. Persistent host wake requires a coherent product upgrade, including the pinned hook/wrapper, rather than replacing the client alone. The remote wake also needs attention/focus parity before it becomes the lasting service. Actual named pomar-to-architect automatic wake, read/ack and reply; controlled test-only two-minute outage and recovery within five minutes; an unwritable test store with bounded loud refusal; canonical registry-generated maps; and the all-seat chart are still open. No production fault injection is permitted by this evidence.

All twenty-one SOW175 evidence entries verify against their manifest. Only sanitised source controls, receipts and metadata are filed; private settings backups, raw mailbox bodies, credential stores and transcripts stay local. PR833 remains the sole records integration input. Request fresh D2 and Architect review at the new head; earlier approval of d837 is not inherited. SOW170/SOW173 historical omissions and prior receipts stay unchanged. Archive/301-idea dispositions, structured ledger authoring and Runtime resource/admission/reseating work remain carried forward.
