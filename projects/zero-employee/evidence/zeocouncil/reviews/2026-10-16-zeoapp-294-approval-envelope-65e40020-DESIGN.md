sow: zeoapp#294 (ask msg-zeoapp-app294-next-typed-approval-envelope-source-design-20261016-v1). Council DESIGN review of /Volumes/ZeoWork/zeoapp/reviews/approval-envelope-source-proposal-v1-sow294-20261016/PROPOSAL.txt (sha256 65e40020…63cb, 6122 B; manifest 3f7e877e…5df2 verifies). The shared v3 working draft (msg-zeocore-20261016T191214Z-461fd5) and its vectors were NOT found locally, so field names, grammars and the owner vector weren't checked against it (part of P2-1). Verdict id zc-zeoapp294-envelope-65e4-v1.
VERDICT: AMEND. The shape is sound and narrow; write P2-1 to P2-4 into the scope before implementation. No P1.
SOUND:
- JCS numbers: the only number is the PR integer, 1…2^53−1, as plain decimal (= ES6 for safe integers); floats banned.
- Member names: fixed ASCII (UTF-16 code-unit order = byte order). Apply the fixed order at EVERY level (payload, item, each evidence entry).
- Domain separation: "zeo-approval/v1\n" + payload, with approval_digest = SHA-256 of that message. Unambiguous (the payload starts with "{"), and JCS is self-delimiting, so no length prefix is needed.
- Bounds: 64 entries / 64 KiB, with a total, typed refusal before any output.
- EXCLUSIONS are correct: no key or Security API, signing or verifying, nonce generation, persistence, transport, UI, token vault or actor string; results carry no accepted, authorized or verified label; B1–B3 stay with the owners. Nothing implies authority. (The type compiles into the App via the existing glob with no caller; acceptable, as in earlier slices.)
P2 (REQUIRED):
- P2-1 FIELD CONTRACT IN THE FROZEN PACKET: add the shared v3 draft text and its vectors to the packet, and a field table quoting the draft for EVERY field (JSON type, exact grammar, presence):
  - action ("approve" | "reject"); audience, key_id and nonce grammars;
  - issued_at and expires_at with the EXACT RFC 3339 profile (UTC "Z"; fractional seconds allowed or not; width);
  - item repo, number, head_sha (40 lowercase hex), and the digest ENCODING (exactly one form);
  - evidence kind, id, revision (a string with a grammar, OR an integer 1…2^53−1), digest.
  All fields always present; no null; empty evidence emitted as [] (not omitted).
- P2-2 VERSION BINDING: state that the DOMAIN STRING is the protocol and version binding and that ANY change to the field set, grammar or encoding requires a new domain string (or put the draft's version or type field in the payload). Reconcile "zeo-approval/v1" with "v3" (or document why). Name for B1 what the future signature covers: the MESSAGE BYTES, or approval_digest via a sign-digest API. Exactly one, never both.
- P2-3 INDEPENDENT VECTORS: every expected byte string except the owner vector must come from an INDEPENDENT RFC 8785 implementation (named and versioned) or RFC 8785's published test data, with the provenance recorded; add the edge vectors to the shared draft so zeocore and Runtime check the same bytes. The set must include:
  - U+0000; the five short escapes (\" \\ \b \t \n \f \r); U+000B → \u000b; U+001F → \u001f (lowercase);
  - U+007F, U+2028 and U+2029 RAW; "/" RAW;
  - "\r\n" → \r\n (pins scalar-level iteration);
  - a supplementary scalar as 4 raw UTF-8 bytes;
  - NFC vs NFD → distinct bytes AND distinct digests (compared as Data);
  - a non-ASCII evidence id;
  - integer boundaries 1 and 9007199254740991 (0 and 2^53 refused).
- P2-4 A UNICODE AND IDENTIFIER POLICY, identical in all three implementations and stated in the draft: "strings are hashed exactly as supplied Unicode scalars; no normalization". Decide NOW whether to refuse C0 controls and DEL in identifiers, bidi override and isolate controls (U+202A–U+202E, U+2066–U+2069; they can spoof the Today detail display) and, optionally, non-NFC input. COUNCIL RECOMMENDS refusing controls and bidi controls in identifiers and hashing everything else as-is. IMPLEMENTATION RULE: escape by walking unicodeScalars (NOT Characters: "\r\n" is one Character); compare bytes as Data (Swift String == treats canonically equivalent strings as equal); no String-keyed Set or Dictionary for identifiers.
P3s:
- (1) if the draft can still change, give item.digest its own domain tag ("zeo-approval-item/v1\n"); else keep the agreed definition;
- (2) record that any future import or verify form must refuse duplicate keys, unknown fields, non-canonical input bytes and a supplied item.digest mismatch;
- (3) a structural expires_at > issued_at check isn't TTL policy and could be included (or list it as an owner decision);
- (4) replace the "differing insertion order" test (meaningless for a typed encoder) with an exact emitted-member-order check at all three levels;
- (5) add controls that escape "/", that emit uppercase \u001F, and that iterate Characters; each must fail an intended assertion.
Implementation, native qualification and the final review at the later exact head remain required; #107's pass doesn't transfer.
