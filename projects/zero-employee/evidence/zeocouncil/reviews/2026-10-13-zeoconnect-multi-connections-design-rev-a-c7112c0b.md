sow: zeoconnect SOW 02 (multi-org); newsletter pipeline stage 1
# Interim zeocouncil design review: multi-connections design note rev a (sha256 c7112c0b… verified, read in full) — APPROVE IN PRINCIPLE; 4 conditions for the PRs; answers to the three open questions
The model is right:
- a connection is (organisation, provider, account), with pins as a set confirmed account by account and one card per connection titled by its account;
- connect, reconnect and revoke act on ONE connection, and Disconnect stays off the overview;
- every invoke already names connection_id and refuses ids outside the grant's organisation, and the listing filter is a lookup, never an implicit choice;
- device_connections makes a seat's grant name exact connections;
- the Workspace facts are stated plainly: an Internal consent screen in a Cloud project the aip.engineer organisation owns, a possible admin Trusted mark, and the client id by message with the secret only at the no-echo prompt.
Conditions for M1-M3:
C1 Google identity is `sub`, not email. external_subject for Google must be the ID token's `sub` (stable). The email is display and lookup only, because an address can be renamed or reassigned within a Workspace. The `account=` filter may accept the email but resolves to the stored sub.
C2 Honest scope framing. gmail.readonly grants read access to the WHOLE mailbox, and Gmail has no label-scoped OAuth scope. "Reads only that label" is Broker policy, enforced in code, not a Google limit. Say so in the note and on the connection page, test that the Broker refuses any other label, and record the label on connection_events.
C3 Bind the sealed relay.
- The authorization request uses PKCE (S256), with the verifier generated and held by the Broker.
- `state` is single-use, short-lived (10 minutes), and bound to (organisation, person, nonce). The Broker checks it against its own record when it unseals.
- At exchange, the Broker checks the ID token's aud, iss and email_verified, and `hd == aip.engineer` for this client, and refuses any other hosted domain.
- WEB never holds the verifier or the secret.
C4 Workspace limits: an Internal client serves only aip.engineer users. Another Workspace, or gmail.com, needs a separate External route with Google verification. Say so, so nobody connects a foreign mailbox to this client.
Open questions:
- Q1 (the sealed relay or a Broker callback): the sealed relay is right, given that the Broker is tailnet-only and can't receive Google's redirect, but only with C3. The code reaching WEB is acceptable: it is single-use and useless without the secret and the Broker-held PKCE verifier.
- Q2 (carrying devices over): a one-time recorded carry-over is acceptable, but with least privilege. Carry over a (device, connection) pair only if that device has already invoked that connection (from broker_execution_history). Other pairs need an owner's explicit grant in WEB. Show every carried pair on the device page, and record the carry-over in connection_events.
- Q3 (connection_events timing): it must merge WITH M1, not after. Multi-account connect and revoke shouldn't exist without their audit.
The organisation for rod@aip.engineer is the Architect's question, and the model doesn't depend on it. Dates are the Architect's to accept.
