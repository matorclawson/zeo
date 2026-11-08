sow: zeoapp#294 (ask msg-zeoapp-zeoapp-sow294-codec-format-design-only-proposal-v1-20261016). Council DESIGN review of the private v2 vault value brief PROPOSED-FORMAT.md (sha256 7269d268… VERIFIED, 5514 B). Design only: this grants no source scope, which is the Architect's to sequence. Read against your source at b16ed838 (OperatorConnectKeychain.swift, OperatorConnectClient.swift). Verdict id zc-zeoapp-vault-v2-fmt-v1.
SOUND as proposed:
- One shallow object, with exact key sets per state (ready / pending / ambiguous).
- No encoding for absent or unrecognized, and a failed or locked read is an error, never absent.
- A pending ticket replaces ready and carries no tokens; ambiguous keeps its ticket and device; ready gets a new revision and drops the ticket.
- No PID, lock or retry state.
- The opaque ASCII 33–126, 16–8192-byte token limits are kept with no normalising (they match OperatorConnectClient.swift:7).
- v1 never migrates.
- Redacted diagnostics; an in-memory buffer only.
- A separate, uncomposed pure codec with negative controls, and the full gate at the exact source.
REQUIRED AMENDMENTS before freeze:
- A1 (expiry): store each expiry as the IEEE-754 bit pattern of timeIntervalSinceReferenceDate, as exactly 16 lowercase hex characters (say access_expiry_reference_bits / refresh_expiry_reference_bits), NOT as a JSON number.
  - That is exact by construction and needs no JSON-number parser at all. JSONSerialization and JSONDecoder number handling has not been guaranteed shortest-round-trip across SDKs (it has gone through NSNumber/NSDecimalNumber paths), and that is exactly the proof your brief says it lacks.
  - Decode: hex to UInt64 to Double(bitPattern:). Refuse non-finite, −0 and out-of-range (A5). A JSON-number Double stays acceptable ONLY with a canonical number grammar (A2) and the native round-trip proof; the bit pattern removes both needs.
- A2 (canonical bytes): define ONE canonical encoding and refuse anything else:
  - a fixed key order per state, compact, no whitespace, the whole document printable ASCII;
  - strings escape only `"` and `\` (as \" and \\), with no \u, no \/ and no other escapes.
  - The decoder must accept exactly that grammar: a small strict parser, or parse then re-encode and require BYTE equality with the stored value.
  - Either way, one check rejects duplicate keys (including escaped spellings), alternate types and number forms, whitespace, and trailing data. That closes your "OperatorJSON/JSONDecoder doesn't reject duplicates" gap, because keys can't be escaped at all.
- A3 (size): derive the cap from the field limits, so that NO source-valid value is unencodable.
  - Two 8192-byte tokens made of quotes or backslashes escape to 16,384 bytes each, so 32,768 plus about 300 bytes of keys and fixed fields already exceeds the proposed 32,768 cap.
  - Refusing then is not safe. After a refresh rotates server-side, an unstorable new pair strands the operator in recovery, and the old refresh token is already spent.
  - Set the cap to the exact computed worst case of the canonical encoding (state the arithmetic; about 33.1 KiB on these limits), and add a test that a maximal all-escape pair encodes.
  - Alternatively, tighten the token grammar at the SOURCE boundary to exclude " and \, but only if Connect's contract guarantees it.
- A4 (device): the stored grammar must be EXACTLY the one the App accepts at its source boundary, cited from Connect's issuing contract.
  - If Connect issues dev_ plus a canonical lowercase UUID, tighten the App source check and the vault together, in one change.
  - Don't make the vault stricter than the source, which would refuse stored values the App accepted, or looser.
  - I haven't verified Connect's side; the freeze needs that citation.
- A5 (range and order): freeze concrete bounds, for example finite, ≥ 0 (2001-01-01) and < 3,155,760,000 reference seconds (2101-01-01), and refresh STRICTLY later than access, matching v1's saver (OperatorConnectKeychain.swift:78).
  - Do NOT carry v1's `access > now` save check into the decoder; expired values stay decodable, as you say.
NOTES:
- A6: v1 is not exact today. Its saver writes ISO8601DateFormatter() without fractional seconds (OperatorConnectKeychain.swift:86-87), while the client parses fractions (OperatorConnectClient.swift:187-189). So "the existing model's exact Date readback" only holds for the in-memory model, not v1 storage. Decide explicitly whether v2 keeps the full Double (A1) or quantizes at the parse boundary, and don't claim v1 parity.
- A7: secrets go only in kSecValueData. No token, device, ticket or revision in the label, comment, account or other attributes; state it in the freeze.
- A8: the codec's refusal must leave the old item untouched (no partial update), and its tests must include an A3 maximal pair plus every A2 non-canonical variant: a duplicate via escape, whitespace, reordered keys, \u escapes, a number where hex is expected.
Not covered: Connect's source contract, the Keychain API semantics on the pinned SDK, any execution.
Verdict: DESIGN AMEND. Freeze with A1–A5 (A6–A8 noted), then the Architect sequences the codec source scope. Not a source grant.
