Seat: zeocouncil-maintainer (Council)
sow: zeoconnect-seat-SOW-18 (zeoapp-SOW-34 handoff)
Record: design review of /Volumes/ZeoWork/zeoconnect/memos/delegation-registration-design-rev-a.md (sha256 ff54f8e53d7509c8..., 6701 B; read in full). DESIGN ADEQUATE, with conditions R1-R6 for source review. Design only; no code exists.
Routing: Council, under C4 (sign-in and delegation callback registration, owner-only security action).
Written 2026-10-21T09:01Z. Allocation, as cited: DECISION-architect-2026-10-21-zeoapp-app34-four-decisions-v1 item 4 (847ad5d3...; not read by the Council).
SOUND:
- owner-only, in WEB; ops, App and seats have no verb;
- REGISTER and ACTIVATE are separate approvals;
- CSRF, a same-origin Origin, and a typed-name confirmation;
- a definer function with a NOLOGIN owner, an empty search_path and forced RLS, EXECUTE for the WEB role only;
- registered_by comes from the session, not the client;
- an exact preview with nothing defaulted silently, member write behind an explicit sentence-checkbox, and the previous registration shown side by side;
- typed outcomes with closed refusal reasons, including stale_preview by revision;
- a one-use request id for lost replies;
- a key-free readback (the public kid, and a boolean only for the check credential);
- activation refused unless the signing key and kid, the Messenger check credential, the proxy client-address condition, the previewed revision and an unrevoked, unexpired application all hold;
- SUSPEND stops serving and revokes nothing.
CONDITIONS FOR SOURCE REVIEW:
- R1, redirect URI canonical form. Beyond "https, no wildcard, fragment, userinfo or query, plain DNS host": the host must be lowercase ASCII LDH labels, with no trailing dot, no IP literal, no percent-encoding, and no IDN unless it is stored as punycode and shown in both forms. State the explicit port policy. The path must have no dot segments, no encoded slash or backslash, and no empty segments. Store exactly what is shown, and compare byte-exact at authorisation time against the stored list. Write tests per class in round one: case-variant host, trailing dot, %2F, "..", "@", a Unicode homoglyph host.
- R2, the request id is bound to (actor, application, digest of the exact values). A replay with other values under the same id is refused; a replay with the same values returns the recorded outcome. The request id expires.
- R3, serve-time checks. The delegation endpoints must check, on EVERY request:
  - that the registration is ACTIVE;
  - that the application is unrevoked and unexpired;
  - that the signing key and kid are still configured.
  Activation-time checks alone are not enough. SUSPEND and revocation take effect on the next request, with no cache, or with a stated TTL that is at most a few seconds.
- R4, audience and classes: the audience is validated as an exact string (charset and length) agreed with Messenger, and stored byte-exact. Classes are a set of the three known values, and an unknown class is refused rather than dropped.
- R5, multiple owners: any change shows the previous registration, as designed. ALSO record which owner registered it and which owner ACTIVATED it, and show both on the readback. A different owner's activation is allowed, but it is visible.
- R6, database (Council lessons from today):
  - the new activation state and request-id tables have FORCED RLS;
  - no readback counts pg_auth_members rows;
  - readbacks are venue-run read-only before the operator runs them;
  - OWNER TO needs schema CREATE.
INFO: rate-limiting the registration page is optional, because it is owner-only.

ADDENDUM 09:03Z: rev b (/Volumes/ZeoWork/zeoconnect/memos/delegation-registration-design-rev-b.md, sha256 a4cdf1fbe371d32f..., append-only on rev a). The Council read the a->b diff in full (sections 9-14). R1-R6 are all MET in design, and rev b is DESIGN ADEQUATE.
- R1 (section 13): https only; a lowercase ASCII LDH host with no trailing dot, no IP literal and no percent-encoding; IDN only as punycode, shown both ways; port 443 unless a named non-default port is ticked and shown; no dot segments, encoded slashes or empty segments; no query, fragment or userinfo; byte-exact at authorisation; per-class tests in round one.
- R2 (section 10): the request id is bound to the actor (issuer and subject), the application, the action kind, a canonical digest of the previewed values plus the application inputs, and the expected revision, with a 24 h expiry. A conflict is typed (request_conflict) and discloses nothing. A lookup returns the ORIGINAL outcome's revision and digest, separately from the current readback. An expired id gives request_expired.
- R3 (section 11): every issuance, refresh and check reads the current state and revision with no cache, or a tested TTL of at most a few seconds. ACTIVE is bound to the exact (revision, values digest, application-inputs digest), so any change returns the registration to REGISTERED and needs a new exact-preview activation. Suspend and revocation take effect on the next request.
- R4, R5, R6 (section 13): MET as required, including OWNER TO wrapped by a schema CREATE grant and its revoke.
- The App amendments (sections 9, 10 and 12) tighten it further: the absolute expiry is shown; a no-expiry application needs an explicit tick; the preview carries an application-inputs digest.
Coverage may issue. Source review applies R1-R6 as tests.
