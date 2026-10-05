---
sow: pomar
n: 18
rev: 1
created: 2026-10-05
updated: 2026-10-05
schema_rev: 17
genre: sow
project: pomar
status: HELD
lifecycle: HANDOVER
title: "Continuation receipt/result corrections, delayed adapter fixtures and real guest tool discovery"
requested_by: "operator directive 2026-10-05 adopting council comment 5988089839 and RT source review 5988064628"
supersedes: POMAR-SOW-17-explicit-continuation-and-real-guest-evidence.md
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/agent-environment-20261004/org-pomar
work_repo: zeroemployeeorg/pomar
work_worktree: /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/agent-environment-20261004/review-followup-20261005/pomar
branch: fix/continuation-receipts-20261005
last_host: ENG-UK-0006
last_head_sow_repo: 400e0aa9bee3eea7f8301db0f059c322c9ededa4
last_head_work_repo: cb434e4654dbc6b8bf3a9af2f6c6c6a8f3067809
issue_first: true
execution_model: OPERATOR
owner: "Pomar rodbot owns source, adapter and guest evidence; RT owns normal durable intent/event/result consumption; Ledger owns authenticated recipient semantics"
standdown_cause: GATE-CLOSED
standdown_ground: "Follow-up source PR48 awaits substantive review. Controlled actual adapter-ingestion fixtures and guest login-shell discovery passed; normal RT-controlled seat consumption and Ledger authenticated recipient proof remain independent next work. No whole-milestone or abrupt-loss acceptance is claimed."
next_three_acts:
  - "Read PR48 and ticket 769 feedback; apply only bounded owner review corrections and preserve the earlier source heads and original unresolved task"
  - "Hand the same public interface, current private owner socket and inspected stopped scope to RT for its own durable intent/client and explicit next bounded task; do not invent or replay an RT-owned intent"
  - "Provide corresponding result and rejection provenance for Ledger's authenticated recipient acknowledgement/answer check, without changing accounts, permanent services or runtime admission"
abweichung: DISCOVERED-WORK
restaufwand: 3
ledger:
  - claim: "Failed continuation save cannot produce a successful duplicate durability receipt"
    state: PASSED
    commit: cb434e4654dbc6b8bf3a9af2f6c6c6a8f3067809
    check: "HTTP regression first reproduces baseline 200 after failed save, then requires409 journal uncertainty on identical HTTP and store requests, dispatch held and unchanged durable bytes; reopen retains no failed binding; healthy duplicate after dirty work remains successful"
  - claim: "Reserved but unsubmitted successor cannot export a completed result"
    state: PASSED
    commit: cb434e4654dbc6b8bf3a9af2f6c6c6a8f3067809
    check: "Binding followed immediately by GET result reproduces baseline 200 and now returns 409; export separately requires the matching successor operation identity/input/incarnation and terminal record; unhealthy journal holds export"
  - claim: "Controlled delayed provider events refused through production adapter ingestion"
    state: PASSED
    commit: cb434e4654dbc6b8bf3a9af2f6c6c6a8f3067809
    check: "Production NewRPC reader and Broker.Observe consume queued old turn-start/completion/permission events after fixture scope replacement; original/current tasks and binding unchanged, no fabricated acknowledgement/completion/pending permission, diagnostic provenance durable and raw content excluded; additional reused-thread/unassigned-current-turn case passes"
  - claim: "Full required source gate at follow-up review head"
    state: PASSED
    commit: cb434e4654dbc6b8bf3a9af2f6c6c6a8f3067809
    check: "Full make verify with required private hygiene at exact cb434e4 GREEN; all macOS Go checks, clean resolved Swift build, 28 Swift tests, static Linux shim and signing; full agentenv race suite green"
  - claim: "Actual guest ordinary login shell discovers the intended Go toolchain"
    state: PASSED
    commit: cb434e4654dbc6b8bf3a9af2f6c6c6a8f3067809
    check: "Distinct real guest v4 runs sh login shell without PATH override or absolute Go invocation; command-v returns /usr/local/go/bin/go, Go 1.27 linux/arm64, local toolchain/local proxy/readonly modules, focused shim PASS cached and exit 0; prior source patch/tests/note byte-identical; guest stopped and fresh native fence recorded"
  - claim: "Normal RT-controlled intent delivery and Ledger authenticated recipient proof"
    state: HELD
    commit: none
    check: "Pomar provides interface and owner evidence; independent RT durable intent/event/result seat consumer and Ledger recipient/disposition checks have not been performed by this source/guest correction"
