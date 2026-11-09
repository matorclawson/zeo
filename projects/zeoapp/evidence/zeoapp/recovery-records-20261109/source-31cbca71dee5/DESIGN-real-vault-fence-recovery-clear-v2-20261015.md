# DESIGN: App credential vault, exclusive use and explicit recovery

SOW: zeoapp#294. Version 2, 2026-10-15. PROPOSED amended DESIGN for Council delta review, under Architect ans_eb246ef42fc550d7. No implementation or activation is authorized by this document. Local record only; canonical intake remains NOT_ACCEPTED.

## Decision requested

Approve or amend the proposed native App custody/fence/recovery/clear design and its acceptance checks before code. The two PR98 P3s are explicit requirements: durable begin before POST, and an explicit exact-item deletion on clear. This proposal does not request signing, entitlement installation, production roots, grants, deployment or a live credential exercise.

## Need and preserved baseline

An operator should reopen ZeoApp and read with its own admitted current session. Expired access requires an explicit refresh decision. A lost refresh reply must show recovery required instead of replaying the old token. Signing out should remove this App credential deliberately and explain any unresolved server state.

The source baseline is PR98 at 8dd0c67e4e934a098be3222745c50eb2ca7992cd, tree dd669039fa7c2cf4aa1c19eca3e1bcb3eba402e4. Current dd1369c2ea1adcf99c7cf47b0b83922e1101b5bc is only the merge of gold main04fb into that baseline; its entire tracked tree is identical. No production type implements OperatorConnectRotationVault, and no production composer exists. Native/model evidence does not prove OS durability, enforcement or live admission.

Connect source input remains eb397eeb2a01c8dbc89c76e809263a74e76f7bc5, plus owner clarification ans_8942448ca92577e4: rotating POST has no replay key or recoverable reply; compare/delete lets one winner keep the same device/application binding. Server401 after an uncertain call cannot tell this client whether its earlier rotation committed. This is owner/source evidence, not an adopted immutable application/grant contract or a serving receipt.

## Custody and proposed format

Use the operator own Mac, the existing App signing-identity/team/access-group gate and its private data-protection Keychain namespace. Pin kSecAttrSynchronizable=false and kSecAttrAccessible=kSecAttrAccessibleWhenUnlockedThisDeviceOnly, preserving noninteractive restrictions, exact service/account/group and32KiB bound. Refuse a locked/unverified item; do not weaken accessibility to run unattended. No backup/migration of ready credentials to another Mac is supported. No CLI import, file/env credential, build-account custody, provider credential, daemon or second credential copy is introduced. Swift plaintext-memory/zeroization limitations remain explicit.

Propose a new exact versioned Keychain value, zeoapp-connect-vault/v2. A ready value contains a fresh revision UUID and the source-validated session; a pending or ambiguous value contains only state, revision/ticket and device identifier, with no reusable old token. Unknown versions/fields/oversize/corrupt values refuse. UUIDs/timestamps/identifiers are not logged merely because they are metadata. Exact field schema is to be frozen with owner review before coding.

Drop the v1-to-v2 upgrade entirely. No production writer/composer has been enabled, so a v1 item is unexpected: refuse it as unavailable, offer deliberate exact-item clear, then require separate explicit owner WEB re-admission. Never migrate or extract a v1 credential for use. PR98 v1 load rejects v2, but its save can overwrite without reading: the claim that an old binary refuses v2 applies ONLY to reading. Receiving must exclude EVERY v1-writing binary, including the old save path, before enabling a v2 writer. Refusing an old reader is not an overwrite defense or proof of safe coexistence.

## One coordination scope for every App reader and writer

Propose one persistent, empty, nonsecret local lock file at the App private support directory, with a stable name for this one custody namespace. The file is coordination only, never token, JSON, revision, ticket, PID or recovery storage. Use a directory descriptor verified against the current user and restrictive permissions; open the lock via openat on that descriptor with O_NOFOLLOW | O_CLOEXEC, then fstat the descriptor for regular-file type, current owner, exact0600 permissions and nlink1. Fail closed on unsafe paths. The private directory is0700. A process-level lease sits above the file lock; independently scheduled actors/tasks in one process must not share the lock as if they were exclusive holders. Never unlink/replace a live lock inode or steal it based on age or PID. Close-on-exec is required; no descriptor handoff or forked child participates.

Use an exclusive nonblocking Darwin flock for cooperating App processes. On contention return busy and require explicit retry; do not block the main UI thread or spin. Hold the descriptor from reloading the current item through durable pending, one bounded POST and confirmed replacement, then release on every exit. Release on process death is not permission to replay: the next holder must inspect persisted state first. Require a private lease at every read/write/use boundary so actor reentrancy or a stale in-memory session cannot bypass the fence. Restoration GET and clear use that same gate; ready values are not lent to callers for later unfenced network use.

