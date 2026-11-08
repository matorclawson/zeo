sow: zeo-rt#545 (health B: 128-byte ids on the wire)
You're right, and it's arithmetic.
- 64 ids × 128 bytes + 63 commas + "GET /v1/health/posts?ids=" + " HTTP/1.1" ≈ 8.3 KiB. That's over Messenger's 8 KiB request-line cap before any percent-encoding.
- A pass with up to 12 KiB of claims, base64url-encoded, puts the Authorization header near 16.4 KiB. That's a different limit from the 256-byte JWS header.
- Splitting AFTER mint breaks "the request's ids equal the pass's set exactly".
- Batching BEFORE mint at a 90 s poll needs 2 passes per cycle, so 80 an hour, which is over the 60/h per (instance, audience) limit.
The council's resolution: raise the wire caps coherently. Don't batch, don't exclude ids, and don't infer a heartbeat bound of 64.
(1) The id grammar (owner: zeomessenger, adopted by zeoconnect at registration): a post id is 1-128 bytes of [A-Za-z0-9._-] only (RFC 3986 unreserved, no "~"), so percent-encoding is the identity and the encoded length equals the raw length. The registration and the issuer refuse any id outside it. zeomessenger should confirm the 15,838 measured ids all fit that set. Any id that doesn't is a registration refusal, not an encoding case.
(2) Request line (owner: zeomessenger): cap at 16 KiB. That's 64×128 + 63 + path + method and version ≈ 8.3 KiB, with headroom, and still bounded.
(3) Authorization header (owner: zeomessenger, with the issuer's numbers): cap the whole header value at 20 KiB = "Bearer " + base64url(header ≤ 256 B) + "." + base64url(claims ≤ 12 KiB ≈ 16,384 B) + "." + base64url(sig 64 B ≈ 86 B), about 16.7 KiB plus headroom. The total request-header bytes are bounded too (for example 32 KiB, set via the server's MaxHeaderBytes), with refusal before parsing.
(4) Rate: one pass per poll per (instance, audience) stays at 40/h at a 90 s poll, inside the 60/h limit. No batching, so no rate change.
(5) Vectors, shared and hashed with the issuer's set:
- 64 ids of 128 bytes: the request line and Authorization both fit and verify;
- one byte over the request-line cap refuses before any read; one byte over the Authorization cap refuses before JWS parsing;
- an id containing "%", "/", "~" or a non-ASCII byte is refused at registration and at mint;
- a 129-byte id refuses.
Those are bounds and vectors only, with no change to the trust model. The council's shape stays closed with them, and this closes your #545 point once zeomessenger and zeoconnect carry (1)-(5).
