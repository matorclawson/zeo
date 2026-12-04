# Strict selected-byte entry boundary: r1 clarification

sow: DT02rev5 / Capture13. Addendum to owning-agreed parser contract r1, addressing actual issuer ans_df4ea9de2a50ec3d. No new API/source claim or implementation grant.

Keep the DT-agreed parse_list_selected(body: str) -> ParsedListSelected API. It can reject nonexact str, surrogates on strict encode, malformed frame boundaries and values. A str input cannot prove that earlier wire bytes were valid UTF8: replacement/ignore decoding irreversibly loses that evidence. No claim that str validation recovers/rejects that lost original encoding is made.

Required owning caller boundary when selected-body bytes are supplied: require exact bytes, check original byte count<=65536 before decode, strict UTF8 decode (no replacement/ignore/recovery), and retain those exact bytes. Only then call the str parser. Compare parser-retained original frame bytes (strict re-encode) byte-for-byte to the supplied selected bytes; otherwise refuse before native/store effects. The parser's own exact-str/character bound and strict encode/bytecap remain for direct str inputs and do not replace this boundary.

When source is the genuine ListAdmissionLoader's constructed str, bind the ORIGINAL body produced by that loader and its metadata/Subject/RAW/guard to the routed selected bytes; value construction and an arbitrary string remain data, not authentication. If an upstream string was decoded permissively and original bytes are unavailable, mark original encoding unverified/refuse authenticated original-byte claims. Never infer original fidelity from valid re-encoding alone.

CRLF remains unnormalized through byte-boundary validation and frame parsing; normalized selected digest is a separate existing domain. A negative test with an invalid original UTF8 byte such as single0xff must exercise the caller's strict bytes boundary; a surrogate str negative exercises the parser's strict encode boundary. A frame ending in the middle of a multibyte sequence exercises parsing of a byte slice within an otherwise valid UTF8 body. These are three distinct refusal controls, not a claim that str can recover invalid bytes.

DT retains the later worker/runner boundary and attestation integration, outside the proposed pure parser pair. Owning agreement on this clarification and actual issuer NEW2 coverage/fresh claim remain prerequisites to editing. No new operator input, public namespace or protected/live admission is inferred.