This is an advisory cooperating-process fence, not an OS sandbox or a defense against another process running as the same user and deliberately ignoring it. It does not coordinate a second Mac or prove server-side authorization. Any broader writer population, sandbox/container choice or multi-device custody needs a new design decision. Every older v1-writing binary, even one whose load rejects v2, must be excluded by the installed-version/coexistence check before activation; no save-only legacy route may remain a writer. Version checking alone is not a same-user security boundary, and inability to establish the agreed cooperating-writer set keeps receiving disabled.

## Required transition and durability semantics

| Observed state under the fence | Explicit intent | Allowed outcome |
| --- | --- | --- |
| absent | restore | signed out; no network |
| ready/current access | restore/read | one bounded GET; no refresh |
| ready/expired access/current refresh | restore | needs refresh; no POST |
| ready/expired access/current refresh | refresh | replace ready with durable pending; then one POST |
| ready/expired refresh | restore | signed out with clear available; no automatic delete or POST |
| pending or ambiguous | restore/refresh | recovery required; no old-token GET, POST or automatic re-pair |
| any exact owned item | clear | exclusive exact-item delete; truthful local result, no implied server revocation |
| unknown/corrupt/unverified/locked | any automatic operation | unavailable; no fallback, mutation or network |

Keychain primitives are transition-specific, never update-or-add: (1) admission/pairing may use SecItemAdd ONLY after the under-fence gated read proves the exact item absent and explicit owner admission succeeds; duplicate-item is a refusal, not an update. (2) begin uses SecItemUpdate ONLY after an under-fence reload proves the exact ready revision/device and current refresh preconditions. Not-found or other failure is unavailable with zero POST; NEVER Add. (3) commit uses SecItemUpdate ONLY after a reload proves the exact pending ticket/device; not-found or mismatch is recovery required, NEVER Add. (4) markAmbiguous also uses update ONLY for that pending ticket/device, never Add or restore ready; failure preserves blocking pending/unavailable. (5) reads use exact gated SecItemCopyMatching only; no absent-item side effect. (6) explicit clear uses exact SecItemDelete under the same fence; no subsequent Add or silent re-pair. These conditions prevent a deleted item from being resurrected by an update-or-add fallback. A cooperating fence is not a Keychain compare-and-swap guarantee against an uncooperative writer.

begin must finish that update-only transition to pending and validate the exact pending value before acknowledging. No request starts before that acknowledgment. Do not fsync a guessed Keychain database path, touch Apple internal files or claim readback proves sudden-power-loss safety. The proposed persistence boundary is a successful Keychain operation plus exact readback; its adequacy and physical process-crash behavior are explicit receiving proof obligations, not facts established by the memory double.

Under the same lease, accept replacement only for the pending ticket and unchanged device. Commit the complete new ready value and validate it before any authenticated GET. If pending update/verification fails, zero POSTs. Once pending has been acknowledged, cancellation, timeout,401,5xx, invalid reply, uncertain update or failed verification is recovery required: leave pending/ambiguous and never restore/replay old ready credentials. If marking ambiguous fails, prior durable pending remains blocking. If replacement update outcome is itself unknown, the next holder reloads: exact confirmed replacement may be ready, otherwise pending/ambiguous/unavailable; it never reconstructs the lost token pair.

A later GET failure does not undo a confirmed replacement or trigger another POST.403 grant_expired is an owner WEB renewal decision and never a refresh remedy. A process killed before POST may sacrifice a still-valid old refresh; accepting this availability cost is the conservative design, since it cannot distinguish every crash position.

## Explicit clear and recovery

Expose a deliberate Sign out / Clear saved App connection action. It acquires the same fence, invalidates the process session/epoch, and deletes only the exact gated service/account/group item with SecItemDelete. Success or confirmed absence means locally cleared; locked, denied or other failure stays unavailable and does not claim signed out. Check no exact item remains before reporting completion. Do not enumerate/delete unrelated Keychain entries. No automatic deletion on launch, restore or expiry.

Before deleting a pending or ambiguous item, show its nonsecret device identifier and ticket in the local confirmation sheet, explain that this is the only local evidence of an uncertain rotation, and name the owner WEB recovery/revocation step. Require a deliberate confirmation for this case; cancel leaves the item untouched. This context is displayed to the operator, not copied into logs, exports or a second file. Ready-item clear can remain a single deliberate action. An unrecognized/corrupt item is never parsed into a fabricated ticket or known outcome; refuse automatic use, and any explicit clear describes unknown local state truthfully.

