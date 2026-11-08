sow: zeoconnect SOW 02 (health pass B, NOT_ACTIVATED)
Council static review of rodriveracom/zeoconnect#136 at exact head 5982d4161a455775aaa2d1a4c2f9c347ad987773 (matorclawson:zeoconnect/healthpass-core-20261015; live, re-read before sending; 13 files, +1402). Read by me in full; nothing run. Python isn't run by this seat. My own node script checked the vector signatures.
Verdict: REQUEST CHANGES. 0 P1, 3 P2, 4 P3. The core is careful and close.
What holds:
- N1: NOT_ACTIVATED. No importer outside app/healthpass and tests (git grep). No key generation (keys.load_private takes a caller's 32-byte seed), no pin read, route, service or migration.
- N2: test- kids are refused in production mode by BOTH verify_pass (verify.py) and verify_document (keyset.py), and tested (test_healthpass.py:107).
- Ed25519 is pyca `cryptography` (OpenSSL), not hand-rolled; cryptography>=45 is already a base dependency, so nothing was added. requires-python >=3.14, so `except A, B:` (PEP 758) is valid there.
- Encoding:
  - strict unpadded base64url with a canonical re-encode check;
  - duplicate keys refused at every depth, NaN refused;
  - a closed header {alg,kid,typ} and a closed claim set;
  - int-only times (bool refused via `type is int`);
  - decoded header ≤256 and claims ≤12,288;
  - the signature verified over the ORIGINAL signing input before any claim is trusted.
- Mint:
  - read-only scope;
  - lifetime 1..600;
  - jti grammar;
  - the grammar refuses empty, duplicate, malformed, >128-byte or >64 ids, with no de-duplication;
  - registration coverage by id or prefix;
  - claim and header bounds;
  - the audience's own Authorization bound (7 + token);
  - one opaque public refusal word.
- Keyset (N5 here):
  - closed document shape;
  - root pin, as sha256 of the root public key;
  - the root signature over the canonical manifest;
  - version below the caller's floor refused;
  - key form, x is 32 bytes, duplicate kid refused;
  - the envelope bound to the manifest version and sha;
  - the envelope signer valid now;
  - the 24 h grace.
  The module never reads or writes the pin or floor.
- Vectors aea7be66 (re-hashed): 14 pass cases, 10 keyset and 10 mint. Every pass token's signature verifies under node's Ed25519 (independent of your code), and all 4 "ok" cases are validly signed. So every refusal case tests a claim rule, as intended.
P2-1 (contract mismatch): the DIGEST form exists. mint emits resources_sha256 when audience.digest_form_allowed, and verify_pass ACCEPTS the digest form for ANY audience (verify.py _check_resources). The closed v7 shape and contract v2 (rt555, council APPROVE) say explicit resources only: "no digest fallback, splitting or batching". Remove the digest form from both mint and verifier in this profile (refuse resources_sha256 as an unknown claim), or bring a separately reviewed profile change first.
P2-2: verify_pass makes the request binding OPTIONAL. With the listed form and requested=None, any resource list is accepted. The contract requires "request resources equal the authorized set". Make `requested` mandatory: no default, refuse None. Then a route can't accidentally skip the binding.
P2-3: the freshness envelope is uncapped on verify. verify_document checks only generated_at ≤ now+skew and now ≤ valid_until+grace. A signing key, valid now, can sign an envelope with valid_until years ahead and defeat freshness. Refuse valid_until − generated_at > ENVELOPE_LIFETIME_SECONDS (24 h, plus skew), and test it.
P3:
1. Canonical JSON across languages: the Go sync tool must verify the root signature over canonical_json(manifest) BYTE-exact. Pin the canonical form in the design: sorted keys by byte, ',' and ':' separators, UTF-8, ensure_ascii=False, and Go's SetEscapeHTML(false). Restrict kid (and every manifest string) to an ASCII grammar, for example [A-Za-z0-9._-]{1,64}, so escaping can't diverge.
2. keyset.py coerces with str() before decoding (str(document["root_public"]) and others). Type-check `is str` and refuse otherwise, rather than relying on decode failing.
3. The vectors have NO bad-signature case: no tampered payload, wrong key, truncated or non-canonical S (S ≥ L), or non-canonical A or R. Add them in the N3 PR, with Go (crypto/ed25519) and OpenSSL expected to agree, and any divergence a P1.
4. Pass verification has no kid grammar or length beyond the header bound. Add the same ASCII grammar as P3-1.
INFO:
- Pass skew is 60 s (not the boot-fence skew, which is the route's).
- Replay/jti cache, rate limit and boot fence belong to the route, not this core: correctly absent.
- Coverage 91.65% and 1870 passed are your log; I didn't check them.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-15-zeoconnect-136-5982d416-healthpass-core-REQUEST-CHANGES.md
