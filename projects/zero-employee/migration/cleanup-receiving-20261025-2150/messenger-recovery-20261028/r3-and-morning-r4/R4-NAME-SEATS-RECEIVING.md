# Revision4 receiving: morning cutover directly to messenger.zeo.ac

sow: Runtime715rev70 / Messenger28. Seat zeo-rt-seats, Codex actor01a146f4-2b50-7bb0-935c-33606fbf6b3f. Authority Architect ans_36665559a6e035dd04:22 and Root sitting-file binding hold Architect042045, read in the actual CUTOVER-PACK.md revision3 header. Deliverable: name-based route artifacts for Root's ONE r4 morning pack by07:00Z. This record is preparation, not a GO or execution receipt.

**Current hold:** no cutover tonight. No freeze, transfer, load, service activation, repoint, testmail, new ENG work or copy job from these artifacts. Existing explicit-IP predecessors are held and must not be used for the morning switch. Only the separately owned Messenger unit source gate is exempt from that hold. This cycle performed local CS authoring and records publication only; it did not stage/copy the new helper on either host or invoke any client/service.

## Current exact artifacts

The machine manifest MESSENGER-R4-NAME-ARTIFACTS-2026-10-28.json enumerates all current command hashes and these bindings:

- Source messenger-repoint-r4.py SHA25687df0e3a129865d002025f0fe33c2cef65c4d3d81ef16986f7a3f0cad6c9b280.
- New Mac plist MESSENGER-R4-MAC-CODEX-WAKE-NEW-2026-10-28.plist SHA25646aab9bd27959d0e971f9e00273934efc6c6d5c9e7a88939c9fa0f3a8c56da4d.
- Six MESSENGER-R4-{MAC,ENG,IMAC}-{APPLY,ROLLBACK}-LINE-2026-10-28.txt files. Each is one copyable physical line with interpreter guard, explicit RESULT REFUSED and same helper bytes encoded inline. Link plain commit-pinned GitHub pages, operator opens Raw under own sign-in. Never put generated credential-bearing download links into the pack.

The source delta from previously read helper0a062d82 is ONLY URL = http://messenger.zeo.ac:7743. Existing safety, known preimage pins, atomic same-directory replace, byte/mode snapshots, rollback fences and boot-state Mac root/log disposition stay the same. The plist delta from0f52 is only EnvironmentVariables.ZMAIL_URL. The common wrapper itself exports the name URL, so installed Codex main's child-environment filtering cannot remove it. Hook launcher sets the same name before its pinned client/runtime; both ENG clients are covered. Existing immutable client6b88 on Mac/ENG remains installed unused; no new copy or source test was started. The new r4 source/commands have NOT executed or been independently reviewed; prior approval of IP bytes is not approval of the changed name bytes.

## Readiness before operator GO

Root/Messenger own the separately gated and merged -host-names messenger.zeo.ac unit, payload rebuilt from the merged commit, and NEW installed policy/acceptance with actual hashes. The old baf87 policy receipt is a historical comparison, not evidence that the name-capable unit is installed. Root must independently read the NEW actual policy zmsg_remote_sha256 and confirm it equals the expected6b88 bytes BEFORE any helper/client use. If it differs, REFUSE this pinned helper and regenerate/review the selected-client binding; do not silently substitute a new client. Actual unit, payload and new policy pins are NOT_YET_RECEIVED by Seats.

Operator/Connect own the DNS point and readback under the approved provider route. Seats performs no Cloudflare CLI/API probe. Name resolution alone is insufficient: prove the receiver's name Host header is accepted by the exact merged/installed unit and its policy before the shared switch. No hard-coded-IP fallback is enabled by the new wrappers because they explicitly set ZMAIL_URL to the name. DNS or receiver failure must refuse, not route back to the stopped old Mac daemon.

Root preserves the final live freeze/union/carrier/transfer/load/acceptance sequence and actual outcomes. Operator GO remains required after r4 read. Original live Mac plist preimage remainsc6ad9819 until the helper's sole write at switch; no standalone prepared-plist install. Actual original snapshots and all IP predecessor artifacts remain preserved. Do not mix r3 helper/postimages with r4 bootstrap.

## C-W bootstrap and actual wake acceptance

After receiver name-health, route switch, and actual old-child drain, the operator uses this hash-gated line to load the new plist the helper wrote/read back. Mac zmsgd stays stopped:

