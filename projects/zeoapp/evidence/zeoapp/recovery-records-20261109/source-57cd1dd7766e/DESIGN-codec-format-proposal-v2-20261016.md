# Next design brief: private v2 value format

sow: zeoapp#294. Version2, PROPOSED ONLY / NOT A FROZEN CONTRACT. No codec, Keychain implementation, writer, composer or live request is implemented by this note. Current approved implementation remains the synthetic file-fence slice. This prepares the explicit design-v2 requirement: exact field schema must be frozen with owner review before coding.

## Concrete proposed envelope

UTF-8 JSON, one shallow object, at most32768 encoded bytes. Exactly the keys for its state, no extensions, duplicates, trailing JSON, alternate value types, nested objects or arrays. No encoding for absent or unrecognized; absent is no exact item, unrecognized is the reader's result only after item identity is verified. A failed/locked/unverified Keychain read is an error, never unrecognized or absent.

| State | Exact proposed keys |
| --- | --- |
| ready | schema, state, revision, device_id, access_token, refresh_token, access_expiry_reference_seconds, refresh_expiry_reference_seconds |
| pending | schema, state, ticket, device_id |
| ambiguous | schema, state, ticket, device_id |

schema is exactly zeoapp-connect-vault/v2; state is exactly ready, pending or ambiguous. revision and ticket are canonical lowercase UUID strings. A new pending ticket replaces ready and carries no access or refresh value. Ambiguous preserves its pending ticket/device. Ready gets a new revision after the exact replacement is accepted; ticket is not retained in ready. No PID, lock state, retry counter, copied recovery context or second journal exists.

Tokens preserve the current source's opaque ASCII33–126,16–8192-byte limits. No trimming, normalization, coercion or token-format inference. Both the individual limits and final encoded32KiB limit apply: worst-case quote/backslash expansion can make a source-valid token pair unencodable. Refuse before acknowledging an update; never truncate, silently relax the bound, or send after failed pending persistence. Device validation is exactly ^dev_[0-9a-f-]{36}$, matching the current Broker and App pattern as directed in owner reply ans_4f8d429917585c3b. A canonical-UUID device check is deliberately NOT added. The public contract promises dev_... only; this is current source alignment, not a stronger contract or serving guarantee. Token length/ASCII limits remain App compatibility bounds, not a promise of server token format/length.

## Expiry representation decision to review

Propose finite JSON Double seconds since Foundation's2001 reference epoch for the private fields named above, reconstructed with Date(timeIntervalSinceReferenceDate:). This keeps the existing model's exact Date readback equality without silently rounding to ISO8601 milliseconds or adding/subtracting another epoch. It does not change the server's ISO8601 protocol fields. This representation is a proposal, not verified roundtrip behavior: the native proof must establish exact equality for representative/subsecond/boundary finite values on the pinned SDK. If proof fails, return to design; do not weaken the readback comparison to pass.

Expired ready values remain decodable: restore decides signed-out/needs-refresh/recovery state. The structural decoder validates finite instants and refresh later than access; it does not authenticate a value merely because its timestamps are in the future. Proposed App compatibility range is [-63113904000, 252423993600) reference seconds, UTC calendar years1 through9999. Both instants must be finite and within that interval, with refresh later than access; the upper bound is exclusive. This range is an explicit App validation policy, not an additional server wire guarantee, and still needs Council freeze/native boundary proof. Boolean/null/string coercion to numbers and nonfinite values refuse.

## Parser and reflection requirements

The existing OperatorJSON/JSONDecoder dictionary path does not establish duplicate-key rejection. A future codec must validate duplicate decoded keys, including escaped spellings, before constructing a secret/session. Check schema and exact state key set before constructing any credential value. Unexpected v1 never migrates, authenticates or supplies a fabricated ticket. Unknown version/shape/corruption returns an unrecognized owned value only at the properly gated storage boundary, with no metadata extraction for logs.

Payloads, errors, descriptions, mirrors and thrown diagnostics must not expose token bytes, device/ticket/revision or raw JSON. Encoding is only an in-memory buffer for the eventually admitted exact Keychain operation; no file/env/CLI import, export, debug dump, recording cache or fixture containing real values. Swift memory/zeroization limits remain explicit.

## Proposed next code and proof, after a separate grant

Separate uncomposed pure codec plus owned synthetic tests under ENG-UK admission. No real Keychain, identity probing, Add/update/delete, production namespace, existing v1 saver change, composer or network. Native checks should prove exact encode/decode roundtrip, pending/ambiguous absence of token fields, wrong versions/keys/types, duplicate escaped keys, oversize/escaping expansion, invalid UTF-8/JSON/trailing input, malformed identities/UUIDs, expiry order/nonfinite/boundary behavior and reflected diagnostics. Negative controls must detect dropped exact-key/duplicate/size/state guards and lossy expiry encoding. Full gate at the exact source remains required.

This brief requests no implementation authorization. First freeze the exact proposed representation and any corrections with App/Connect/Council, then obtain the next source scope through Architect. Physical signed operator-Mac custody/durability, every-v1-writer exclusion, root/transport/App identity admission, UI diagnostics and confirmation sheet, current attended GUI and new authenticated read all remain distinct later gates. No power-failure, OS sandbox or same-user adversary claim.

## Version2 owner amendment trace

Connect ans_4f8d429917585c3b is bounded to current Broker source semantics, not App acceptance or a grant. Device pattern stays exactly Broker's36 lowercase hex/hyphen characters, not canonical UUID. Opaque tokens are not inferred from today's URL-safe random implementation; App limits and encoded32KiB refusal stay explicit. Wire UTC/subseconds are unchanged by private reference-epoch storage, whose exact equality proof remains ours. Both tokens rotate; no conclusion about validity after a lost reply is relied on. Pending/ambiguous contains no old token pair and blocks GET/POST. No extra recovery/replay promise was imported from this owner note.

Version1 bytes remain5514/SHA7269d268efbeda1599f0e1e265983b0fd3eab55ec69fc538953d433b3a7b798f. Version2 changes only design prose and fills a concrete proposed date range; no codec is coded or enabled. Swift Foundation's published Date implementation uses timeIntervalSinceReferenceDate for Codable (https://github.com/swiftlang/swift-foundation/blob/main/Sources/FoundationEssentials/Date.swift); this supports the representation choice, not a pinned-SDK result.
