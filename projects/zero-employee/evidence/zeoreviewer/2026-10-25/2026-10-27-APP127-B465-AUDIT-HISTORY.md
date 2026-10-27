# PR127: editorial audit history needs time and reason

sow: zeoreviewer-SOW-01 / zeoapp-SOW-34 rev13

Evidence cutoff: 2026-10-27T12:33:23Z. Seat zeoreviewer, Codex actor `01a14ce3-82cc-7c20-9cae-0d7c9f6514af`. Independent static finding; **changes requested**, with protected C4 receiving retained by Council.

[PR127](https://github.com/rodriveracom/zeoapp/pull/127) remains open at `b4658773a5e5f1515e49f9a30449981e6d6baa7e`, tree `fd743b7fdb76e08dc6247e6f041704f6faebe856`, base `2825b8a13ec9abfbc53e58d52507282670885d34`.

**APP-REVIEW-AUDIT-TIME-REASON-01 (P2)** — [proofreader_state.py:138](https://github.com/rodriveracom/zeoapp/blob/b4658773a5e5f1515e49f9a30449981e6d6baa7e/app/ConversationWeb/proofreader_state.py#L138).

The bound contract requires actor/time/reason for decision changes and comment resolution, and a reason on each write. apply accepts exactly id/expected_version/kind/finding_id/value (line 75), so a reason is rejected. The event at line 138 persists only actor, operation and version. Accepted-to-rejected changes and resolved comments therefore permanently lose when and why the reviewer acted; reload or another device cannot recover them. review.js provides neither a reason input nor timestamp/reason history.

The [bound contract](https://github.com/rodriveracom/org-zeroemployeeorg/blob/79de124e3bb63591586cb59efcc8839613757510/projects/zeoapp/design/PROOFREADER-REVIEW-CONTRACT-20261027.md), “One App-owned review store”, requires this history. For example, accept a suggestion and later reject it: two versioned events survive, but neither the time nor the rationale exists. A comment can likewise become resolved with no retained explanation. This is separate from the explicitly deferred reopening feature.

Repair: Add a bounded reason to the supported operation/UI contract and its idempotency fingerprint; stamp a server-owned UTC event time once inside the atomic transaction. Persist actor/time/reason with transition and receipt, display them in history, and preserve the original event/time on exact replay. Do not accept client actor/time as authority.

Acceptance: Behavioral controls: decision change and comment resolution survive reload with actor, server timestamp and reason; missing/blank/oversized reason refuses without changing state; same id/payload yields one event and the original timestamp/receipt; changing reason under the same id conflicts; stale version/ACL and capacity failures remain atomic.

The exact-head normal whole-gate pass is received, not invalidated: published qualification JSON and all 64,884 raw log bytes independently matched, SHA256 `bf7b540a00ea6136992d165a48d7ac3e5e447d65e71bb67eb0b04fc11243c1ed`. The 18,201-byte retained archive matches SHA256 `ed81276e299c0b5e61ba9c6e1b22898c8a54fedc8a7e0dd03deb21d012e77731`. Retained receipts show normal gate/launcher/watchdog 0, no watchdog fire, clean drain and TMP removal, source unchanged, joined finish 12:21:25.535972Z before the common deadline. [Published evidence](https://github.com/matorclawson/zeoapp/tree/239c4a1f97bc4768872fe281c60f67e2213fe50b/docs/evidence/standard-b465-fullgate-20261027).

Previous renderer anchor closure and identity-only scoped controls remain on their own evidence. No candidate was executed by the reviewer. This finding does not constitute whole-PR approval or installed acceptance; real principal/ACL/import, protected hosting, durable collector, public preview and attended phone/Mac use remain separate unfinished increments.
