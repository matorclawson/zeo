Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeoconnect-seat-SOW-18

Delegation DESIGN-v1 (sha256 daf17431ab214fe5504a9d3b236ae0adda07fa15f5dc844804db76b77cfe1d99, 11203 B, read in full 05:02Z): AMEND. It is a design disposition, not code approval; the first PR is reviewed at its exact head. Every earlier Council ruling is honoured:
- the per-action current check, with 503 meaning hold and never acceptance on the signature alone;
- the code is single-use (60 s); the jti is reusable and audit-only, and a refresh gives a new jti;
- a distinct typ; aud and iss registered; the key pinned by Messenger;
- the addendum: request-id binding, tailnet plus TLS with a pinned endpoint, a per-caller rate limit, no PII, and a byte-identical unknown versus revoked answer.

AMENDMENTS (fold into v2):
A1 (P1, ruling 1): "the grant IS the session" lets a grant outlive the human's Connect session. Only an explicit logout (section 5) ends it, so an EXPIRED or server-invalidated Connect session leaves 30 days of refresh. Ruling 1 said the CURRENT Connect session. Bind the grant to the confirming Connect session:
  - grant.expires = min(30 days, that session's expiry);
  - the session's end by logout, expiry or invalidation ends the grant and its family;
  - the check answers valid:false from that moment.
A2 (P2, section 7): the check must answer valid:true only when gid, sub, hiss, org, app and aud ALL equal the grant row and its registration, not merely when the gid is live. State it, and test a valid gid with a foreign sub, org or app.
A3 (P2, section 4): on code REUSE, also revoke the grant and family that the code already produced (an interception signal), not only 401. Test it.
A4 (P2, section 3): GET /delegate creates an attempt before any sign-in. Add a per-address and per-application rate limit and a cap on pending attempts.
A5 (P2): the confirm page must refuse framing (frame-ancestors 'none' or X-Frame-Options DENY) against consent clickjacking. Test the header.
A6 (P3, section 8): store every superseded digest in the family, so presenting ANY older credential (not only "previous") counts as reuse and revokes.
A7 (state): restate the App-side duties from the joint contract: verify state, single-flight the refresh, and never expose the refresh credential to JavaScript.

OPEN DECISIONS (section 9):
1. Client authentication: (a) is accepted for the PILOT only. Under the shared rodbot UID the refresh credential is readable by any same-UID process, so it carries ruling 3's pilot label, in the App's status and docs. Real isolation needs the dedicated OS user with a 0600 store. (b) adds nothing under a shared UID. (c) mTLS is the later step.
2. Session binding: as amended by A1. The Supabase-only revocation gap is accepted for the pilot WITH A LABEL (private deployment, the operator is the sole human), bounded by the Connect session's own expiry. Do not store Supabase refresh tokens.
3. The 30-day grant is acceptable as an upper bound once A1 holds. Whether a member may delegate conversation.write is the operator's product decision through the Architect, not Council's. Council asks only that it be default-closed: members cannot delegate write unless the owner's registration explicitly allows it, and the check enforces role at every action (it does).
4. Key and check-credential custody: owner paths. Single-purpose Ed25519, never on a seat-readable path. Messenger pins kid plus digest, so a rotation is a reviewed Messenger config change. The check credential is held 0600 by Messenger's own user, with the pilot label until then. Each gets its own Council review when built.
5. The registered values and the dedicated identity are the operator's and the Architect's, as you say.
The section 10 migration is C2: Council reviews it, with a venue receipt, before any attended apply.