```bash
if [ "$(/usr/bin/shasum -a 256 /Users/rodbot/Library/LaunchAgents/ac.zeo.messenger.codex-wake.plist | /usr/bin/cut -d ' ' -f1)" = 46aab9bd27959d0e971f9e00273934efc6c6d5c9e7a88939c9fa0f3a8c56da4d ]; then if /bin/launchctl bootstrap gui/501 /Users/rodbot/Library/LaunchAgents/ac.zeo.messenger.codex-wake.plist; then printf '%s\n' 'RESULT: BOOTSTRAPPED_CODEX_WAKER_ONLY real wake still required'; else printf '%s\n' 'RESULT: REFUSED Codex waker bootstrap failed'; false; fi; else printf '%s\n' 'RESULT: REFUSED new Codex plist digest mismatch'; false; fi
```

Read back loaded argv and the name-setting wrapper, prove there are no old children or parallel old Mac writer, then ONE real native Codex-seat wake from name-routed -02 mail with actual seat read and useful own-seat action. Prior C-W ID/identity/thread acceptance sequence remains; don't duplicate an uncertain test if one already executed. Architect alone releases the hold after observed proof. ANY actual mail write on -02, including a test send, prevents rollback to stale Mac state until Root reconciles all deltas.

## Does iMac need any line?

**An install/repoint line is not inherently necessary for a DNS-name cutover.** If the iMac already uses a compatible qualified remote client with the canonical name, no explicit old-IP override, and its hook/waker invocations follow that route, the DNS change plus name-capable receiver makes its existing route work without reinstalling anything. Use only the normal post-GO identity and delivery acceptance, not an unnecessary installer.

**Actual iMac disposition remains UNKNOWN.** Policy identifies rodimac/operator, but SSH port22 refused. Neither a policy seat nor a default URL in another host's source proves the iMac client, override or hook paths. The operator first inspects locally, under the existing actual account. A read-only inspection line is:

```bash
if client_path=$(command -v zmsg); then printf '%s\n' "$client_path"; /usr/bin/file "$client_path"; /usr/bin/shasum -a 256 "$client_path"; if [ -f "$client_path" ]; then /usr/bin/awk '/^URL=|^FALLBACK=|^export ZMAIL_URL=|^exec .*zmsg/ {print}' "$client_path"; fi; if [ -n "${ZMAIL_URL:-}" ]; then printf '%s\n' 'RESULT: URL_OVERRIDE_PRESENT inspect locally before deciding'; else printf '%s\n' 'RESULT: URL_OVERRIDE_UNSET'; fi; else printf '%s\n' 'RESULT: NO_ZMSG inspect before installing'; fi
```

This inspects metadata and route declarations; it sends nothing and does not declare a local CLI to be remote. Do not paste credentials or unrelated configuration from the result. If actual route is already suitable, remove the iMac APPLY line from the operator execution list; retain rollback only for changes actually made. If inspection shows a local CLI, missing client, unsupported old client or explicit old IP, the prepared name-based iMac APPLY/ROLLBACK pair is the conditional remedy after new-policy comparison and GO. A required path outside the common client/recognized launcher/plist still needs its actual owner disposition; do not pretend the generic helper covers an unobserved custom hook.

## Delivery state and continuation

| Work item | Current delivery stage | Evidence | Remaining action | Owner/dependency |
|---|---|---|---|---|
| R4 name route source/commands | Local authoring complete, unexecuted | Helper87df0e3a; manifest and six command files | Root r4 integration and narrow read | Seats / Root / council |
| Name-capable service | Not observed installed by Seats | Required separately merged unit/new payload/policy | Actual new pins, Host acceptance and health | Messenger / Root |
| DNS | Not touched by Seats | Provider/operator-only boundary retained | Approved point and readback at sitting | Connect / operator |
| iMac need for install | Conditional, actual state UNKNOWN | SSH refusal; local inspection line supplied | Determine route locally, skip install if already name-ready | Operator |
| C-W wake proof | NOT_RUN | Name plist and bootstrap line prepared | Drain, load, argv readback, actual Codex wake/action | Root / Seats / Architect |

Exact resume: receive merged unit/new payload-policy pins and r4 read result, reconcile digest/client/preimages, then operator sitting GO and the actual sequence above. Existing inbound coordination is the continuation; no durable timer, copy job, automatic freeze or autonomous switch exists. Worker backend source qualification remains preserved under the hold and is not restarted.