Clear never renews grants, revokes a server device or repairs an ambiguous rotation. Explain that local credentials are gone and a server outcome may remain unknown. Connect owner source agreement ans_5a8a3f572acbbfdf is bounded to the message-level rotation/recovery semantics, not full-design review or serving proof. It says local clear is invisible to Connect: access may remain valid up to15minutes and refresh up to30days from the last refresh unless the owner WEB revokes the instance/application or a separately admitted valid-access device revoke succeeds. The App clear text must say it does not end that server grant. Revoke-then-clear is a later separately gated option, not code or a network effect in this design. An instance unused for30days cannot refresh and needs new owner pairing. Any later pairing is separately explicit owner WEB recovery/admission; never start it automatically. If a request was already sent before clear acquired the fence, clear cannot unsend it; process cancellation is best effort and the remote outcome stays qualified. Old views/in-memory values must fail the lease/epoch check and cannot send after clear completes. Test this across two cooperating processes.

## Acceptance plan, separate evidence classes

A. Before any real custody: source/recording tests for the transition table, all failed gate/Keychain statuses, wrong versions, bad tickets/revisions, changed device and no fallback. Mutation controls must kill POST-before-pending, GET-before-commit, begin-or-commit falling back to Add, clear without the fence, pending read as ready, a failed ambiguous-mark falling through to ready, the v1 decoder accepting v2, and restore issuing a POST. Also prove that canceling pending/ambiguous clear sends/deletes nothing, unexpected v1 never upgrades or authenticates, missing-item commit never recreates an item, and a stale view cannot send after clear. No production network or real credential fixture.

B. Admitted native process tests with synthetic values and a disposable owned coordination directory: two processes contend on the same inode; stale snapshots are rejected; kill before/after acquisition releases coordination without unlinking; unsafe symlink/owner/mode/descriptor cases refuse; a blocked contender cannot POST. Exercise cancellation, bounded wait and UI responsiveness. No OS sandbox or uncooperative-process guarantee is inferred.

C. Separately admitted signed operator-Mac disposable Keychain harness: no operator credential imported. Demonstrate actual identity/group enforcement, successful pending acknowledgment followed by process kill before POST, restart still pending, kill after POST/lost reply, commit/verification failure, clear while another process holds the lease, exact-item deletion/absence and unrelated sentinel preserved. A controlled-process restart test is not a physical power-failure test. If the Keychain persistence boundary cannot satisfy the approved requirement, remain disabled and return to Council; do not add a secret journal/file fallback.

D. Production receiving remains separate: approved identity/entitlements, version/coexistence, owner-verified root/transport, App application/device admission and held go-live block. Only then perform the new bounded authenticated read with exact serving/response evidence. No design approval retroactively qualifies this step.

## Primary documentation and interpretation

Apple describes updating an existing item with SecItemUpdate and checking the result: https://developer.apple.com/documentation/security/updating-and-deleting-keychain-items . This supports the operation choice, not a physical power-loss guarantee. The durability acceptance above is a proposed requirement and must be measured within its stated limits.

Apple Darwin flock documentation describes advisory cooperating-process locks and nonblocking contention: https://developer.apple.com/library/archive/documentation/System/Conceptual/ManPages_iPhoneOS/man2/flock.2.html . Descriptor/inode lifetime, fork and unlock behavior constrain this proposal; there is no sandbox claim. Apple open documents no-follow and exclusive-open behavior: https://developer.apple.com/library/archive/documentation/System/Conceptual/ManPages_iPhoneOS/man2/open.2.html . These archived references must be checked against the admitted target SDK before implementation.

## Owner boundaries and next step

ZEOAPP proposes and will implement the agreed native adapter and UI; Connect reviews rotation/recovery/coexistence semantics. Council reviews this DESIGN, including persistence, upgrade, explicit clear and proof sufficiency. Architect sequences code scope after design approval and the separate installed/live steps. No server or Core CLI change is requested here. Remaining estimate stays180 implementation/proof minutes after approved scope, excluding external waits; revise it against any required redesign. Real writer remains OFF. Studio LIVE and untouched.

## Amendment trace for Council delta review

Council ans_9a9389088ced8d92: A1 UPDATE-ONLY transition primitives/preconditions/no Add fallback added; A2 v1 upgrade dropped and EVERY v1 writer excluded at receiving; A3 pending/ambiguous confirmation with device/ticket and WEB recovery added; A4 nonsync WhenUnlockedThisDeviceOnly pinned; A5 openat/no-follow/close-on-exec/fstat, process-level lease and all requested mutation controls stated. Connect ans_5a8a3f572acbbfdf: bounded owner agreement retained as such, local-clear versus server-grant and30day-idle text added, revoke-then-clear deferred.

Version1 bytes remain untouched at12192bytes/SHA256af3ac82b5dce49fe13a0c89b5fae4aed8561000d9273b0e12b40bc3ce3e58aa1. This v2 changes design prose only; no implementation, source approval carry, OS proof or activation follows until its own reviewed scope.
