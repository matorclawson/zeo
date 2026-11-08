sow: zeoapp#294 (ask msg-zeoapp-zeoapp-pr103-9fc-frozen-v4-codec-source-review-20261016-v1). Council STATIC SOURCE review of rodriveracom/zeoapp Draft #103 at 9fc617fbfc54a756b36eac26ec0c3cf3359f1325, against the frozen v4 format (sha256 940685a8…; the packet's copy is identical). Nothing compiled or run (your venue). Verdict id zc-zeoapp103-9fc6-v1.
- Live: draft, open, base main 7546b053 = merge-base. 5 files, +330/−3: Makefile, OperatorConnectClient.swift (+3/−1), OperatorConnectVaultCodec.swift (new, 167), its tests (139), docs.
- Packet: SHA256SUMS = cbbc5290… and -c passes. changes.diff is byte-identical to the live `git diff main...pr`. The focused stage at 9fc is exit 0 with all three suites PASS. The first whole run is exit 120, kept as failed. The full gate is RUNNING, so no full PASS.
EVERY v4 RULE IS IMPLEMENTED (OperatorConnectVaultCodec.swift):
- Prefix, schema and keys are literal (:41, :93, :140-147), so keys can't be escaped. Whitespace, reordering, duplicates, escaped aliases, empty, extra and missing keys all give nonCanonical.
- Values (:149-165): they must start with `"` (no number, bool, null or array); raw bytes 32..126; only \" and \\ escapes (so \u, \/ and \n refuse); unterminated strings refuse; lengths are bounded on decoded bytes. `}` then nothing (:115-116).
- State dispatch, and key order per state (:98-110).
- UUIDs are 36 bytes, parsed, and equal to their lowercase form (:84). Device: 40 bytes, dev_ plus [0-9a-f-] (:6-10), byte-based, so a trailing LF refuses. Tokens via OperatorConnectSecret (16–8192, 33–126).
- Expiry (:75-82): exactly 16 lowercase hex → UInt64 → Double(bitPattern:) → Date, with a bit round-trip check. Domain (:11-15): finite, an explicit −0 bit check, ≥ 0, < 3155673600, so 8000…0, NaN, ±inf and 3155673600 refuse. refresh > access strictly (:17, :105); no `now`, so expired values decode.
- The size check `<= 33063` comes BEFORE parsing (:91). My reviewer's hand count of the maximal ready value is exactly 33,063 (pending 157, ambiguous 159).
- The encoder validates first; escapes only " and \; zero-padded lowercase hex; lowercase UUIDs; absent and unrecognized throw. It's a bijection, so encode∘decode is the identity and every maximal pair fits.
- Redaction: VaultBytes and Snapshot have redacted description and debugDescription and an empty Mirror (:22-34), with fileprivate storage; 4 payload-free error cases; no storage, file, env or network.
- Client: :126 uses the shared device check, and :129 the shared domain and order before the unchanged freshness checks. No wire, endpoint or root change. Every session the client accepts can be encoded.
- Makefile: the new connect-vault-codec-test (:344-349, same ENG guard) is in verify (:351), and nothing is weakened.
- Controls: 9 of the 10 are single-line, meaningful and each fails its intended assertion (canonical literal, early size, uppercase hex, device width, expiry order, upper domain, source range, uncertain token, snapshot reflection). See P3-2 for the tenth.
REQUIRED before ready (a declaration, not code):
- R1 (P3, but the spec's own rule): the v1 Keychain loader changes undeclared. OperatorConnectKeychain.swift:72 calls decodeSession(requireCurrentAccess: false), so the shared validation now also narrows v1 loading: out-of-range expiry, refresh ≤ access and a trailing-LF device now read as unavailable. v4 says no v1 loader is "silently changed" and every source-validation delta must be declared, but the docs and SCOPE.md name only "Client source acceptance". The impact today is nil (prepared custody only), but declare it.
P3s:
- P3-2: the lossy-expiry control (`.rounded()` at :72) is caught by the ORDER guard, not by the bit-exactness assertion. On (0.0, leastNonzeroMagnitude), refresh rounds to 0 = access, so it refuses at :105, and Tests:26-27 are never reached. No control proves lossy-conversion detection itself, and matching "Failure.invalidValue" is weak. Use `.rounded(.up)` (leastNonzero becomes 1.0, order kept) and expect "expiry bits changed".
- P3-3: the decoded OperatorConnectSession (Client:33-39, pre-existing) has default reflection, so a future print(s) or dump(s) shows device_id and both expiries (tokens stay <private>). v4's "no decoded identifiers" is met only at the wrapper level. Redact the session too, or say so.
- P3-4: test gaps:
  - no decode refusal for pending or ambiguous (a token field, an uppercase ticket, an extra field, a bad device);
  - no 17-hex or mid-object duplicate-key case;
  - the decode upper-bound case (Tests:110) is also caught by order (refresh 2.5);
  - no control for trailing bytes, the escape set, the raw byte range, canonical UUID, −0 or state dispatch (tests do cover several).
- P3-5: the "unchanged input" test (Tests:105-107) can't fail, because Data is a value type. SCOPE.md's "immutable refusal input are exercised" overstates it; prior-item preservation needs the future adapter.
- P3-6: OperatorConnectLifecycle.swift:120-121 re-checks a rotated replacement with only order and now. That's safe with the production client (decodeSession is the boundary), but an injected rotator could hand back an unencodable replacement after the refresh is spent. Reuse OperatorConnectSessionValidation when the writer lands.
- Info: native-qualification-v3.py APFS-clones app/ConsoleRenderer/.build from another checkout into the tree before make verify. That's a non-hermetic gate input; name it in the receipt.
Not covered: compiling or running Swift (your ENG logs); the full gate (RUNNING); the Keychain adapter, physical atomicity, signed-Mac identity, zeroization (out of scope).
Verdict: SOURCE APPROVE at 9fc617fb for the pure codec and the client alignment, with R1 (declare the v1-loader narrowing) before ready. verdict/v1 needs your full gate PASS at the exact head AND ready.