---

**Created:** 2026-10-05 · **Last-updated:** 2026-10-05 · **Status:** HELD · **Lifecycle:** HANDOVER

# POMAR-SOW-18: bounded review corrections and adapter boundary

The operator adopted [council 5988089839](https://github.com/rodriveracom/org-zeroemployeeorg/issues/769#issuecomment-5988089839), following [RT source review 5988064628](https://github.com/rodriveracom/org-zeroemployeeorg/issues/769#issuecomment-5988064628). The ruling recognised the actual Codex-in-Pomar demonstration and kept whole-milestone acceptance behind adapter and normal RT/Ledger proof. It requested two concrete continuation corrections, delayed-event ingestion fixtures, guest tool discovery and vendor-neutral organisational wording. These instructions are current authority; historical transcripts remain evidence.

Readbacks show source PR46 merged at 04:21:06Z as 5a07626b1cde2ca59a6f24d6579dc5934f3c26be and source PR47 merged at 04:22:17Z as 8d7f94997fdc14ffe0ea01d4353037e122f573c2. Those merges preceded the later review findings. The correction therefore appears in new draft [PR48](https://github.com/zeroemployeeorg/pomar/pull/48), head cb434e4654dbc6b8bf3a9af2f6c6c6a8f3067809, rather than rewriting an earlier head. Records PR775 was read back still open at head 400e0aa9. SOW-17's earlier draft observations remain historical; this addition records the later states.

## Preservation and causal reproduction

Ownership checks found permanent manager PID 96104 as _pomar, original rodbot development manager PID 85286 and the owned transient supervisor PID 56285. The coding guest was stopped at incarnation 8995fba55f3633485d12a751fcadeb29; no old Claude was relaunched. Available storage was checked before large preservation. A new independent source checkout under review-followup-20261005 was cloned without local object links and fetched only in that new checkout, at merged base 8d7f949. Older source trees, branch heads, complete Git checkpoints and raw private guest snapshots remained untouched.

Two HTTP regressions first reproduced the reported defects against that merged code. An identical request after a failed binding save returned 200 despite journal uncertainty. Binding followed immediately by result lookup, before submitting the reserved successor, also returned 200. Those failed logs are retained. The failure fixture leaves the prior durable journal bytes intact and forces temporary-file creation to fail; it does not delete or reconstruct the old record. This establishes the false-receipt/result-eligibility bugs, not duplicate inference.

Duplicate durability and retrieval now share the store lock in one operation. Both HTTP and direct store duplicates refuse an unhealthy journal. Reopening the preserved disk shows no failed binding and retains the original unresolved hold. Healthy durable idempotence after subsequent workspace changes remains green. Result eligibility now checks all reserved successors, including ones absent from Operations, requires their matching identity/input/incarnation and actual terminal record, and refuses a failed journal. Read-only workspace inventory remains separate.

## Controlled actual adapter-consumption boundary

The observer captures the adapter connection's launch incarnation rather than labelling delayed messages with the currently selected journal incarnation. Supported notifications enter the durable store before pending permission state is added. A stale notification cannot change task outcomes, manufacture actor acknowledgement/completion, alter the current binding or poison permissions.

The controlled development fixtures queue otherwise valid old turn-start, completion and permission notifications on an io.Pipe, then release them through the production NewRPC scanner and Broker.Observe after the fixture's scope replacement and confirmed binding receipts. They verify original and successor states, binding and accepted events are unchanged. A second fixture retains the same thread while a new task has no assigned turn; that case proves thread mismatch alone is not the guard. Both turn-start and completion remain refused there too.

Bounded rejected_events records retain source/current incarnation, method, matching old operation/thread/turn and payload digest. They preserve diagnostic provenance on reopen without storing raw rejected provider content. They are not accepted progress or organisational answers. The normal RPC reader closes its refused old source; no permissive test endpoint or surviving old VM was introduced.

This is a controlled fixture through the actual adapter ingestion implementation, with fixture scope transitions. It is not a fresh independently rerun live Codex-provider/VM fault campaign. Prior real native fencing and stop/start evidence remains separately preserved. The source check closes the specific requested controlled adapter case; only the elders and the independent recipient owners can judge the larger organisational milestone.

## Vendor-neutral contract and actual tool discovery

Public Pomar describes an external controller's intent disposition. ZEO-RT is a consumer example, not an authority a standalone Pomar user must obtain. The legacy wire label durable_non_acceptance explicitly means current journal absence, named CurrentJournalAbsence by RT. Absence cannot exclude an earlier delayed POST committing later and grants neither replay nor release authority. No stronger non-acceptance/retry protocol was added, and the original task remains unresolved/unknown with actor acknowledgement false and completion absent.

The dedicated guest setup writes its own root-owned login-shell profile to preserve intended executable paths after the base image resets PATH. It does not change host profiles or overwrite retained user files. The final source head passed full required make verify and the race suite before immutable binaries were used. Full source cb434e4 was privately preserved in source-review-checkpoint-20261005T044133Z and independently restored with fsck/head/status checks.

Before development artifact replacement, serialized fresh native reconciliation of the latest 8995 scope confirmed all fences. An APFS snapshot passed read-only filesystem/Git checks. The stopped transient supervisor 56285 was released only after matching UID 503, full birth time and command. Tool session 3830 then started the replacement using its intended private root and sockets. Original manager 85286 and permanent manager 96104 were not signalled or changed. Source/hash bindings for the Go host, Linux guest and signed Swift helper are retained.

New incarnation fa7ceb985cfcf054a87041be204d658f retained authentication and the same thread. Distinct operation codex-login-shell-tool-discovery-v4, input 71bc2596e810ad38030c2865bf581d58616839dd30b1d6b9e21fabe22aa33ff2, followed known-terminal v2/v3 and did not replay any previous task. It ran `/bin/sh -lc 'command -v go; go version; go env GOTOOLCHAIN GOPROXY GOFLAGS; go test ./cmd/pomar-shim'` from /work without a PATH override or absolute Go executable. It found /usr/local/go/bin/go, Go 1.27.0 linux/arm64, local toolchain, local module proxy and readonly dependencies. Focused shim tests passed from cache and the actual command exited0. Actual logs and a separate v4 note were exported.

The earlier code patch, test log and result note were byte-identical after the new check. Only the two separate profile-evidence files were added. Provider completion is distinguished from command verdict. The previous all-package Linux exit 1 on baseline macOS-specific venue fields and earlier exit 127 commands remain preserved; no host-package portability work was added.

The guest was stopped again with confirmed departure and a fresh serialized native fence of fa7. A separate final owner-only snapshot preserves its completed workspace. No coding guest/task writer remains running. The transient development supervisor stays separate from both existing managers; no permanent-service/account/permission/CI change occurred.

## Concrete handoff and remaining owners

Review PR48 with its complete inline source bytes and causal test receipts. No repeat of the entire guest exercise was required for these receipt/result corrections; the profile change received its own bounded real-guest check. Source review readiness does not mean merge, production qualification, crash durability or whole-milestone acceptance.

The next organisational demonstration is one RT-controlled development seat consuming the same public interface. Pomar supplies the current owner socket, stopped/fenced environment identity, source/artifact hashes, explicit operation bindings and results. RT must provide/consume its own durable intent and client with an explicit next bounded task; Pomar does not invent that intent or take over the separate actor. [RT placement comment 5988182266](https://github.com/rodriveracom/org-zeroemployeeorg/issues/769#issuecomment-5988182266) records its approved independent zeobuild workspace on this MacBook, portable regressions bounded to GOMAXPROCS 2 and package parallelism 2, with signing identity and production proof remaining on matormini. That account/workspace is not Pomar's rodbot development tree.

The current Pomar owner socket remains rodbot-only 0600. RT's zeobuild placement does not grant that account direct access or authorise a permission change. A normal consumer must use an explicitly agreed owner-mediated development transport and RT-owned input, preserving both principals and avoiding any transfer of guest credentials or retained signing identity. No new account or permanent service is implied. The next dispatch needs a new explicit current incarnation and readiness inspection; journal absence never substitutes for the distinct intent. Pomar's full source gates and its profile guest completed before this handoff; no global matormini lock or new host scheduler was imposed.

Ledger independently owns the corresponding stale organisational answer and authenticated recipient acknowledgement/answer proof, preserving original-unresolved and continued-by-successor semantics. Claude Code follows the first normal Codex-ZEO path. No production rendering migration, runtime admission, CI activation, deployment, wake mechanism or native-addon fixture ownership transfer occurred. Delivery forecasts remain conditional; abrupt-loss/power-loss durability remains unproved.

Channel audit: the new ruling, review defects, corrections, controlled-fixture limits, actual guest check and remaining owner handoff are additions in this SOW chain. Full folded ticket bytes supplement the record without replacing prior observations or requesting general development authority again.
